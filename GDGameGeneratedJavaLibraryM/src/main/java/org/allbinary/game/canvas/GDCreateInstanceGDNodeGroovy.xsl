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
<xsl:variable name="symbolBackground" select="(//objects)[8]/name"/>
<xsl:variable name="symbolBase" select="(//objects)[19]/name"/>
<xsl:variable name="symbolBomb" select="(//objects)[16]/name"/>
<xsl:variable name="symbolCount" select="(//objects)[17]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInstruction1" select="(//objects)[22]/name"/>
<xsl:variable name="symbolInstruction2" select="(//objects)[23]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolScoreNUM" select="(//objects)[14]/name"/>
<xsl:variable name="symbolScoreTEXT" select="(//objects)[13]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 0"><xsl:text>//layoutIndex=0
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
public class GD0Game0CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game0CreateInstance getInstance() {
        if (GD0Game0CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game0CreateInstance.instance = new GD0Game0CreateInstance();
        }
        return ((GD0Game0CreateInstance) GD0Game0CreateInstance.instance);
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
    private GD0Game0CreateInstance() {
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
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Rectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Rectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Rectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@SHIP_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>Y, 201);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@SHIP_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80204 - 14668 for this.globals.</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 1"><xsl:text>//layoutIndex=0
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
public class GD0Game1CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game1CreateInstance getInstance() {
        if (GD0Game1CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game1CreateInstance.instance = new GD0Game1CreateInstance();
        }
        return ((GD0Game1CreateInstance) GD0Game1CreateInstance.instance);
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
    private GD0Game1CreateInstance() {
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
                //final int height = (int) (128 * 1.44f);
                final int width = ((int) 128);
                final int height = ((int) 128);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@LEFT_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>Y, 604);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@LEFT_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80236 - 14700 for this.globals.</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 2"><xsl:text>//layoutIndex=0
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
public class GD0Game2CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game2CreateInstance getInstance() {
        if (GD0Game2CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game2CreateInstance.instance = new GD0Game2CreateInstance();
        }
        return ((GD0Game2CreateInstance) GD0Game2CreateInstance.instance);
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
    private GD0Game2CreateInstance() {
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
                //final int height = (int) (128 * 1.44f);
                final int width = ((int) 128);
                final int height = ((int) 128);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@RIGHT_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>Y, 604);
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@RIGHT_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80269 - 14733 for this.globals.</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 3"><xsl:text>//layoutIndex=0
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
public class GD0Game3CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game3CreateInstance getInstance() {
        if (GD0Game3CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game3CreateInstance.instance = new GD0Game3CreateInstance();
        }
        return ((GD0Game3CreateInstance) GD0Game3CreateInstance.instance);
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
    private GD0Game3CreateInstance() {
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
                //final int height = (int) (128 * 1.44f);
                final int width = ((int) 128);
                final int height = ((int) 128);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@FIRE_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>Y, 604);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@FIRE_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80311 - 14775 for this.globals.</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 4"><xsl:text>//layoutIndex=0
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
public class GD0Game4CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game4CreateInstance getInstance() {
        if (GD0Game4CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game4CreateInstance.instance = new GD0Game4CreateInstance();
        }
        return ((GD0Game4CreateInstance) GD0Game4CreateInstance.instance);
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
    private GD0Game4CreateInstance() {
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
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Rectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@COUNT_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>Y, 202);
                </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@COUNT_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80353 - 14817 for this.globals.</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolCount"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 5"><xsl:text>//layoutIndex=0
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
public class GD0Game5CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game5CreateInstance getInstance() {
        if (GD0Game5CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game5CreateInstance.instance = new GD0Game5CreateInstance();
        }
        return ((GD0Game5CreateInstance) GD0Game5CreateInstance.instance);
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
    private GD0Game5CreateInstance() {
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
                //final int height = (int) (20 * 1.44f);
                final int width = ((int) 89);
                final int height = ((int) 20);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@SCORENUM_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>Y, 202);
                </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@SCORENUM_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80385 - 14849 for this.globals.</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolScoreNUM"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 6"><xsl:text>//layoutIndex=0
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
public class GD0Game6CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game6CreateInstance getInstance() {
        if (GD0Game6CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game6CreateInstance.instance = new GD0Game6CreateInstance();
        }
        return ((GD0Game6CreateInstance) GD0Game6CreateInstance.instance);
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
    private GD0Game6CreateInstance() {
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
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Rectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@SCORETEXT_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>Y, 202);
                </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@SCORETEXT_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80417 - 14881 for this.globals.</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolScoreTEXT"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 7"><xsl:text>//layoutIndex=0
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
public class GD0Game7CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game7CreateInstance getInstance() {
        if (GD0Game7CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game7CreateInstance.instance = new GD0Game7CreateInstance();
        }
        return ((GD0Game7CreateInstance) GD0Game7CreateInstance.instance);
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
    private GD0Game7CreateInstance() {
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
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMRectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMX = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMY = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectFactory.get(width, height, this.globals.@BOMBTEXTNUM_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMX, </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMY, 202);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDObjectList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BOMBTEXTNUM_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80449 - 14913 for this.globals.</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text>TextNUMGDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $GD_CREATE_INSTANCE_INDEX = 8"><xsl:text>//layoutIndex=0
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
public class GD0Game8CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0Game8CreateInstance getInstance() {
        if (GD0Game8CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0Game8CreateInstance.instance = new GD0Game8CreateInstance();
        }
        return ((GD0Game8CreateInstance) GD0Game8CreateInstance.instance);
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
    private GD0Game8CreateInstance() {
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
                //final int height = (int) (600 * 1.44f);
                final int width = ((int) 1000);
                final int height = ((int) 600);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD0GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@BACKGROUND_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Y, 0);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerFactory.create(0, stringBuilder.append(this.globals.@BACKGROUND_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N80481 - 14945 for this.globals.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $GD_CREATE_INSTANCE_INDEX = 0"><xsl:text>//layoutIndex=1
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

//CreateInstance name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Game0CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Game0CreateInstance getInstance() {
        if (GD1Game0CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Game0CreateInstance.instance = new GD1Game0CreateInstance();
        }
        return ((GD1Game0CreateInstance) GD1Game0CreateInstance.instance);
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
    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD1Game0CreateInstance() {
    }

    public void init(final GD1SpecialAnimationImageResources imageResources, final GD1SpecialAnimationGDResources resources) {
        try {
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //final float baseLayerScale = (float) 1f * 1.44f;
            final float baseLayerScale = scale;
            //Create - Instances - START
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Create - btn_ - START
            if (true) {
                //final int height = (int) (40 * 1.44f);
                final int width = ((int) 339);
                final int height = ((int) 40);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@TITLE_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>Y, 201);
                </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerFactory.create(1, stringBuilder.append(this.globals.@TITLE_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N86857 - 21321 for this.globals.</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $GD_CREATE_INSTANCE_INDEX = 1"><xsl:text>//layoutIndex=1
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

//CreateInstance name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Game1CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Game1CreateInstance getInstance() {
        if (GD1Game1CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Game1CreateInstance.instance = new GD1Game1CreateInstance();
        }
        return ((GD1Game1CreateInstance) GD1Game1CreateInstance.instance);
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
    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD1Game1CreateInstance() {
    }

    public void init(final GD1SpecialAnimationImageResources imageResources, final GD1SpecialAnimationGDResources resources) {
        try {
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //final float baseLayerScale = (float) 1f * 1.44f;
            final float baseLayerScale = scale;
            //Create - Instances - START
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Create - btn_ - START
            if (true) {
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Rectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@INSTRUCTION2_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>Y, 202);
                </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerFactory.create(1, stringBuilder.append(this.globals.@INSTRUCTION2_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N86892 - 21356 for this.globals.</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolInstruction2"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $GD_CREATE_INSTANCE_INDEX = 2"><xsl:text>//layoutIndex=1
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

//CreateInstance name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Game2CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Game2CreateInstance getInstance() {
        if (GD1Game2CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Game2CreateInstance.instance = new GD1Game2CreateInstance();
        }
        return ((GD1Game2CreateInstance) GD1Game2CreateInstance.instance);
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
    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD1Game2CreateInstance() {
    }

    public void init(final GD1SpecialAnimationImageResources imageResources, final GD1SpecialAnimationGDResources resources) {
        try {
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //final float baseLayerScale = (float) 1f * 1.44f;
            final float baseLayerScale = scale;
            //Create - Instances - START
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Create - btn_ - START
            if (true) {
                //final int height = (int) (557 * 1.44f);
                final int width = ((int) 1077);
                final int height = ((int) 557);
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@BACKGROUND_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>Y, 197);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerFactory.create(1, stringBuilder.append(this.globals.@BACKGROUND_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N86924 - 21388 for this.globals.</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $GD_CREATE_INSTANCE_INDEX = 3"><xsl:text>//layoutIndex=1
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

//CreateInstance name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Game3CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Game3CreateInstance getInstance() {
        if (GD1Game3CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Game3CreateInstance.instance = new GD1Game3CreateInstance();
        }
        return ((GD1Game3CreateInstance) GD1Game3CreateInstance.instance);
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
    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD1Game3CreateInstance() {
    }

    public void init(final GD1SpecialAnimationImageResources imageResources, final GD1SpecialAnimationGDResources resources) {
        try {
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //final float baseLayerScale = (float) 1f * 1.44f;
            final float baseLayerScale = scale;
            //Create - Instances - START
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Create - btn_ - START
            if (true) {
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Rectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>X = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Y = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text> = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectFactory.get(width, height, this.globals.@INSTRUCTION1_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>X, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>Y, 204);
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDObjectList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerFactory.create(1, stringBuilder.append(this.globals.@INSTRUCTION1_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N86956 - 21420 for this.globals.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>GDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $GD_CREATE_INSTANCE_INDEX = 4"><xsl:text>//layoutIndex=1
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

//CreateInstance name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1Game4CreateInstance {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1Game4CreateInstance getInstance() {
        if (GD1Game4CreateInstance.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1Game4CreateInstance.instance = new GD1Game4CreateInstance();
        }
        return ((GD1Game4CreateInstance) GD1Game4CreateInstance.instance);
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
    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    //private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();
    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    //private final String CREATE_INSTANCES = "createInstances";
    private GD1Game4CreateInstance() {
    }

    public void init(final GD1SpecialAnimationImageResources imageResources, final GD1SpecialAnimationGDResources resources) {
        try {
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //final float baseLayerScale = (float) 1f * 1.44f;
            final float baseLayerScale = scale;
            //Create - Instances - START
            final ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
            final AllBinaryGameLayerManager allBinaryGameLayerManager = abToGBUtil.@allBinaryGameLayerManager;
            //Create - btn_ - START
            if (true) {
                //final int height = (int) (imageResources.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle.getHeight() / 1.44f);
                final int width = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle.getWidth());
                final int height = ((int) imageResources.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bRectangle.getHeight());
                final float customScale = 1.0f;
                final float tempX = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/x"/><xsl:text> * baseLayerScale));
                final float tempY = ((float) (</xsl:text><xsl:value-of select="$scene/instances[position() = $GD_CREATE_INSTANCE_INDEX + 1]/y"/><xsl:text> * baseLayerScale));
                final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bX = ((int) tempX);
                final int </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bY = ((int) tempY);
                if (this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.@objectArray == this.nullUtil.@NULL_OBJECT_ARRAY) {
                    this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.ensureCapacity(1);
                }
                //LayoutBuilder
                final GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b = ((GD1GDObjectsFactory.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b) this.gdObjectsFactory.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectFactory.get(width, height, this.globals.@INSTRUCTION1B_OBJECT_NAME));
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.set(StringUtil.getInstance().@EMPTY_STRING, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bX, </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bY, 205);
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b.@customScale = customScale;
                final int index = this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.size();
                final StringMaker stringBuilder = new StringMaker();
                //this.globals.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDObjectList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b);
                final GDGameLayer </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer = resources.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerFactory.create(1, stringBuilder.append(this.globals.@INSTRUCTION1B_OBJECT_NAME).append(CommonSeps.getInstance().@UNDERSCORE).appendint(index).toString(), </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>b, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS);
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
                //this.logUtil.putF("nodeId=N86988 - 21452 for this.globals.</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer); at: 0", this, this.commonStrings.PROCESS);
                this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer);
                this.globals.@</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDInstanceGDGameLayerList.add(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer);
                //updateGDObject - 7
                </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.updateGDObject(this.gdUtil.@globalsGameTickTimeDelayHelper.@timeDelta);
                //this.logUtil.putF("</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.getZ()" + </xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer.getZ(), this, this.commonStrings.PROCESS);
                allBinaryGameLayerManager.insert(</xsl:text><xsl:value-of select="$symbolInstruction1"/><xsl:text>bGDGameLayer);
            }
        } catch (Exception e) {
            this.logUtil.put(this.commonStrings.@EXCEPTION, this, this.commonStrings.@CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
