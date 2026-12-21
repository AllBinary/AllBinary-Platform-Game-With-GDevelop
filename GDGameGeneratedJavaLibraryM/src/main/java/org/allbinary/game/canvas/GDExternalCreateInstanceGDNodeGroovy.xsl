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
<xsl:when test="$GD_CURRENT_INDEX = 0 and $external/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/name = 'Base'"><xsl:text>//externalLayouts - externalLayoutsGDNodes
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
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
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

//CreateInstance name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance getInstance() {
        if (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance = new GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance();
        }
        return ((GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance) GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance);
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
    private GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance() {
    }

    public void init(final GD0SpecialAnimationImageResources imageResources, final GD0SpecialAnimationGDResources resources) {
        try {
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //final float baseLayerScale = (float) 1f * 1.44f;
            final float baseLayerScale = scale;
            //Create - Instances - START
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Create - btn_ - START
            if (true) {
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Rectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Rectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Rectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$external/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$external/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@BASE_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>Y, 201);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BASE_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=</xsl:text><xsl:value-of select="generate-id($external/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1])"/><xsl:text> - </xsl:text><xsl:value-of select="number(substring(generate-id($external/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]),2)) - 65536"/><xsl:text> for this.globals.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
