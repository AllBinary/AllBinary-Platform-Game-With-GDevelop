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
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonAngelScript.xsl" />
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneAnimationAngelScript.xsl" />
    <xsl:template match="/game">
        <xsl:for-each select="layouts[position() - 1 = <GD_CURRENT_INDEX>]">
            <xsl:variable name="index" select="count(preceding-sibling::layouts)" />
            <xsl:variable name="class" select="concat('GD', $index, 'SpecialAnimation')" />
            <xsl:variable name="layout" select="name" />
            <xsl:variable name="conditions" select="events//conditions | ../externalEvents[associatedLayout = $layout]/events//conditions | ../externalLayouts[associatedLayout = $layout]/events//conditions" />
        <xsl:text>// Generated Code Do Not Modify
class </xsl:text><xsl:value-of select="$class" /><xsl:text> : GDSpecialAnimation
{
    NullUtil@ nullUtil;
    PointFactory@ pointFactory;
    GameTickTimeDelayHelper@ gameTickTimeDelayHelper;
    GDNodes@ gdNodes;
    GDUtil@ gdUtil;
    GDGameGlobals@ gameGlobals;
    GDGlobalsSpecialAnimation@ globalAnimation;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals@ globals;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder@ builder;
    TouchMotionGestureFactory@ touch;
    bool cleared;

    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        this.jinit_GDSpecialAnimation();
        @this.nullUtil = NullUtil::getInstance();
        @this.pointFactory = PointFactory::getInstance();
        @this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory::getInstance();
        BaseGDNodeStats@ stats = GDNodeStatsFactory::getInstance();
        @this.gdNodes = GDNodeUtil::getInstance().getOrCreateInstance(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
        @this.gdUtil = GDUtil::getInstance();
        @this.gameGlobals = GDGameGlobals::getInstance();
        GDExtensionGDNodes::getInstance();
        @this.globalAnimation = GDGlobalsSpecialAnimation::getInstance();
        @this.touch = TouchMotionGestureFactory::getInstance();
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil::getInstance();
        stats.reset();
        @this.globals = </xsl:text><xsl:value-of select="$class" /><xsl:text>Globals::getInstanceOrCreate();
        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>GDObjectsFactory::getInstanceOrCreate();
        @this.builder = </xsl:text><xsl:value-of select="$class" /><xsl:text>Builder().jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>Builder();
        stats.log(StringMaker().jinit_StringMaker(), this);
        return this;
    }

    void drainMotion(BasicArrayList@ queue, bool scrolling)
    {
        int count = queue.size();
        bool pressed = false;
        for (int i = 0; i &lt; count; ++i) {
            MotionGestureEvent@ event = cast&lt;MotionGestureEvent>(queue.get(i));
            MotionGestureInput@ input = event.getMotionGesture();
            if (input is this.touch.PRESSED) {
                @this.globals.lastMotionGestureInput = input;
                pressed = true;
            } else if (input is this.touch.RELEASED) {
                if (pressed) {
                    count = i;
                    break;
                }
                if (scrolling) @this.globals.lastScrollingMotionGestureInput = input;
                else @this.globals.lastMotionGestureInput = input;
            }
            if (scrolling) {
</xsl:text>
            <xsl:for-each select="$conditions[starts-with(type/value, 'IsMouseWheelScrolling')]">
                <xsl:variable name="field"><xsl:call-template name="as-motion-field" /></xsl:variable>
        <xsl:text>                this.globals.</xsl:text><xsl:value-of select="$field" /><xsl:text>GDNode_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>.processScrolling(event, this.globals.lastScrollingMotionGestureInput);
</xsl:text>
            </xsl:for-each>
        <xsl:text>                continue;
            }
            this.globals.lastPointGDNode.processMotion(event, this.globals.lastMotionGestureInput);
</xsl:text>
            <xsl:for-each select="$conditions[not(starts-with(type/value, 'IsMouseWheelScrolling'))]">
                <xsl:variable name="field"><xsl:call-template name="as-motion-field" /></xsl:variable>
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

    void process()
    {
        GameTickTimeDelayHelper@ clock = this.gdUtil.globalsGameTickTimeDelayHelper;
        clock.loop();
        this.globals.processingMotionEventListIndex ^= 1;
        this.globals.inUseMotionEventListIndex = 1 - this.globals.processingMotionEventListIndex;
        this.globals.processingScrollingMotionEventListIndex ^= 1;
        this.globals.inUseScrollingMotionEventListIndex = 1 - this.globals.processingScrollingMotionEventListIndex;
        this.drainMotion(this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex], false);
        this.drainMotion(this.globals.scrollingMotionEventListOfList[this.globals.processingScrollingMotionEventListIndex], true);
        this.gdNodes.process();
        int64 timeDelta = clock.timeDelta;
        this.globalAnimation.process(timeDelta);
</xsl:text>
            <xsl:for-each select="events[type = 'BuiltinCommonInstructions::Standard' or type = 'BuiltinCommonInstructions::ForEach' or type = 'BuiltinCommonInstructions::ForEachChildVariable' or type = 'BuiltinCommonInstructions::While' or type = 'BuiltinCommonInstructions::Group' or type = 'BuiltinCommonInstructions::Repeat']">
        <xsl:text>        this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="number(substring(generate-id(), 2)) - 65536" /><xsl:text>].process();
</xsl:text>
            </xsl:for-each>
            <xsl:call-template name="animation-objects" />
        <xsl:text>        clock.lastStartTime = this.gameTickTimeDelayHelper.startTime;
    }

    void updateTextBounds(BasicArrayList@ rectangles, BasicArrayList@ layers, int x, int y)
    {
        if (rectangles.size() == 0) return;
        GDObject@ obj = cast&lt;GDGameLayer>(layers.get(0)).gdObject;
        rectangles.add(Rectangle().jinit_Rectangle(this.pointFactory.createXY(x + obj.xP, y + obj.yP),
            obj.Width(this.globals.graphics), obj.Height(this.globals.graphics)));
    }

    void paint(Graphics@ graphics, int x, int y)
    {
</xsl:text>
            <xsl:call-template name="animation-color" />
            <xsl:for-each select="instances[name = ../objects[type = 'TextObject::Text']/name]">
        <xsl:text>        this.updateTextBounds(this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleList, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, x, y);
</xsl:text>
            </xsl:for-each>
        <xsl:text>    }

    void open()
    {
        BasicMotionGesturesHandler::getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        MovedMotionGesturesHandler::getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler::getInstance().addListenerInterface(this.globals.eventListenerInterfaceLastPoint);
        GDFormInputProcessor::getInstance().open();
    }

    void close()
    {
        GDFormInputProcessor::getInstance().close();
        MovedMotionGesturesHandler::getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        BasicMotionGesturesHandler::getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        ScrolledMotionGesturesHandler::getInstance().removeListener(this.globals.eventListenerInterfaceLastPoint);
        for (int i = 0; i &lt; 2; ++i) this.globals.motionEventListOfList[i].clear();
        @this.globals.lastMotionGestureInput = this.touch.NO_MOTION;
    }

    void restore(AllBinaryGameLayerManager@ manager, BasicArrayList@ cached, BasicArrayList@ layers)
    {
        int size = cached.size();
        for (int i = 0; i &lt; size; ++i) {
            GDGameLayer@ layer = cast&lt;GDGameLayer>(cached.get(i));
            layer.getDimensionalBehavior().getAnimationBehavior().add(layer);
            layer.gdObject.reset();
            layer.setAllBinaryGameLayerManager(manager);
            manager.insert(layer);
        }
        layers.addAllList(cached);
    }

    void reinitInstances()
    {
        if (!this.cleared) return;
        this.globals.reset();
        AllBinaryGameLayerManager@ manager = ABToGBUtil::getInstance().allBinaryGameLayerManager;
</xsl:text>
            <xsl:for-each select="objects[name = ../instances/name]">
        <xsl:text>        this.restore(manager, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDInstanceGDGameLayerList, this.globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList);
</xsl:text>
            </xsl:for-each>
        <xsl:text>        this.builder.build();
        this.globals.highscoreSubmissionComplete = false;
        this.cleared = false;
    }

    void reset()
    {
        this.cleared = true;
        GDFormInputProcessor::getInstance().reset();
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

    GDSceneGlobals@ getGlobals() { return this.globals; }
}

namespace </xsl:text><xsl:value-of select="$class" /><xsl:text>
{
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ instance;
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ getInstance() { return instance; }
    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ getInstance(MyCanvas@ canvas, AllBinaryGameLayerManager@ manager)
    {
        ABToGBUtil@ bridge = ABToGBUtil::getInstance();
        @bridge.abCanvas = canvas;
        @bridge.allBinaryGameLayerManager = manager;
        if (instance is null) @instance = </xsl:text><xsl:value-of select="$class" /><xsl:text>().jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>();
        else instance.reinitInstances();
        return instance;
    }
}
</xsl:text>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
