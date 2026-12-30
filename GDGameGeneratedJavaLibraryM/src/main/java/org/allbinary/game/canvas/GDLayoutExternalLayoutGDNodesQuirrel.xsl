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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalLayoutGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalEvent name=Phase1
::GD0SpecialAnimationExternalLayoutGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationExternalLayoutGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationExternalLayoutGDNodes"];
    globals = null;
    layoutNameList = null;
    layoutGDNodeList = null;

    function initFields_GD0SpecialAnimationExternalLayoutGDNodes() {
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.layoutNameList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.layoutGDNodeList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationExternalLayoutGDNodes);
            if (!("GD0SpecialAnimationExternalLayoutGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationExternalLayoutGDNodes.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationExternalLayoutGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationExternalLayoutGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalLayoutGDNodes);
        ::jstatic["GD0SpecialAnimationExternalLayoutGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationExternalLayoutGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalLayoutGDNodes);
        if ((::GD0SpecialAnimationExternalLayoutGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationExternalLayoutGDNodes.staticSet_instance(::GD0SpecialAnimationExternalLayoutGDNodes().jinit_GD0SpecialAnimationExternalLayoutGDNodes_0());
        }
        return ::GD0SpecialAnimationExternalLayoutGDNodes.staticGet_instance();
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
    

    function createSpecialAnimationGDResources_0() {
        try {
            return ::GD0SpecialAnimationGDResources.getInstanceOrCreate_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught1;
            }
        }
        return null;
    }
    

    function jinit_GD0SpecialAnimationExternalLayoutGDNodes_0() {
        if (::GD0SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationExternalLayoutGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationExternalLayoutGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local imageResources = this.createSpecialAnimationImageResources_0();
            local resources = this.createSpecialAnimationGDResources_0();
            ::GD0Game0ExternalLinkLayoutGDNode.getInstance_0().init_2(imageResources, resources);
            this.layoutNameList.add_1("LandscapeBases");
            this.layoutGDNodeList.add_1(this.globals.LandscapeBasesGDNode);
            ::GD0Game1ExternalLinkLayoutGDNode.getInstance_0().init_2(imageResources, resources);
            this.layoutNameList.add_1("PortraitBases");
            this.layoutGDNodeList.add_1(this.globals.PortraitBasesGDNode);
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught2;
            }
        }
        return this;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutExternalEvent name=Title
::GD1SpecialAnimationExternalLayoutGDNodes &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationExternalLayoutGDNodes";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationExternalLayoutGDNodes"];
    globals = null;
    layoutNameList = null;
    layoutGDNodeList = null;

    function initFields_GD1SpecialAnimationExternalLayoutGDNodes() {
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.layoutNameList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.layoutGDNodeList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationExternalLayoutGDNodes);
            if (!("GD1SpecialAnimationExternalLayoutGDNodes.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationExternalLayoutGDNodes.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationExternalLayoutGDNodes.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationExternalLayoutGDNodes.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalLayoutGDNodes);
        ::jstatic["GD1SpecialAnimationExternalLayoutGDNodes.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationExternalLayoutGDNodes, ["instance"]);
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalLayoutGDNodes);
        if ((::GD1SpecialAnimationExternalLayoutGDNodes.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationExternalLayoutGDNodes.staticSet_instance(::GD1SpecialAnimationExternalLayoutGDNodes().jinit_GD1SpecialAnimationExternalLayoutGDNodes_0());
        }
        return ::GD1SpecialAnimationExternalLayoutGDNodes.staticGet_instance();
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
    

    function createSpecialAnimationGDResources_0() {
        try {
            return ::GD1SpecialAnimationGDResources.getInstanceOrCreate_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught1;
            }
        }
        return null;
    }
    

    function jinit_GD1SpecialAnimationExternalLayoutGDNodes_0() {
        if (::GD1SpecialAnimationExternalLayoutGDNodes.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationExternalLayoutGDNodes);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationExternalLayoutGDNodes();
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            local imageResources = this.createSpecialAnimationImageResources_0();
            local resources = this.createSpecialAnimationGDResources_0();
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught2;
            }
        }
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
