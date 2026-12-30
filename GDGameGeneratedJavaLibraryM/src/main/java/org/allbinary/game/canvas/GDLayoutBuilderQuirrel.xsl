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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutBuilder name=Phase1
::GD0SpecialAnimationBuilder &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationBuilder";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    objectStrings = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdGlobalsObjectsFactory = null;
    gdObjectsFactory = null;

    function initFields_GD0SpecialAnimationBuilder() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    

    function createSpecialAnimationImageResources_0() {
        try {
            return ::GD0SpecialAnimationImageResources.getInstanceOrCreate_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "GD0SpecialAnimationImageResources"), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return null;
    }
    

    function createSpecialAnimationTouchImageResources_0() {
        try {
            return ::GD0SpecialAnimationTouchImageResources.getInstanceOrCreate_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "GD0SpecialAnimationTouchImageResources"), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught1;
            }
        }
        return null;
    }
    

    function createSpecialAnimationGDResources_0() {
        try {
            return ::GD0SpecialAnimationGDResources.getInstanceOrCreate_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught2;
            }
        }
        return null;
    }
    

    function createGlobalSpecialAnimationImageResources_0() {
        try {
            return ::GDGlobalSpecialAnimationImageResources.getInstanceOrCreate_0();
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "GDGlobalSpecialAnimationImageResources"), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught3;
            }
        }
        return null;
    }
    

    function createGlobalsSpecialAnimationGDResources_0() {
        try {
            return ::GDGlobalsGDResources.getInstanceOrCreate_0();
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught4;
            }
        }
        return null;
    }
    

    function jinit_GD0SpecialAnimationBuilder_0() {
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationBuilder();
        local scale = ::GD0LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::jtofloat(1.0);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(":GD0SpecialAnimationBuilder scale: ").appendfloat_1(scale), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        local jlocalouter_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener = this; ::GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener &lt;- class(::GDMotionGestureEventListener) {
    static jclassname = "GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameGlobalsFactory = null;
    globals = null;

    function initFields_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener() {
                this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
                this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
    }

    function jinit_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener_0() {
        ::GDMotionGestureEventListener.jinit_GDMotionGestureEventListener_0.call(this);
        this.initFields_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener();
        return this;
    }
            

            function onMotionGestureEvent_1(motionGestureEvent) {
                try {
                    if (!this.initialized) {
                        return;
                    }
                    { let jso1 = this.gameGlobalsFactory; jso1.point = motionGestureEvent.getCurrentPoint_0() };
                    this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add_1(motionGestureEvent);
                } catch (jcaught5v) {
                    local jcaught5 = ::jcatch(jcaught5v);
                    if (::jinstanceof(jcaught5, "Exception")) {
                        local e = jcaught5;
                    local logUtil = ::LogUtil.getInstance_0();
                    local commonStrings = ::CommonStrings.getInstance_0();
                    logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
                    } else {
                        throw jcaught5;
                    }
                }
            }
            

            function onScrolledMotionGestureEvent_1(motionGestureEvent) {
                this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add_1(motionGestureEvent);
            }
};

        { let jso1 = this.globals; jso1.eventListenerInterfaceLastPoint = ::GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener().jinit_GD0SpecialAnimationBuilder_MouseBaseMotionGestureEventListener_0() };
        { let jso1 = this.globals; jso1.lastPointGDNode = ::GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1().jinit_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1_1(::jint(-14489)) };
        { let jso1 = this.globals; jso1.mouseButtonGDNode_19564 = ::GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2().jinit_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2_1(::jint(-19564)) };
        local externalEventNodes = null;
        local externalLayoutNodes = null;
        local externalActionNodes = null;
        local externalConditionNodes = null;
        local externalOtherEventNodes = null;
        local externalObjectEventNodes = null;
        local actionNodes = null;
        local conditionNodes = null;
        local otherEventNodes = null;
        local objectEventNodes = null;
        local nodeArray = this.gameGlobals.nodeArray;
        local size = nodeArray.len();
        local globalImageResources = this.createGlobalSpecialAnimationImageResources_0();
        local imageResources = this.createSpecialAnimationImageResources_0();
        local touchImageResources = this.createSpecialAnimationTouchImageResources_0();
        local globalResources = this.createGlobalsSpecialAnimationGDResources_0();
        local resources = this.createSpecialAnimationGDResources_0();
        externalEventNodes = ::GD0SpecialAnimationExternalEventGDNodes.getInstance_0();
        externalLayoutNodes = ::GD0SpecialAnimationExternalLayoutGDNodes.getInstance_0();
        externalActionNodes = ::GD0SpecialAnimationExternalActionGDNodes.getInstance_0();
        externalConditionNodes = ::GD0SpecialAnimationExternalConditionGDNodes.getInstance_0();
        externalOtherEventNodes = ::GD0SpecialAnimationExternalOtherEventGDNodes.getInstance_0();
        externalObjectEventNodes = ::GD0SpecialAnimationExternalObjectEventGDNodes.getInstance_0();
        actionNodes = ::GD0SpecialAnimationActionGDNodes.getInstance_0();
        conditionNodes = ::GD0SpecialAnimationConditionGDNodes.getInstance_0();
        otherEventNodes = ::GD0SpecialAnimationOtherEventGDNodes.getInstance_0();
        objectEventNodes = ::GD0SpecialAnimationObjectEventGDNodes.getInstance_0();
        try {
            ::GD0Game0CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game1CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game2CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game3CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game4CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game5CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game6CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game7CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD0Game8CreateInstance.getInstance_0().init_2(imageResources, resources);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught6;
            }
        }
        this.build_0();
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function build_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local tempGameLayerUtil = ::TempGameLayerUtil.getInstance_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>].process_0();
            local nodeList19171 = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local nodeList20149 = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local nodeList20263 = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local nodeList20359 = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local nodeList20608 = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local nodeList20882 = ::BasicArrayListD().jinit_BasicArrayListD_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19911].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19973].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20035].process_0();
            if ((this.globals.anyKeyProcessorArray[0] == null)) {
                this.globals.anyKeyProcessorArray[0] = ::GameInputProcessor.getInstance_0();
            }
            ::GameInputProcessorUtil.init_1(this.globals.inputProcessorArray);
            ::GameInputProcessorUtil.init_1(this.globals.unmappedInputProcessorArray);
            this.logUtil.putF_3("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS);
            this.gameGlobalsFactory.newCanvas = false;
            this.globals.eventListenerInterfaceLastPoint.initialized = true;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught7;
            }
        }
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.PROCESS);
    }
}

::GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1() {
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_1();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            return this;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            return true;
        }
}

::GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2 &lt;- class(::GDNode) {
    static jclassname = "GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2() {
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD0SpecialAnimationBuilder_GD0SpecialAnimationBuilder_Anon_init_2();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            return this;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            return this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processMotion_2(motionGestureEvent, lastMotionGestureInput);
        }
        

        function processReleased_0() {
            return this.gameGlobals.nodeArray[this.gameGlobals.NODE_19564].processReleased_0();
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutBuilder name=Title
::GD1SpecialAnimationBuilder &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationBuilder";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    nullUtil = null;
    arrayUtil = null;
    pointFactory = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    gameTickDisplayInfoSingleton = null;
    smallIntegerSingletonFactory = null;
    gameGlobalsFactory = null;
    objectStrings = null;
    gdNodeStatsFactory = null;
    gdUtil = null;
    gameGlobals = null;
    gdExtensionGDNodes = null;
    globals = null;
    gdGlobalsObjectsFactory = null;
    gdObjectsFactory = null;

    function initFields_GD1SpecialAnimationBuilder() {
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.pointFactory = ::PointFactory.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.gameTickDisplayInfoSingleton = ::GameTickDisplayInfoSingleton.getInstance_0();
        this.smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.objectStrings = ::GDObjectStrings.getInstance_0();
        this.gdNodeStatsFactory = ::GDNodeStatsFactory.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.gdExtensionGDNodes = ::GDExtensionGDNodes.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdGlobalsObjectsFactory = ::GDGlobalsGDObjectsFactory.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
    }
    

    function createSpecialAnimationImageResources_0() {
        try {
            return ::GD1SpecialAnimationImageResources.getInstanceOrCreate_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "GD1SpecialAnimationImageResources"), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return null;
    }
    

    function createSpecialAnimationTouchImageResources_0() {
        try {
            return ::GD1SpecialAnimationTouchImageResources.getInstanceOrCreate_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "GD1SpecialAnimationTouchImageResources"), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught1;
            }
        }
        return null;
    }
    

    function createSpecialAnimationGDResources_0() {
        try {
            return ::GD1SpecialAnimationGDResources.getInstanceOrCreate_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught2;
            }
        }
        return null;
    }
    

    function createGlobalSpecialAnimationImageResources_0() {
        try {
            return ::GDGlobalSpecialAnimationImageResources.getInstanceOrCreate_0();
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4((this.commonStrings.EXCEPTION_LABEL + "GDGlobalSpecialAnimationImageResources"), this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught3;
            }
        }
        return null;
    }
    

    function createGlobalsSpecialAnimationGDResources_0() {
        try {
            return ::GDGlobalsGDResources.getInstanceOrCreate_0();
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught4;
            }
        }
        return null;
    }
    

    function jinit_GD1SpecialAnimationBuilder_0() {
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationBuilder();
        local scale = ::GD1LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.commonStrings.START).append_1(":GD1SpecialAnimationBuilder scale: ").appendfloat_1(scale), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        local jlocalouter_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener = this; ::GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener &lt;- class(::GDMotionGestureEventListener) {
    static jclassname = "GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gameGlobalsFactory = null;
    globals = null;

    function initFields_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener() {
                this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
                this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
    }

    function jinit_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener_0() {
        ::GDMotionGestureEventListener.jinit_GDMotionGestureEventListener_0.call(this);
        this.initFields_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener();
        return this;
    }
            

            function onMotionGestureEvent_1(motionGestureEvent) {
                try {
                    if (!this.initialized) {
                        return;
                    }
                    { let jso1 = this.gameGlobalsFactory; jso1.point = motionGestureEvent.getCurrentPoint_0() };
                    this.globals.motionEventListOfList[this.globals.inUseMotionEventListIndex].add_1(motionGestureEvent);
                } catch (jcaught5v) {
                    local jcaught5 = ::jcatch(jcaught5v);
                    if (::jinstanceof(jcaught5, "Exception")) {
                        local e = jcaught5;
                    local logUtil = ::LogUtil.getInstance_0();
                    local commonStrings = ::CommonStrings.getInstance_0();
                    logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
                    } else {
                        throw jcaught5;
                    }
                }
            }
            

            function onScrolledMotionGestureEvent_1(motionGestureEvent) {
                this.globals.scrollingMotionEventListOfList[this.globals.inUseScrollingMotionEventListIndex].add_1(motionGestureEvent);
            }
};

        { let jso1 = this.globals; jso1.eventListenerInterfaceLastPoint = ::GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener().jinit_GD1SpecialAnimationBuilder_MouseBaseMotionGestureEventListener_0() };
        { let jso1 = this.globals; jso1.lastPointGDNode = ::GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1().jinit_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1_1(::jint(-21310)) };
        { let jso1 = this.globals; jso1.mouseButtonGDNode_22392 = ::GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2().jinit_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2_1(::jint(-22392)) };
        local externalEventNodes = null;
        local externalLayoutNodes = null;
        local externalActionNodes = null;
        local externalConditionNodes = null;
        local externalOtherEventNodes = null;
        local externalObjectEventNodes = null;
        local actionNodes = null;
        local conditionNodes = null;
        local otherEventNodes = null;
        local objectEventNodes = null;
        local nodeArray = this.gameGlobals.nodeArray;
        local size = nodeArray.len();
        local globalImageResources = this.createGlobalSpecialAnimationImageResources_0();
        local imageResources = this.createSpecialAnimationImageResources_0();
        local touchImageResources = this.createSpecialAnimationTouchImageResources_0();
        local globalResources = this.createGlobalsSpecialAnimationGDResources_0();
        local resources = this.createSpecialAnimationGDResources_0();
        externalEventNodes = ::GD1SpecialAnimationExternalEventGDNodes.getInstance_0();
        externalLayoutNodes = ::GD1SpecialAnimationExternalLayoutGDNodes.getInstance_0();
        externalActionNodes = ::GD1SpecialAnimationExternalActionGDNodes.getInstance_0();
        externalConditionNodes = ::GD1SpecialAnimationExternalConditionGDNodes.getInstance_0();
        externalOtherEventNodes = ::GD1SpecialAnimationExternalOtherEventGDNodes.getInstance_0();
        externalObjectEventNodes = ::GD1SpecialAnimationExternalObjectEventGDNodes.getInstance_0();
        actionNodes = ::GD1SpecialAnimationActionGDNodes.getInstance_0();
        conditionNodes = ::GD1SpecialAnimationConditionGDNodes.getInstance_0();
        otherEventNodes = ::GD1SpecialAnimationOtherEventGDNodes.getInstance_0();
        objectEventNodes = ::GD1SpecialAnimationObjectEventGDNodes.getInstance_0();
        try {
            ::GD1Game0CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD1Game1CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD1Game2CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD1Game3CreateInstance.getInstance_0().init_2(imageResources, resources);
            ::GD1Game4CreateInstance.getInstance_0().init_2(imageResources, resources);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught6;
            }
        }
        this.build_0();
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        return this;
    }
    

    function build_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local tempGameLayerUtil = ::TempGameLayerUtil.getInstance_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22250].process_0();
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22429].process_0();
            if ((this.globals.anyKeyProcessorArray[0] == null)) {
                this.globals.anyKeyProcessorArray[0] = ::GameInputProcessor.getInstance_0();
            }
            ::GameInputProcessorUtil.init_1(this.globals.inputProcessorArray);
            ::GameInputProcessorUtil.init_1(this.globals.unmappedInputProcessorArray);
            this.logUtil.putF_3("DepartScene - completed newCanvas is now false", this, this.commonStrings.PROCESS);
            this.gameGlobalsFactory.newCanvas = false;
            this.globals.eventListenerInterfaceLastPoint.initialized = true;
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            } else {
                throw jcaught7;
            }
        }
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.PROCESS);
    }
}

::GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1 &lt;- class(::GDNode) {
    static jclassname = "GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    touchMotionGestureFactory = null;
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1() {
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_1();
            this.touchMotionGestureFactory = ::TouchMotionGestureFactory.getInstance_0();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            return this;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            return true;
        }
}

::GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2 &lt;- class(::GDNode) {
    static jclassname = "GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    gdUtil = null;
    gameGlobals = null;

    function initFields_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2() {
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2_1(jarg0) {
            ::GDNode.jinit_GDNode_1.call(this, jarg0);
            this.initFields_GD1SpecialAnimationBuilder_GD1SpecialAnimationBuilder_Anon_init_2();
            this.gdUtil = ::GDUtil.getInstance_0();
            this.gameGlobals = ::GDGameGlobals.getInstance_0();
            return this;
        }
        

        function processMotion_2(motionGestureEvent, lastMotionGestureInput) {
            return this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processMotion_2(motionGestureEvent, lastMotionGestureInput);
        }
        

        function processReleased_0() {
            return this.gameGlobals.nodeArray[this.gameGlobals.NODE_22392].processReleased_0();
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
