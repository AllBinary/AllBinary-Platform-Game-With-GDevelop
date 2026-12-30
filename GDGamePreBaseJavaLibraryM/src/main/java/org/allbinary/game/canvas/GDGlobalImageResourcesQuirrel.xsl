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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
::GDGlobalSpecialAnimationImageResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GDGlobalSpecialAnimationImageResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GDGlobalSpecialAnimationImageResources"];
    imageCopyUtil = null;
    imageScaleUtil = null;
    imageCache = null;
    gdResources = null;
    animationInterfaceFactoryInterfaceFactory = null;
    platformAssetManager = null;

    function initFields_GDGlobalSpecialAnimationImageResources() {
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.gdResources = ::GDResources.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GDGlobalSpecialAnimationResources.getInstance_0();
        this.platformAssetManager = ::PlatformAssetManager.getInstance_0();
    }
    function staticGet_instance() {
        if (::GDGlobalSpecialAnimationImageResources.jclinitstate[0] != 3) {
            ::jclinit(::GDGlobalSpecialAnimationImageResources);
            if (!("GDGlobalSpecialAnimationImageResources.instance" in ::jstatic)) {
                ::jstatic["GDGlobalSpecialAnimationImageResources.instance"] &lt;- null;
                ::jstatic["GDGlobalSpecialAnimationImageResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GDGlobalSpecialAnimationImageResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GDGlobalSpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalSpecialAnimationImageResources);
        ::jstatic["GDGlobalSpecialAnimationImageResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GDGlobalSpecialAnimationImageResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GDGlobalSpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalSpecialAnimationImageResources);
        if ((::GDGlobalSpecialAnimationImageResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GDGlobalSpecialAnimationImageResources.staticSet_instance(::GDGlobalSpecialAnimationImageResources().jinit_GDGlobalSpecialAnimationImageResources_0());
        }
        return ::GDGlobalSpecialAnimationImageResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GDGlobalSpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalSpecialAnimationImageResources);
        return ::GDGlobalSpecialAnimationImageResources.staticGet_instance();
    }
    

    function jinit_GDGlobalSpecialAnimationImageResources_0() {
        if (::GDGlobalSpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GDGlobalSpecialAnimationImageResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GDGlobalSpecialAnimationImageResources();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        local pointFactory = ::PointFactory.getInstance_0();
        local hashTable = this.imageCache.getHashtableP_0();
        local scale = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        local size = 0;
        return this;
    }
    

    function validateSprites_3(name, resourceArray, imageArray) {
        local commonSeps = ::CommonSeps.getInstance_0();
        local size = imageArray.len();
        local image = null;
        for (local index = 0; (index &lt; size); index++) {
            image = imageArray[index];
            if (((image.getWidth_0() &gt; image.getHeight_0()) &amp;&amp; ((image.getWidth_0() % image.getHeight_0()) != 0))) {
                this.logUtil.put_4(::jcall(::StringMaker().jinit_StringMaker_0().appendint_1(index).append_1(name).appendint_1(image.getWidth_0()).append_1(commonSeps.COLON).appendint_1(image.getHeight_0()), "toString_0"), this, this.commonStrings.PROCESS, ::Exception().jinit_Exception_0());
            }
        }
    }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
