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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

//Layout name=Phase1
::GD0GameSoundsFactory &lt;- class(::JObject) {
    static jclassname = "GD0GameSoundsFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0GameSoundsFactory"];
    logUtil = null;
    commonStrings = null;
    soundList = null;

    function initFields_GD0GameSoundsFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.soundList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::GD0GameSoundsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GD0GameSoundsFactory);
            if (!("GD0GameSoundsFactory.instance" in ::jstatic)) {
                ::jstatic["GD0GameSoundsFactory.instance"] &lt;- null;
                ::jstatic["GD0GameSoundsFactory.instance"] &lt;- ::GD0GameSoundsFactory().jinit_GD0GameSoundsFactory_0();
            }
        }
        return ::jstatic["GD0GameSoundsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0GameSoundsFactory.jclinitstate[0] != 3) ::jclinit(::GD0GameSoundsFactory);
        ::jstatic["GD0GameSoundsFactory.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0GameSoundsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GD0GameSoundsFactory.staticGet_instance();
    }
    

    function jinit_GD0GameSoundsFactory_0() {
        if (::GD0GameSoundsFactory.jclinitstate[0] != 3) ::jclinit(::GD0GameSoundsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD0GameSoundsFactory();
        try {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
            this.soundList.add_1(::GDLowrandomSound.getInstance_0());
            this.soundList.add_1(::GDLaserretro004Sound.getInstance_0());
            this.soundList.add_1(::GDBombLaserretro003Sound.getInstance_0());
            this.soundList.add_1(::GDTwotone2Sound.getInstance_0());
            this.soundList.add_1(::GDRetroExplosionShort07Sound.getInstance_0());
            this.soundList.add_1(::GDRetroExplosionShort08Sound.getInstance_0());
            this.soundList.add_1(::GDRetroExplosionShort10Sound.getInstance_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
// package org.allbinary.media.audio

//Layout name=Title
::GD1GameSoundsFactory &lt;- class(::JObject) {
    static jclassname = "GD1GameSoundsFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1GameSoundsFactory"];
    logUtil = null;
    commonStrings = null;
    soundList = null;

    function initFields_GD1GameSoundsFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.soundList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::GD1GameSoundsFactory.jclinitstate[0] != 3) {
            ::jclinit(::GD1GameSoundsFactory);
            if (!("GD1GameSoundsFactory.instance" in ::jstatic)) {
                ::jstatic["GD1GameSoundsFactory.instance"] &lt;- null;
                ::jstatic["GD1GameSoundsFactory.instance"] &lt;- ::GD1GameSoundsFactory().jinit_GD1GameSoundsFactory_0();
            }
        }
        return ::jstatic["GD1GameSoundsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1GameSoundsFactory.jclinitstate[0] != 3) ::jclinit(::GD1GameSoundsFactory);
        ::jstatic["GD1GameSoundsFactory.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1GameSoundsFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GD1GameSoundsFactory.staticGet_instance();
    }
    

    function jinit_GD1GameSoundsFactory_0() {
        if (::GD1GameSoundsFactory.jclinitstate[0] != 3) ::jclinit(::GD1GameSoundsFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GD1GameSoundsFactory();
        try {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
