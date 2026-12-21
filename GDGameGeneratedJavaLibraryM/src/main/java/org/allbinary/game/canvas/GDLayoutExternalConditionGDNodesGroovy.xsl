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
<xsl:variable name="symbolEnemy" select="(//objectsGroups)[1]/name"/>
<xsl:variable name="symbolPhase1" select="(//layouts)[1]/name"/>
<xsl:variable name="symbolTitle" select="(//objects)[21]/name"/>
<xsl:choose>
<xsl:when test="$GD_CURRENT_INDEX = 0"><xsl:text>//objectsGroupsAsString=,</xsl:text><xsl:value-of select="$symbolEnemy"/><xsl:text>,
/* Generated Code Do Not Modify */
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.thread.NullRunnable;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalCondition name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationExternalConditionGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD0SpecialAnimationExternalConditionGDNodes getInstance() {
        if (GD0SpecialAnimationExternalConditionGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD0SpecialAnimationExternalConditionGDNodes.instance = new GD0SpecialAnimationExternalConditionGDNodes();
        }
        return ((GD0SpecialAnimationExternalConditionGDNodes) GD0SpecialAnimationExternalConditionGDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();

    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(0);

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private final GD0SpecialAnimationImageResources imageResources = GD0SpecialAnimationImageResources.getInstance();

    private GD0SpecialAnimationExternalConditionGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //externalLayoutsCreateAssignGDObjectCondition - END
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
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.input.GDRGameInputProcessor;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDNodes;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDNodeUtil;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.GPoint;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.button.TouchScreenFactory;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.system.os.GenericOperatingSystem;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.thread.NullRunnable;
import org.allbinary.game.layout.GDUtil;

//LayoutExternalCondition name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationExternalConditionGDNodes extends SpecialAnimation {
    private static Object instance = NullUtil.getInstance().@NULL_OBJECT;

    public static GD1SpecialAnimationExternalConditionGDNodes getInstance() {
        if (GD1SpecialAnimationExternalConditionGDNodes.instance === NullUtil.getInstance().@NULL_OBJECT) {
            GD1SpecialAnimationExternalConditionGDNodes.instance = new GD1SpecialAnimationExternalConditionGDNodes();
        }
        return ((GD1SpecialAnimationExternalConditionGDNodes) GD1SpecialAnimationExternalConditionGDNodes.instance);
    }

    private final StringUtil stringUtil = StringUtil.getInstance();

    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final RectangleCollisionUtil rectangleCollisionUtil = RectangleCollisionUtil.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final TouchScreenFactory touchScreenFactory = TouchScreenFactory.getInstance();

    private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GroupLayerManagerListener groupLayerManagerListener = GroupLayerManagerListener.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDNodes gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(1);

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private final GD1SpecialAnimationImageResources imageResources = GD1SpecialAnimationImageResources.getInstance();

    private GD1SpecialAnimationExternalConditionGDNodes() {
        super(AnimationBehavior.getInstance());
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.CONSTRUCTOR);
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //externalLayoutsCreateAssignGDObjectCondition - END
            this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
    }

}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutExternalConditionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
