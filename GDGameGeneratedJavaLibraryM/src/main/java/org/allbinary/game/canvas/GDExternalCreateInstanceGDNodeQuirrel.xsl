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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//CreateInstance name=Phase1
::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance &lt;- class(::JObject) {
    static jclassname = "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance"];
    logUtil = null;
    commonStrings = null;
    stringUtil = null;
    nullUtil = null;
    arrayUtil = null;
    gdUtil = null;
    gameGlobals = null;
    globals = null;
    gdObjectsFactory = null;

    function initFields_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance() {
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
        if (::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitstate[0] != 3) {
            ::jclinit(::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
            if (!("GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance" in ::jstatic)) {
                ::jstatic["GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance"] &lt;- null;
                ::jstatic["GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
        ::jstatic["GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
        if ((::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.staticSet_instance(::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance().jinit_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_0());
        }
        return ::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.staticGet_instance();
    }
    

    function jinit_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_0() {
        if (::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitstate[0] != 3) ::jclinit(::GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance();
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
                local width = imageResources.BaseRectangle.getWidth_0();
                local height = imageResources.BaseRectangle.getHeight_0();
                local customScale = ::jtofloat(1.0);
                local tempX = ::jtofloat(</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0 * baseLayerScale);
                local tempY = ::jtofloat(</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0 * baseLayerScale);
                local BaseX = ::jd2i(tempX);
                local BaseY = ::jd2i(tempY);
                if ((this.globals.BaseGDGameLayerList.objectArray == this.nullUtil.NULL_OBJECT_ARRAY)) {
                    this.globals.BaseGDGameLayerList.ensureCapacity_1(1);
                }
                local Base = this.gdObjectsFactory.BaseGDObjectFactory.get_3(width, height, this.globals.BASE_OBJECT_NAME);
                Base.set_4(::StringUtil.getInstance_0().EMPTY_STRING, BaseX, BaseY, 201);
                Base.customScale = customScale;
                local index = this.globals.BaseGDGameLayerList.size_0();
                local stringBuilder = ::StringMaker().jinit_StringMaker_0();
                local BaseGDGameLayer = resources.BaseGDGameLayerFactory.create_6(0, ::jcall(stringBuilder.append_1(this.globals.BASE_OBJECT_NAME).append_1(::CommonSeps.getInstance_0().UNDERSCORE).appendint_1(index), "toString_0"), Base, scale, scale, ::GDConditionWithGroupActions.staticGet_NULL_GD_CONDITION_WITH_GROUP_ACTIONS());
                BaseGDGameLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager);
                this.globals.BaseGDGameLayerList.add_1(BaseGDGameLayer);
                this.globals.BaseGDInstanceGDGameLayerList.add_1(BaseGDGameLayer);
                BaseGDGameLayer.updateGDObject_1(this.gdUtil.globalsGameTickTimeDelayHelper.timeDelta);
                allBinaryGameLayerManager.insert_1(BaseGDGameLayer);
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
