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
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

//LayoutBuilder name=</xsl:text><xsl:value-of select="$symbolPhase1"/><xsl:text>
@groovy.transform.CompileStatic
public class GD0SpecialAnimationBuilder extends SpecialAnimation {
    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDObjectStrings objectStrings = GDObjectStrings.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

    private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

    private final GD0GDObjectsFactory gdObjectsFactory = GD0GDObjectsFactory.getInstance();

    private GD0SpecialAnimationImageResources createSpecialAnimationImageResources() {
        try {
            return GD0SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GD0SpecialAnimationImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD0SpecialAnimationTouchImageResources createSpecialAnimationTouchImageResources() {
        try {
            return GD0SpecialAnimationTouchImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GD0SpecialAnimationTouchImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD0SpecialAnimationGDResources createSpecialAnimationGDResources() {
        try {
            return GD0SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public GDGlobalSpecialAnimationImageResources createGlobalSpecialAnimationImageResources() {
        try {
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GDGlobalSpecialAnimationImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public GDGlobalsGDResources createGlobalsSpecialAnimationGDResources() {
        try {
            return GDGlobalsGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public GD0SpecialAnimationBuilder() {
        super(AnimationBehavior.getInstance());
        //final int scale = scale2;
        final float scale = GD0LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = 1.0f;
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        this.@logUtil.putF(new StringMaker().append(this.@commonStrings.START).append(':GD0SpecialAnimationBuilder scale: ').appendfloat(scale).toString(), this, this.@commonStrings.CONSTRUCTOR);
        //MouseX MouseY
        //local class Mouse</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener is a member class
        ;
        this.globals.@eventListenerInterfaceLastPoint = new Mouse</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener();
        this.globals.@lastPointGDNode = new GDNode(-14489) {
                private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                private final GDUtil gdUtil = GDUtil.getInstance();

                private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                public boolean processMotion(final MotionGestureEvent motionGestureEvent_a1, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    return true;
                }

            };
        //GDNode - //MouseButton - //SourisBouton - eventListener
        this.globals.@mouseButtonGDNode_19564 = new GDNode(-19564) {
                private final GDUtil gdUtil = GDUtil.getInstance();

                private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                public boolean processMotion(final MotionGestureEvent motionGestureEvent_a1, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    return this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564].processMotion(motionGestureEvent_a1, lastMotionGestureInput);
                }

                public boolean processReleased() throws Exception {
                    return this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19564].processReleased();
                }

            };
        //eventsLogicConstructionMotionGestureEvent - END
        GD0SpecialAnimationExternalEventGDNodes externalEventNodes;
        GD0SpecialAnimationExternalLayoutGDNodes externalLayoutNodes;
        GD0SpecialAnimationExternalActionGDNodes externalActionNodes;
        GD0SpecialAnimationExternalConditionGDNodes externalConditionNodes;
        GD0SpecialAnimationExternalOtherEventGDNodes externalOtherEventNodes;
        GD0SpecialAnimationExternalObjectEventGDNodes externalObjectEventNodes;
        GD0SpecialAnimationActionGDNodes actionNodes;
        GD0SpecialAnimationConditionGDNodes conditionNodes;
        GD0SpecialAnimationOtherEventGDNodes otherEventNodes;
        GD0SpecialAnimationObjectEventGDNodes objectEventNodes;
        final GDNode[] nodeArray = this.gameGlobals.@nodeArray;
        int size = nodeArray.length;
        final GDGlobalSpecialAnimationImageResources globalImageResources = this.createGlobalSpecialAnimationImageResources();
        final GD0SpecialAnimationImageResources imageResources = this.createSpecialAnimationImageResources();
        final GD0SpecialAnimationTouchImageResources touchImageResources = this.createSpecialAnimationTouchImageResources();
        final GDGlobalsGDResources globalResources = this.createGlobalsSpecialAnimationGDResources();
        final GD0SpecialAnimationGDResources resources = this.createSpecialAnimationGDResources();
        //GDNode - START
        externalEventNodes = GD0SpecialAnimationExternalEventGDNodes.getInstance();
        externalLayoutNodes = GD0SpecialAnimationExternalLayoutGDNodes.getInstance();
        externalActionNodes = GD0SpecialAnimationExternalActionGDNodes.getInstance();
        externalConditionNodes = GD0SpecialAnimationExternalConditionGDNodes.getInstance();
        externalOtherEventNodes = GD0SpecialAnimationExternalOtherEventGDNodes.getInstance();
        externalObjectEventNodes = GD0SpecialAnimationExternalObjectEventGDNodes.getInstance();
        actionNodes = GD0SpecialAnimationActionGDNodes.getInstance();
        conditionNodes = GD0SpecialAnimationConditionGDNodes.getInstance();
        otherEventNodes = GD0SpecialAnimationOtherEventGDNodes.getInstance();
        objectEventNodes = GD0SpecialAnimationObjectEventGDNodes.getInstance();
        //GDNode - END
        try {
            //instances create - START
            GD0Game0CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game1CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game2CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game3CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game4CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game5CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game6CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game7CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD0Game8CreateInstance.getInstance().init(imageResources, resources);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        this.build();
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

    public void build() {
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.PROCESS);
            //final int scale = scale2;
            final float scale = GD0LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = 1.0f;
            //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
            final TempGameLayerUtil tempGameLayerUtil = TempGameLayerUtil.getInstance();
            //eventIdsDoNotCallRecursions - //Events - //BuiltinCommonInstructions::Standard - // - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_17114].process();
            //Child VarScene conditions with actions
            final BasicArrayList nodeList19171 = new BasicArrayListD();
            //Child VarScene conditions with actions
            final BasicArrayList nodeList20149 = new BasicArrayListD();
            //Child VarScene conditions with actions
            final BasicArrayList nodeList20263 = new BasicArrayListD();
            //Child VarScene conditions with actions
            final BasicArrayList nodeList20359 = new BasicArrayListD();
            //Child VarScene conditions with actions
            final BasicArrayList nodeList20608 = new BasicArrayListD();
            //Child VarScene conditions with actions
            final BasicArrayList nodeList20882 = new BasicArrayListD();
            //KeyFromTextPressed - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19911].process();
            //KeyFromTextPressed - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_19973].process();
            //KeyFromTextPressed - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_20035].process();
            //eventsKeyFromTextConditions - END
            if (this.globals.@anyKeyProcessorArray[0] == null) {
                this.globals.@anyKeyProcessorArray[0] = GameInputProcessor.getInstance();
            }
            GameInputProcessorUtil.init(this.globals.@inputProcessorArray);
            GameInputProcessorUtil.init(this.globals.@unmappedInputProcessorArray);
            //groupLayerManagerListener.log();
            this.@logUtil.putF('DepartScene - completed newCanvas is now false', this, this.@commonStrings.PROCESS);
            this.gameGlobalsFactory.@newCanvas = false;
            this.globals.@eventListenerInterfaceLastPoint.@initialized = true;
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.PROCESS, e);
        }
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.PROCESS);
    }


    class Mouse</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener extends GDMotionGestureEventListener {
        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GD0SpecialAnimationGlobals globals = GD0SpecialAnimationGlobals.getInstance();

        @Override
        public void onMotionGestureEvent(final MotionGestureEvent motionGestureEvent) {
            try {
                if (!this.@initialized) {
                    return;
                }
                this.gameGlobalsFactory.@point = motionGestureEvent.getCurrentPoint();
                this.globals.@motionEventListOfList[this.globals.@inUseMotionEventListIndex].add(motionGestureEvent);
            } catch (Exception e) {
                final LogUtil logUtil = LogUtil.getInstance();
                final CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.@EXCEPTION, this, commonStrings.@PROCESS, e);
            }
        }

        @Override
        public void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent) {
            //logUtil.putF(new StringMaker().append("motionGestureEvent: ").append(motionGestureEvent.getMotionGesture().getName()).toString(), this, "onScrolledMotionGestureEvent");
            this.globals.@scrollingMotionEventListOfList[this.globals.@inUseScrollingMotionEventListIndex].add(motionGestureEvent);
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
import org.allbinary.game.input.GameInputProcessorUtil;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.CollidableCompositeLayer;
import org.allbinary.game.layout.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats;
import org.allbinary.game.layout.GDInitialVariables;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layout.GDObjectStrings;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.TouchMotionGestureFactory;
import org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.thread.NullRunnable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;

//LayoutBuilder name=</xsl:text><xsl:value-of select="$symbolTitle"/><xsl:text>
@groovy.transform.CompileStatic
public class GD1SpecialAnimationBuilder extends SpecialAnimation {
    private final NullUtil nullUtil = NullUtil.getInstance();

    private final ArrayUtil arrayUtil = ArrayUtil.getInstance();

    private final PointFactory pointFactory = PointFactory.getInstance();

    private final BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();

    private final SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();

    private final GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();

    private final SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();

    private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

    private final GDObjectStrings objectStrings = GDObjectStrings.getInstance();

    private final </xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>GDNodeStats gdNodeStatsFactory = GDNodeStatsFactory.getInstance();

    private final GDUtil gdUtil = GDUtil.getInstance();

    private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

    private final GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();

    private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

    private final GDGlobalsGDObjectsFactory gdGlobalsObjectsFactory = GDGlobalsGDObjectsFactory.getInstance();

    private final GD1GDObjectsFactory gdObjectsFactory = GD1GDObjectsFactory.getInstance();

    private GD1SpecialAnimationImageResources createSpecialAnimationImageResources() {
        try {
            return GD1SpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GD1SpecialAnimationImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD1SpecialAnimationTouchImageResources createSpecialAnimationTouchImageResources() {
        try {
            return GD1SpecialAnimationTouchImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GD1SpecialAnimationTouchImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    private GD1SpecialAnimationGDResources createSpecialAnimationGDResources() {
        try {
            return GD1SpecialAnimationGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public GDGlobalSpecialAnimationImageResources createGlobalSpecialAnimationImageResources() {
        try {
            return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(String.valueOf(this.@commonStrings.EXCEPTION_LABEL) + 'GDGlobalSpecialAnimationImageResources', this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public GDGlobalsGDResources createGlobalsSpecialAnimationGDResources() {
        try {
            return GDGlobalsGDResources.getInstanceOrCreate();
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        return null;
    }

    public GD1SpecialAnimationBuilder() {
        super(AnimationBehavior.getInstance());
        //final int scale = scale2;
        final float scale = GD1LayoutUtil.getInstance().@scale;
        //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
        final int scaleLayout = 1;
        final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
        //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
        this.@logUtil.putF(new StringMaker().append(this.@commonStrings.START).append(':GD1SpecialAnimationBuilder scale: ').appendfloat(scale).toString(), this, this.@commonStrings.CONSTRUCTOR);
        //MouseX MouseY
        //local class Mouse</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener is a member class
        ;
        this.globals.@eventListenerInterfaceLastPoint = new Mouse</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener();
        this.globals.@lastPointGDNode = new GDNode(-21310) {
                private final TouchMotionGestureFactory touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();

                private final GDUtil gdUtil = GDUtil.getInstance();

                private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                public boolean processMotion(final MotionGestureEvent motionGestureEvent_a1, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    return true;
                }

            };
        //GDNode - //MouseButton - //SourisBouton - eventListener
        this.globals.@mouseButtonGDNode_22392 = new GDNode(-22392) {
                private final GDUtil gdUtil = GDUtil.getInstance();

                private final GDGameGlobals gameGlobals = GDGameGlobals.getInstance();

                public boolean processMotion(final MotionGestureEvent motionGestureEvent_a1, final MotionGestureInput lastMotionGestureInput) throws Exception {
                    return this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392].processMotion(motionGestureEvent_a1, lastMotionGestureInput);
                }

                public boolean processReleased() throws Exception {
                    return this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22392].processReleased();
                }

            };
        //eventsLogicConstructionMotionGestureEvent - END
        GD1SpecialAnimationExternalEventGDNodes externalEventNodes;
        GD1SpecialAnimationExternalLayoutGDNodes externalLayoutNodes;
        GD1SpecialAnimationExternalActionGDNodes externalActionNodes;
        GD1SpecialAnimationExternalConditionGDNodes externalConditionNodes;
        GD1SpecialAnimationExternalOtherEventGDNodes externalOtherEventNodes;
        GD1SpecialAnimationExternalObjectEventGDNodes externalObjectEventNodes;
        GD1SpecialAnimationActionGDNodes actionNodes;
        GD1SpecialAnimationConditionGDNodes conditionNodes;
        GD1SpecialAnimationOtherEventGDNodes otherEventNodes;
        GD1SpecialAnimationObjectEventGDNodes objectEventNodes;
        final GDNode[] nodeArray = this.gameGlobals.@nodeArray;
        int size = nodeArray.length;
        final GDGlobalSpecialAnimationImageResources globalImageResources = this.createGlobalSpecialAnimationImageResources();
        final GD1SpecialAnimationImageResources imageResources = this.createSpecialAnimationImageResources();
        final GD1SpecialAnimationTouchImageResources touchImageResources = this.createSpecialAnimationTouchImageResources();
        final GDGlobalsGDResources globalResources = this.createGlobalsSpecialAnimationGDResources();
        final GD1SpecialAnimationGDResources resources = this.createSpecialAnimationGDResources();
        //GDNode - START
        externalEventNodes = GD1SpecialAnimationExternalEventGDNodes.getInstance();
        externalLayoutNodes = GD1SpecialAnimationExternalLayoutGDNodes.getInstance();
        externalActionNodes = GD1SpecialAnimationExternalActionGDNodes.getInstance();
        externalConditionNodes = GD1SpecialAnimationExternalConditionGDNodes.getInstance();
        externalOtherEventNodes = GD1SpecialAnimationExternalOtherEventGDNodes.getInstance();
        externalObjectEventNodes = GD1SpecialAnimationExternalObjectEventGDNodes.getInstance();
        actionNodes = GD1SpecialAnimationActionGDNodes.getInstance();
        conditionNodes = GD1SpecialAnimationConditionGDNodes.getInstance();
        otherEventNodes = GD1SpecialAnimationOtherEventGDNodes.getInstance();
        objectEventNodes = GD1SpecialAnimationObjectEventGDNodes.getInstance();
        //GDNode - END
        try {
            //instances create - START
            GD1Game0CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD1Game1CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD1Game2CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD1Game3CreateInstance.getInstance().init(imageResources, resources);
            //instances create - START
            GD1Game4CreateInstance.getInstance().init(imageResources, resources);
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.CONSTRUCTOR, e);
        }
        this.build();
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.CONSTRUCTOR);
    }

    public void build() {
        try {
            this.@logUtil.putF(this.@commonStrings.START, this, this.@commonStrings.PROCESS);
            //final int scale = scale2;
            final float scale = GD1LayoutUtil.getInstance().@scale;
            //this.logUtil.putF(new StringMaker().append("scale: ").appendfloat(scale).toString(), this, this.commonStrings.CONSTRUCTOR);
            final int scaleLayout = 1;
            final float scaleTouchButtons = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f);
            //this.logUtil.putF(new StringMaker().append("scaleTouchButtons - scale: ").appendfloat(scaleTouchButtons).toString(), this, this.commonStrings.CONSTRUCTOR);            
            final TempGameLayerUtil tempGameLayerUtil = TempGameLayerUtil.getInstance();
            //eventIdsDoNotCallRecursions - //Events - //BuiltinCommonInstructions::Standard - // - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22250].process();
            //AnyKeyPressed - call
            this.gameGlobals.@nodeArray[this.gameGlobals.@NODE_22429].process();
            //eventsKeyFromTextConditions - END
            if (this.globals.@anyKeyProcessorArray[0] == null) {
                this.globals.@anyKeyProcessorArray[0] = GameInputProcessor.getInstance();
            }
            GameInputProcessorUtil.init(this.globals.@inputProcessorArray);
            GameInputProcessorUtil.init(this.globals.@unmappedInputProcessorArray);
            //groupLayerManagerListener.log();
            this.@logUtil.putF('DepartScene - completed newCanvas is now false', this, this.@commonStrings.PROCESS);
            this.gameGlobalsFactory.@newCanvas = false;
            this.globals.@eventListenerInterfaceLastPoint.@initialized = true;
        } catch (Exception e) {
            this.@logUtil.put(this.@commonStrings.EXCEPTION, this, this.@commonStrings.PROCESS, e);
        }
        this.@logUtil.putF(this.@commonStrings.END, this, this.@commonStrings.PROCESS);
    }


    class Mouse</xsl:text><xsl:value-of select="$symbolBase"/><xsl:text>MotionGestureEventListener extends GDMotionGestureEventListener {
        private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

        private final GD1SpecialAnimationGlobals globals = GD1SpecialAnimationGlobals.getInstance();

        @Override
        public void onMotionGestureEvent(final MotionGestureEvent motionGestureEvent) {
            try {
                if (!this.@initialized) {
                    return;
                }
                this.gameGlobalsFactory.@point = motionGestureEvent.getCurrentPoint();
                this.globals.@motionEventListOfList[this.globals.@inUseMotionEventListIndex].add(motionGestureEvent);
            } catch (Exception e) {
                final LogUtil logUtil = LogUtil.getInstance();
                final CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.@EXCEPTION, this, commonStrings.@PROCESS, e);
            }
        }

        @Override
        public void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent) {
            //logUtil.putF(new StringMaker().append("motionGestureEvent: ").append(motionGestureEvent.getMotionGesture().getName()).toString(), this, "onScrolledMotionGestureEvent");
            this.globals.@scrollingMotionEventListOfList[this.globals.@inUseScrollingMotionEventListIndex].add(motionGestureEvent);
        }

    }
}


</xsl:text></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Groovy layout or instance is unsupported in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template></xsl:stylesheet>
