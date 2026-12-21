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
<xsl:variable name="symbolBullet" select="(//objects)[9]/name"/>
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolFire" select="(//objects)[12]/name"/>
<xsl:variable name="symbolInvader1" select="(//objects)[1]/name"/>
<xsl:variable name="symbolInvader2" select="(//objects)[2]/name"/>
<xsl:variable name="symbolInvader3" select="(//objects)[3]/name"/>
<xsl:variable name="symbolLeft" select="(//objects)[10]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolRight" select="(//objects)[11]/name"/>
<xsl:variable name="symbolShip" select="(//objects)[7]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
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

//LayoutOtherEvent name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationOtherEventGDNodes getInstance() {
        if (GD0SpecialAnimationOtherEventGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationOtherEventGDNodes.instance = new GD0SpecialAnimationOtherEventGDNodes();
        }
        return ((GD0SpecialAnimationOtherEventGDNodes) GD0SpecialAnimationOtherEventGDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GDObjectStrings objectStrings = GDObjectStrings.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

    private GD0SpecialAnimationOtherEventGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //Event nodeId=N82627 - 17091 position=1 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17091] != null) {
                throw new RuntimeException('17091');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17091] = GD0BuiltIn0GDNodes.getInstance().@NODE_17091;
            //Event nodeId=N82650 - 17114 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17114] != null) {
                throw new RuntimeException('17114');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17114] = GD0BuiltIn0GDNodes.getInstance().@NODE_17114;
            //Event nodeId=N82952 - 17416 position=3 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolLeft"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416] != null) {
                throw new RuntimeException('17416');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17416] = GD0BuiltIn1GDNodes.getInstance().@NODE_17416;
            //Event nodeId=N82997 - 17461 position=4 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolRight"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461] != null) {
                throw new RuntimeException('17461');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17461] = GD0BuiltIn0GDNodes.getInstance().@NODE_17461;
            //Event nodeId=N83042 - 17506 position=5 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolFire"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506] != null) {
                throw new RuntimeException('17506');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17506] = GD0BuiltIn1GDNodes.getInstance().@NODE_17506;
            //Event nodeId=N83087 - 17551 position=6 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolShip"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551] != null) {
                throw new RuntimeException('17551');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17551] = GD0BuiltIn0GDNodes.getInstance().@NODE_17551;
            //Event nodeId=N83162 - 17626 position=8 type=BuiltinCommonInstructions::Standard disable=true totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626] != null) {
                throw new RuntimeException('17626');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17626] = GD0BuiltIn1GDNodes.getInstance().@NODE_17626;
            //Event nodeId=N83224 - 17688 position=10 type=BuiltinCommonInstructions::Standard disable=true totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688] != null) {
                throw new RuntimeException('17688');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17688] = GD0BuiltIn1GDNodes.getInstance().@NODE_17688;
            //Event nodeId=N83258 - 17722 position=1 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17722] != null) {
                throw new RuntimeException('17722');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17722] = GD0BuiltIn0GDNodes.getInstance().@NODE_17722;
            //Event nodeId=N83309 - 17773 position=2 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17773] != null) {
                throw new RuntimeException('17773');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17773] = GD0BuiltIn0GDNodes.getInstance().@NODE_17773;
            //Event nodeId=N83367 - 17831 position=12 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831] != null) {
                throw new RuntimeException('17831');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17831] = GD0BuiltIn0GDNodes.getInstance().@NODE_17831;
            //Event nodeId=N83395 - 17859 position=1 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBackground"/><xsl:text> disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859] != null) {
                throw new RuntimeException('17859');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17859] = GD0BuiltIn1GDNodes.getInstance().@NODE_17859;
            //Event nodeId=N83446 - 17910 position=2 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text> disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910] != null) {
                throw new RuntimeException('17910');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17910] = GD0BuiltIn0GDNodes.getInstance().@NODE_17910;
            //Event nodeId=N83492 - 17956 position=13 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956] != null) {
                throw new RuntimeException('17956');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17956] = GD0BuiltIn1GDNodes.getInstance().@NODE_17956;
            //Event nodeId=N83515 - 17979 position=1 type=BuiltinCommonInstructions::While disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979] != null) {
                throw new RuntimeException('17979');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17979] = GD0BuiltIn1GDNodes.getInstance().@NODE_17979;
            //Event nodeId=N83663 - 18127 position=14 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127] != null) {
                throw new RuntimeException('18127');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18127] = GD0BuiltIn1GDNodes.getInstance().@NODE_18127;
            //Event nodeId=N83724 - 18188 position=3 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18188] != null) {
                throw new RuntimeException('18188');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18188] = GD0BuiltIn1GDNodes.getInstance().@NODE_18188;
            //Event nodeId=N83777 - 18241 position=5 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18241] != null) {
                throw new RuntimeException('18241');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18241] = GD0BuiltIn0GDNodes.getInstance().@NODE_18241;
            //Event nodeId=N83837 - 18301 position=6 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18301] != null) {
                throw new RuntimeException('18301');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18301] = GD0BuiltIn0GDNodes.getInstance().@NODE_18301;
            //Event nodeId=N83911 - 18375 position=7 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18375] != null) {
                throw new RuntimeException('18375');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18375] = GD0BuiltIn1GDNodes.getInstance().@NODE_18375;
            //Event nodeId=N83933 - 18397 position=1 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolInvader1"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397] != null) {
                throw new RuntimeException('18397');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18397] = GD0BuiltIn1GDNodes.getInstance().@NODE_18397;
            //Event nodeId=N83992 - 18456 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18456] != null) {
                throw new RuntimeException('18456');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18456] = GD0BuiltIn1GDNodes.getInstance().@NODE_18456;
            //Event nodeId=N84087 - 18551 position=2 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolInvader2"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551] != null) {
                throw new RuntimeException('18551');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18551] = GD0BuiltIn0GDNodes.getInstance().@NODE_18551;
            //Event nodeId=N84146 - 18610 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18610] != null) {
                throw new RuntimeException('18610');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18610] = GD0BuiltIn0GDNodes.getInstance().@NODE_18610;
            //Event nodeId=N84237 - 18701 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18701] != null) {
                throw new RuntimeException('18701');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18701] = GD0BuiltIn0GDNodes.getInstance().@NODE_18701;
            //Event nodeId=N84247 - 18711 position=3 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolInvader3"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711] != null) {
                throw new RuntimeException('18711');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18711] = GD0BuiltIn0GDNodes.getInstance().@NODE_18711;
            //Event nodeId=N84306 - 18770 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18770] != null) {
                throw new RuntimeException('18770');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18770] = GD0BuiltIn0GDNodes.getInstance().@NODE_18770;
            //Event nodeId=N84426 - 18890 position=4 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890] != null) {
                throw new RuntimeException('18890');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18890] = GD0BuiltIn0GDNodes.getInstance().@NODE_18890;
            //Event nodeId=N84501 - 18965 position=6 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text> disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965] != null) {
                throw new RuntimeException('18965');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18965] = GD0BuiltIn1GDNodes.getInstance().@NODE_18965;
            //Event nodeId=N84506 - 18970 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18970] != null) {
                throw new RuntimeException('18970');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_18970] = GD0BuiltIn0GDNodes.getInstance().@NODE_18970;
            //Event nodeId=N84565 - 19029 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=3
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029] != null) {
                throw new RuntimeException('19029');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19029] = GD0BuiltIn1GDNodes.getInstance().@NODE_19029;
            //Event nodeId=N84608 - 19072 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19072] != null) {
                throw new RuntimeException('19072');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19072] = GD0BuiltIn0GDNodes.getInstance().@NODE_19072;
            //Event nodeId=N84702 - 19166 position=8 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166] != null) {
                throw new RuntimeException('19166');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19166] = GD0BuiltIn1GDNodes.getInstance().@NODE_19166;
            //Event nodeId=N84772 - 19236 position=9 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19236] != null) {
                throw new RuntimeException('19236');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19236] = GD0BuiltIn1GDNodes.getInstance().@NODE_19236;
            //Event nodeId=N84832 - 19296 position=10 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19296] != null) {
                throw new RuntimeException('19296');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19296] = GD0BuiltIn1GDNodes.getInstance().@NODE_19296;
            //Event nodeId=N84892 - 19356 position=11 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19356] != null) {
                throw new RuntimeException('19356');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19356] = GD0BuiltIn1GDNodes.getInstance().@NODE_19356;
            //Event nodeId=N84952 - 19416 position=12 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19416] != null) {
                throw new RuntimeException('19416');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19416] = GD0BuiltIn1GDNodes.getInstance().@NODE_19416;
            //Event nodeId=N85012 - 19476 position=13 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19476] != null) {
                throw new RuntimeException('19476');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19476] = GD0BuiltIn1GDNodes.getInstance().@NODE_19476;
            //Event nodeId=N85072 - 19536 position=14 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19536] != null) {
                throw new RuntimeException('19536');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19536] = GD0BuiltIn1GDNodes.getInstance().@NODE_19536;
            //Event nodeId=N85095 - 19559 position=15 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19559] != null) {
                throw new RuntimeException('19559');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19559] = GD0BuiltIn1GDNodes.getInstance().@NODE_19559;
            //Event nodeId=N85188 - 19652 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652] != null) {
                throw new RuntimeException('19652');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19652] = GD0BuiltIn0GDNodes.getInstance().@NODE_19652;
            //Event nodeId=N85212 - 19676 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676] != null) {
                throw new RuntimeException('19676');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19676] = GD0BuiltIn1GDNodes.getInstance().@NODE_19676;
            //Event nodeId=N85255 - 19719 position=2 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719] != null) {
                throw new RuntimeException('19719');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19719] = GD0BuiltIn1GDNodes.getInstance().@NODE_19719;
            //Event nodeId=N85279 - 19743 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743] != null) {
                throw new RuntimeException('19743');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19743] = GD0BuiltIn0GDNodes.getInstance().@NODE_19743;
            //Event nodeId=N85322 - 19786 position=3 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786] != null) {
                throw new RuntimeException('19786');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19786] = GD0BuiltIn1GDNodes.getInstance().@NODE_19786;
            //Event nodeId=N85346 - 19810 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=2
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810] != null) {
                throw new RuntimeException('19810');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19810] = GD0BuiltIn0GDNodes.getInstance().@NODE_19810;
            //Event nodeId=N85419 - 19883 position=16 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19883] != null) {
                throw new RuntimeException('19883');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19883] = GD0BuiltIn0GDNodes.getInstance().@NODE_19883;
            //Event nodeId=N85442 - 19906 position=17 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19906] != null) {
                throw new RuntimeException('19906');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19906] = GD0BuiltIn1GDNodes.getInstance().@NODE_19906;
            //Event nodeId=N85461 - 19925 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925] != null) {
                throw new RuntimeException('19925');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19925] = GD0BuiltIn1GDNodes.getInstance().@NODE_19925;
            //Event nodeId=N85504 - 19968 position=18 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19968] != null) {
                throw new RuntimeException('19968');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19968] = GD0BuiltIn1GDNodes.getInstance().@NODE_19968;
            //Event nodeId=N85523 - 19987 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987] != null) {
                throw new RuntimeException('19987');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19987] = GD0BuiltIn1GDNodes.getInstance().@NODE_19987;
            //Event nodeId=N85566 - 20030 position=19 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20030] != null) {
                throw new RuntimeException('20030');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20030] = GD0BuiltIn0GDNodes.getInstance().@NODE_20030;
            //Event nodeId=N85585 - 20049 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049] != null) {
                throw new RuntimeException('20049');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20049] = GD0BuiltIn1GDNodes.getInstance().@NODE_20049;
            //Event nodeId=N85657 - 20121 position=20 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20121] != null) {
                throw new RuntimeException('20121');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20121] = GD0BuiltIn0GDNodes.getInstance().@NODE_20121;
            //Event nodeId=N85680 - 20144 position=21 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20144] != null) {
                throw new RuntimeException('20144');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20144] = GD0BuiltIn0GDNodes.getInstance().@NODE_20144;
            //Event nodeId=N85794 - 20258 position=22 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20258] != null) {
                throw new RuntimeException('20258');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20258] = GD0BuiltIn1GDNodes.getInstance().@NODE_20258;
            //Event nodeId=N85890 - 20354 position=23 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20354] != null) {
                throw new RuntimeException('20354');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20354] = GD0BuiltIn0GDNodes.getInstance().@NODE_20354;
            //Event nodeId=N85968 - 20432 position=24 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBullet"/><xsl:text> disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20432] != null) {
                throw new RuntimeException('20432');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20432] = GD0BuiltIn0GDNodes.getInstance().@NODE_20432;
            //Event nodeId=N85991 - 20455 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20455] != null) {
                throw new RuntimeException('20455');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20455] = GD0BuiltIn1GDNodes.getInstance().@NODE_20455;
            //Event nodeId=N86033 - 20497 position=25 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20497] != null) {
                throw new RuntimeException('20497');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20497] = GD0BuiltIn1GDNodes.getInstance().@NODE_20497;
            //Event nodeId=N86056 - 20520 position=26 type=BuiltinCommonInstructions::ForEach object=</xsl:text><xsl:value-of select="$symbolBomb"/><xsl:text> disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20520] != null) {
                throw new RuntimeException('20520');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20520] = GD0BuiltIn0GDNodes.getInstance().@NODE_20520;
            //Event nodeId=N86079 - 20543 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20543] != null) {
                throw new RuntimeException('20543');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20543] = GD0BuiltIn0GDNodes.getInstance().@NODE_20543;
            //Event nodeId=N86139 - 20603 position=27 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20603] != null) {
                throw new RuntimeException('20603');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20603] = GD0BuiltIn0GDNodes.getInstance().@NODE_20603;
            //Event nodeId=N86235 - 20699 position=28 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20699] != null) {
                throw new RuntimeException('20699');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20699] = GD0BuiltIn1GDNodes.getInstance().@NODE_20699;
            //Event nodeId=N86258 - 20722 position=29 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20722] != null) {
                throw new RuntimeException('20722');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20722] = GD0BuiltIn0GDNodes.getInstance().@NODE_20722;
            //Event nodeId=N86280 - 20744 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744] != null) {
                throw new RuntimeException('20744');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20744] = GD0BuiltIn0GDNodes.getInstance().@NODE_20744;
            //Event nodeId=N86341 - 20805 position=30 type=BuiltinCommonInstructions::ForEach object=UFO disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20805] != null) {
                throw new RuntimeException('20805');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20805] = GD0BuiltIn1GDNodes.getInstance().@NODE_20805;
            //Event nodeId=N86364 - 20828 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=1
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20828] != null) {
                throw new RuntimeException('20828');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20828] = GD0BuiltIn1GDNodes.getInstance().@NODE_20828;
            //Event nodeId=N86413 - 20877 position=31 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20877] != null) {
                throw new RuntimeException('20877');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20877] = GD0BuiltIn1GDNodes.getInstance().@NODE_20877;
            //Event nodeId=N86527 - 20991 position=32 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20991] != null) {
                throw new RuntimeException('20991');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20991] = GD0BuiltIn0GDNodes.getInstance().@NODE_20991;
            //Event nodeId=N86550 - 21014 position=33 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21014] != null) {
                throw new RuntimeException('21014');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21014] = GD0BuiltIn0GDNodes.getInstance().@NODE_21014;
            //Event nodeId=N86608 - 21072 position=34 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21072] != null) {
                throw new RuntimeException('21072');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21072] = GD0BuiltIn0GDNodes.getInstance().@NODE_21072;
            //Event nodeId=N86631 - 21095 position=35 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21095] != null) {
                throw new RuntimeException('21095');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21095] = GD0BuiltIn1GDNodes.getInstance().@NODE_21095;
            //Event nodeId=N86655 - 21119 position=36 type=BuiltinCommonInstructions::Group disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21119] != null) {
                throw new RuntimeException('21119');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21119] = GD0BuiltIn1GDNodes.getInstance().@NODE_21119;
            //Event nodeId=N86708 - 21172 position=38 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21172] != null) {
                throw new RuntimeException('21172');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21172] = GD0BuiltIn0GDNodes.getInstance().@NODE_21172;
            //Event nodeId=N86777 - 21241 position=39 type=BuiltinCommonInstructions::Group disable=true totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21241] != null) {
                throw new RuntimeException('21241');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21241] = GD0BuiltIn0GDNodes.getInstance().@NODE_21241;
            //Event nodeId=N86803 - 21267 position=40 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21267] != null) {
                throw new RuntimeException('21267');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_21267] = GD0BuiltIn1GDNodes.getInstance().@NODE_21267;
            //otherEventLayout - //eventsCreateAssignGDObjectGDNodesOtherEvent - END
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1"><xsl:text>//objectsGroupsAsString=,
/* Generated Code Do Not Modify */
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

//LayoutOtherEvent name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationOtherEventGDNodes getInstance() {
        if (GD1SpecialAnimationOtherEventGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationOtherEventGDNodes.instance = new GD1SpecialAnimationOtherEventGDNodes();
        }
        return ((GD1SpecialAnimationOtherEventGDNodes) GD1SpecialAnimationOtherEventGDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GDObjectStrings objectStrings = GDObjectStrings.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

    private GD1SpecialAnimationOtherEventGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //Event nodeId=N87786 - 22250 position=1 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22250] != null) {
                throw new RuntimeException('22250');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22250] = GD1BuiltIn0GDNodes.getInstance().@NODE_22250;
            //Event nodeId=N87923 - 22387 position=3 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22387] != null) {
                throw new RuntimeException('22387');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22387] = GD1BuiltIn1GDNodes.getInstance().@NODE_22387;
            //Event nodeId=N87960 - 22424 position=4 type=BuiltinCommonInstructions::Standard disable= totalRecursions=0
            if (this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22424] != null) {
                throw new RuntimeException('22424');
            }
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22424] = GD1BuiltIn0GDNodes.getInstance().@NODE_22424;
            //otherEventLayout - //eventsCreateAssignGDObjectGDNodesOtherEvent - END
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
