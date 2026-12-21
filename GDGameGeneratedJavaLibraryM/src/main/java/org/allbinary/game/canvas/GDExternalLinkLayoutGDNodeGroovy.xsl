<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:template match="/game">
<xsl:variable name="scene" select="layouts[position() = $GD_CURRENT_INDEX + 1]"/>
<xsl:variable name="external" select="externalLayouts[associatedLayout = $scene/name][last()]"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_EXTERNAL_LAYOUT_INDEX = 0"><xsl:text>//externalLayouts - externalLayoutsGDNodes
/* Generated Code Do Not Modify */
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
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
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

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0Game0ExternalLinkLayoutGDNode {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game0ExternalLinkLayoutGDNode getInstance() {
        if (GD0Game0ExternalLinkLayoutGDNode.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game0ExternalLinkLayoutGDNode.instance = new GD0Game0ExternalLinkLayoutGDNode();
        }
        return ((GD0Game0ExternalLinkLayoutGDNode) GD0Game0ExternalLinkLayoutGDNode.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    //private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    //private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD0Game0ExternalLinkLayoutGDNode() {
    }

    public void init(final GD0SpecialAnimationImageResources imageResources, final GD0SpecialAnimationGDResources resources) {
        try {
            this.logUtil.putF(this.commonStrings.@START, this, this.commonStrings.@CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //externalLinkLayoutGDNode
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_106] != null) {
                throw new RuntimeException('106');
            }
            final GDNode NODE_106 = new GDNode(106) {
                    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

                    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

                    private final String EVENT_AS_STRING_106 = 'Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=';

                    //Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s - external - externalLayout - //associatedLayout=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
                    @Override
                    public boolean process() throws Exception {
                        this.logUtil.putF(this.EVENT_AS_STRING_106 + 'Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s', this, this.commonStrings.@PROCESS);
                        //instances create - START
                        GD0GameExternal0CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal1CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal2CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal3CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal4CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal5CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal6CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal7CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal8CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal9CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal10CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal11CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal12CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal13CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal14CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal15CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal16CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal17CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal18CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal19CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal20CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal21CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal22CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal23CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal24CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal25CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal26CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal27CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal28CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal29CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal30CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal31CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal32CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal33CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal34CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal35CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal36CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal37CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal38CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal39CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal40CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal41CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal42CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal43CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal44CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal45CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal46CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal47CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal48CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal49CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal50CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal51CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal52CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal53CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal54CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal55CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal56CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal57CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal58CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal59CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal60CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal61CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal62CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal63CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal64CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal65CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal66CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal67CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal68CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal69CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal70CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal71CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal72CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal73CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal74CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal75CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal76CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal77CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal78CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal79CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal80CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal81CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal82CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal83CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal84CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal85CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal86CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal87CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal88CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal89CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal90CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal91CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal92CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal93CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal94CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal95CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal96CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal97CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal98CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal99CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal100CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal101CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal102CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal103CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal104CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal105CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal106CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal107CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal108CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal109CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal110CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal111CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal112CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal113CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal114CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal115CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal116CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal117CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal118CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal119CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal120CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal121CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal122CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal123CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal124CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal125CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal126CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal127CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal128CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal129CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal130CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal131CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal132CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal133CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal134CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal135CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal136CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal137CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal138CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal139CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal140CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal141CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal142CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal143CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal144CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal145CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal146CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal147CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal148CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal149CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal150CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal151CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal152CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal153CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal154CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal155CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal156CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal157CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal158CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal159CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal160CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal161CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal162CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal163CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal164CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal165CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal166CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal167CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal168CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal169CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal170CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal171CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal172CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal173CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal174CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal175CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal176CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal177CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal178CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal179CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal180CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal181CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal182CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal183CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal184CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal185CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal186CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal187CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal188CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal189CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal190CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal191CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal192CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal193CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal194CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal195CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal196CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal197CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal198CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal199CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal200CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal201CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal202CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal203CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal204CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal205CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal206CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal207CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal208CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal209CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal210CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal211CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal212CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal213CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal214CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal215CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - END
                        return true;
                    }

                };
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_106] = NODE_106;
            this.globals.@Landscape</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>sGDNode = NODE_106;
            this.logUtil.putF(this.commonStrings.@END, this, this.commonStrings.@CONSTRUCTOR);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_EXTERNAL_LAYOUT_INDEX = 1"><xsl:text>//externalLayouts - externalLayoutsGDNodes
/* Generated Code Do Not Modify */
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
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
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

//LayoutExternalEvent name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0Game1ExternalLinkLayoutGDNode {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game1ExternalLinkLayoutGDNode getInstance() {
        if (GD0Game1ExternalLinkLayoutGDNode.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game1ExternalLinkLayoutGDNode.instance = new GD0Game1ExternalLinkLayoutGDNode();
        }
        return ((GD0Game1ExternalLinkLayoutGDNode) GD0Game1ExternalLinkLayoutGDNode.instance);
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    //private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    //private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD0Game1ExternalLinkLayoutGDNode() {
    }

    public void init(final GD0SpecialAnimationImageResources imageResources, final GD0SpecialAnimationGDResources resources) {
        try {
            this.logUtil.putF(this.commonStrings.@START, this, this.commonStrings.@CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //externalLinkLayoutGDNode
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_7074] != null) {
                throw new RuntimeException('7074');
            }
            final GDNode NODE_7074 = new GDNode(7074) {
                    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

                    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

                    private final String EVENT_AS_STRING_7074 = 'Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=';

                    //Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s - external - externalLayout - //associatedLayout=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
                    @Override
                    public boolean process() throws Exception {
                        this.logUtil.putF(this.EVENT_AS_STRING_7074 + 'Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>s', this, this.commonStrings.@PROCESS);
                        //instances create - START
                        GD0GameExternal0CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal1CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal2CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal3CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal4CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal5CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal6CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal7CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal8CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal9CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal10CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal11CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal12CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal13CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal14CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal15CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal16CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal17CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal18CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal19CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal20CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal21CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal22CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal23CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal24CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal25CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal26CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal27CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal28CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal29CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal30CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal31CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal32CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal33CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal34CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal35CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal36CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal37CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal38CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal39CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal40CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal41CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal42CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal43CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal44CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal45CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal46CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal47CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal48CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal49CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal50CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal51CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal52CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal53CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal54CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal55CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal56CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal57CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal58CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal59CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal60CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal61CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal62CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal63CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal64CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal65CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal66CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal67CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal68CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal69CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal70CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal71CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal72CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal73CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal74CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal75CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal76CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal77CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal78CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal79CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal80CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal81CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal82CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal83CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal84CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal85CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal86CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal87CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal88CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal89CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal90CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal91CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal92CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal93CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal94CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal95CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal96CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal97CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal98CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal99CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal100CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal101CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal102CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal103CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal104CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal105CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal106CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal107CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal108CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal109CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal110CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal111CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal112CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal113CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal114CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal115CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal116CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal117CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal118CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal119CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal120CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal121CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal122CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal123CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal124CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal125CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal126CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal127CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal128CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal129CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal130CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal131CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal132CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal133CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal134CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal135CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal136CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal137CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal138CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal139CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal140CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal141CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal142CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal143CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal144CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal145CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal146CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal147CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal148CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal149CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal150CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal151CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal152CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal153CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal154CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal155CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal156CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal157CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal158CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal159CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal160CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal161CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal162CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal163CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal164CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal165CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal166CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal167CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal168CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal169CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal170CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal171CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal172CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal173CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal174CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal175CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal176CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal177CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal178CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal179CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal180CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal181CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal182CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal183CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal184CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal185CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal186CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal187CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal188CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal189CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal190CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal191CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal192CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal193CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal194CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal195CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal196CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal197CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal198CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal199CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal200CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal201CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal202CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal203CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal204CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal205CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal206CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal207CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal208CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal209CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal210CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal211CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal212CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal213CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal214CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - START
                        GD0GameExternal215CreateInstance.getInstance().init(this.imageResources, this.resources);
                        //instances create - END
                        return true;
                    }

                };
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_7074] = NODE_7074;
            this.globals.@Portrait</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>sGDNode = NODE_7074;
            this.logUtil.putF(this.commonStrings.@END, this, this.commonStrings.@CONSTRUCTOR);
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
