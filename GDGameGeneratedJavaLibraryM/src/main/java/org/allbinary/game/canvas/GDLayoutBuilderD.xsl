<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonD.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="prefix" select="concat('GD', $index)" />
            <xsl:variable name="class" select="concat($prefix, 'SpecialAnimationBuilder')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="external" select="../externalEvents[associatedLayout = $layout] | ../externalLayouts[associatedLayout = $layout]" />
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>;
import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_canvas_GameGlobalsFactory;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_GameInputProcessorUtil;
static import org_allbinary_game_layer_special_TempGameLayerUtil;
static import org_allbinary_game_layout_GDNode;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_input_motion_gesture_MotionGestureInput;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener;
static import org_allbinary_game_canvas_GDGameGlobals;
static import org_allbinary_game_canvas_GDGlobalsGDObjectsFactory;
static import org_allbinary_game_canvas_GDGlobalsGDResources;
static import org_allbinary_game_canvas_GDGlobalSpecialAnimationImageResources;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes;
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance;
</xsl:text>
            </xsl:for-each>
        <xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:text> : org_allbinary_animation_special_SpecialAnimation.SpecialAnimation {
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias GameGlobalsFactory = org_allbinary_canvas_GameGlobalsFactory.GameGlobalsFactory;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias GameInputProcessorUtil = org_allbinary_game_input_GameInputProcessorUtil.GameInputProcessorUtil;
    alias TempGameLayerUtil = org_allbinary_game_layer_special_TempGameLayerUtil.TempGameLayerUtil;
    alias GDNode = org_allbinary_game_layout_GDNode.GDNode;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias MotionGestureInput = org_allbinary_input_motion_gesture_MotionGestureInput.MotionGestureInput;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias GDMotionGestureEventListener = org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener.GDMotionGestureEventListener;
    alias GDGameGlobals = org_allbinary_game_canvas_GDGameGlobals.GDGameGlobals;
    alias GDGlobalsGDObjectsFactory = org_allbinary_game_canvas_GDGlobalsGDObjectsFactory.GDGlobalsGDObjectsFactory;
    alias GDGlobalsGDResources = org_allbinary_game_canvas_GDGlobalsGDResources.GDGlobalsGDResources;
    alias GDGlobalSpecialAnimationImageResources = org_allbinary_game_canvas_GDGlobalSpecialAnimationImageResources.GDGlobalSpecialAnimationImageResources;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes;
    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes;
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>    alias </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance.</xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance;
</xsl:text>
            </xsl:for-each>
        <xsl:text>    private GDGameGlobals gameGlobals;
    private </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals globals;
    private GameGlobalsFactory gameGlobalsFactory;

    GDGlobalSpecialAnimationImageResources createGlobalSpecialAnimationImageResources() {
        return GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
    }
    GDGlobalsGDResources createGlobalsSpecialAnimationGDResources() {
        return GDGlobalsGDResources.getInstanceOrCreate();
    }

    this() {
        super(AnimationBehavior.getInstance());
        this.gameGlobalsFactory = GameGlobalsFactory.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.globals = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals.getInstance();
        GDGlobalsGDObjectsFactory.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>GDObjectsFactory.getInstance();
        this.globals.eventListenerInterfaceLastPoint = new MotionListener(this.globals);
        this.globals.lastPointGDNode = new PointerNode(</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>, -1);
</xsl:text>
            <xsl:for-each select="events//conditions | $external/events//conditions">
                <xsl:variable name="field"><xsl:call-template name="d-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="id" select="number(substring(generate-id(), 2)) - 65536" />
        <xsl:text>        this.globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="$id" /><xsl:text> = new PointerNode(</xsl:text><xsl:value-of select="$id" /><xsl:text>, this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$id" /><xsl:text>);
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>        this.createGlobalSpecialAnimationImageResources();
        auto imageResources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationImageResources.getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationTouchImageResources.getInstanceOrCreate();
        this.createGlobalsSpecialAnimationGDResources();
        auto resources = </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGDResources.getInstanceOrCreate();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalLayoutGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalActionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalConditionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalOtherEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationExternalObjectEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationActionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationConditionGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationOtherEventGDNodes.getInstance();
        </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationObjectEventGDNodes.getInstance();
        try {
</xsl:text>
            <xsl:for-each select="instances">
        <xsl:text>            </xsl:text><xsl:value-of select="$prefix" /><xsl:text>Game</xsl:text><xsl:value-of select="position()-1" /><xsl:text>CreateInstance.getInstance().init_(imageResources, resources);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        this.build();
    }

    void build() {
        try {
            TempGameLayerUtil.getInstance();
            GameTickDisplayInfoSingleton.getInstance().update();
</xsl:text>
            <xsl:for-each select="events/descendant-or-self::events[conditions/type/value = 'DepartScene' or conditions/type/value = 'SceneJustBegins']">
        <xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
            <xsl:for-each select="events//conditions[type/value = 'AnyKeyPressed' or type/value = 'KeyPressed' or type/value = 'KeyReleased' or type/value = 'KeyFromTextPressed' or type/value = 'KeyFromTextReleased']">
        <xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
        <xsl:text>            if (this.globals.anyKeyProcessorArray[0] is null)
                this.globals.anyKeyProcessorArray[0] = GameInputProcessor.getInstance();
            GameInputProcessorUtil.init_(this.globals.inputProcessorArray);
            GameInputProcessorUtil.init_(this.globals.unmappedInputProcessorArray);
            this.gameGlobalsFactory.newCanvas = false;
            this.globals.eventListenerInterfaceLastPoint.initialized = true;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }

    private static final class MotionListener : org_allbinary_input_motion_gesture_observer_GDMotionGestureEventListener.GDMotionGestureEventListener {
        private </xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals state;
        this(</xsl:text><xsl:value-of select="$prefix" /><xsl:text>SpecialAnimationGlobals state) {
            this.state = state;
        }
        override void onMotionGestureEvent(MotionGestureEvent event) {
            if (!this.initialized) return;
            GameGlobalsFactory.getInstance().point = event.getCurrentPoint();
            state.motionEventListOfList[state.inUseMotionEventListIndex].add(event);
        }
        override void onScrolledMotionGestureEvent(MotionGestureEvent event) {
            state.scrollingMotionEventListOfList[state.inUseScrollingMotionEventListIndex].add(event);
        }
    }

    private static final class PointerNode : org_allbinary_game_layout_GDNode.GDNode {
        private int targetIndex;
        this(int nodeId, int targetIndex) {
            super(-nodeId);
            this.targetIndex = targetIndex;
        }

        override bool processMotion(MotionGestureEvent event, MotionGestureInput input) {
            if (targetIndex &lt; 0) return true;
            return GDGameGlobals.getInstance().nodeArray[targetIndex].processMotion(event, input);
        }

        alias processReleased = org_allbinary_game_layout_GDNode.GDNode.processReleased;
        override bool processReleased() {
            if (targetIndex &lt; 0) return true;
            return GDGameGlobals.getInstance().nodeArray[targetIndex].processReleased();
        }

        override bool processScrolling(MotionGestureEvent event, MotionGestureInput input) {
            return this.processMotion(event, input);
        }
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
