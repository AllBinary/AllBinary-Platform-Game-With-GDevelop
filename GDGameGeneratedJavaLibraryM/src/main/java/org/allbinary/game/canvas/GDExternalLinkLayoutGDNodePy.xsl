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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#LayoutExternalEvent name=Phase1
class GD0Game0ExternalLinkLayoutGDNode:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game0ExternalLinkLayoutGDNode:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game0ExternalLinkLayoutGDNode.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game0ExternalLinkLayoutGDNode.instance = GD0Game0ExternalLinkLayoutGDNode()
        return GD0Game0ExternalLinkLayoutGDNode.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        from org.allbinary.game.canvas.GD0GameExternal0CreateInstance import GD0GameExternal0CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal1CreateInstance import GD0GameExternal1CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal2CreateInstance import GD0GameExternal2CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal3CreateInstance import GD0GameExternal3CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal4CreateInstance import GD0GameExternal4CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal5CreateInstance import GD0GameExternal5CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal6CreateInstance import GD0GameExternal6CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal7CreateInstance import GD0GameExternal7CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal8CreateInstance import GD0GameExternal8CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal9CreateInstance import GD0GameExternal9CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal10CreateInstance import GD0GameExternal10CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal11CreateInstance import GD0GameExternal11CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal12CreateInstance import GD0GameExternal12CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal13CreateInstance import GD0GameExternal13CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal14CreateInstance import GD0GameExternal14CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal15CreateInstance import GD0GameExternal15CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal16CreateInstance import GD0GameExternal16CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal17CreateInstance import GD0GameExternal17CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal18CreateInstance import GD0GameExternal18CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal19CreateInstance import GD0GameExternal19CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal20CreateInstance import GD0GameExternal20CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal21CreateInstance import GD0GameExternal21CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal22CreateInstance import GD0GameExternal22CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal23CreateInstance import GD0GameExternal23CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal24CreateInstance import GD0GameExternal24CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal25CreateInstance import GD0GameExternal25CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal26CreateInstance import GD0GameExternal26CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal27CreateInstance import GD0GameExternal27CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal28CreateInstance import GD0GameExternal28CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal29CreateInstance import GD0GameExternal29CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal30CreateInstance import GD0GameExternal30CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal31CreateInstance import GD0GameExternal31CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal32CreateInstance import GD0GameExternal32CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal33CreateInstance import GD0GameExternal33CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal34CreateInstance import GD0GameExternal34CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal35CreateInstance import GD0GameExternal35CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal36CreateInstance import GD0GameExternal36CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal37CreateInstance import GD0GameExternal37CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal38CreateInstance import GD0GameExternal38CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal39CreateInstance import GD0GameExternal39CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal40CreateInstance import GD0GameExternal40CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal41CreateInstance import GD0GameExternal41CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal42CreateInstance import GD0GameExternal42CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal43CreateInstance import GD0GameExternal43CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal44CreateInstance import GD0GameExternal44CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal45CreateInstance import GD0GameExternal45CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal46CreateInstance import GD0GameExternal46CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal47CreateInstance import GD0GameExternal47CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal48CreateInstance import GD0GameExternal48CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal49CreateInstance import GD0GameExternal49CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal50CreateInstance import GD0GameExternal50CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal51CreateInstance import GD0GameExternal51CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal52CreateInstance import GD0GameExternal52CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal53CreateInstance import GD0GameExternal53CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal54CreateInstance import GD0GameExternal54CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal55CreateInstance import GD0GameExternal55CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal56CreateInstance import GD0GameExternal56CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal57CreateInstance import GD0GameExternal57CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal58CreateInstance import GD0GameExternal58CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal59CreateInstance import GD0GameExternal59CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal60CreateInstance import GD0GameExternal60CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal61CreateInstance import GD0GameExternal61CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal62CreateInstance import GD0GameExternal62CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal63CreateInstance import GD0GameExternal63CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal64CreateInstance import GD0GameExternal64CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal65CreateInstance import GD0GameExternal65CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal66CreateInstance import GD0GameExternal66CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal67CreateInstance import GD0GameExternal67CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal68CreateInstance import GD0GameExternal68CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal69CreateInstance import GD0GameExternal69CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal70CreateInstance import GD0GameExternal70CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal71CreateInstance import GD0GameExternal71CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal72CreateInstance import GD0GameExternal72CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal73CreateInstance import GD0GameExternal73CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal74CreateInstance import GD0GameExternal74CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal75CreateInstance import GD0GameExternal75CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal76CreateInstance import GD0GameExternal76CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal77CreateInstance import GD0GameExternal77CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        from org.allbinary.game.canvas.GD0GameExternal78CreateInstance import GD0GameExternal78CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal79CreateInstance import GD0GameExternal79CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal80CreateInstance import GD0GameExternal80CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal81CreateInstance import GD0GameExternal81CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal82CreateInstance import GD0GameExternal82CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal83CreateInstance import GD0GameExternal83CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal84CreateInstance import GD0GameExternal84CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal85CreateInstance import GD0GameExternal85CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal86CreateInstance import GD0GameExternal86CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal87CreateInstance import GD0GameExternal87CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal88CreateInstance import GD0GameExternal88CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal89CreateInstance import GD0GameExternal89CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal90CreateInstance import GD0GameExternal90CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal91CreateInstance import GD0GameExternal91CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal92CreateInstance import GD0GameExternal92CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal93CreateInstance import GD0GameExternal93CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal94CreateInstance import GD0GameExternal94CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal95CreateInstance import GD0GameExternal95CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal96CreateInstance import GD0GameExternal96CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal97CreateInstance import GD0GameExternal97CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal98CreateInstance import GD0GameExternal98CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal99CreateInstance import GD0GameExternal99CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal100CreateInstance import GD0GameExternal100CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal101CreateInstance import GD0GameExternal101CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal102CreateInstance import GD0GameExternal102CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal103CreateInstance import GD0GameExternal103CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal104CreateInstance import GD0GameExternal104CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal105CreateInstance import GD0GameExternal105CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal106CreateInstance import GD0GameExternal106CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal107CreateInstance import GD0GameExternal107CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal108CreateInstance import GD0GameExternal108CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal109CreateInstance import GD0GameExternal109CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal110CreateInstance import GD0GameExternal110CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal111CreateInstance import GD0GameExternal111CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal112CreateInstance import GD0GameExternal112CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal113CreateInstance import GD0GameExternal113CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal114CreateInstance import GD0GameExternal114CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal115CreateInstance import GD0GameExternal115CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal116CreateInstance import GD0GameExternal116CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal117CreateInstance import GD0GameExternal117CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal118CreateInstance import GD0GameExternal118CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal119CreateInstance import GD0GameExternal119CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal120CreateInstance import GD0GameExternal120CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal121CreateInstance import GD0GameExternal121CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal122CreateInstance import GD0GameExternal122CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal123CreateInstance import GD0GameExternal123CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal124CreateInstance import GD0GameExternal124CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal125CreateInstance import GD0GameExternal125CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal126CreateInstance import GD0GameExternal126CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal127CreateInstance import GD0GameExternal127CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal128CreateInstance import GD0GameExternal128CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal129CreateInstance import GD0GameExternal129CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal130CreateInstance import GD0GameExternal130CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal131CreateInstance import GD0GameExternal131CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal132CreateInstance import GD0GameExternal132CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal133CreateInstance import GD0GameExternal133CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal134CreateInstance import GD0GameExternal134CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal135CreateInstance import GD0GameExternal135CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal136CreateInstance import GD0GameExternal136CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal137CreateInstance import GD0GameExternal137CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal138CreateInstance import GD0GameExternal138CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal139CreateInstance import GD0GameExternal139CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal140CreateInstance import GD0GameExternal140CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal141CreateInstance import GD0GameExternal141CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal142CreateInstance import GD0GameExternal142CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal143CreateInstance import GD0GameExternal143CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal144CreateInstance import GD0GameExternal144CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal145CreateInstance import GD0GameExternal145CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal146CreateInstance import GD0GameExternal146CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal147CreateInstance import GD0GameExternal147CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal148CreateInstance import GD0GameExternal148CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal149CreateInstance import GD0GameExternal149CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal150CreateInstance import GD0GameExternal150CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal151CreateInstance import GD0GameExternal151CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal152CreateInstance import GD0GameExternal152CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal153CreateInstance import GD0GameExternal153CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal154CreateInstance import GD0GameExternal154CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal155CreateInstance import GD0GameExternal155CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal156CreateInstance import GD0GameExternal156CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal157CreateInstance import GD0GameExternal157CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal158CreateInstance import GD0GameExternal158CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal159CreateInstance import GD0GameExternal159CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal160CreateInstance import GD0GameExternal160CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal161CreateInstance import GD0GameExternal161CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal162CreateInstance import GD0GameExternal162CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal163CreateInstance import GD0GameExternal163CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal164CreateInstance import GD0GameExternal164CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal165CreateInstance import GD0GameExternal165CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal166CreateInstance import GD0GameExternal166CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal167CreateInstance import GD0GameExternal167CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal168CreateInstance import GD0GameExternal168CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal169CreateInstance import GD0GameExternal169CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal170CreateInstance import GD0GameExternal170CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal171CreateInstance import GD0GameExternal171CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal172CreateInstance import GD0GameExternal172CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal173CreateInstance import GD0GameExternal173CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal174CreateInstance import GD0GameExternal174CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal175CreateInstance import GD0GameExternal175CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal176CreateInstance import GD0GameExternal176CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        from org.allbinary.game.canvas.GD0GameExternal177CreateInstance import GD0GameExternal177CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal178CreateInstance import GD0GameExternal178CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal179CreateInstance import GD0GameExternal179CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal180CreateInstance import GD0GameExternal180CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal181CreateInstance import GD0GameExternal181CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal182CreateInstance import GD0GameExternal182CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal183CreateInstance import GD0GameExternal183CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal184CreateInstance import GD0GameExternal184CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal185CreateInstance import GD0GameExternal185CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal186CreateInstance import GD0GameExternal186CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal187CreateInstance import GD0GameExternal187CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal188CreateInstance import GD0GameExternal188CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal189CreateInstance import GD0GameExternal189CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal190CreateInstance import GD0GameExternal190CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal191CreateInstance import GD0GameExternal191CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal192CreateInstance import GD0GameExternal192CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal193CreateInstance import GD0GameExternal193CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal194CreateInstance import GD0GameExternal194CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal195CreateInstance import GD0GameExternal195CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal196CreateInstance import GD0GameExternal196CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal197CreateInstance import GD0GameExternal197CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal198CreateInstance import GD0GameExternal198CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal199CreateInstance import GD0GameExternal199CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal200CreateInstance import GD0GameExternal200CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal201CreateInstance import GD0GameExternal201CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal202CreateInstance import GD0GameExternal202CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal203CreateInstance import GD0GameExternal203CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal204CreateInstance import GD0GameExternal204CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal205CreateInstance import GD0GameExternal205CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal206CreateInstance import GD0GameExternal206CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal207CreateInstance import GD0GameExternal207CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal208CreateInstance import GD0GameExternal208CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal209CreateInstance import GD0GameExternal209CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal210CreateInstance import GD0GameExternal210CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal211CreateInstance import GD0GameExternal211CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal212CreateInstance import GD0GameExternal212CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal213CreateInstance import GD0GameExternal213CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal214CreateInstance import GD0GameExternal214CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal215CreateInstance import GD0GameExternal215CreateInstance
        from org.allbinary.game.layout.GDNode import GDNode
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_106] is not None:
                raise RuntimeError("106")
            _java_listener_owner = self
            class _JavaListenerN67412(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
                    self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
                    self.EVENT_AS_STRING_106: str = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable="
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.canvas.GD0GameExternal0CreateInstance import GD0GameExternal0CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal1CreateInstance import GD0GameExternal1CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal2CreateInstance import GD0GameExternal2CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal3CreateInstance import GD0GameExternal3CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal4CreateInstance import GD0GameExternal4CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal5CreateInstance import GD0GameExternal5CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal6CreateInstance import GD0GameExternal6CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal7CreateInstance import GD0GameExternal7CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal8CreateInstance import GD0GameExternal8CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal9CreateInstance import GD0GameExternal9CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal10CreateInstance import GD0GameExternal10CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal11CreateInstance import GD0GameExternal11CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal12CreateInstance import GD0GameExternal12CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal13CreateInstance import GD0GameExternal13CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal14CreateInstance import GD0GameExternal14CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal15CreateInstance import GD0GameExternal15CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal16CreateInstance import GD0GameExternal16CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal17CreateInstance import GD0GameExternal17CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal18CreateInstance import GD0GameExternal18CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal19CreateInstance import GD0GameExternal19CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal20CreateInstance import GD0GameExternal20CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal21CreateInstance import GD0GameExternal21CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal22CreateInstance import GD0GameExternal22CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal23CreateInstance import GD0GameExternal23CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal24CreateInstance import GD0GameExternal24CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal25CreateInstance import GD0GameExternal25CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal26CreateInstance import GD0GameExternal26CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal27CreateInstance import GD0GameExternal27CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal28CreateInstance import GD0GameExternal28CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal29CreateInstance import GD0GameExternal29CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal30CreateInstance import GD0GameExternal30CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal31CreateInstance import GD0GameExternal31CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal32CreateInstance import GD0GameExternal32CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal33CreateInstance import GD0GameExternal33CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal34CreateInstance import GD0GameExternal34CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal35CreateInstance import GD0GameExternal35CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal36CreateInstance import GD0GameExternal36CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal37CreateInstance import GD0GameExternal37CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal38CreateInstance import GD0GameExternal38CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal39CreateInstance import GD0GameExternal39CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal40CreateInstance import GD0GameExternal40CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal41CreateInstance import GD0GameExternal41CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal42CreateInstance import GD0GameExternal42CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal43CreateInstance import GD0GameExternal43CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal44CreateInstance import GD0GameExternal44CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal45CreateInstance import GD0GameExternal45CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    from org.allbinary.game.canvas.GD0GameExternal46CreateInstance import GD0GameExternal46CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal47CreateInstance import GD0GameExternal47CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal48CreateInstance import GD0GameExternal48CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal49CreateInstance import GD0GameExternal49CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal50CreateInstance import GD0GameExternal50CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal51CreateInstance import GD0GameExternal51CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal52CreateInstance import GD0GameExternal52CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal53CreateInstance import GD0GameExternal53CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal54CreateInstance import GD0GameExternal54CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal55CreateInstance import GD0GameExternal55CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal56CreateInstance import GD0GameExternal56CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal57CreateInstance import GD0GameExternal57CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal58CreateInstance import GD0GameExternal58CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal59CreateInstance import GD0GameExternal59CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal60CreateInstance import GD0GameExternal60CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal61CreateInstance import GD0GameExternal61CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal62CreateInstance import GD0GameExternal62CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal63CreateInstance import GD0GameExternal63CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal64CreateInstance import GD0GameExternal64CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal65CreateInstance import GD0GameExternal65CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal66CreateInstance import GD0GameExternal66CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal67CreateInstance import GD0GameExternal67CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal68CreateInstance import GD0GameExternal68CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal69CreateInstance import GD0GameExternal69CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal70CreateInstance import GD0GameExternal70CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal71CreateInstance import GD0GameExternal71CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal72CreateInstance import GD0GameExternal72CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal73CreateInstance import GD0GameExternal73CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal74CreateInstance import GD0GameExternal74CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal75CreateInstance import GD0GameExternal75CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal76CreateInstance import GD0GameExternal76CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal77CreateInstance import GD0GameExternal77CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal78CreateInstance import GD0GameExternal78CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal79CreateInstance import GD0GameExternal79CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal80CreateInstance import GD0GameExternal80CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal81CreateInstance import GD0GameExternal81CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal82CreateInstance import GD0GameExternal82CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal83CreateInstance import GD0GameExternal83CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal84CreateInstance import GD0GameExternal84CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal85CreateInstance import GD0GameExternal85CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal86CreateInstance import GD0GameExternal86CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal87CreateInstance import GD0GameExternal87CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal88CreateInstance import GD0GameExternal88CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal89CreateInstance import GD0GameExternal89CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal90CreateInstance import GD0GameExternal90CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal91CreateInstance import GD0GameExternal91CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal92CreateInstance import GD0GameExternal92CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal93CreateInstance import GD0GameExternal93CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal94CreateInstance import GD0GameExternal94CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal95CreateInstance import GD0GameExternal95CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal96CreateInstance import GD0GameExternal96CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal97CreateInstance import GD0GameExternal97CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal98CreateInstance import GD0GameExternal98CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal99CreateInstance import GD0GameExternal99CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal100CreateInstance import GD0GameExternal100CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal101CreateInstance import GD0GameExternal101CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal102CreateInstance import GD0GameExternal102CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal103CreateInstance import GD0GameExternal103CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal104CreateInstance import GD0GameExternal104CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal105CreateInstance import GD0GameExternal105CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal106CreateInstance import GD0GameExternal106CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal107CreateInstance import GD0GameExternal107CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal108CreateInstance import GD0GameExternal108CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal109CreateInstance import GD0GameExternal109CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal110CreateInstance import GD0GameExternal110CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal111CreateInstance import GD0GameExternal111CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal112CreateInstance import GD0GameExternal112CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal113CreateInstance import GD0GameExternal113CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal114CreateInstance import GD0GameExternal114CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal115CreateInstance import GD0GameExternal115CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal116CreateInstance import GD0GameExternal116CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal117CreateInstance import GD0GameExternal117CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal118CreateInstance import GD0GameExternal118CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal119CreateInstance import GD0GameExternal119CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal120CreateInstance import GD0GameExternal120CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal121CreateInstance import GD0GameExternal121CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal122CreateInstance import GD0GameExternal122CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal123CreateInstance import GD0GameExternal123CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal124CreateInstance import GD0GameExternal124CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal125CreateInstance import GD0GameExternal125CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal126CreateInstance import GD0GameExternal126CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal127CreateInstance import GD0GameExternal127CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal128CreateInstance import GD0GameExternal128CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal129CreateInstance import GD0GameExternal129CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal130CreateInstance import GD0GameExternal130CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal131CreateInstance import GD0GameExternal131CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal132CreateInstance import GD0GameExternal132CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal133CreateInstance import GD0GameExternal133CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal134CreateInstance import GD0GameExternal134CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal135CreateInstance import GD0GameExternal135CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    from org.allbinary.game.canvas.GD0GameExternal136CreateInstance import GD0GameExternal136CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal137CreateInstance import GD0GameExternal137CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal138CreateInstance import GD0GameExternal138CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal139CreateInstance import GD0GameExternal139CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal140CreateInstance import GD0GameExternal140CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal141CreateInstance import GD0GameExternal141CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal142CreateInstance import GD0GameExternal142CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal143CreateInstance import GD0GameExternal143CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal144CreateInstance import GD0GameExternal144CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal145CreateInstance import GD0GameExternal145CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal146CreateInstance import GD0GameExternal146CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal147CreateInstance import GD0GameExternal147CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal148CreateInstance import GD0GameExternal148CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal149CreateInstance import GD0GameExternal149CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal150CreateInstance import GD0GameExternal150CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal151CreateInstance import GD0GameExternal151CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal152CreateInstance import GD0GameExternal152CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal153CreateInstance import GD0GameExternal153CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal154CreateInstance import GD0GameExternal154CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal155CreateInstance import GD0GameExternal155CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal156CreateInstance import GD0GameExternal156CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal157CreateInstance import GD0GameExternal157CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal158CreateInstance import GD0GameExternal158CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal159CreateInstance import GD0GameExternal159CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal160CreateInstance import GD0GameExternal160CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal161CreateInstance import GD0GameExternal161CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal162CreateInstance import GD0GameExternal162CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal163CreateInstance import GD0GameExternal163CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal164CreateInstance import GD0GameExternal164CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal165CreateInstance import GD0GameExternal165CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal166CreateInstance import GD0GameExternal166CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal167CreateInstance import GD0GameExternal167CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal168CreateInstance import GD0GameExternal168CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal169CreateInstance import GD0GameExternal169CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal170CreateInstance import GD0GameExternal170CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal171CreateInstance import GD0GameExternal171CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal172CreateInstance import GD0GameExternal172CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal173CreateInstance import GD0GameExternal173CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal174CreateInstance import GD0GameExternal174CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal175CreateInstance import GD0GameExternal175CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal176CreateInstance import GD0GameExternal176CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal177CreateInstance import GD0GameExternal177CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal178CreateInstance import GD0GameExternal178CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal179CreateInstance import GD0GameExternal179CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal180CreateInstance import GD0GameExternal180CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal181CreateInstance import GD0GameExternal181CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal182CreateInstance import GD0GameExternal182CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal183CreateInstance import GD0GameExternal183CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal184CreateInstance import GD0GameExternal184CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal185CreateInstance import GD0GameExternal185CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal186CreateInstance import GD0GameExternal186CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal187CreateInstance import GD0GameExternal187CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal188CreateInstance import GD0GameExternal188CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal189CreateInstance import GD0GameExternal189CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal190CreateInstance import GD0GameExternal190CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal191CreateInstance import GD0GameExternal191CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal192CreateInstance import GD0GameExternal192CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal193CreateInstance import GD0GameExternal193CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal194CreateInstance import GD0GameExternal194CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal195CreateInstance import GD0GameExternal195CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal196CreateInstance import GD0GameExternal196CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal197CreateInstance import GD0GameExternal197CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal198CreateInstance import GD0GameExternal198CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal199CreateInstance import GD0GameExternal199CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal200CreateInstance import GD0GameExternal200CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal201CreateInstance import GD0GameExternal201CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal202CreateInstance import GD0GameExternal202CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal203CreateInstance import GD0GameExternal203CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal204CreateInstance import GD0GameExternal204CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal205CreateInstance import GD0GameExternal205CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal206CreateInstance import GD0GameExternal206CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal207CreateInstance import GD0GameExternal207CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal208CreateInstance import GD0GameExternal208CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal209CreateInstance import GD0GameExternal209CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal210CreateInstance import GD0GameExternal210CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal211CreateInstance import GD0GameExternal211CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal212CreateInstance import GD0GameExternal212CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal213CreateInstance import GD0GameExternal213CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal214CreateInstance import GD0GameExternal214CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal215CreateInstance import GD0GameExternal215CreateInstance
                    self.logUtil.putF(java_str(self.EVENT_AS_STRING_106) + "LandscapeBases", self, self.commonStrings.PROCESS)
                    GD0GameExternal0CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal1CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal2CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal3CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal4CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal5CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal6CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal7CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal8CreateInstance.getInstance().init(self.imageResources, self.resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    GD0GameExternal9CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal10CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal11CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal12CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal13CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal14CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal15CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal16CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal17CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal18CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal19CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal20CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal21CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal22CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal23CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal24CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal25CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal26CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal27CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal28CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal29CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal30CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal31CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal32CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal33CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal34CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal35CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal36CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal37CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal38CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal39CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal40CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal41CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal42CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal43CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal44CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal45CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal46CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal47CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal48CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal49CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal50CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal51CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal52CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal53CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal54CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal55CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal56CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal57CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal58CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal59CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal60CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal61CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal62CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal63CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal64CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal65CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal66CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal67CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal68CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal69CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal70CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal71CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal72CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal73CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal74CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal75CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal76CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal77CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal78CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal79CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal80CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal81CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal82CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal83CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal84CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal85CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal86CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal87CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal88CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal89CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal90CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal91CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal92CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal93CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal94CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal95CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal96CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal97CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal98CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal99CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal100CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal101CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal102CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal103CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal104CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal105CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal106CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal107CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal108CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal109CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal110CreateInstance.getInstance().init(self.imageResources, self.resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                    GD0GameExternal111CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal112CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal113CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal114CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal115CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal116CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal117CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal118CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal119CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal120CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal121CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal122CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal123CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal124CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal125CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal126CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal127CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal128CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal129CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal130CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal131CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal132CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal133CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal134CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal135CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal136CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal137CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal138CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal139CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal140CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal141CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal142CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal143CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal144CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal145CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal146CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal147CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal148CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal149CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal150CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal151CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal152CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal153CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal154CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal155CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal156CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal157CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal158CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal159CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal160CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal161CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal162CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal163CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal164CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal165CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal166CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal167CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal168CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal169CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal170CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal171CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal172CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal173CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal174CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal175CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal176CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal177CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal178CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal179CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal180CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal181CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal182CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal183CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal184CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal185CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal186CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal187CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal188CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal189CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal190CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal191CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal192CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal193CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal194CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal195CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal196CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal197CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal198CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal199CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal200CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal201CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal202CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal203CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal204CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal205CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal206CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal207CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal208CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal209CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal210CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal211CreateInstance.getInstance().init(self.imageResources, self.resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    GD0GameExternal212CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal213CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal214CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal215CreateInstance.getInstance().init(self.imageResources, self.resources)
                    return True
            NODE_106: GDNode = _JavaListenerN67412(106)
            
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_106] = NODE_106
            self.globals.LandscapeBasesGDNode = NODE_106
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game0ExternalLinkLayoutGDNode_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game0ExternalLinkLayoutGDNode, "instance", _GD0Game0ExternalLinkLayoutGDNode_instance)

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import lazy_static


#LayoutExternalEvent name=Phase1
class GD0Game1ExternalLinkLayoutGDNode:
    instance: object = None

    def _init_fields(self) -&gt; None:
        from org.allbinary.game.layout.GDUtil import GDUtil
        from org.allbinary.string.CommonStrings import CommonStrings
        from org.allbinary.logic.string.StringUtil import StringUtil
        from org.allbinary.logic.communication.log.LogUtil import LogUtil
        from org.allbinary.logic.NullUtil import NullUtil
        from org.allbinary.util.ArrayUtil import ArrayUtil
        self.logUtil: LogUtil = LogUtil.getInstance()
        self.commonStrings: CommonStrings = CommonStrings.getInstance()
        self.stringUtil: StringUtil = StringUtil.getInstance()
        self.nullUtil: NullUtil = NullUtil.getInstance()
        self.arrayUtil: ArrayUtil = ArrayUtil.getInstance()
        self.gdUtil: GDUtil = GDUtil.getInstance()
        self.gameGlobals: GDGameGlobals = GDGameGlobals.getInstance()
        self.globals: GD0SpecialAnimationGlobals = GD0SpecialAnimationGlobals.getInstance()
        self.gdObjectsFactory: GD0GDObjectsFactory = GD0GDObjectsFactory.getInstance()
    

    @staticmethod
    def getInstance() -&gt; GD0Game1ExternalLinkLayoutGDNode:
        from org.allbinary.logic.NullUtil import NullUtil
        if GD0Game1ExternalLinkLayoutGDNode.instance is NullUtil.getInstance().NULL_OBJECT:
            GD0Game1ExternalLinkLayoutGDNode.instance = GD0Game1ExternalLinkLayoutGDNode()
        return GD0Game1ExternalLinkLayoutGDNode.instance
    

    def __init__(self) -&gt; None:
        __class__._init_fields(self)
    

    def init(self, imageResources: GD0SpecialAnimationImageResources, resources: GD0SpecialAnimationGDResources) -&gt; None:
        from org.allbinary.game.canvas.GD0LayoutUtil import GD0LayoutUtil
        from org.allbinary.game.canvas.GD0SpecialAnimationImageResources import GD0SpecialAnimationImageResources
        from org.allbinary.game.canvas.GD0SpecialAnimationGDResources import GD0SpecialAnimationGDResources
        from org.allbinary.game.canvas.GD0GameExternal0CreateInstance import GD0GameExternal0CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal1CreateInstance import GD0GameExternal1CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal2CreateInstance import GD0GameExternal2CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal3CreateInstance import GD0GameExternal3CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal4CreateInstance import GD0GameExternal4CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal5CreateInstance import GD0GameExternal5CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal6CreateInstance import GD0GameExternal6CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal7CreateInstance import GD0GameExternal7CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal8CreateInstance import GD0GameExternal8CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal9CreateInstance import GD0GameExternal9CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal10CreateInstance import GD0GameExternal10CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal11CreateInstance import GD0GameExternal11CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal12CreateInstance import GD0GameExternal12CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal13CreateInstance import GD0GameExternal13CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal14CreateInstance import GD0GameExternal14CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal15CreateInstance import GD0GameExternal15CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal16CreateInstance import GD0GameExternal16CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal17CreateInstance import GD0GameExternal17CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal18CreateInstance import GD0GameExternal18CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal19CreateInstance import GD0GameExternal19CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal20CreateInstance import GD0GameExternal20CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal21CreateInstance import GD0GameExternal21CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal22CreateInstance import GD0GameExternal22CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal23CreateInstance import GD0GameExternal23CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal24CreateInstance import GD0GameExternal24CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal25CreateInstance import GD0GameExternal25CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal26CreateInstance import GD0GameExternal26CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal27CreateInstance import GD0GameExternal27CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal28CreateInstance import GD0GameExternal28CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal29CreateInstance import GD0GameExternal29CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal30CreateInstance import GD0GameExternal30CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal31CreateInstance import GD0GameExternal31CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal32CreateInstance import GD0GameExternal32CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal33CreateInstance import GD0GameExternal33CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal34CreateInstance import GD0GameExternal34CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal35CreateInstance import GD0GameExternal35CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal36CreateInstance import GD0GameExternal36CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal37CreateInstance import GD0GameExternal37CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal38CreateInstance import GD0GameExternal38CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal39CreateInstance import GD0GameExternal39CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal40CreateInstance import GD0GameExternal40CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal41CreateInstance import GD0GameExternal41CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal42CreateInstance import GD0GameExternal42CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal43CreateInstance import GD0GameExternal43CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal44CreateInstance import GD0GameExternal44CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal45CreateInstance import GD0GameExternal45CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal46CreateInstance import GD0GameExternal46CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal47CreateInstance import GD0GameExternal47CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal48CreateInstance import GD0GameExternal48CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal49CreateInstance import GD0GameExternal49CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal50CreateInstance import GD0GameExternal50CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal51CreateInstance import GD0GameExternal51CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal52CreateInstance import GD0GameExternal52CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal53CreateInstance import GD0GameExternal53CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal54CreateInstance import GD0GameExternal54CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal55CreateInstance import GD0GameExternal55CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal56CreateInstance import GD0GameExternal56CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal57CreateInstance import GD0GameExternal57CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal58CreateInstance import GD0GameExternal58CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal59CreateInstance import GD0GameExternal59CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal60CreateInstance import GD0GameExternal60CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal61CreateInstance import GD0GameExternal61CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal62CreateInstance import GD0GameExternal62CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal63CreateInstance import GD0GameExternal63CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal64CreateInstance import GD0GameExternal64CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal65CreateInstance import GD0GameExternal65CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal66CreateInstance import GD0GameExternal66CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal67CreateInstance import GD0GameExternal67CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal68CreateInstance import GD0GameExternal68CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal69CreateInstance import GD0GameExternal69CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal70CreateInstance import GD0GameExternal70CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal71CreateInstance import GD0GameExternal71CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal72CreateInstance import GD0GameExternal72CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal73CreateInstance import GD0GameExternal73CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal74CreateInstance import GD0GameExternal74CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal75CreateInstance import GD0GameExternal75CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal76CreateInstance import GD0GameExternal76CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal77CreateInstance import GD0GameExternal77CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        from org.allbinary.game.canvas.GD0GameExternal78CreateInstance import GD0GameExternal78CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal79CreateInstance import GD0GameExternal79CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal80CreateInstance import GD0GameExternal80CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal81CreateInstance import GD0GameExternal81CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal82CreateInstance import GD0GameExternal82CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal83CreateInstance import GD0GameExternal83CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal84CreateInstance import GD0GameExternal84CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal85CreateInstance import GD0GameExternal85CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal86CreateInstance import GD0GameExternal86CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal87CreateInstance import GD0GameExternal87CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal88CreateInstance import GD0GameExternal88CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal89CreateInstance import GD0GameExternal89CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal90CreateInstance import GD0GameExternal90CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal91CreateInstance import GD0GameExternal91CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal92CreateInstance import GD0GameExternal92CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal93CreateInstance import GD0GameExternal93CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal94CreateInstance import GD0GameExternal94CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal95CreateInstance import GD0GameExternal95CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal96CreateInstance import GD0GameExternal96CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal97CreateInstance import GD0GameExternal97CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal98CreateInstance import GD0GameExternal98CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal99CreateInstance import GD0GameExternal99CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal100CreateInstance import GD0GameExternal100CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal101CreateInstance import GD0GameExternal101CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal102CreateInstance import GD0GameExternal102CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal103CreateInstance import GD0GameExternal103CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal104CreateInstance import GD0GameExternal104CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal105CreateInstance import GD0GameExternal105CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal106CreateInstance import GD0GameExternal106CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal107CreateInstance import GD0GameExternal107CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal108CreateInstance import GD0GameExternal108CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal109CreateInstance import GD0GameExternal109CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal110CreateInstance import GD0GameExternal110CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal111CreateInstance import GD0GameExternal111CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal112CreateInstance import GD0GameExternal112CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal113CreateInstance import GD0GameExternal113CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal114CreateInstance import GD0GameExternal114CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal115CreateInstance import GD0GameExternal115CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal116CreateInstance import GD0GameExternal116CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal117CreateInstance import GD0GameExternal117CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal118CreateInstance import GD0GameExternal118CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal119CreateInstance import GD0GameExternal119CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal120CreateInstance import GD0GameExternal120CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal121CreateInstance import GD0GameExternal121CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal122CreateInstance import GD0GameExternal122CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal123CreateInstance import GD0GameExternal123CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal124CreateInstance import GD0GameExternal124CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal125CreateInstance import GD0GameExternal125CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal126CreateInstance import GD0GameExternal126CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal127CreateInstance import GD0GameExternal127CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal128CreateInstance import GD0GameExternal128CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal129CreateInstance import GD0GameExternal129CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal130CreateInstance import GD0GameExternal130CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal131CreateInstance import GD0GameExternal131CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal132CreateInstance import GD0GameExternal132CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal133CreateInstance import GD0GameExternal133CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal134CreateInstance import GD0GameExternal134CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal135CreateInstance import GD0GameExternal135CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal136CreateInstance import GD0GameExternal136CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal137CreateInstance import GD0GameExternal137CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal138CreateInstance import GD0GameExternal138CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal139CreateInstance import GD0GameExternal139CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal140CreateInstance import GD0GameExternal140CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal141CreateInstance import GD0GameExternal141CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal142CreateInstance import GD0GameExternal142CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal143CreateInstance import GD0GameExternal143CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal144CreateInstance import GD0GameExternal144CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal145CreateInstance import GD0GameExternal145CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal146CreateInstance import GD0GameExternal146CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal147CreateInstance import GD0GameExternal147CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal148CreateInstance import GD0GameExternal148CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal149CreateInstance import GD0GameExternal149CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal150CreateInstance import GD0GameExternal150CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal151CreateInstance import GD0GameExternal151CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal152CreateInstance import GD0GameExternal152CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal153CreateInstance import GD0GameExternal153CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal154CreateInstance import GD0GameExternal154CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal155CreateInstance import GD0GameExternal155CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal156CreateInstance import GD0GameExternal156CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal157CreateInstance import GD0GameExternal157CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal158CreateInstance import GD0GameExternal158CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal159CreateInstance import GD0GameExternal159CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal160CreateInstance import GD0GameExternal160CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal161CreateInstance import GD0GameExternal161CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal162CreateInstance import GD0GameExternal162CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal163CreateInstance import GD0GameExternal163CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal164CreateInstance import GD0GameExternal164CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal165CreateInstance import GD0GameExternal165CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal166CreateInstance import GD0GameExternal166CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal167CreateInstance import GD0GameExternal167CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal168CreateInstance import GD0GameExternal168CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal169CreateInstance import GD0GameExternal169CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal170CreateInstance import GD0GameExternal170CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal171CreateInstance import GD0GameExternal171CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal172CreateInstance import GD0GameExternal172CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal173CreateInstance import GD0GameExternal173CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal174CreateInstance import GD0GameExternal174CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal175CreateInstance import GD0GameExternal175CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal176CreateInstance import GD0GameExternal176CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        from org.allbinary.game.canvas.GD0GameExternal177CreateInstance import GD0GameExternal177CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal178CreateInstance import GD0GameExternal178CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal179CreateInstance import GD0GameExternal179CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal180CreateInstance import GD0GameExternal180CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal181CreateInstance import GD0GameExternal181CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal182CreateInstance import GD0GameExternal182CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal183CreateInstance import GD0GameExternal183CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal184CreateInstance import GD0GameExternal184CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal185CreateInstance import GD0GameExternal185CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal186CreateInstance import GD0GameExternal186CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal187CreateInstance import GD0GameExternal187CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal188CreateInstance import GD0GameExternal188CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal189CreateInstance import GD0GameExternal189CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal190CreateInstance import GD0GameExternal190CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal191CreateInstance import GD0GameExternal191CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal192CreateInstance import GD0GameExternal192CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal193CreateInstance import GD0GameExternal193CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal194CreateInstance import GD0GameExternal194CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal195CreateInstance import GD0GameExternal195CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal196CreateInstance import GD0GameExternal196CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal197CreateInstance import GD0GameExternal197CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal198CreateInstance import GD0GameExternal198CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal199CreateInstance import GD0GameExternal199CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal200CreateInstance import GD0GameExternal200CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal201CreateInstance import GD0GameExternal201CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal202CreateInstance import GD0GameExternal202CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal203CreateInstance import GD0GameExternal203CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal204CreateInstance import GD0GameExternal204CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal205CreateInstance import GD0GameExternal205CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal206CreateInstance import GD0GameExternal206CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal207CreateInstance import GD0GameExternal207CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal208CreateInstance import GD0GameExternal208CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal209CreateInstance import GD0GameExternal209CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal210CreateInstance import GD0GameExternal210CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal211CreateInstance import GD0GameExternal211CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal212CreateInstance import GD0GameExternal212CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal213CreateInstance import GD0GameExternal213CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal214CreateInstance import GD0GameExternal214CreateInstance
        from org.allbinary.game.canvas.GD0GameExternal215CreateInstance import GD0GameExternal215CreateInstance
        from org.allbinary.game.layout.GDNode import GDNode
        try:
            self.logUtil.putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
            scale: float = GD0LayoutUtil.getInstance().scale
            scaleLayout: int = 1
            scaleTouchButtons: float = 1.0
            if self.gameGlobals.nodeArray[self.gameGlobals.NODE_7074] is not None:
                raise RuntimeError("7074")
            _java_listener_owner = self
            class _JavaListenerN67412(GDNode):
            
                def __init__(self, *_java_args) -&gt; None:
                    super().__init__(*_java_args)
                    self.imageResources: GD0SpecialAnimationImageResources = GD0SpecialAnimationImageResources.getInstance()
                    self.resources: GD0SpecialAnimationGDResources = GD0SpecialAnimationGDResources.getInstance()
                    self.EVENT_AS_STRING_7074: str = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable="
                

                # throws Exception
                def process(self) -&gt; bool:
                    from org.allbinary.game.canvas.GD0GameExternal0CreateInstance import GD0GameExternal0CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal1CreateInstance import GD0GameExternal1CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal2CreateInstance import GD0GameExternal2CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal3CreateInstance import GD0GameExternal3CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal4CreateInstance import GD0GameExternal4CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal5CreateInstance import GD0GameExternal5CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal6CreateInstance import GD0GameExternal6CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal7CreateInstance import GD0GameExternal7CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal8CreateInstance import GD0GameExternal8CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal9CreateInstance import GD0GameExternal9CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal10CreateInstance import GD0GameExternal10CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal11CreateInstance import GD0GameExternal11CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal12CreateInstance import GD0GameExternal12CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal13CreateInstance import GD0GameExternal13CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal14CreateInstance import GD0GameExternal14CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal15CreateInstance import GD0GameExternal15CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal16CreateInstance import GD0GameExternal16CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal17CreateInstance import GD0GameExternal17CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal18CreateInstance import GD0GameExternal18CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal19CreateInstance import GD0GameExternal19CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal20CreateInstance import GD0GameExternal20CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal21CreateInstance import GD0GameExternal21CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal22CreateInstance import GD0GameExternal22CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal23CreateInstance import GD0GameExternal23CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal24CreateInstance import GD0GameExternal24CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal25CreateInstance import GD0GameExternal25CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal26CreateInstance import GD0GameExternal26CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal27CreateInstance import GD0GameExternal27CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal28CreateInstance import GD0GameExternal28CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal29CreateInstance import GD0GameExternal29CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal30CreateInstance import GD0GameExternal30CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal31CreateInstance import GD0GameExternal31CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal32CreateInstance import GD0GameExternal32CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal33CreateInstance import GD0GameExternal33CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal34CreateInstance import GD0GameExternal34CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal35CreateInstance import GD0GameExternal35CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal36CreateInstance import GD0GameExternal36CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal37CreateInstance import GD0GameExternal37CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal38CreateInstance import GD0GameExternal38CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal39CreateInstance import GD0GameExternal39CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal40CreateInstance import GD0GameExternal40CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal41CreateInstance import GD0GameExternal41CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal42CreateInstance import GD0GameExternal42CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal43CreateInstance import GD0GameExternal43CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal44CreateInstance import GD0GameExternal44CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal45CreateInstance import GD0GameExternal45CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                    from org.allbinary.game.canvas.GD0GameExternal46CreateInstance import GD0GameExternal46CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal47CreateInstance import GD0GameExternal47CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal48CreateInstance import GD0GameExternal48CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal49CreateInstance import GD0GameExternal49CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal50CreateInstance import GD0GameExternal50CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal51CreateInstance import GD0GameExternal51CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal52CreateInstance import GD0GameExternal52CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal53CreateInstance import GD0GameExternal53CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal54CreateInstance import GD0GameExternal54CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal55CreateInstance import GD0GameExternal55CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal56CreateInstance import GD0GameExternal56CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal57CreateInstance import GD0GameExternal57CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal58CreateInstance import GD0GameExternal58CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal59CreateInstance import GD0GameExternal59CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal60CreateInstance import GD0GameExternal60CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal61CreateInstance import GD0GameExternal61CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal62CreateInstance import GD0GameExternal62CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal63CreateInstance import GD0GameExternal63CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal64CreateInstance import GD0GameExternal64CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal65CreateInstance import GD0GameExternal65CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal66CreateInstance import GD0GameExternal66CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal67CreateInstance import GD0GameExternal67CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal68CreateInstance import GD0GameExternal68CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal69CreateInstance import GD0GameExternal69CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal70CreateInstance import GD0GameExternal70CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal71CreateInstance import GD0GameExternal71CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal72CreateInstance import GD0GameExternal72CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal73CreateInstance import GD0GameExternal73CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal74CreateInstance import GD0GameExternal74CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal75CreateInstance import GD0GameExternal75CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal76CreateInstance import GD0GameExternal76CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal77CreateInstance import GD0GameExternal77CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal78CreateInstance import GD0GameExternal78CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal79CreateInstance import GD0GameExternal79CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal80CreateInstance import GD0GameExternal80CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal81CreateInstance import GD0GameExternal81CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal82CreateInstance import GD0GameExternal82CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal83CreateInstance import GD0GameExternal83CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal84CreateInstance import GD0GameExternal84CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal85CreateInstance import GD0GameExternal85CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal86CreateInstance import GD0GameExternal86CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal87CreateInstance import GD0GameExternal87CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal88CreateInstance import GD0GameExternal88CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal89CreateInstance import GD0GameExternal89CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal90CreateInstance import GD0GameExternal90CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal91CreateInstance import GD0GameExternal91CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal92CreateInstance import GD0GameExternal92CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal93CreateInstance import GD0GameExternal93CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal94CreateInstance import GD0GameExternal94CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal95CreateInstance import GD0GameExternal95CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal96CreateInstance import GD0GameExternal96CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal97CreateInstance import GD0GameExternal97CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal98CreateInstance import GD0GameExternal98CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal99CreateInstance import GD0GameExternal99CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal100CreateInstance import GD0GameExternal100CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal101CreateInstance import GD0GameExternal101CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal102CreateInstance import GD0GameExternal102CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal103CreateInstance import GD0GameExternal103CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal104CreateInstance import GD0GameExternal104CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal105CreateInstance import GD0GameExternal105CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal106CreateInstance import GD0GameExternal106CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal107CreateInstance import GD0GameExternal107CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal108CreateInstance import GD0GameExternal108CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal109CreateInstance import GD0GameExternal109CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal110CreateInstance import GD0GameExternal110CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal111CreateInstance import GD0GameExternal111CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal112CreateInstance import GD0GameExternal112CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal113CreateInstance import GD0GameExternal113CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal114CreateInstance import GD0GameExternal114CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal115CreateInstance import GD0GameExternal115CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal116CreateInstance import GD0GameExternal116CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal117CreateInstance import GD0GameExternal117CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal118CreateInstance import GD0GameExternal118CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal119CreateInstance import GD0GameExternal119CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal120CreateInstance import GD0GameExternal120CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal121CreateInstance import GD0GameExternal121CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal122CreateInstance import GD0GameExternal122CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal123CreateInstance import GD0GameExternal123CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal124CreateInstance import GD0GameExternal124CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal125CreateInstance import GD0GameExternal125CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal126CreateInstance import GD0GameExternal126CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal127CreateInstance import GD0GameExternal127CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal128CreateInstance import GD0GameExternal128CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal129CreateInstance import GD0GameExternal129CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal130CreateInstance import GD0GameExternal130CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal131CreateInstance import GD0GameExternal131CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal132CreateInstance import GD0GameExternal132CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal133CreateInstance import GD0GameExternal133CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal134CreateInstance import GD0GameExternal134CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal135CreateInstance import GD0GameExternal135CreateInstance
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>                    from org.allbinary.game.canvas.GD0GameExternal136CreateInstance import GD0GameExternal136CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal137CreateInstance import GD0GameExternal137CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal138CreateInstance import GD0GameExternal138CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal139CreateInstance import GD0GameExternal139CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal140CreateInstance import GD0GameExternal140CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal141CreateInstance import GD0GameExternal141CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal142CreateInstance import GD0GameExternal142CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal143CreateInstance import GD0GameExternal143CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal144CreateInstance import GD0GameExternal144CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal145CreateInstance import GD0GameExternal145CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal146CreateInstance import GD0GameExternal146CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal147CreateInstance import GD0GameExternal147CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal148CreateInstance import GD0GameExternal148CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal149CreateInstance import GD0GameExternal149CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal150CreateInstance import GD0GameExternal150CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal151CreateInstance import GD0GameExternal151CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal152CreateInstance import GD0GameExternal152CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal153CreateInstance import GD0GameExternal153CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal154CreateInstance import GD0GameExternal154CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal155CreateInstance import GD0GameExternal155CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal156CreateInstance import GD0GameExternal156CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal157CreateInstance import GD0GameExternal157CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal158CreateInstance import GD0GameExternal158CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal159CreateInstance import GD0GameExternal159CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal160CreateInstance import GD0GameExternal160CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal161CreateInstance import GD0GameExternal161CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal162CreateInstance import GD0GameExternal162CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal163CreateInstance import GD0GameExternal163CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal164CreateInstance import GD0GameExternal164CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal165CreateInstance import GD0GameExternal165CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal166CreateInstance import GD0GameExternal166CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal167CreateInstance import GD0GameExternal167CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal168CreateInstance import GD0GameExternal168CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal169CreateInstance import GD0GameExternal169CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal170CreateInstance import GD0GameExternal170CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal171CreateInstance import GD0GameExternal171CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal172CreateInstance import GD0GameExternal172CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal173CreateInstance import GD0GameExternal173CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal174CreateInstance import GD0GameExternal174CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal175CreateInstance import GD0GameExternal175CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal176CreateInstance import GD0GameExternal176CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal177CreateInstance import GD0GameExternal177CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal178CreateInstance import GD0GameExternal178CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal179CreateInstance import GD0GameExternal179CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal180CreateInstance import GD0GameExternal180CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal181CreateInstance import GD0GameExternal181CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal182CreateInstance import GD0GameExternal182CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal183CreateInstance import GD0GameExternal183CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal184CreateInstance import GD0GameExternal184CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal185CreateInstance import GD0GameExternal185CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal186CreateInstance import GD0GameExternal186CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal187CreateInstance import GD0GameExternal187CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal188CreateInstance import GD0GameExternal188CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal189CreateInstance import GD0GameExternal189CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal190CreateInstance import GD0GameExternal190CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal191CreateInstance import GD0GameExternal191CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal192CreateInstance import GD0GameExternal192CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal193CreateInstance import GD0GameExternal193CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal194CreateInstance import GD0GameExternal194CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal195CreateInstance import GD0GameExternal195CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal196CreateInstance import GD0GameExternal196CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal197CreateInstance import GD0GameExternal197CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal198CreateInstance import GD0GameExternal198CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal199CreateInstance import GD0GameExternal199CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal200CreateInstance import GD0GameExternal200CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal201CreateInstance import GD0GameExternal201CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal202CreateInstance import GD0GameExternal202CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal203CreateInstance import GD0GameExternal203CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal204CreateInstance import GD0GameExternal204CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal205CreateInstance import GD0GameExternal205CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal206CreateInstance import GD0GameExternal206CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal207CreateInstance import GD0GameExternal207CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal208CreateInstance import GD0GameExternal208CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal209CreateInstance import GD0GameExternal209CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal210CreateInstance import GD0GameExternal210CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal211CreateInstance import GD0GameExternal211CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal212CreateInstance import GD0GameExternal212CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal213CreateInstance import GD0GameExternal213CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal214CreateInstance import GD0GameExternal214CreateInstance
                    from org.allbinary.game.canvas.GD0GameExternal215CreateInstance import GD0GameExternal215CreateInstance
                    self.logUtil.putF(java_str(self.EVENT_AS_STRING_7074) + "PortraitBases", self, self.commonStrings.PROCESS)
                    GD0GameExternal0CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal1CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal2CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal3CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal4CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal5CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal6CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal7CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal8CreateInstance.getInstance().init(self.imageResources, self.resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>                    GD0GameExternal9CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal10CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal11CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal12CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal13CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal14CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal15CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal16CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal17CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal18CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal19CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal20CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal21CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal22CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal23CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal24CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal25CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal26CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal27CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal28CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal29CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal30CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal31CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal32CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal33CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal34CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal35CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal36CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal37CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal38CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal39CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal40CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal41CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal42CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal43CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal44CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal45CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal46CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal47CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal48CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal49CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal50CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal51CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal52CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal53CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal54CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal55CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal56CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal57CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal58CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal59CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal60CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal61CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal62CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal63CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal64CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal65CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal66CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal67CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal68CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal69CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal70CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal71CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal72CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal73CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal74CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal75CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal76CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal77CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal78CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal79CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal80CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal81CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal82CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal83CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal84CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal85CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal86CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal87CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal88CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal89CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal90CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal91CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal92CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal93CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal94CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal95CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal96CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal97CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal98CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal99CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal100CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal101CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal102CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal103CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal104CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal105CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal106CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal107CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal108CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal109CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal110CreateInstance.getInstance().init(self.imageResources, self.resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>                    GD0GameExternal111CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal112CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal113CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal114CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal115CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal116CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal117CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal118CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal119CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal120CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal121CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal122CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal123CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal124CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal125CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal126CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal127CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal128CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal129CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal130CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal131CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal132CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal133CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal134CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal135CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal136CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal137CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal138CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal139CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal140CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal141CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal142CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal143CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal144CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal145CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal146CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal147CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal148CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal149CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal150CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal151CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal152CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal153CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal154CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal155CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal156CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal157CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal158CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal159CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal160CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal161CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal162CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal163CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal164CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal165CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal166CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal167CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal168CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal169CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal170CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal171CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal172CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal173CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal174CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal175CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal176CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal177CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal178CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal179CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal180CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal181CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal182CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal183CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal184CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal185CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal186CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal187CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal188CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal189CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal190CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal191CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal192CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal193CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal194CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal195CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal196CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal197CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal198CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal199CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal200CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal201CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal202CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal203CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal204CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal205CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal206CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal207CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal208CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal209CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal210CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal211CreateInstance.getInstance().init(self.imageResources, self.resources)
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>                    GD0GameExternal212CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal213CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal214CreateInstance.getInstance().init(self.imageResources, self.resources)
                    GD0GameExternal215CreateInstance.getInstance().init(self.imageResources, self.resources)
                    return True
            NODE_7074: GDNode = _JavaListenerN67412(7074)
            
            self.gameGlobals.nodeArray[self.gameGlobals.NODE_7074] = NODE_7074
            self.globals.PortraitBasesGDNode = NODE_7074
            self.logUtil.putF(self.commonStrings.END, self, self.commonStrings.CONSTRUCTOR)
        except Exception as e:
            self.logUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
# from javax.microedition.lcdui.Graphics import Graphics
# from org.json.me.JSONArray import JSONArray
# from org.json.me.JSONObject import JSONObject
# from org.allbinary.AndroidUtil import AndroidUtil
# from org.allbinary.J2MEUtil import J2MEUtil
# from org.allbinary.game.layout.GDConfig import GDConfig
# from org.allbinary.game.layout.GDUtil import GDUtil
# from org.allbinary.animation.AnimationBehavior import AnimationBehavior
# from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
# from org.allbinary.game.canvas.GDExtensionGDNodes import GDExtensionGDNodes
# from org.allbinary.game.configuration.persistance.JSONPersistance import JSONPersistance
# from org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton import GameTickDisplayInfoSingleton
# from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
# from org.allbinary.game.layer.GDGameLayer import GDGameLayer
# from org.allbinary.game.layout.BaseGDNodeStats import BaseGDNodeStats
# from org.allbinary.game.layout.GDNodeStatsFactory import GDNodeStatsFactory
# from org.allbinary.game.layout.GDNode import GDNode
# from org.allbinary.game.layer.special.TempGameLayerUtil import TempGameLayerUtil
# from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
# from org.allbinary.string.CommonStrings import CommonStrings
# from org.allbinary.string.CommonSeps import CommonSeps
# from org.allbinary.logic.string.StringUtil import StringUtil
# from org.allbinary.logic.communication.log.LogUtil import LogUtil
# from org.allbinary.logic.NullUtil import NullUtil
# from org.allbinary.logic.string.StringMaker import StringMaker
# from org.allbinary.util.ArrayUtil import ArrayUtil
# from org.allbinary.util.BasicArrayList import BasicArrayList
# from org.allbinary.util.BasicArrayListD import BasicArrayListD
# from org.allbinary.TsUtil import TsUtil
from org.allbinary.game.canvas.GDGameGlobals import GDGameGlobals
from org.allbinary.game.canvas.GD0SpecialAnimationGlobals import GD0SpecialAnimationGlobals
from org.allbinary.game.canvas.GD0GDObjectsFactory import GD0GDObjectsFactory


def _GD0Game1ExternalLinkLayoutGDNode_instance() -&gt; object:
    from org.allbinary.logic.NullUtil import NullUtil
    return NullUtil.getInstance().NULL_OBJECT

lazy_static(GD0Game1ExternalLinkLayoutGDNode, "instance", _GD0Game1ExternalLinkLayoutGDNode_instance)

</xsl:text>
</xsl:template>
</xsl:stylesheet>
