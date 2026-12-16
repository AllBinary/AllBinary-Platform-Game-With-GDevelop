<?xml version="1.0" encoding="UTF-8"?>
<!-- AllBinary Open License Version 1. Copyright (c) 2011 AllBinary. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
    <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

    <xsl:template name="lazyJ2seFactory">
        <xsl:param name="layout" select="'Global'"/>
        <xsl:param name="touch" select="false()"/>
        <xsl:variable name="global" select="$layout = 'Global'"/>
        <xsl:variable name="id"><xsl:if test="not($global)"><xsl:value-of select="$layout"/></xsl:if></xsl:variable>
        <xsl:variable name="selected" select="objects[(type = 'Sprite' and contains(name, 'btn_') = $touch) or (not($touch) and type = 'TextObject::Text')]"/>
<xsl:choose>
<xsl:when test="not($global or $touch)">
module org_allbinary_animation_image_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import javax_microedition_lcdui_Image;
static import org_allbinary_animation_AnimationBehaviorFactory;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_AnimationInterfaceFactoryInterfaceComposite;
static import org_allbinary_animation_BaseAnimationInterfaceFactoryInterfaceComposite;
static import org_allbinary_animation_IndexedAnimationBehaviorFactory;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_animation_image_LazyImageRotationAnimationFactory;
static import org_allbinary_animation_image_AllBinaryJ2SEImageRotationAnimationFactory;
static import org_allbinary_animation_text_CustomTextAnimationFactory;
static import org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>LayoutUtil;
static import org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>SpecialAnimationResources;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_media_ScaleProperties;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_animation_image_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

class GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory : org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    alias Image = javax_microedition_lcdui_Image.Image;
    alias AnimationBehaviorFactory = org_allbinary_animation_AnimationBehaviorFactory.AnimationBehaviorFactory;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias AnimationInterfaceFactoryInterfaceComposite = org_allbinary_animation_AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite;
    alias BaseAnimationInterfaceFactoryInterfaceComposite = org_allbinary_animation_BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite;
    alias IndexedAnimationBehaviorFactory = org_allbinary_animation_IndexedAnimationBehaviorFactory.IndexedAnimationBehaviorFactory;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias LazyImageRotationAnimationFactory = org_allbinary_animation_image_LazyImageRotationAnimationFactory.LazyImageRotationAnimationFactory;
    alias AllBinaryJ2SEImageRotationAnimationFactory = org_allbinary_animation_image_AllBinaryJ2SEImageRotationAnimationFactory.AllBinaryJ2SEImageRotationAnimationFactory;
    alias CustomTextAnimationFactory = org_allbinary_animation_text_CustomTextAnimationFactory.CustomTextAnimationFactory;
    alias GD<xsl:value-of select="$layout"/>LayoutUtil = org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>LayoutUtil.GD<xsl:value-of select="$layout"/>LayoutUtil;
    alias GD<xsl:value-of select="$layout"/>SpecialAnimationResources = org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>SpecialAnimationResources.GD<xsl:value-of select="$layout"/>SpecialAnimationResources;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ScaleProperties = org_allbinary_media_ScaleProperties.ScaleProperties;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_image_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;
    private StringUtil stringUtil;
    private PointFactory pointFactory;
    private GD<xsl:value-of select="$layout"/>SpecialAnimationResources specialAnimationResources;
    private float scale;
    private float halfScale;
    private float scaleTouchButtons = 1.0f;
    private int animationScale = 1;
    int NaN = 0;
    private short angleIncrement = 1;
    private int[] sequenceArray;
private void jfields_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
{
    this.stringUtil = StringUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance();
    this.scale = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance().scale;
    this.halfScale = (this.scale) / 2.0f;
    this.sequenceArray = jtyped(cast(int[])[-1]);
}
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_").length &gt; 0) alias init_ = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel").length &gt; 0) alias isLoadingLevel = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature").length &gt; 0) alias isFeature = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    this()
    {
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
        this.jfields_GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
    }
    

    override void init_(int level)
    {
        this.init_(ImageCacheFactory.getInstance(), level);
    }
    

    void init_(ImageCache imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }

<xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
        new GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init_(-1);
        super.init_(level);
    }
    override bool isLoadingLevel(int level)
    {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
        return false;
    }
    

    override bool isFeature()
    {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

</xsl:when>
<xsl:when test="$global">
module org_allbinary_animation_image_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_canvas_GDGlobalSpecialAnimationResources;
static import org_allbinary_game_resource_ResourceLoadingLevelFactory;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_logic_StdUtil;
static import org_allbinary_game_layout_GDConfig;

class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory : org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias GDGlobalSpecialAnimationResources = org_allbinary_game_canvas_GDGlobalSpecialAnimationResources.GDGlobalSpecialAnimationResources;
    alias ResourceLoadingLevelFactory = org_allbinary_game_resource_ResourceLoadingLevelFactory.ResourceLoadingLevelFactory;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias StdUtil = org_allbinary_logic_StdUtil.StdUtil;
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    private PointFactory pointFactory;
    private GDGlobalSpecialAnimationResources specialAnimationResources;
    float scale;
    int NaN = 0;
    private short angleIncrement = 1;
    private int[] sequenceArray;
private void jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
{
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();
    this.scale = GDConfig.getInstance().getGameScale(<xsl:value-of select="/game/properties/scale/android"/>, <xsl:value-of select="/game/properties/scale/html"/>, <xsl:value-of select="/game/properties/scale/j2se"/>);
    this.sequenceArray = jtyped(cast(int[])[-1]);
}
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_").length &gt; 0) alias init_ = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel").length &gt; 0) alias isLoadingLevel = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature").length &gt; 0) alias isFeature = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    this()
    {
        super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable());
        this.jfields_GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
    }
    

    override void init_(int level)
    {
        this.init_(ImageCacheFactory.getInstance(), level);
    }
    

    void init_(ImageCache imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }

<xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
        super.init_(level);
    }
    override bool isLoadingLevel(int level)
    {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
        return false;
    }
    

    override bool isFeature()
    {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

</xsl:when>
<xsl:when test="$touch">
module org_allbinary_animation_image_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory;

import jall;
static import org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory;
static import org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>LayoutUtil;
static import org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>SpecialAnimationResources;
static import org_allbinary_graphics_opengles_OpenGLFeatureFactory;
static import org_allbinary_game_configuration_feature_Features;
static import org_allbinary_game_configuration_feature_GraphicsFeatureFactory;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_image_ImageCache;
static import org_allbinary_image_ImageCacheFactory;
static import org_allbinary_util_ABHashtable;

class GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory : org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    alias BaseResourceAnimationInterfaceFactoryInterfaceFactory = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory;
    alias GD<xsl:value-of select="$layout"/>LayoutUtil = org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>LayoutUtil.GD<xsl:value-of select="$layout"/>LayoutUtil;
    alias GD<xsl:value-of select="$layout"/>SpecialAnimationResources = org_allbinary_game_canvas_GD<xsl:value-of select="$layout"/>SpecialAnimationResources.GD<xsl:value-of select="$layout"/>SpecialAnimationResources;
    alias OpenGLFeatureFactory = org_allbinary_graphics_opengles_OpenGLFeatureFactory.OpenGLFeatureFactory;
    alias Features = org_allbinary_game_configuration_feature_Features.Features;
    alias GraphicsFeatureFactory = org_allbinary_game_configuration_feature_GraphicsFeatureFactory.GraphicsFeatureFactory;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias ImageCache = org_allbinary_image_ImageCache.ImageCache;
    alias ImageCacheFactory = org_allbinary_image_ImageCacheFactory.ImageCacheFactory;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    private PointFactory pointFactory;
    private GD<xsl:value-of select="$layout"/>SpecialAnimationResources specialAnimationResources;
    private float scale;
    private float halfScale;
    private float scaleTouchButtons = 1.0f;
    private int animationScale = 1;
private void jfields_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
{
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance();
    this.scale = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance().scale;
    this.halfScale = (this.scale) / 2.0f;
}
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "init_").length &gt; 0) alias init_ = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isLoadingLevel").length &gt; 0) alias isLoadingLevel = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel;
    static if (__traits(hasMember, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature") &amp;&amp; __traits(getOverloads, org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory, "isFeature").length &gt; 0) alias isFeature = org_allbinary_animation_resource_BaseResourceAnimationInterfaceFactoryInterfaceFactory.BaseResourceAnimationInterfaceFactoryInterfaceFactory.isFeature;
    

    this(ABHashtable hashtable, ABHashtable rectangleHashtable, ABHashtable rectangleArrayHashtable)
    {
        super("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable);
        this.jfields_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
    }
    

    override void init_(int level)
    {
        this.init_(ImageCacheFactory.getInstance(), level);
    }
    

    void init_(ImageCache imageCache, int level)
    {
        if (this.isInitialized()) {
            return;
        }

<xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
        super.init_(level);
    }
    override bool isLoadingLevel(int level)
    {
        if (level == 1) {
            return true;
        }
        return false;
    }
    

    override bool isFeature()
    {
        Features features = Features.getInstance();
        GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL) &amp;&amp; (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            return true;
        } else {
            return false;
        }
        return false;
    }
    

</xsl:when>
</xsl:choose>
        <xsl:for-each select="$selected">
            <xsl:variable name="key" select="translate(name, $lower, $upper)"/>
            <xsl:variable name="layoutNumber"><xsl:choose><xsl:when test="$global">0</xsl:when><xsl:otherwise><xsl:value-of select="$layout + 1"/></xsl:otherwise></xsl:choose></xsl:variable>
    private void add<xsl:value-of select="name"/>Animations(ImageCache imageCache)
    {
<xsl:choose>
    <xsl:when test="type='TextObject::Text'">        int size = <xsl:value-of select="characterSize"/> * 3 / 2;
        auto animations = jtyped(cast(AnimationInterfaceFactoryInterface[])[
            new CustomTextAnimationFactory("<xsl:call-template name="quoteText"><xsl:with-param name="text" select="string"/></xsl:call-template>", size, AnimationBehaviorFactory.getInstance())
        ]);
        auto bounds = new Rectangle(this.pointFactory.createXY(0, 0), size * 11, size);
</xsl:when>
    <xsl:otherwise>
        <xsl:call-template name="lazySprite">
            <xsl:with-param name="key" select="$key"/>
            <xsl:with-param name="layout" select="$layoutNumber"/>
            <xsl:with-param name="touch" select="$touch"/>
        </xsl:call-template>
    </xsl:otherwise>
</xsl:choose>        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME,
            new AnimationInterfaceFactoryInterfaceComposite(animations));
        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME,
            new BaseAnimationInterfaceFactoryInterfaceComposite(new BasicAnimationInterfaceFactoryInterface[](0)));
        this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds);
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name = 'Player']">
    <xsl:call-template name="collisionMasks"><xsl:with-param name="key" select="$key"/></xsl:call-template>
</xsl:if>    }
</xsl:for-each>}
    </xsl:template>

    <xsl:template name="quoteText">
        <xsl:param name="text"/>
        <xsl:choose>
            <xsl:when test="contains($text, '&quot;')">
                <xsl:value-of select="substring-before($text, '&quot;')"/><xsl:text>\"</xsl:text>
                <xsl:call-template name="quoteText"><xsl:with-param name="text" select="substring-after($text, '&quot;')"/></xsl:call-template>
            </xsl:when>
            <xsl:otherwise><xsl:value-of select="$text"/></xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="lazySprite">
        <xsl:param name="key"/>
        <xsl:param name="layout"/>
        <xsl:param name="touch"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="id" select="count(preceding-sibling::objects)"/>
        <xsl:variable name="instance" select="../instances[name = $name][1]"/>
        <xsl:variable name="origin" select="animations[1]/directions[1]/sprites[1]/originPoint"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        <xsl:variable name="factory"><xsl:choose>
            <xsl:when test="$name='Background'">class</xsl:when>
            <xsl:otherwise>LazyImageRotationAnimationFactory</xsl:otherwise>
        </xsl:choose></xsl:variable>
        Image[] images = jarrayOf!(Image[])(imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME));
        if (images is null) throw jthrowable(new JException("<xsl:value-of select="$key"/> image array is missing"));
        auto animations = jtyped(cast(AnimationInterfaceFactoryInterface[])[
<xsl:for-each select="animations">
    <xsl:variable name="image" select="concat('images[', position() - 1, ']')"/>
    <xsl:variable name="behavior">new IndexedAnimationBehaviorFactory(<xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames) * 1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>)</xsl:variable>
            new <xsl:value-of select="$factory"/>(<xsl:value-of select="$layout"/>, <xsl:value-of select="$id"/>,
                <xsl:choose>
                    <xsl:when test="$touch">OneRowSpriteIndexedAnimationFactory.createFactory(<xsl:value-of select="$image"/>, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:when test="$sheet">new OneRowSpriteIndexedAnimationFactory(<xsl:value-of select="$image"/>,
                    org_allbinary_logic_math_PrimitiveIntUtil.PrimitiveIntUtil.getArrayInstance(),
                    <xsl:value-of select="$image"/>.getWidth() / <xsl:value-of select="count(directions[1]/sprites)"/>, <xsl:value-of select="$image"/>.getHeight(), 0, 0, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:otherwise>new AllBinaryJ2SEImageRotationAnimationFactory(<xsl:value-of select="$image"/>,
                    <xsl:value-of select="$image"/>.getWidth(), <xsl:value-of select="$image"/>.getHeight(), 1, <xsl:value-of select="$behavior"/>, true)</xsl:otherwise>
                </xsl:choose>)<xsl:if test="$name='Background'"> LazyImageRotationAnimationFactory {
                this(A...)(A a) { super(a); }
                override void setInitialScale(ScaleProperties original) {
                    auto copy = new ScaleProperties();
                    copy.shouldScale = original.shouldScale;
                    copy.scaleX = original.scaleX * 116.0f / 100.0f;
                    copy.scaleY = original.scaleY * 116.0f / 100.0f;
                    copy.scaleWidth = original.scaleWidth * 116 / 100;
                    copy.scaleHeight = original.scaleHeight * 116 / 100;
                    super.setInitialScale(copy);
                }
            }</xsl:if><xsl:if test="position()!=last()">,</xsl:if>
</xsl:for-each>        ]);
        auto bounds = new Rectangle(this.pointFactory.createXY(<xsl:choose>
            <xsl:when test="$origin/x and number($origin/x) != 0"><xsl:value-of select="$origin/x"/> * 36 / 25 - <xsl:value-of select="$origin/x"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>, <xsl:choose>
            <xsl:when test="$origin/y and number($origin/y) != 0"><xsl:value-of select="$origin/y"/> * 36 / 25 - <xsl:value-of select="$origin/y"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>),
            <xsl:choose>
                <xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:value-of select="$instance/width"/>, <xsl:value-of select="$instance/height"/></xsl:when>
                <xsl:when test="$origin/x != 0"><xsl:value-of select="$origin/x"/>, <xsl:value-of select="$origin/y"/></xsl:when>
                <xsl:when test="not($instance) and $touch">0, 0</xsl:when>
                <xsl:when test="not($instance)">images[0].getHeight(), images[0].getHeight()</xsl:when>
                <xsl:otherwise>images[0].getWidth(), images[0].getHeight()</xsl:otherwise>
            </xsl:choose>);
    </xsl:template>

    <xsl:template name="collisionMasks">
        <xsl:param name="key"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
        auto masks = new Rectangle[][](animations.length);
<xsl:choose>
    <xsl:when test="$mask">        float factor = <xsl:if test="name='Player'">0.125f * </xsl:if>this.scale;
        auto collision = new Rectangle(this.pointFactory.createXY(
            jdoubleToInt(<xsl:value-of select="$mask/array[1]/x"/> * factor), jdoubleToInt(<xsl:value-of select="$mask/array[1]/y"/> * factor)),
            jdoubleToInt((<xsl:value-of select="$mask/array[3]/x"/> - <xsl:value-of select="$mask/array[1]/x"/>) * factor),
            jdoubleToInt((<xsl:value-of select="$mask/array[4]/y"/> - <xsl:value-of select="$mask/array[1]/y"/>) * factor));
</xsl:when>
    <xsl:otherwise>        float newX = (bounds.getWidth() * 1.44f - bounds.getWidth()) / 2;
        float newY = (bounds.getHeight() * 1.44f - bounds.getHeight()) / 2;
        auto collision = new Rectangle(this.pointFactory.createXY(jdoubleToInt(newX * 3), jdoubleToInt(newY * 3)),
            bounds.getWidth() * 3, bounds.getHeight() * 3);
</xsl:otherwise>
</xsl:choose>
<xsl:choose>
    <xsl:when test="$sheet"><xsl:for-each select="animations">        masks[<xsl:value-of select="position()-1"/>] = new Rectangle[](<xsl:value-of select="count(directions[1]/sprites)"/>);
        masks[<xsl:value-of select="position()-1"/>][] = collision;
</xsl:for-each></xsl:when>
    <xsl:otherwise>        foreach (ref angles; masks) {
            angles = new Rectangle[](360);
            angles[] = collision;
        }
</xsl:otherwise>
</xsl:choose>        this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME, masks);
    </xsl:template>
</xsl:stylesheet>
