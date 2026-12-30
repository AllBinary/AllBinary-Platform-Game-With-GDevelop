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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game0CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game0CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game0CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game0CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game0CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game0CreateInstance);
            if (!("GD0Game0CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game0CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game0CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game0CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game0CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game0CreateInstance);
        ::jstatic["GD0Game0CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game0CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game0CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game0CreateInstance);
        if ((::GD0Game0CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game0CreateInstance.staticSet_instance(::GD0Game0CreateInstance().jinit_GD0Game0CreateInstance_0());
        }
        return ::GD0Game0CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game0CreateInstance_0() {
        if (::GD0Game0CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game0CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game0CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.ShipRectangle.getWidth_0();
                local height = imageResources.ShipRectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local ShipX = ::jd2i(tempX);
                local ShipY = ::jd2i(tempY);
                if ((this.globals.ShipGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.ShipGDGameLayerList.ensureCapacity_1(1);
                }
                local Ship = this.gdObjectsFactory.ShipGDObjectFactory.get_3(width, height, this.globals.SHIP_OBJECT_NAME);
                Ship.set_4(::StringUtil.getInstance_0().EMPTY_STRING, ShipX, ShipY, 201);
                Ship.customScale = customScale;
                local index = this.globals.ShipGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local ShipGDGameLayer = resources.ShipGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.SHIP_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Ship, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                ShipGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.ShipGDGameLayerList.add_1(ShipGDGameLayer);
                this.globals.ShipGDInstanceGDGameLayerList.add_1(ShipGDGameLayer);
                ShipGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(ShipGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game1CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game1CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game1CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game1CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game1CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game1CreateInstance);
            if (!("GD0Game1CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game1CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game1CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game1CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game1CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game1CreateInstance);
        ::jstatic["GD0Game1CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game1CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game1CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game1CreateInstance);
        if ((::GD0Game1CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game1CreateInstance.staticSet_instance(::GD0Game1CreateInstance().jinit_GD0Game1CreateInstance_0());
        }
        return ::GD0Game1CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game1CreateInstance_0() {
        if (::GD0Game1CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game1CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game1CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 128;
                local height = 128;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local LeftX = ::jd2i(tempX);
                local LeftY = ::jd2i(tempY);
                if ((this.globals.LeftGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.LeftGDGameLayerList.ensureCapacity_1(1);
                }
                local Left = this.gdObjectsFactory.LeftGDObjectFactory.get_3(width, height, this.globals.LEFT_OBJECT_NAME);
                Left.set_4(::StringUtil.getInstance_0().EMPTY_STRING, LeftX, LeftY, 604);
                Left.customScale = customScale;
                local index = this.globals.LeftGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local LeftGDGameLayer = resources.LeftGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.LEFT_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Left, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                LeftGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.LeftGDGameLayerList.add_1(LeftGDGameLayer);
                this.globals.LeftGDInstanceGDGameLayerList.add_1(LeftGDGameLayer);
                LeftGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(LeftGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game2CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game2CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game2CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game2CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game2CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game2CreateInstance);
            if (!("GD0Game2CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game2CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game2CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game2CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game2CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game2CreateInstance);
        ::jstatic["GD0Game2CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game2CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game2CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game2CreateInstance);
        if ((::GD0Game2CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game2CreateInstance.staticSet_instance(::GD0Game2CreateInstance().jinit_GD0Game2CreateInstance_0());
        }
        return ::GD0Game2CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game2CreateInstance_0() {
        if (::GD0Game2CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game2CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game2CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 128;
                local height = 128;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local RightX = ::jd2i(tempX);
                local RightY = ::jd2i(tempY);
                if ((this.globals.RightGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.RightGDGameLayerList.ensureCapacity_1(1);
                }
                local Right = this.gdObjectsFactory.RightGDObjectFactory.get_3(width, height, this.globals.RIGHT_OBJECT_NAME);
                Right.set_4(::StringUtil.getInstance_0().EMPTY_STRING, RightX, RightY, 604);
                Right.customScale = customScale;
                local index = this.globals.RightGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local RightGDGameLayer = resources.RightGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.RIGHT_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Right, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                RightGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.RightGDGameLayerList.add_1(RightGDGameLayer);
                this.globals.RightGDInstanceGDGameLayerList.add_1(RightGDGameLayer);
                RightGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(RightGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game3CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game3CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game3CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game3CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game3CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game3CreateInstance);
            if (!("GD0Game3CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game3CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game3CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game3CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game3CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game3CreateInstance);
        ::jstatic["GD0Game3CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game3CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game3CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game3CreateInstance);
        if ((::GD0Game3CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game3CreateInstance.staticSet_instance(::GD0Game3CreateInstance().jinit_GD0Game3CreateInstance_0());
        }
        return ::GD0Game3CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game3CreateInstance_0() {
        if (::GD0Game3CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game3CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game3CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 128;
                local height = 128;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local FireX = ::jd2i(tempX);
                local FireY = ::jd2i(tempY);
                if ((this.globals.FireGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.FireGDGameLayerList.ensureCapacity_1(1);
                }
                local Fire = this.gdObjectsFactory.FireGDObjectFactory.get_3(width, height, this.globals.FIRE_OBJECT_NAME);
                Fire.set_4(::StringUtil.getInstance_0().EMPTY_STRING, FireX, FireY, 604);
                Fire.customScale = customScale;
                local index = this.globals.FireGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local FireGDGameLayer = resources.FireGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.FIRE_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Fire, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                FireGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.FireGDGameLayerList.add_1(FireGDGameLayer);
                this.globals.FireGDInstanceGDGameLayerList.add_1(FireGDGameLayer);
                FireGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(FireGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game4CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game4CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game4CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game4CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game4CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game4CreateInstance);
            if (!("GD0Game4CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game4CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game4CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game4CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game4CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game4CreateInstance);
        ::jstatic["GD0Game4CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game4CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game4CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game4CreateInstance);
        if ((::GD0Game4CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game4CreateInstance.staticSet_instance(::GD0Game4CreateInstance().jinit_GD0Game4CreateInstance_0());
        }
        return ::GD0Game4CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game4CreateInstance_0() {
        if (::GD0Game4CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game4CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game4CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.CountRectangle.getWidth_0();
                local height = imageResources.CountRectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local CountX = ::jd2i(tempX);
                local CountY = ::jd2i(tempY);
                if ((this.globals.CountGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.CountGDGameLayerList.ensureCapacity_1(1);
                }
                local Count = this.gdObjectsFactory.CountGDObjectFactory.get_3(width, height, this.globals.COUNT_OBJECT_NAME);
                Count.set_4(::StringUtil.getInstance_0().EMPTY_STRING, CountX, CountY, 202);
                Count.customScale = customScale;
                local index = this.globals.CountGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local CountGDGameLayer = resources.CountGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.COUNT_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Count, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                CountGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.CountGDGameLayerList.add_1(CountGDGameLayer);
                this.globals.CountGDInstanceGDGameLayerList.add_1(CountGDGameLayer);
                CountGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(CountGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game5CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game5CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game5CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game5CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game5CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game5CreateInstance);
            if (!("GD0Game5CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game5CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game5CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game5CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game5CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game5CreateInstance);
        ::jstatic["GD0Game5CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game5CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game5CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game5CreateInstance);
        if ((::GD0Game5CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game5CreateInstance.staticSet_instance(::GD0Game5CreateInstance().jinit_GD0Game5CreateInstance_0());
        }
        return ::GD0Game5CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game5CreateInstance_0() {
        if (::GD0Game5CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game5CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game5CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 89;
                local height = 20;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local ScoreNUMX = ::jd2i(tempX);
                local ScoreNUMY = ::jd2i(tempY);
                if ((this.globals.ScoreNUMGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.ScoreNUMGDGameLayerList.ensureCapacity_1(1);
                }
                local ScoreNUM = this.gdObjectsFactory.ScoreNUMGDObjectFactory.get_3(width, height, this.globals.SCORENUM_OBJECT_NAME);
                ScoreNUM.set_4(::StringUtil.getInstance_0().EMPTY_STRING, ScoreNUMX, ScoreNUMY, 202);
                ScoreNUM.customScale = customScale;
                local index = this.globals.ScoreNUMGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local ScoreNUMGDGameLayer = resources.ScoreNUMGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.SCORENUM_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), ScoreNUM, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                ScoreNUMGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.ScoreNUMGDGameLayerList.add_1(ScoreNUMGDGameLayer);
                this.globals.ScoreNUMGDInstanceGDGameLayerList.add_1(ScoreNUMGDGameLayer);
                ScoreNUMGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(ScoreNUMGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game6CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game6CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game6CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game6CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game6CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game6CreateInstance);
            if (!("GD0Game6CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game6CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game6CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game6CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game6CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game6CreateInstance);
        ::jstatic["GD0Game6CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game6CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game6CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game6CreateInstance);
        if ((::GD0Game6CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game6CreateInstance.staticSet_instance(::GD0Game6CreateInstance().jinit_GD0Game6CreateInstance_0());
        }
        return ::GD0Game6CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game6CreateInstance_0() {
        if (::GD0Game6CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game6CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game6CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.ScoreTEXTRectangle.getWidth_0();
                local height = imageResources.ScoreTEXTRectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local ScoreTEXTX = ::jd2i(tempX);
                local ScoreTEXTY = ::jd2i(tempY);
                if ((this.globals.ScoreTEXTGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.ScoreTEXTGDGameLayerList.ensureCapacity_1(1);
                }
                local ScoreTEXT = this.gdObjectsFactory.ScoreTEXTGDObjectFactory.get_3(width, height, this.globals.SCORETEXT_OBJECT_NAME);
                ScoreTEXT.set_4(::StringUtil.getInstance_0().EMPTY_STRING, ScoreTEXTX, ScoreTEXTY, 202);
                ScoreTEXT.customScale = customScale;
                local index = this.globals.ScoreTEXTGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local ScoreTEXTGDGameLayer = resources.ScoreTEXTGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.SCORETEXT_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), ScoreTEXT, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                ScoreTEXTGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.ScoreTEXTGDGameLayerList.add_1(ScoreTEXTGDGameLayer);
                this.globals.ScoreTEXTGDInstanceGDGameLayerList.add_1(ScoreTEXTGDGameLayer);
                ScoreTEXTGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(ScoreTEXTGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game7CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game7CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game7CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game7CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game7CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game7CreateInstance);
            if (!("GD0Game7CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game7CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game7CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game7CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game7CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game7CreateInstance);
        ::jstatic["GD0Game7CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game7CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game7CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game7CreateInstance);
        if ((::GD0Game7CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game7CreateInstance.staticSet_instance(::GD0Game7CreateInstance().jinit_GD0Game7CreateInstance_0());
        }
        return ::GD0Game7CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game7CreateInstance_0() {
        if (::GD0Game7CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game7CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game7CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.BombTextNUMRectangle.getWidth_0();
                local height = imageResources.BombTextNUMRectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local BombTextNUMX = ::jd2i(tempX);
                local BombTextNUMY = ::jd2i(tempY);
                if ((this.globals.BombTextNUMGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.BombTextNUMGDGameLayerList.ensureCapacity_1(1);
                }
                local BombTextNUM = this.gdObjectsFactory.BombTextNUMGDObjectFactory.get_3(width, height, this.globals.BOMBTEXTNUM_OBJECT_NAME);
                BombTextNUM.set_4(::StringUtil.getInstance_0().EMPTY_STRING, BombTextNUMX, BombTextNUMY, 202);
                BombTextNUM.customScale = customScale;
                local index = this.globals.BombTextNUMGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local BombTextNUMGDGameLayer = resources.BombTextNUMGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BOMBTEXTNUM_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), BombTextNUM, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                BombTextNUMGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.BombTextNUMGDGameLayerList.add_1(BombTextNUMGDGameLayer);
                this.globals.BombTextNUMGDInstanceGDGameLayerList.add_1(BombTextNUMGDGameLayer);
                BombTextNUMGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(BombTextNUMGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0Game8CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0Game8CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0Game8CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0Game8CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD0GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0Game8CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0Game8CreateInstance);
            if (!("GD0Game8CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0Game8CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0Game8CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0Game8CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0Game8CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game8CreateInstance);
        ::jstatic["GD0Game8CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0Game8CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0Game8CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game8CreateInstance);
        if ((::GD0Game8CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0Game8CreateInstance.staticSet_instance(::GD0Game8CreateInstance().jinit_GD0Game8CreateInstance_0());
        }
        return ::GD0Game8CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0Game8CreateInstance_0() {
        if (::GD0Game8CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0Game8CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0Game8CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD0LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::jtofloat(1.0);
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 1000;
                local height = 600;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(::jtofloat(::jint(-35)) * baseLayerScale);
                local tempY = ::jtofloat(::jtofloat(::jint(-32)) * baseLayerScale);
                local BackgroundX = ::jd2i(tempX);
                local BackgroundY = ::jd2i(tempY);
                if ((this.globals.BackgroundGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.BackgroundGDGameLayerList.ensureCapacity_1(1);
                }
                local Background = this.gdObjectsFactory.BackgroundGDObjectFactory.get_3(width, height, this.globals.BACKGROUND_OBJECT_NAME);
                Background.set_4(::StringUtil.getInstance_0().EMPTY_STRING, BackgroundX, BackgroundY, 0);
                Background.customScale = customScale;
                local index = this.globals.BackgroundGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local BackgroundGDGameLayer = resources.BackgroundGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BACKGROUND_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Background, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                BackgroundGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.BackgroundGDGameLayerList.add_1(BackgroundGDGameLayer);
                this.globals.BackgroundGDInstanceGDGameLayerList.add_1(BackgroundGDGameLayer);
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(BackgroundGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Title
::GD1Game0CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD1Game0CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Game0CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD1Game0CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1Game0CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD1Game0CreateInstance);
            if (!("GD1Game0CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD1Game0CreateInstance.instance"] &lt;- null;
                ::jstatic["GD1Game0CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Game0CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Game0CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game0CreateInstance);
        ::jstatic["GD1Game0CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Game0CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Game0CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game0CreateInstance);
        if ((::GD1Game0CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Game0CreateInstance.staticSet_instance(::GD1Game0CreateInstance().jinit_GD1Game0CreateInstance_0());
        }
        return ::GD1Game0CreateInstance.staticGet_instance();
    }
    

    function jinit_GD1Game0CreateInstance_0() {
        if (::GD1Game0CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game0CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Game0CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 339;
                local height = 40;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local TitleX = ::jd2i(tempX);
                local TitleY = ::jd2i(tempY);
                if ((this.globals.TitleGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.TitleGDGameLayerList.ensureCapacity_1(1);
                }
                local Title = this.gdObjectsFactory.TitleGDObjectFactory.get_3(width, height, this.globals.TITLE_OBJECT_NAME);
                Title.set_4(::StringUtil.getInstance_0().EMPTY_STRING, TitleX, TitleY, 201);
                Title.customScale = customScale;
                local index = this.globals.TitleGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local TitleGDGameLayer = resources.TitleGDGameLayerFactory.create_6(1, ::jcall(stringBuilder.append_1(this.globals.TITLE_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Title, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                TitleGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.TitleGDGameLayerList.add_1(TitleGDGameLayer);
                this.globals.TitleGDInstanceGDGameLayerList.add_1(TitleGDGameLayer);
                TitleGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(TitleGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Title
::GD1Game1CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD1Game1CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Game1CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD1Game1CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1Game1CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD1Game1CreateInstance);
            if (!("GD1Game1CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD1Game1CreateInstance.instance"] &lt;- null;
                ::jstatic["GD1Game1CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Game1CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Game1CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game1CreateInstance);
        ::jstatic["GD1Game1CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Game1CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Game1CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game1CreateInstance);
        if ((::GD1Game1CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Game1CreateInstance.staticSet_instance(::GD1Game1CreateInstance().jinit_GD1Game1CreateInstance_0());
        }
        return ::GD1Game1CreateInstance.staticGet_instance();
    }
    

    function jinit_GD1Game1CreateInstance_0() {
        if (::GD1Game1CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game1CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Game1CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.Instruction2Rectangle.getWidth_0();
                local height = imageResources.Instruction2Rectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local Instruction2X = ::jd2i(tempX);
                local Instruction2Y = ::jd2i(tempY);
                if ((this.globals.Instruction2GDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.Instruction2GDGameLayerList.ensureCapacity_1(1);
                }
                local Instruction2 = this.gdObjectsFactory.Instruction2GDObjectFactory.get_3(width, height, this.globals.INSTRUCTION2_OBJECT_NAME);
                Instruction2.set_4(::StringUtil.getInstance_0().EMPTY_STRING, Instruction2X, Instruction2Y, 202);
                Instruction2.customScale = customScale;
                local index = this.globals.Instruction2GDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local Instruction2GDGameLayer = resources.Instruction2GDGameLayerFactory.create_6(1, ::jcall(stringBuilder.append_1(this.globals.INSTRUCTION2_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Instruction2, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                Instruction2GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.Instruction2GDGameLayerList.add_1(Instruction2GDGameLayer);
                this.globals.Instruction2GDInstanceGDGameLayerList.add_1(Instruction2GDGameLayer);
                Instruction2GDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(Instruction2GDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Title
::GD1Game2CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD1Game2CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Game2CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD1Game2CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1Game2CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD1Game2CreateInstance);
            if (!("GD1Game2CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD1Game2CreateInstance.instance"] &lt;- null;
                ::jstatic["GD1Game2CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Game2CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Game2CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game2CreateInstance);
        ::jstatic["GD1Game2CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Game2CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Game2CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game2CreateInstance);
        if ((::GD1Game2CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Game2CreateInstance.staticSet_instance(::GD1Game2CreateInstance().jinit_GD1Game2CreateInstance_0());
        }
        return ::GD1Game2CreateInstance.staticGet_instance();
    }
    

    function jinit_GD1Game2CreateInstance_0() {
        if (::GD1Game2CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game2CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Game2CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = 1077;
                local height = 557;
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(::jtofloat(::jint(-15)) * baseLayerScale);
                local tempY = ::jtofloat(::jtofloat(::jint(-14)) * baseLayerScale);
                local BackgroundX = ::jd2i(tempX);
                local BackgroundY = ::jd2i(tempY);
                if ((this.globals.BackgroundGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.BackgroundGDGameLayerList.ensureCapacity_1(1);
                }
                local Background = this.gdObjectsFactory.BackgroundGDObjectFactory.get_3(width, height, this.globals.BACKGROUND_OBJECT_NAME);
                Background.set_4(::StringUtil.getInstance_0().EMPTY_STRING, BackgroundX, BackgroundY, 197);
                Background.customScale = customScale;
                local index = this.globals.BackgroundGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local BackgroundGDGameLayer = resources.BackgroundGDGameLayerFactory.create_6(1, ::jcall(stringBuilder.append_1(this.globals.BACKGROUND_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Background, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                BackgroundGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.BackgroundGDGameLayerList.add_1(BackgroundGDGameLayer);
                this.globals.BackgroundGDInstanceGDGameLayerList.add_1(BackgroundGDGameLayer);
                BackgroundGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(BackgroundGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Title
::GD1Game3CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD1Game3CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Game3CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD1Game3CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1Game3CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD1Game3CreateInstance);
            if (!("GD1Game3CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD1Game3CreateInstance.instance"] &lt;- null;
                ::jstatic["GD1Game3CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Game3CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Game3CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game3CreateInstance);
        ::jstatic["GD1Game3CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Game3CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Game3CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game3CreateInstance);
        if ((::GD1Game3CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Game3CreateInstance.staticSet_instance(::GD1Game3CreateInstance().jinit_GD1Game3CreateInstance_0());
        }
        return ::GD1Game3CreateInstance.staticGet_instance();
    }
    

    function jinit_GD1Game3CreateInstance_0() {
        if (::GD1Game3CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game3CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Game3CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.Instruction1Rectangle.getWidth_0();
                local height = imageResources.Instruction1Rectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local Instruction1X = ::jd2i(tempX);
                local Instruction1Y = ::jd2i(tempY);
                if ((this.globals.Instruction1GDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.Instruction1GDGameLayerList.ensureCapacity_1(1);
                }
                local Instruction1 = this.gdObjectsFactory.Instruction1GDObjectFactory.get_3(width, height, this.globals.INSTRUCTION1_OBJECT_NAME);
                Instruction1.set_4(::StringUtil.getInstance_0().EMPTY_STRING, Instruction1X, Instruction1Y, 204);
                Instruction1.customScale = customScale;
                local index = this.globals.Instruction1GDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local Instruction1GDGameLayer = resources.Instruction1GDGameLayerFactory.create_6(1, ::jcall(stringBuilder.append_1(this.globals.INSTRUCTION1_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Instruction1, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                Instruction1GDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.Instruction1GDGameLayerList.add_1(Instruction1GDGameLayer);
                this.globals.Instruction1GDInstanceGDGameLayerList.add_1(Instruction1GDGameLayer);
                Instruction1GDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(Instruction1GDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Title
::GD1Game4CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD1Game4CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1Game4CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD1Game4CreateInstance() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.stringUtil = ::StringUtil.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.arrayUtil = ::ArrayUtil.getInstance_0();
        this.gdUtil = ::GDUtil.getInstance_0();
        this.gameGlobals = ::GDGameGlobals.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.gdObjectsFactory = ::GD1GDObjectsFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1Game4CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD1Game4CreateInstance);
            if (!("GD1Game4CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD1Game4CreateInstance.instance"] &lt;- null;
                ::jstatic["GD1Game4CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1Game4CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1Game4CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game4CreateInstance);
        ::jstatic["GD1Game4CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1Game4CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1Game4CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game4CreateInstance);
        if ((::GD1Game4CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1Game4CreateInstance.staticSet_instance(::GD1Game4CreateInstance().jinit_GD1Game4CreateInstance_0());
        }
        return ::GD1Game4CreateInstance.staticGet_instance();
    }
    

    function jinit_GD1Game4CreateInstance_0() {
        if (::GD1Game4CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD1Game4CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1Game4CreateInstance();
        return this;
    }
    

    function init_2(imageResources, resources) {
        try {
            local scale = ::GD1LayoutUtil.getInstance_0().scale;
            local scaleLayout = 1;
            local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
            local baseLayerScale = scale;
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local allBinaryGameLayerManager = abToGBUtil.allBinaryGameLayerManager;
            if (true) {
                local width = imageResources.Instruction1bRectangle.getWidth_0();
                local height = imageResources.Instruction1bRectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local Instruction1bX = ::jd2i(tempX);
                local Instruction1bY = ::jd2i(tempY);
                if ((this.globals.Instruction1bGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.Instruction1bGDGameLayerList.ensureCapacity_1(1);
                }
                local Instruction1b = this.gdObjectsFactory.Instruction1bGDObjectFactory.get_3(width, height, this.globals.INSTRUCTION1B_OBJECT_NAME);
                Instruction1b.set_4(::StringUtil.getInstance_0().EMPTY_STRING, Instruction1bX, Instruction1bY, 205);
                Instruction1b.customScale = customScale;
                local index = this.globals.Instruction1bGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local Instruction1bGDGameLayer = resources.Instruction1bGDGameLayerFactory.create_6(1, ::jcall(stringBuilder.append_1(this.globals.INSTRUCTION1B_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Instruction1b, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                Instruction1bGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.Instruction1bGDGameLayerList.add_1(Instruction1bGDGameLayer);
                this.globals.Instruction1bGDInstanceGDGameLayerList.add_1(Instruction1bGDGameLayer);
                Instruction1bGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(Instruction1bGDGameLayer);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
