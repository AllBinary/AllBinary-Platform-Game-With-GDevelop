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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Layout name=Phase1
::GD0SpecialAnimationTouchImageResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationTouchImageResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationTouchImageResources"];
    imageCopyUtil = null;
    imageScaleUtil = null;
    imageCache = null;
    gdResources = null;
    animationInterfaceFactoryInterfaceFactory = null;

    function initFields_GD0SpecialAnimationTouchImageResources() {
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.gdResources = ::GDResources.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GD0SpecialAnimationResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationTouchImageResources.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationTouchImageResources);
            if (!("GD0SpecialAnimationTouchImageResources.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationTouchImageResources.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationTouchImageResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationTouchImageResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationTouchImageResources);
        ::jstatic["GD0SpecialAnimationTouchImageResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationTouchImageResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD0SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationTouchImageResources);
        if ((::GD0SpecialAnimationTouchImageResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationTouchImageResources.staticSet_instance(::GD0SpecialAnimationTouchImageResources().jinit_GD0SpecialAnimationTouchImageResources_0());
        }
        return ::GD0SpecialAnimationTouchImageResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationTouchImageResources);
        return ::GD0SpecialAnimationTouchImageResources.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationTouchImageResources_0() {
        if (::GD0SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationTouchImageResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationTouchImageResources();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        local pointFactory = ::PointFactory.getInstance_0();
        local hashTable = this.imageCache.getHashtableP_0();
        local scale = ::GD0LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::jtofloat(1.0);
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

<xsl:template name="fragment1">
<xsl:text>/*
 *instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Layout name=Title
::GD1SpecialAnimationTouchImageResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationTouchImageResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationTouchImageResources"];
    imageCopyUtil = null;
    imageScaleUtil = null;
    imageCache = null;
    gdResources = null;
    animationInterfaceFactoryInterfaceFactory = null;

    function initFields_GD1SpecialAnimationTouchImageResources() {
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.gdResources = ::GDResources.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GD1SpecialAnimationResources.getInstance_0();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationTouchImageResources.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationTouchImageResources);
            if (!("GD1SpecialAnimationTouchImageResources.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationTouchImageResources.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationTouchImageResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationTouchImageResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationTouchImageResources);
        ::jstatic["GD1SpecialAnimationTouchImageResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationTouchImageResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD1SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationTouchImageResources);
        if ((::GD1SpecialAnimationTouchImageResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationTouchImageResources.staticSet_instance(::GD1SpecialAnimationTouchImageResources().jinit_GD1SpecialAnimationTouchImageResources_0());
        }
        return ::GD1SpecialAnimationTouchImageResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationTouchImageResources);
        return ::GD1SpecialAnimationTouchImageResources.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationTouchImageResources_0() {
        if (::GD1SpecialAnimationTouchImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationTouchImageResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationTouchImageResources();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        local pointFactory = ::PointFactory.getInstance_0();
        local hashTable = this.imageCache.getHashtableP_0();
        local scale = ::GD1LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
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
