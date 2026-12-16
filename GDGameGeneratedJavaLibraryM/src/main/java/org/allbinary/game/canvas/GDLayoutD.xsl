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
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationD.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>;
import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_logic_NullUtil;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_color_BasicColorSetUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_canvas_GDGameGlobals;
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_game_canvas_ABToGBUtil;
static import org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory;
static import org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>Globals;
static import org_allbinary_game_canvas_GDGlobalsSpecialAnimation;
static import org_allbinary_game_canvas_GDExtensionGDNodes;
static import org_allbinary_game_canvas_GDSceneGlobals;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_layer_form_GDFormInputProcessor;
static import org_allbinary_game_layout_GDNodes;
static import org_allbinary_game_layout_GDNodeStatsFactory;
static import org_allbinary_game_layout_GDNodeUtil;
static import org_allbinary_graphics_displayable_MyCanvas;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_MovedMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_ScrolledMotionGesturesHandler;
static import org_allbinary_input_motion_gesture_observer_MotionGestureEvent;
static import org_allbinary_input_motion_gesture_TouchMotionGestureFactory;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_time_GameTickTimeDelayHelper;
static import org_allbinary_time_GameTickTimeDelayHelperFactory;

class </xsl:text><xsl:value-of select="$class" /><xsl:text> : GDSpecialAnimation {
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias NullUtil = org_allbinary_logic_NullUtil.NullUtil;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias BasicColorSetUtil = org_allbinary_graphics_color_BasicColorSetUtil.BasicColorSetUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDGameGlobals = org_allbinary_game_canvas_GDGameGlobals.GDGameGlobals;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias ABToGBUtil = org_allbinary_game_canvas_ABToGBUtil.ABToGBUtil;
    alias GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory = org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory.GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory;
    alias GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil = org_allbinary_game_canvas_GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil;
    alias </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder.</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder;
    alias </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.</xsl:text><xsl:value-of select="$class" /><xsl:text>Globals;
    alias GDGlobalsSpecialAnimation = org_allbinary_game_canvas_GDGlobalsSpecialAnimation.GDGlobalsSpecialAnimation;
    alias GDExtensionGDNodes = org_allbinary_game_canvas_GDExtensionGDNodes.GDExtensionGDNodes;
    alias GDSceneGlobals = org_allbinary_game_canvas_GDSceneGlobals.GDSceneGlobals;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias GDFormInputProcessor = org_allbinary_game_layer_form_GDFormInputProcessor.GDFormInputProcessor;
    alias GDNodes = org_allbinary_game_layout_GDNodes.GDNodes;
    alias GDNodeStatsFactory = org_allbinary_game_layout_GDNodeStatsFactory.GDNodeStatsFactory;
    alias GDNodeUtil = org_allbinary_game_layout_GDNodeUtil.GDNodeUtil;
    alias MyCanvas = org_allbinary_graphics_displayable_MyCanvas.MyCanvas;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias BasicMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_BasicMotionGesturesHandler.BasicMotionGesturesHandler;
    alias MovedMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_MovedMotionGesturesHandler.MovedMotionGesturesHandler;
    alias ScrolledMotionGesturesHandler = org_allbinary_input_motion_gesture_observer_ScrolledMotionGesturesHandler.ScrolledMotionGesturesHandler;
    alias MotionGestureEvent = org_allbinary_input_motion_gesture_observer_MotionGestureEvent.MotionGestureEvent;
    alias TouchMotionGestureFactory = org_allbinary_input_motion_gesture_TouchMotionGestureFactory.TouchMotionGestureFactory;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias GameTickTimeDelayHelper = org_allbinary_time_GameTickTimeDelayHelper.GameTickTimeDelayHelper;
    alias GameTickTimeDelayHelperFactory = org_allbinary_time_GameTickTimeDelayHelperFactory.GameTickTimeDelayHelperFactory;

    private static __gshared </xsl:text><xsl:value-of select="$class" /><xsl:text> instance;
    static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance() { return instance; }
    static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance(MyCanvas canvas, AllBinaryGameLayerManager manager) {
        auto bridge = ABToGBUtil.getInstance();
        bridge.abCanvas = canvas;
        bridge.allBinaryGameLayerManager = manager;
        if (instance is null) instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>();
        else instance.reinitInstances();
        return instance;
    }

    private NullUtil nullUtil;
    private PointFactory pointFactory;
    private GameTickTimeDelayHelper gameTickTimeDelayHelper;
    private GDNodes gdNodes;
    private GDUtil gdUtil;
    private GDGameGlobals gameGlobals;
    private GDGlobalsSpecialAnimation globalAnimation;
    private </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals globals;
    private </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder builder;
    private TouchMotionGestureFactory touch;
    private bool cleared;

    this() {
        super();
        this.nullUtil = NullUtil.getInstance();
        this.pointFactory = PointFactory.getInstance();
        this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        auto stats = GDNodeStatsFactory.getInstance();
        this.gdNodes = GDNodeUtil.getInstance().getOrCreateInstance(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        GDExtensionGDNodes.getInstance();
        this.globalAnimation = GDGlobalsSpecialAnimation.getInstance();
        this.touch = TouchMotionGestureFactory.getInstance();
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance();
        stats.reset();
        this.globals = </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals.getInstanceOrCreate();
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory.getInstanceOrCreate();
        this.builder = new </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder();
        stats.log(new StringMaker(), this);
    }

    private void drainMotion(BasicArrayList queue, bool scrolling) {
        int count = queue.size();
        bool pressed = false;
        for (int i = 0; i &lt; count; ++i) {
            auto event = jcast!(MotionGestureEvent)(queue.get(i));
            auto input = event.getMotionGesture();
            if (input is this.touch.PRESSED) {
                this.globals.lastMotionGestureInput = input;
                pressed = true;
            } else if (input is this.touch.RELEASED) {
                if (pressed) {
                    count = i;
                    break;
                }
                if (scrolling) this.globals.lastScrollingMotionGestureInput = input;
                else this.globals.lastMotionGestureInput = input;
            }
            if (scrolling) {
</xsl:text>
            <xsl:for-each select="$conditions[starts-with(type/value, 'IsMouseWheelScrolling')]">
                <xsl:variable name="field"><xsl:call-template name="d-motion-field" /></xsl:variable>
        <xsl:text>                this.globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>.processScrolling(event, this.globals.lastScrollingMotionGestureInput);
</xsl:text>
            </xsl:for-each>
        <xsl:text>                continue;
            }
            this.globals.lastPointGDNode.processMotion(event, this.globals.lastMotionGestureInput);
</xsl:text>
            <xsl:for-each select="$conditions[not(starts-with(type/value, 'IsMouseWheelScrolling'))]">
                <xsl:variable name="field"><xsl:call-template name="d-motion-field" /></xsl:variable>
                <xsl:if test="string-length($field)">
                    <xsl:variable name="node" select="concat($field, 'GDNode_', number(substring(generate-id(), 2)) - 65536)" />
        <xsl:text>            this.globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processMotion(event, this.globals.lastMotionGestureInput);
            if (input is this.touch.RELEASED) this.globals.</xsl:text><xsl:value-of select="$node" /><xsl:text>.processReleased();
</xsl:text>
                </xsl:if>
            </xsl:for-each>
        <xsl:text>        }
        for (int i = 0; i &lt; count; ++i) queue.removeAt(0);
    }

    private void processMotionEvents() {
        this.drainMotion(this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex], false);
        this.drainMotion(this.globals.scrollingMotionEventListOfList[this.globals.processingScrollingMotionEventListIndex], true);
    }

    override void process() {
        try {
            auto clock = this.gdUtil.globalsGameTickTimeDelayHelper;
            clock.loop();
            this.globals.processingMotionEventListIndex ^= 1;
            this.globals.inUseMotionEventListIndex = 1 - this.globals.processingMotionEventListIndex;
            this.globals.processingScrollingMotionEventListIndex ^= 1;
            this.globals.inUseScrollingMotionEventListIndex = 1 - this.globals.processingScrollingMotionEventListIndex;
            this.processMotionEvents();
            this.gdNodes.process();
            long timeDelta = clock.timeDelta;
            this.globalAnimation.process(timeDelta);
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
        <xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="animation-objects" />
        <xsl:text>            clock.lastStartTime = this.gameTickTimeDelayHelper.startTime;
        } catch (JException e) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
        }
    }
</xsl:text>
            <xsl:call-template name="animation-layer-methods" />
        <xsl:text>    private void textBounds(BasicArrayList rectangles, BasicArrayList layers, int x, int y) {
        if (rectangles.size() == 0) return;
        auto obj = jcast!(GDGameLayer)(layers.get(0)).gdObject;
        rectangles.add(new Rectangle(this.pointFactory.createXY(x + obj.xP, y + obj.yP),
            obj.Width(this.globals.graphics), obj.Height(this.globals.graphics)));
    }

    void paint(Graphics graphics, int x, int y) {
</xsl:text>
            <xsl:call-template name="animation-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
        <xsl:text>        this.textBounds(this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    }

    override void open() {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        GDFormInputProcessor.getInstance().open();
    }

    override void close() {
        GDFormInputProcessor.getInstance().close();
        MovedMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler.getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        foreach (queue; this.globals.motionEventListOfList) queue.clear();
        this.globals.lastMotionGestureInput = this.touch.NO_MOTION;
    }

    private void restore(AllBinaryGameLayerManager manager, BasicArrayList cached, BasicArrayList layers) {
        int count = cached.size();
        for (int i = 0; i &lt; count; ++i) {
            auto layer = jcast!(GDGameLayer)(cached.get(i));
            layer.getDimensionalBehavior().getAnimationBehavior().add(layer);
            layer.gdObject.reset();
            layer.setAllBinaryGameLayerManager(manager);
            manager.insert(layer);
        }
        layers.addAllList(cached);
    }

    void reinitInstances() {
        if (!this.cleared) return;
        this.globals.reset();
        auto manager = ABToGBUtil.getInstance().allBinaryGameLayerManager;
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
        <xsl:text>        this.restore(manager, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        this.builder.build();
        this.globals.highscoreSubmissionComplete = false;
        this.cleared = false;
    }

    override void reset() {
        this.cleared = true;
        GDFormInputProcessor.getInstance().reset();
</xsl:text>
            <xsl:for-each select="objects">
        <xsl:text>        this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList.clear();
</xsl:text>
                <xsl:if test="type = 'TextObject::Text'">
        <xsl:text>        this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList.clear();
</xsl:text>
                </xsl:if>
        <xsl:text>        this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>CacheGDGameLayerList.clear();
</xsl:text>
            </xsl:for-each>
        <xsl:text>        this.gdNodes.clear();
    }

    override GDSceneGlobals getGlobals() { return this.globals; }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
