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
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $partition = 0"><xsl:text>//objectsGroupsAsString=,,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0ExternalAction0GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0ExternalAction0GDNodes getInstance() {
        if (GD0ExternalAction0GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0ExternalAction0GDNodes.instance = new GD0ExternalAction0GDNodes();
        }
        return ((GD0ExternalAction0GDNodes) GD0ExternalAction0GDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD0LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    //same as AndroidUtil.isAndroid ? scale : scale / 2.0f;
    private final float scaleTouchButtons = 1;

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 0 and $partition = 1"><xsl:text>//objectsGroupsAsString=,,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD0LayoutUtil;
import org.allbinary.game.canvas.GD0GDObjectsFactory;
import org.allbinary.game.canvas.GD0SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD0SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD0SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0ExternalAction1GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0ExternalAction1GDNodes getInstance() {
        if (GD0ExternalAction1GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0ExternalAction1GDNodes.instance = new GD0ExternalAction1GDNodes();
        }
        return ((GD0ExternalAction1GDNodes) GD0ExternalAction1GDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private final GD0SpecialAnimationGDResources resources = GD0SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD0LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    //same as AndroidUtil.isAndroid ? scale : scale / 2.0f;
    private final float scaleTouchButtons = 1;

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $partition = 0"><xsl:text>//objectsGroupsAsString=,,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1ExternalAction0GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1ExternalAction0GDNodes getInstance() {
        if (GD1ExternalAction0GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1ExternalAction0GDNodes.instance = new GD1ExternalAction0GDNodes();
        }
        return ((GD1ExternalAction0GDNodes) GD1ExternalAction0GDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD1LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    private final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

}


</xsl:text></xsl:when>
<xsl:when test="$GD_CURRENT_INDEX = 1 and $partition = 1"><xsl:text>//objectsGroupsAsString=,,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas.node.action;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.ABToGBUtil;
import org.allbinary.game.canvas.GD1LayoutUtil;
import org.allbinary.game.canvas.GD1GDObjectsFactory;
import org.allbinary.game.canvas.GD1SpecialAnimationGDResources;
import org.allbinary.game.canvas.GD1SpecialAnimationGlobals;
import org.allbinary.game.canvas.GD1SpecialAnimationImageResources;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.canvas.GDGameGlobals;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDGlobalsGDObjectsFactory;
import org.allbinary.game.canvas.GDGlobalsGDResources;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.media.audio.Sound;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalAction name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1ExternalAction1GDNodes {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1ExternalAction1GDNodes getInstance() {
        if (GD1ExternalAction1GDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1ExternalAction1GDNodes.instance = new GD1ExternalAction1GDNodes();
        }
        return ((GD1ExternalAction1GDNodes) GD1ExternalAction1GDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final String EMPTY_STRING = this.stringUtil.@EMPTY_STRING;

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDBehaviorUtil gdBehaviorUtil = GDBehaviorUtil.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private final GD1SpecialAnimationGDResources resources = GD1SpecialAnimationGDResources.getInstance();

    private final AbeClientInformationInterface abeClientInformation = ((AbeClientInformationInterface) GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);

    //scaleProperty
    private final float scale = GD1LayoutUtil.getInstance().@scale;

    private final float halfScale = ((float) ((((float) this.scale)) / 2));

    private final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
