<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutName=Phase1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Layout name=Phase1
::GD0SpecialAnimation &lt;- class(::GDSpecialAnimation) {
    static jclassname = "GD0SpecialAnimation";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimation"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    rectangleCollisionUtil = null;
    gameTickTimeDelayHelper = null;
    gdNodeStatsFactory = null;
    stringBuilder = null;
    gdNodes = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    gdGlobalsSpecialAnimation = null;
    globals = null;
    builder = null;
    touchMotionGestureFactory = null;
    clear = false;

    function initFields_GD0SpecialAnimation() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.stringBuilder = ::StringMaker().jinit_StringMaker_0();
        this.gdNodes = ::GDNodeUtil.getInstance_0().getOrCreateInstance_1(0);
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.gdGlobalsSpecialAnimation = ::GDGlobalsSpecialAnimation.getInstance_0();
        ;
        ;
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.clear = false;
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimation.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimation);
            if (!("GD0SpecialAnimation.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimation.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimation.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimation.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimation);
        ::jstatic["GD0SpecialAnimation.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimation, ["instance"]);
    }
    

    function getInstance_2(abCanvas, allBinaryGameLayerManager) {
        if (::GD0SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimation);
        local abToGBUtil = ::ABToGBUtil.getInstance_0();
        abToGBUtil.abCanvas = abCanvas;
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if ((::GD0SpecialAnimation.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimation.staticSet_instance(::GD0SpecialAnimation().jinit_GD0SpecialAnimation_0());
        } else {
            local myInstance = ::GD0SpecialAnimation.staticGet_instance();
            myInstance.reinitInstances_0();
        }
        return ::GD0SpecialAnimation.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimation);
        return ::GD0SpecialAnimation.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimation_0() {
        if (::GD0SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimation);
        ::GDSpecialAnimation.jinit_GDSpecialAnimation_0.call(this);
        this.initFields_GD0SpecialAnimation();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local scale = ::GD0LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::jtofloat(1.0);
        this.gdNodeStatsFactory.reset_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstanceOrCreate_0();
        ::GD0GDObjectsFactory.getInstanceOrCreate_0();
        this.builder = ::GD0SpecialAnimationBuilder().jinit_GD0SpecialAnimationBuilder_0();
        this.gdNodeStatsFactory.log_2(this.stringBuilder, this);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function processMotionEvents_0() {
        local motionEventList = this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex];
        local motionEventSize = motionEventList.size_0();
        local motionGestureEvent = null;
        local motionGestureInput = null;
        local pressedAlready = false;
        for (local index = 0; (index &lt; motionEventSize); index++) {
            motionGestureEvent = motionEventList.get_1(index);
            motionGestureInput = motionGestureEvent.getMotionGesture_0();
            if ((motionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastMotionGestureInput = motionGestureInput;
            }
            this.globals.lastPointGDNode.processMotion_2(motionGestureEvent, this.globals.lastMotionGestureInput);
            this.globals.mouseButtonGDNode_19564.processMotion_2(motionGestureEvent, this.globals.lastMotionGestureInput);
            if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                this.globals.mouseButtonGDNode_19564.processReleased_0();
            }
        }
        for (local index = 0; (index &lt; motionEventSize); index++) {
            motionEventList.removeAt_1(0);
        }
        local scrollingMotionEventList = this.globals.scrollingMotionEventListOfList[this.globals.processingMotionEventListIndex];
        motionEventSize = scrollingMotionEventList.size_0();
        pressedAlready = false;
        for (local index = 0; (index &lt; motionEventSize); index++) {
            motionGestureEvent = scrollingMotionEventList.get_1(index);
            motionGestureInput = motionGestureEvent.getMotionGesture_0();
            if ((motionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastScrollingMotionGestureInput = motionGestureInput;
            }
        }
        for (local index = 0; (index &lt; motionEventSize); index++) {
            scrollingMotionEventList.removeAt_1(0);
        }
    }
    

    function process_0() {
        try {
            this.gdUtil.globalsGameTickTimeDelayHelper.loop_0();
            if ((this.globals.processingMotionEventListIndex == 0)) {
                this.globals.processingMotionEventListIndex = 1;
                this.globals.inUseMotionEventListIndex = 0;
            } else {
                this.globals.processingMotionEventListIndex = 0;
                this.globals.inUseMotionEventListIndex = 1;
            }
            if ((this.globals.processingScrollingMotionEventListIndex == 0)) {
                this.globals.processingScrollingMotionEventListIndex = 1;
                this.globals.inUseScrollingMotionEventListIndex = 0;
            } else {
                this.globals.processingScrollingMotionEventListIndex = 0;
                this.globals.inUseScrollingMotionEventListIndex = 1;
            }
            this.processMotionEvents_0();
            this.gdNodes.process_0();
            this.gdGlobalsSpecialAnimation.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18188].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18241].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18301].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18375].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19236].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19296].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19356].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19416].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19476].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19559].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19883].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19906].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19968].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20030].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20121].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20144].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20258].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20354].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20432].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20497].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20520].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20603].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20699].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20722].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20805].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20877].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20991].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21014].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21072].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21095].process_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21172].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21241].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21267].process_0();
            local size = 0;
            if ((this.globals.Invader1GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.Invader1GDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.Invader1GDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.Invader2GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.Invader2GDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.Invader2GDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.Invader3GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.Invader3GDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.Invader3GDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.ShipGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.ShipGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.ShipGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.BackgroundGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.BackgroundGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.BackgroundGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.BulletGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                local removeList = ::BasicArrayListD().jinit_BasicArrayListD_0();
                size = this.globals.BulletGDGameLayerList.size_0();
                for (local index = 0; (index &lt; size); index++) {
                    if (this.globals.destroyOutsideBehavior.process_3(this.globals.BulletGDGameLayerList, index, this.globals.graphics)) {
                        removeList.add_1(this.globals.BulletGDGameLayerList.get_1(index));
                    }
                }
                local gdGameLayer = null;
                for (local index = 0; (index &lt; removeList.size_0()); index++) {
                    gdGameLayer = removeList.get_1(index);
                    gdGameLayer.setDestroyed_1(true);
                }
                size = this.globals.BulletGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.BulletGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.LeftGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.LeftGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.LeftGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.RightGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.RightGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.RightGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.FireGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.FireGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.FireGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.ScoreTEXTGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.ScoreTEXTGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.ScoreTEXTGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.ScoreNUMGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.ScoreNUMGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.ScoreNUMGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.UFOGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                local removeList = ::BasicArrayListD().jinit_BasicArrayListD_0();
                size = this.globals.UFOGDGameLayerList.size_0();
                for (local index = 0; (index &lt; size); index++) {
                    if (this.globals.destroyOutsideBehavior.process_3(this.globals.UFOGDGameLayerList, index, this.globals.graphics)) {
                        removeList.add_1(this.globals.UFOGDGameLayerList.get_1(index));
                    }
                }
                local gdGameLayer = null;
                for (local index = 0; (index &lt; removeList.size_0()); index++) {
                    gdGameLayer = removeList.get_1(index);
                    gdGameLayer.setDestroyed_1(true);
                }
                size = this.globals.UFOGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.UFOGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.BombGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.BombGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.BombGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.CountGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.CountGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.CountGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.BombTextNUMGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.BombTextNUMGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.BombTextNUMGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.BaseGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.BaseGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.BaseGDGameLayerList.get_1(index));
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = this.gameTickTimeDelayHelper.startTime;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function paint_3(graphics, x, y) {
        local basicColorUtil = ::BasicColorSetUtil.getInstance_0();
        basicColorUtil.setBasicColorP3_3(graphics, ::BasicColorFactory.getInstance_0().RED, ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
        this.textObjectText5_2(x, y);
        this.textObjectText6_2(x, y);
        this.textObjectText7_2(x, y);
        this.textObjectText8_2(x, y);
    }
    

    function textObjectText5_2(x, y) {
        local CountSize = this.globals.CountRectangleList.size_0();
        if ((CountSize != 0)) {
            local CountGDGameLayer = this.globals.CountGDGameLayerList.get_1(0);
            local CountGDobject = CountGDGameLayer.gdObject;
            local CountX = ::jint(x + CountGDobject.xP);
            local CountY = ::jint(y + CountGDobject.yP);
            local CountRectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(CountX, CountY), CountGDobject.Width_1(this.globals.graphics), CountGDobject.Height_1(this.globals.graphics));
            this.globals.CountRectangleList.add_1(CountRectangle);
        }
    }
    

    function textObjectText6_2(x, y) {
        local ScoreNUMSize = this.globals.ScoreNUMRectangleList.size_0();
        if ((ScoreNUMSize != 0)) {
            local ScoreNUMGDGameLayer = this.globals.ScoreNUMGDGameLayerList.get_1(0);
            local ScoreNUMGDobject = ScoreNUMGDGameLayer.gdObject;
            local ScoreNUMX = ::jint(x + ScoreNUMGDobject.xP);
            local ScoreNUMY = ::jint(y + ScoreNUMGDobject.yP);
            local ScoreNUMRectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(ScoreNUMX, ScoreNUMY), ScoreNUMGDobject.Width_1(this.globals.graphics), ScoreNUMGDobject.Height_1(this.globals.graphics));
            this.globals.ScoreNUMRectangleList.add_1(ScoreNUMRectangle);
        }
    }
    

    function textObjectText7_2(x, y) {
        local ScoreTEXTSize = this.globals.ScoreTEXTRectangleList.size_0();
        if ((ScoreTEXTSize != 0)) {
            local ScoreTEXTGDGameLayer = this.globals.ScoreTEXTGDGameLayerList.get_1(0);
            local ScoreTEXTGDobject = ScoreTEXTGDGameLayer.gdObject;
            local ScoreTEXTX = ::jint(x + ScoreTEXTGDobject.xP);
            local ScoreTEXTY = ::jint(y + ScoreTEXTGDobject.yP);
            local ScoreTEXTRectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(ScoreTEXTX, ScoreTEXTY), ScoreTEXTGDobject.Width_1(this.globals.graphics), ScoreTEXTGDobject.Height_1(this.globals.graphics));
            this.globals.ScoreTEXTRectangleList.add_1(ScoreTEXTRectangle);
        }
    }
    

    function textObjectText8_2(x, y) {
        local BombTextNUMSize = this.globals.BombTextNUMRectangleList.size_0();
        if ((BombTextNUMSize != 0)) {
            local BombTextNUMGDGameLayer = this.globals.BombTextNUMGDGameLayerList.get_1(0);
            local BombTextNUMGDobject = BombTextNUMGDGameLayer.gdObject;
            local BombTextNUMX = ::jint(x + BombTextNUMGDobject.xP);
            local BombTextNUMY = ::jint(y + BombTextNUMGDobject.yP);
            local BombTextNUMRectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(BombTextNUMX, BombTextNUMY), BombTextNUMGDobject.Width_1(this.globals.graphics), BombTextNUMGDobject.Height_1(this.globals.graphics));
            this.globals.BombTextNUMRectangleList.add_1(BombTextNUMRectangle);
        }
    }
    

    function open_0() {
        ::BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.globals.eventListenerInterfaceLastPoint);
        ::MovedMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.globals.eventListenerInterfaceLastPoint);
        ::ScrolledMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.globals.eventListenerInterfaceLastPoint);
        ::GDFormInputProcessor.getInstance_0().open_0();
    }
    

    function close_0() {
        ::GDFormInputProcessor.getInstance_0().close_0();
        ::MovedMotionGesturesHandler.getInstance_0().removeListener_1(this.globals.eventListenerInterfaceLastPoint);
        ::BasicMotionGesturesHandler.getInstance_0().removeListener_1(this.globals.eventListenerInterfaceLastPoint);
        ::ScrolledMotionGesturesHandler.getInstance_0().removeListener_1(this.globals.eventListenerInterfaceLastPoint);
        local motionEventListOfList = this.globals.motionEventListOfList;
        local size = motionEventListOfList.len();
        for (local index = 0; (index &lt; size); index++) {
            local motionEventList = motionEventListOfList[index];
            motionEventList.clear_0();
        }
        this.globals.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
    }
    

    function reinitInstances_0() {
        if (!this.clear) {
            return;
        }
        this.globals.reset_0();
        local abToGBUtil = ::ABToGBUtil.getInstance_0();
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        local size = 0;
        local gameLayer = null;
        size = this.globals.ShipGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.ShipGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.ShipGDGameLayerList.addAllList_1(this.globals.ShipGDInstanceGDGameLayerList);
        size = this.globals.BackgroundGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.BackgroundGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.BackgroundGDGameLayerList.addAllList_1(this.globals.BackgroundGDInstanceGDGameLayerList);
        size = this.globals.LeftGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.LeftGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.LeftGDGameLayerList.addAllList_1(this.globals.LeftGDInstanceGDGameLayerList);
        size = this.globals.RightGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.RightGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.RightGDGameLayerList.addAllList_1(this.globals.RightGDInstanceGDGameLayerList);
        size = this.globals.FireGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.FireGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.FireGDGameLayerList.addAllList_1(this.globals.FireGDInstanceGDGameLayerList);
        size = this.globals.ScoreTEXTGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.ScoreTEXTGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.ScoreTEXTGDGameLayerList.addAllList_1(this.globals.ScoreTEXTGDInstanceGDGameLayerList);
        size = this.globals.ScoreNUMGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.ScoreNUMGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.ScoreNUMGDGameLayerList.addAllList_1(this.globals.ScoreNUMGDInstanceGDGameLayerList);
        size = this.globals.CountGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.CountGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.CountGDGameLayerList.addAllList_1(this.globals.CountGDInstanceGDGameLayerList);
        size = this.globals.BombTextNUMGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.BombTextNUMGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        }
        this.globals.BombTextNUMGDGameLayerList.addAllList_1(this.globals.BombTextNUMGDInstanceGDGameLayerList);
        this.builder.build_0();
        this.logUtil.putF_3("This layout should not be the highscore layout", this, this.commonStrings.PROCESS);
        this.globals.highscoreSubmissionComplete = false;
        this.clear = false;
    }
    

    function reset_0() {
        this.clear = true;
        ::GDFormInputProcessor.getInstance_0().reset_0();
        this.globals.Invader1GDGameLayerList.clear_0();
        this.globals.Invader1CacheGDGameLayerList.clear_0();
        this.globals.Invader2GDGameLayerList.clear_0();
        this.globals.Invader2CacheGDGameLayerList.clear_0();
        this.globals.Invader3GDGameLayerList.clear_0();
        this.globals.Invader3CacheGDGameLayerList.clear_0();
        this.globals.ShipGDGameLayerList.clear_0();
        this.globals.ShipCacheGDGameLayerList.clear_0();
        this.globals.BackgroundGDGameLayerList.clear_0();
        this.globals.BackgroundCacheGDGameLayerList.clear_0();
        this.globals.BulletGDGameLayerList.clear_0();
        this.globals.BulletCacheGDGameLayerList.clear_0();
        this.globals.LeftGDGameLayerList.clear_0();
        this.globals.LeftCacheGDGameLayerList.clear_0();
        this.globals.RightGDGameLayerList.clear_0();
        this.globals.RightCacheGDGameLayerList.clear_0();
        this.globals.FireGDGameLayerList.clear_0();
        this.globals.FireCacheGDGameLayerList.clear_0();
        this.globals.ScoreTEXTGDGameLayerList.clear_0();
        this.globals.ScoreTEXTRectangleList.clear_0();
        this.globals.ScoreTEXTCacheGDGameLayerList.clear_0();
        this.globals.ScoreNUMGDGameLayerList.clear_0();
        this.globals.ScoreNUMRectangleList.clear_0();
        this.globals.ScoreNUMCacheGDGameLayerList.clear_0();
        this.globals.UFOGDGameLayerList.clear_0();
        this.globals.UFOCacheGDGameLayerList.clear_0();
        this.globals.BombGDGameLayerList.clear_0();
        this.globals.BombCacheGDGameLayerList.clear_0();
        this.globals.CountGDGameLayerList.clear_0();
        this.globals.CountRectangleList.clear_0();
        this.globals.CountCacheGDGameLayerList.clear_0();
        this.globals.BombTextNUMGDGameLayerList.clear_0();
        this.globals.BombTextNUMRectangleList.clear_0();
        this.globals.BombTextNUMCacheGDGameLayerList.clear_0();
        this.globals.BaseGDGameLayerList.clear_0();
        this.globals.BaseCacheGDGameLayerList.clear_0();
        this.gdNodes.clear_0();
    }
    

    function getGlobals_0() {
        return this.globals;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutName=Title
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Layout name=Title
::GD1SpecialAnimation &lt;- class(::GDSpecialAnimation) {
    static jclassname = "GD1SpecialAnimation";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimation"];
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    rectangleCollisionUtil = null;
    gameTickTimeDelayHelper = null;
    gdNodeStatsFactory = null;
    stringBuilder = null;
    gdNodes = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    gdGlobalsSpecialAnimation = null;
    globals = null;
    builder = null;
    touchMotionGestureFactory = null;
    clear = false;

    function initFields_GD1SpecialAnimation() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.rectangleCollisionUtil = ::RectangleCollisionUtil.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.stringBuilder = ::StringMaker().jinit_StringMaker_0();
        this.gdNodes = ::GDNodeUtil.getInstance_0().getOrCreateInstance_1(1);
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.gdGlobalsSpecialAnimation = ::GDGlobalsSpecialAnimation.getInstance_0();
        ;
        ;
        this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
        this.clear = false;
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimation.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimation);
            if (!("GD1SpecialAnimation.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimation.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimation.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimation.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimation);
        ::jstatic["GD1SpecialAnimation.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimation, ["instance"]);
    }
    

    function getInstance_2(abCanvas, allBinaryGameLayerManager) {
        if (::GD1SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimation);
        local abToGBUtil = ::ABToGBUtil.getInstance_0();
        abToGBUtil.abCanvas = abCanvas;
        abToGBUtil.allBinaryGameLayerManager = allBinaryGameLayerManager;
        if ((::GD1SpecialAnimation.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimation.staticSet_instance(::GD1SpecialAnimation().jinit_GD1SpecialAnimation_0());
        } else {
            local myInstance = ::GD1SpecialAnimation.staticGet_instance();
            myInstance.reinitInstances_0();
        }
        return ::GD1SpecialAnimation.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimation);
        return ::GD1SpecialAnimation.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimation_0() {
        if (::GD1SpecialAnimation.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimation);
        ::GDSpecialAnimation.jinit_GDSpecialAnimation_0.call(this);
        this.initFields_GD1SpecialAnimation();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local scale = ::GD1LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.gdNodeStatsFactory.reset_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstanceOrCreate_0();
        ::GD1GDObjectsFactory.getInstanceOrCreate_0();
        this.builder = ::GD1SpecialAnimationBuilder().jinit_GD1SpecialAnimationBuilder_0();
        this.gdNodeStatsFactory.log_2(this.stringBuilder, this);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function processMotionEvents_0() {
        local motionEventList = this.globals.motionEventListOfList[this.globals.processingMotionEventListIndex];
        local motionEventSize = motionEventList.size_0();
        local motionGestureEvent = null;
        local motionGestureInput = null;
        local pressedAlready = false;
        for (local index = 0; (index &lt; motionEventSize); index++) {
            motionGestureEvent = motionEventList.get_1(index);
            motionGestureInput = motionGestureEvent.getMotionGesture_0();
            if ((motionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastMotionGestureInput = motionGestureInput;
            }
            this.globals.lastPointGDNode.processMotion_2(motionGestureEvent, this.globals.lastMotionGestureInput);
            this.globals.mouseButtonGDNode_22392.processMotion_2(motionGestureEvent, this.globals.lastMotionGestureInput);
            if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                this.globals.mouseButtonGDNode_22392.processReleased_0();
            }
        }
        for (local index = 0; (index &lt; motionEventSize); index++) {
            motionEventList.removeAt_1(0);
        }
        local scrollingMotionEventList = this.globals.scrollingMotionEventListOfList[this.globals.processingMotionEventListIndex];
        motionEventSize = scrollingMotionEventList.size_0();
        pressedAlready = false;
        for (local index = 0; (index &lt; motionEventSize); index++) {
            motionGestureEvent = scrollingMotionEventList.get_1(index);
            motionGestureInput = motionGestureEvent.getMotionGesture_0();
            if ((motionGestureInput == this.touchMotionGestureFactory.PRESSED)) {
                this.globals.lastMotionGestureInput = motionGestureInput;
                pressedAlready = true;
            } else if ((motionGestureInput == this.touchMotionGestureFactory.RELEASED)) {
                if (pressedAlready) {
                    motionEventSize = index;
                    break;
                }
                this.globals.lastScrollingMotionGestureInput = motionGestureInput;
            }
        }
        for (local index = 0; (index &lt; motionEventSize); index++) {
            scrollingMotionEventList.removeAt_1(0);
        }
    }
    

    function process_0() {
        try {
            this.gdUtil.globalsGameTickTimeDelayHelper.loop_0();
            if ((this.globals.processingMotionEventListIndex == 0)) {
                this.globals.processingMotionEventListIndex = 1;
                this.globals.inUseMotionEventListIndex = 0;
            } else {
                this.globals.processingMotionEventListIndex = 0;
                this.globals.inUseMotionEventListIndex = 1;
            }
            if ((this.globals.processingScrollingMotionEventListIndex == 0)) {
                this.globals.processingScrollingMotionEventListIndex = 1;
                this.globals.inUseScrollingMotionEventListIndex = 0;
            } else {
                this.globals.processingScrollingMotionEventListIndex = 0;
                this.globals.inUseScrollingMotionEventListIndex = 1;
            }
            this.processMotionEvents_0();
            this.gdNodes.process_0();
            this.gdGlobalsSpecialAnimation.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22387].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22424].process_0();
            local size = 0;
            if ((this.globals.BackgroundGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.BackgroundGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.BackgroundGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.TitleGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.TitleGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.TitleGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.Instruction1GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.Instruction1GDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.Instruction1GDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.Instruction2GDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
                size = this.globals.Instruction2GDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.Instruction2GDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            if ((this.globals.Instruction1bGDGameLayerList.objectArray != this.nullUtil.NULL_OBJECT_ARRAY)) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                size = this.globals.Instruction1bGDGameLayerList.size_0();
                local gameLayer = null;
                for (local index = 0; (index &lt; size); index++) {
                    gameLayer = (this.globals.Instruction1bGDGameLayerList.get_1(index));
                    gameLayer.process_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                    gameLayer.animate_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                }
            }
            this.gdUtil.globalsGameTickTimeDelayHelper.lastStartTime = this.gameTickTimeDelayHelper.startTime;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function paint_3(graphics, x, y) {
        local basicColorUtil = ::BasicColorSetUtil.getInstance_0();
        basicColorUtil.setBasicColorP3_3(graphics, ::BasicColorFactory.getInstance_0().RED, ::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
        this.textObjectText1_2(x, y);
        this.textObjectText2_2(x, y);
        this.textObjectText4_2(x, y);
        this.textObjectText5_2(x, y);
    }
    

    function textObjectText1_2(x, y) {
        local TitleSize = this.globals.TitleRectangleList.size_0();
        if ((TitleSize != 0)) {
            local TitleGDGameLayer = this.globals.TitleGDGameLayerList.get_1(0);
            local TitleGDobject = TitleGDGameLayer.gdObject;
            local TitleX = ::jint(x + TitleGDobject.xP);
            local TitleY = ::jint(y + TitleGDobject.yP);
            local TitleRectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(TitleX, TitleY), TitleGDobject.Width_1(this.globals.graphics), TitleGDobject.Height_1(this.globals.graphics));
            this.globals.TitleRectangleList.add_1(TitleRectangle);
        }
    }
    

    function textObjectText2_2(x, y) {
        local Instruction2Size = this.globals.Instruction2RectangleList.size_0();
        if ((Instruction2Size != 0)) {
            local Instruction2GDGameLayer = this.globals.Instruction2GDGameLayerList.get_1(0);
            local Instruction2GDobject = Instruction2GDGameLayer.gdObject;
            local Instruction2X = ::jint(x + Instruction2GDobject.xP);
            local Instruction2Y = ::jint(y + Instruction2GDobject.yP);
            local Instruction2Rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(Instruction2X, Instruction2Y), Instruction2GDobject.Width_1(this.globals.graphics), Instruction2GDobject.Height_1(this.globals.graphics));
            this.globals.Instruction2RectangleList.add_1(Instruction2Rectangle);
        }
    }
    

    function textObjectText4_2(x, y) {
        local Instruction1Size = this.globals.Instruction1RectangleList.size_0();
        if ((Instruction1Size != 0)) {
            local Instruction1GDGameLayer = this.globals.Instruction1GDGameLayerList.get_1(0);
            local Instruction1GDobject = Instruction1GDGameLayer.gdObject;
            local Instruction1X = ::jint(x + Instruction1GDobject.xP);
            local Instruction1Y = ::jint(y + Instruction1GDobject.yP);
            local Instruction1Rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(Instruction1X, Instruction1Y), Instruction1GDobject.Width_1(this.globals.graphics), Instruction1GDobject.Height_1(this.globals.graphics));
            this.globals.Instruction1RectangleList.add_1(Instruction1Rectangle);
        }
    }
    

    function textObjectText5_2(x, y) {
        local Instruction1bSize = this.globals.Instruction1bRectangleList.size_0();
        if ((Instruction1bSize != 0)) {
            local Instruction1bGDGameLayer = this.globals.Instruction1bGDGameLayerList.get_1(0);
            local Instruction1bGDobject = Instruction1bGDGameLayer.gdObject;
            local Instruction1bX = ::jint(x + Instruction1bGDobject.xP);
            local Instruction1bY = ::jint(y + Instruction1bGDobject.yP);
            local Instruction1bRectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.createXY_2(Instruction1bX, Instruction1bY), Instruction1bGDobject.Width_1(this.globals.graphics), Instruction1bGDobject.Height_1(this.globals.graphics));
            this.globals.Instruction1bRectangleList.add_1(Instruction1bRectangle);
        }
    }
    

    function open_0() {
        ::BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.globals.eventListenerInterfaceLastPoint);
        ::MovedMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.globals.eventListenerInterfaceLastPoint);
        ::ScrolledMotionGesturesHandler.getInstance_0().addListenerInterface_1(this.globals.eventListenerInterfaceLastPoint);
        ::GDFormInputProcessor.getInstance_0().open_0();
    }
    

    function close_0() {
        ::GDFormInputProcessor.getInstance_0().close_0();
        ::MovedMotionGesturesHandler.getInstance_0().removeListener_1(this.globals.eventListenerInterfaceLastPoint);
        ::BasicMotionGesturesHandler.getInstance_0().removeListener_1(this.globals.eventListenerInterfaceLastPoint);
        ::ScrolledMotionGesturesHandler.getInstance_0().removeListener_1(this.globals.eventListenerInterfaceLastPoint);
        local motionEventListOfList = this.globals.motionEventListOfList;
        local size = motionEventListOfList.len();
        for (local index = 0; (index &lt; size); index++) {
            local motionEventList = motionEventListOfList[index];
            motionEventList.clear_0();
        }
        this.globals.lastMotionGestureInput = this.touchMotionGestureFactory.NO_MOTION;
    }
    

    function reinitInstances_0() {
        if (!this.clear) {
            return;
        }
        this.globals.reset_0();
        local abToGBUtil = ::ABToGBUtil.getInstance_0();
        local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
        local size = 0;
        local gameLayer = null;
        size = this.globals.BackgroundGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.BackgroundGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.BackgroundGDGameLayerList.addAllList_1(this.globals.BackgroundGDInstanceGDGameLayerList);
        size = this.globals.TitleGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.TitleGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.TitleGDGameLayerList.addAllList_1(this.globals.TitleGDInstanceGDGameLayerList);
        size = this.globals.Instruction1GDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.Instruction1GDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.Instruction1GDGameLayerList.addAllList_1(this.globals.Instruction1GDInstanceGDGameLayerList);
        size = this.globals.Instruction2GDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.Instruction2GDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.Instruction2GDGameLayerList.addAllList_1(this.globals.Instruction2GDInstanceGDGameLayerList);
        size = this.globals.Instruction1bGDInstanceGDGameLayerList.size_0();
        for (local index = 0; (index &lt; size); index++) {
            gameLayer = this.globals.Instruction1bGDInstanceGDGameLayerList.get_1(index);
            gameLayer.getDimensionalBehavior_0().getAnimationBehavior_0().add_1(gameLayer);
            gameLayer.gdObject.reset_0();
            gameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
            allBinaryGameLayerManager.insert_1(gameLayer);
        }
        this.globals.Instruction1bGDGameLayerList.addAllList_1(this.globals.Instruction1bGDInstanceGDGameLayerList);
        this.builder.build_0();
        this.logUtil.putF_3("This layout should not be the highscore layout", this, this.commonStrings.PROCESS);
        this.globals.highscoreSubmissionComplete = false;
        this.clear = false;
    }
    

    function reset_0() {
        this.clear = true;
        ::GDFormInputProcessor.getInstance_0().reset_0();
        this.globals.BackgroundGDGameLayerList.clear_0();
        this.globals.BackgroundCacheGDGameLayerList.clear_0();
        this.globals.TitleGDGameLayerList.clear_0();
        this.globals.TitleRectangleList.clear_0();
        this.globals.TitleCacheGDGameLayerList.clear_0();
        this.globals.Instruction1GDGameLayerList.clear_0();
        this.globals.Instruction1RectangleList.clear_0();
        this.globals.Instruction1CacheGDGameLayerList.clear_0();
        this.globals.Instruction2GDGameLayerList.clear_0();
        this.globals.Instruction2RectangleList.clear_0();
        this.globals.Instruction2CacheGDGameLayerList.clear_0();
        this.globals.Instruction1bGDGameLayerList.clear_0();
        this.globals.Instruction1bRectangleList.clear_0();
        this.globals.Instruction1bCacheGDGameLayerList.clear_0();
        this.gdNodes.clear_0();
    }
    

    function getGlobals_0() {
        return this.globals;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
