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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Layout name=Phase1
::GD0SpecialAnimationImageResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationImageResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationImageResources"];
    imageCopyUtil = null;
    imageScaleUtil = null;
    imageCache = null;
    gdResources = null;
    platformAssetManager = null;
    animationInterfaceFactoryInterfaceFactory = null;
    EnemyImageArrayList = null;
    Invader1Rectangle = null;
    Invader1ImageArray = null;
    Invader1ResourceArray = null;
    Invader2Rectangle = null;
    Invader2ImageArray = null;
    Invader2ResourceArray = null;
    Invader3Rectangle = null;
    Invader3ImageArray = null;
    Invader3ResourceArray = null;
    ShipRectangle = null;
    ShipImageArray = null;
    ShipResourceArray = null;
    BackgroundRectangle = null;
    BackgroundImageArray = null;
    BackgroundResourceArray = null;
    BulletRectangle = null;
    BulletImageArray = null;
    BulletResourceArray = null;
    LeftRectangle = null;
    LeftImageArray = null;
    LeftResourceArray = null;
    RightRectangle = null;
    RightImageArray = null;
    RightResourceArray = null;
    FireRectangle = null;
    FireImageArray = null;
    FireResourceArray = null;
    ScoreTEXTRectangle = null;
    ScoreNUMRectangle = null;
    UFORectangle = null;
    UFOImageArray = null;
    UFOResourceArray = null;
    BombRectangle = null;
    BombImageArray = null;
    BombResourceArray = null;
    CountRectangle = null;
    BombTextNUMRectangle = null;
    BaseRectangle = null;
    BaseImageArray = null;
    BaseResourceArray = null;

    function initFields_GD0SpecialAnimationImageResources() {
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.gdResources = ::GDResources.getInstance_0();
        this.platformAssetManager = ::PlatformAssetManager.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GD0SpecialAnimationResources.getInstance_0();
        this.EnemyImageArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationImageResources.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationImageResources);
            if (!("GD0SpecialAnimationImageResources.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationImageResources.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationImageResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationImageResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationImageResources);
        ::jstatic["GD0SpecialAnimationImageResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationImageResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD0SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationImageResources);
        if ((::GD0SpecialAnimationImageResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationImageResources.staticSet_instance(::GD0SpecialAnimationImageResources().jinit_GD0SpecialAnimationImageResources_0());
        }
        return ::GD0SpecialAnimationImageResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationImageResources);
        return ::GD0SpecialAnimationImageResources.staticGet_instance();
    }
    

    function getEnemyWidth_1(createIndex) {
        return ((this.EnemyImageArrayList.get_1(createIndex))[0].getWidth_0());
    }
    

    function getEnemyHeight_1(createIndex) {
        return ((this.EnemyImageArrayList.get_1(createIndex))[0].getHeight_0());
    }
    

    function Invader1Width_1(index) {
        return this.Invader1ImageArray[index].getWidth_0();
    }
    

    function Invader1Height_1(index) {
        return this.Invader1ImageArray[index].getHeight_0();
    }
    

    function Invader2Width_1(index) {
        return this.Invader2ImageArray[index].getWidth_0();
    }
    

    function Invader2Height_1(index) {
        return this.Invader2ImageArray[index].getHeight_0();
    }
    

    function Invader3Width_1(index) {
        return this.Invader3ImageArray[index].getWidth_0();
    }
    

    function Invader3Height_1(index) {
        return this.Invader3ImageArray[index].getHeight_0();
    }
    

    function ShipWidth_1(index) {
        return this.ShipImageArray[index].getWidth_0();
    }
    

    function ShipHeight_1(index) {
        return this.ShipImageArray[index].getHeight_0();
    }
    

    function BackgroundWidth_1(index) {
        return this.BackgroundImageArray[index].getWidth_0();
    }
    

    function BackgroundHeight_1(index) {
        return this.BackgroundImageArray[index].getHeight_0();
    }
    

    function BulletWidth_1(index) {
        return this.BulletImageArray[index].getWidth_0();
    }
    

    function BulletHeight_1(index) {
        return this.BulletImageArray[index].getHeight_0();
    }
    

    function LeftWidth_1(index) {
        return this.LeftImageArray[index].getWidth_0();
    }
    

    function LeftHeight_1(index) {
        return this.LeftImageArray[index].getHeight_0();
    }
    

    function RightWidth_1(index) {
        return this.RightImageArray[index].getWidth_0();
    }
    

    function RightHeight_1(index) {
        return this.RightImageArray[index].getHeight_0();
    }
    

    function FireWidth_1(index) {
        return this.FireImageArray[index].getWidth_0();
    }
    

    function FireHeight_1(index) {
        return this.FireImageArray[index].getHeight_0();
    }
    

    function UFOWidth_1(index) {
        return this.UFOImageArray[index].getWidth_0();
    }
    

    function UFOHeight_1(index) {
        return this.UFOImageArray[index].getHeight_0();
    }
    

    function BombWidth_1(index) {
        return this.BombImageArray[index].getWidth_0();
    }
    

    function BombHeight_1(index) {
        return this.BombImageArray[index].getHeight_0();
    }
    

    function BaseWidth_1(index) {
        return this.BaseImageArray[index].getWidth_0();
    }
    

    function BaseHeight_1(index) {
        return this.BaseImageArray[index].getHeight_0();
    }
    

    function jinit_GD0SpecialAnimationImageResources_0() {
        if (::GD0SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationImageResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationImageResources();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        local pointFactory = ::PointFactory.getInstance_0();
        local hashTable = this.imageCache.getHashtableP_0();
        local scale = ::GD0LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::jtofloat(1.0);
        local size = 0;
        this.Invader1ResourceArray = [this.gdResources.A18_25_SPACE_SHIPS_05];
        local Invader1Image0 = this.imageCache.getWithKey_1(this.Invader1ResourceArray[0]);
        this.Invader1ImageArray = [Invader1Image0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.INVADER1_IMAGE_ARRAY_NAME, this.Invader1ImageArray);
        this.Invader1Rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.Invader1ImageArray[0].getWidth_0(), this.Invader1ImageArray[0].getHeight_0());
        this.Invader2ResourceArray = [this.gdResources.A18_25_SPACE_SHIPS_29];
        local Invader2Image0 = this.imageCache.getWithKey_1(this.Invader2ResourceArray[0]);
        this.Invader2ImageArray = [Invader2Image0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.INVADER2_IMAGE_ARRAY_NAME, this.Invader2ImageArray);
        this.Invader2Rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.Invader2ImageArray[0].getWidth_0(), this.Invader2ImageArray[0].getHeight_0());
        this.Invader3ResourceArray = [this.gdResources.A18_25_SPACE_SHIPS_44];
        local Invader3Image0 = this.imageCache.getWithKey_1(this.Invader3ResourceArray[0]);
        this.Invader3ImageArray = [Invader3Image0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.INVADER3_IMAGE_ARRAY_NAME, this.Invader3ImageArray);
        this.Invader3Rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.Invader3ImageArray[0].getWidth_0(), this.Invader3ImageArray[0].getHeight_0());
        this.ShipResourceArray = [this.gdResources.PLAYER_18_25_SPACE_SHIPS_46];
        local ShipImage0 = this.imageCache.getWithKey_1(this.ShipResourceArray[0]);
        this.ShipImageArray = [ShipImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.SHIP_IMAGE_ARRAY_NAME, this.ShipImageArray);
        this.ShipRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.ShipImageArray[0].getWidth_0(), this.ShipImageArray[0].getHeight_0());
        this.BackgroundResourceArray = [this.gdResources.BG_2];
        local BackgroundImage0 = this.imageCache.getWithKey_1(this.BackgroundResourceArray[0]);
        this.BackgroundImageArray = [BackgroundImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray);
        this.BackgroundRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.BackgroundImageArray[0].getWidth_0(), this.BackgroundImageArray[0].getHeight_0());
        this.BulletResourceArray = [this.gdResources.LASER];
        local BulletImage0 = this.imageCache.getWithKey_1(this.BulletResourceArray[0]);
        this.BulletImageArray = [BulletImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.BULLET_IMAGE_ARRAY_NAME, this.BulletImageArray);
        this.BulletRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.BulletImageArray[0].getWidth_0(), this.BulletImageArray[0].getHeight_0());
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        this.LeftResourceArray = [this.gdResources.LEFT];
        local LeftImage0 = this.imageCache.getWithKey_1(this.LeftResourceArray[0]);
        this.LeftImageArray = [LeftImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.LEFT_IMAGE_ARRAY_NAME, this.LeftImageArray);
        this.LeftRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.LeftImageArray[0].getWidth_0(), this.LeftImageArray[0].getHeight_0());
        this.RightResourceArray = [this.gdResources.RIGHT];
        local RightImage0 = this.imageCache.getWithKey_1(this.RightResourceArray[0]);
        this.RightImageArray = [RightImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.RIGHT_IMAGE_ARRAY_NAME, this.RightImageArray);
        this.RightRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.RightImageArray[0].getWidth_0(), this.RightImageArray[0].getHeight_0());
        this.FireResourceArray = [this.gdResources.FIRE];
        local FireImage0 = this.imageCache.getWithKey_1(this.FireResourceArray[0]);
        this.FireImageArray = [FireImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.FIRE_IMAGE_ARRAY_NAME, this.FireImageArray);
        this.FireRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.FireImageArray[0].getWidth_0(), this.FireImageArray[0].getHeight_0());
        this.ScoreTEXTRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.ScoreNUMRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.UFOResourceArray = [this.gdResources.SPACESTATION_002];
        local UFOImage0 = this.imageCache.getWithKey_1(this.UFOResourceArray[0]);
        this.UFOImageArray = [UFOImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.UFO_IMAGE_ARRAY_NAME, this.UFOImageArray);
        this.UFORectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.UFOImageArray[0].getWidth_0(), this.UFOImageArray[0].getHeight_0());
        this.BombResourceArray = [this.gdResources.BOMB];
        local BombImage0 = this.imageCache.getWithKey_1(this.BombResourceArray[0]);
        this.BombImageArray = [BombImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.BOMB_IMAGE_ARRAY_NAME, this.BombImageArray);
        this.BombRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.BombImageArray[0].getWidth_0(), this.BombImageArray[0].getHeight_0());
        this.CountRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.BombTextNUMRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.BaseResourceArray = [this.gdResources.BASE];
        local BaseImage0 = this.imageCache.getWithKey_1(this.BaseResourceArray[0]);
        this.BaseImageArray = [BaseImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.BASE_IMAGE_ARRAY_NAME, this.BaseImageArray);
        this.BaseRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.BaseImageArray[0].getWidth_0(), this.BaseImageArray[0].getHeight_0());
        this.EnemyImageArrayList.add_1(this.Invader1ImageArray);
        this.EnemyImageArrayList.add_1(this.Invader2ImageArray);
        this.EnemyImageArrayList.add_1(this.Invader3ImageArray);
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

<xsl:template name="fragment2">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//Layout name=Title
::GD1SpecialAnimationImageResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationImageResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationImageResources"];
    imageCopyUtil = null;
    imageScaleUtil = null;
    imageCache = null;
    gdResources = null;
    platformAssetManager = null;
    animationInterfaceFactoryInterfaceFactory = null;
    BackgroundRectangle = null;
    BackgroundImageArray = null;
    BackgroundResourceArray = null;
    TitleRectangle = null;
    Instruction1Rectangle = null;
    Instruction2Rectangle = null;
    Instruction1bRectangle = null;

    function initFields_GD1SpecialAnimationImageResources() {
        this.imageCopyUtil = ::ImageCopyUtil.getInstance_0();
        this.imageScaleUtil = ::ImageScaleUtil.getInstance_0();
        this.imageCache = ::ImageCacheFactory.getInstance_0();
        this.gdResources = ::GDResources.getInstance_0();
        this.platformAssetManager = ::PlatformAssetManager.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GD1SpecialAnimationResources.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationImageResources.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationImageResources);
            if (!("GD1SpecialAnimationImageResources.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationImageResources.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationImageResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationImageResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationImageResources);
        ::jstatic["GD1SpecialAnimationImageResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationImageResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD1SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationImageResources);
        if ((::GD1SpecialAnimationImageResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationImageResources.staticSet_instance(::GD1SpecialAnimationImageResources().jinit_GD1SpecialAnimationImageResources_0());
        }
        return ::GD1SpecialAnimationImageResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationImageResources);
        return ::GD1SpecialAnimationImageResources.staticGet_instance();
    }
    

    function BackgroundWidth_1(index) {
        return this.BackgroundImageArray[index].getWidth_0();
    }
    

    function BackgroundHeight_1(index) {
        return this.BackgroundImageArray[index].getHeight_0();
    }
    

    function jinit_GD1SpecialAnimationImageResources_0() {
        if (::GD1SpecialAnimationImageResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationImageResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationImageResources();
        this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        local pointFactory = ::PointFactory.getInstance_0();
        local hashTable = this.imageCache.getHashtableP_0();
        local scale = ::GD1LayoutUtil.getInstance_0().scale;
        local scaleLayout = 1;
        local scaleTouchButtons = ::GDConfig.getInstance_0().getGameScale_3(::jtofloat(1.0), ::jtofloat(1.0), ::jtofloat(1.0));
        local size = 0;
        this.BackgroundResourceArray = [this.gdResources.BG_2];
        local BackgroundImage0 = this.imageCache.getWithKey_1(this.BackgroundResourceArray[0]);
        this.BackgroundImageArray = [BackgroundImage0];
        hashTable.put_2(this.animationInterfaceFactoryInterfaceFactory.BACKGROUND_IMAGE_ARRAY_NAME, this.BackgroundImageArray);
        this.BackgroundRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, this.BackgroundImageArray[0].getWidth_0(), this.BackgroundImageArray[0].getHeight_0());
        this.TitleRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.Instruction1Rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.Instruction2Rectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
        this.Instruction1bRectangle = ::Rectangle().jinit_Rectangle_3(pointFactory.ZERO_ZERO, 0, 0);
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
