<?xml version="1.0" encoding="UTF-8"?>
<!-- AllBinary Open License Version 1. Copyright (c) 2011 AllBinary. -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/org/allbinary/game/canvas/GDSceneCommonAngelScript.xsl" />
    <xsl:output method="text" encoding="UTF-8"/>
    <xsl:variable name="lower" select="'abcdefghijklmnopqrstuvwxyz'"/>
    <xsl:variable name="upper" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>

    <!-- Inputs are either /game for shared resources or an individual layout. -->
    <xsl:template name="lazyJ2seFactory">
        <xsl:param name="layout" select="'Global'"/>
        <xsl:param name="touch" select="false()"/>
        <xsl:variable name="global" select="$layout = 'Global'"/>
        <xsl:variable name="id"><xsl:if test="not($global)"><xsl:value-of select="$layout"/></xsl:if></xsl:variable>
        <xsl:variable name="kind"><xsl:choose>
            <xsl:when test="$global">GlobalGame</xsl:when>
            <xsl:when test="$touch">TouchGame</xsl:when>
            <xsl:otherwise>Game</xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:variable name="class" select="concat('GD', $id, 'Game', $kind, 'ResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory')"/>
        <xsl:variable name="selected" select="objects[(type = 'Sprite' and contains(name, 'btn_') = $touch) or (not($touch) and type = 'TextObject::Text')]"/>
// Generated Code Do Not Modify
class <xsl:value-of select="$class"/> : BaseResourceAnimationInterfaceFactoryInterfaceFactory
{
    PointFactory@ pointFactory;
    GD<xsl:value-of select="$layout"/>SpecialAnimationResources@ specialAnimationResources;
    float scale;

    <xsl:value-of select="$class"/>@ jinit_<xsl:value-of select="$class"/>(<xsl:if test="$touch">ABHashtable@ animations, ABHashtable@ rectangles, ABHashtable@ masks</xsl:if>)
    {
        this.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory("Game Image Animations",
            <xsl:choose>
            <xsl:when test="$touch">animations, rectangles, masks</xsl:when>
            <xsl:otherwise>StdUtil::getInstance().createHashtable(), StdUtil::getInstance().createHashtable(), StdUtil::getInstance().createHashtable()</xsl:otherwise>
            </xsl:choose>);
        @this.pointFactory = PointFactory::getInstance();
        @this.specialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources::getInstance();
        this.scale = <xsl:choose>
            <xsl:when test="$global">GDConfig::getInstance().getGameScale(
                <xsl:call-template name="platformScale"><xsl:with-param name="value" select="/game/properties/scale/android"/></xsl:call-template>,
                <xsl:call-template name="platformScale"><xsl:with-param name="value" select="/game/properties/scale/html"/></xsl:call-template>,
                <xsl:call-template name="platformScale"><xsl:with-param name="value" select="/game/properties/scale/j2se"/></xsl:call-template>)</xsl:when>
            <xsl:otherwise>GD<xsl:value-of select="$layout"/>LayoutUtil::getInstance().scale</xsl:otherwise>
        </xsl:choose>;
        return this;
    }
    void init(int level)
    {
        this.init(ImageCacheFactory::getInstance(), level);
    }

    void init(ImageCache@ imageCache, int level)
    {
        if (this.isInitialized()) return;
        <xsl:if test="$selected or (not($global) and not($touch))">
        try
        {
<xsl:for-each select="$selected">            this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
<xsl:if test="not($global) and not($touch)">            GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(
                this.getHashtable(), this.getRectangleHashtable(), this.getRectangleArrayOfArraysHashtable()).init(-1);
</xsl:if>        }
        catch
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, cast&lt;Exception&gt;(jcatch()));
        }
</xsl:if>        BaseResourceAnimationInterfaceFactoryInterfaceFactory::init(level);
    }

    bool isLoadingLevel(int level)
    {
        return <xsl:choose><xsl:when test="$touch">level == 1</xsl:when>
        <xsl:otherwise>level == ResourceLoadingLevelFactory::getInstance().LOAD_GAME.getLevel() || BaseResourceAnimationInterfaceFactoryInterfaceFactory::isLoadingLevel(level)</xsl:otherwise></xsl:choose>;
    }

    bool isFeature()
    {
        Features@ features = Features::getInstance();
        GraphicsFeatureFactory@ graphics = GraphicsFeatureFactory::getInstance();
        OpenGLFeatureFactory@ gl = OpenGLFeatureFactory::getInstance();
        return features.isFeature(graphics.IMAGE_GRAPHICS)
            &amp;&amp; features.isFeature(graphics.IMAGE_TO_ARRAY_GRAPHICS)
            &amp;&amp; <xsl:choose><xsl:when test="$touch">features.isDefault(gl.OPENGL)
            &amp;&amp; (features.isFeature(gl.OPENGL_2D_AND_3D) || features.isFeature(gl.OPENGL_3D))</xsl:when>
            <xsl:otherwise>!features.isDefault(gl.OPENGL)</xsl:otherwise></xsl:choose>;
    }
<xsl:for-each select="$selected">
            <xsl:variable name="key" select="translate(name, $lower, $upper)"/>
            <xsl:variable name="layoutNumber"><xsl:choose><xsl:when test="$global">0</xsl:when><xsl:otherwise><xsl:value-of select="$layout + 1"/></xsl:otherwise></xsl:choose></xsl:variable>
    void add<xsl:value-of select="name"/>Animations(ImageCache@ imageCache)
    {
<xsl:choose>
    <xsl:when test="type='TextObject::Text'">        int size = <xsl:value-of select="characterSize"/> * 3 / 2;
        AnimationInterfaceFactoryInterface@[]@ animations = array&lt;AnimationInterfaceFactoryInterface@&gt; =
        {
            CustomTextAnimationFactory().jinit_CustomTextAnimationFactory("<xsl:call-template name="as-string"><xsl:with-param name="text" select="string"/></xsl:call-template>", size, AnimationBehaviorFactory::getInstance())
        };
        Rectangle@ bounds = Rectangle().jinit_Rectangle(this.pointFactory.createXY(0, 0), size * 11, size);
</xsl:when>
    <xsl:otherwise>
        <xsl:call-template name="lazySprite">
            <xsl:with-param name="key" select="$key"/>
            <xsl:with-param name="layout" select="$layoutNumber"/>
            <xsl:with-param name="touch" select="$touch"/>
        </xsl:call-template>
    </xsl:otherwise>
</xsl:choose>        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME,
            AnimationInterfaceFactoryInterfaceComposite().jinit_AnimationInterfaceFactoryInterfaceComposite(animations));
        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME,
            BaseAnimationInterfaceFactoryInterfaceComposite().jinit_BaseAnimationInterfaceFactoryInterfaceComposite(array&lt;BasicAnimationInterfaceFactoryInterface@&gt;(0)));
        this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds);
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name = 'Player']">
    <xsl:call-template name="collisionMasks"><xsl:with-param name="key" select="$key"/></xsl:call-template>
</xsl:if>    }
</xsl:for-each>}
<xsl:if test="$selected[type='Sprite' and name='Background']">
class GD<xsl:value-of select="$id"/>BackgroundRotationFactory : LazyImageRotationAnimationFactory
{
    void setInitialScale(ScaleProperties@ original)
    {
        ScaleProperties@ copy = ScaleProperties().jinit_ScaleProperties();
        copy.shouldScale = original.shouldScale;
        copy.scaleX = original.scaleX * 116 / 100;
        copy.scaleY = original.scaleY * 116 / 100;
        copy.scaleWidth = original.scaleWidth * 116 / 100;
        copy.scaleHeight = original.scaleHeight * 116 / 100;
        LazyImageRotationAnimationFactory::setInitialScale(copy);
    }
}
</xsl:if>
    </xsl:template>

    <xsl:template name="platformScale">
        <xsl:param name="value"/>
        <xsl:choose>
            <xsl:when test="string-length(normalize-space($value))">float(<xsl:value-of select="$value"/>)</xsl:when>
            <xsl:otherwise>1.0f</xsl:otherwise>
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
            <xsl:when test="$name='Background'">GD<xsl:if test="$layout != 0"><xsl:value-of select="$layout - 1"/></xsl:if>BackgroundRotationFactory</xsl:when>
            <xsl:otherwise>LazyImageRotationAnimationFactory</xsl:otherwise>
        </xsl:choose></xsl:variable>
        Image@[]@ images = cast&lt;array&lt;Image@&gt;&gt;(jrefOf(imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME)));
        if (images is null) jthrow(Exception().jinit_Exception("<xsl:value-of select="$key"/> image array is missing"));
        AnimationInterfaceFactoryInterface@[]@ animations = array&lt;AnimationInterfaceFactoryInterface@&gt; =
        {
<xsl:for-each select="animations">
    <xsl:variable name="image" select="concat('images[', position() - 1, ']')"/>
    <xsl:variable name="behavior">IndexedAnimationBehaviorFactory().jinit_IndexedAnimationBehaviorFactory(<xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames) * 1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>)</xsl:variable>
            <xsl:value-of select="$factory"/>().jinit_LazyImageRotationAnimationFactory(<xsl:value-of select="$layout"/>, <xsl:value-of select="$id"/>,
                <xsl:choose>
                    <xsl:when test="$touch">OneRowSpriteIndexedAnimationFactory::createFactory(<xsl:value-of select="$image"/>, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:when test="$sheet">OneRowSpriteIndexedAnimationFactory().jinit_OneRowSpriteIndexedAnimationFactory(<xsl:value-of select="$image"/>,
                    PrimitiveIntUtil::getArrayInstance(),
                    <xsl:value-of select="$image"/>.getWidth() / <xsl:value-of select="count(directions[1]/sprites)"/>, <xsl:value-of select="$image"/>.getHeight(), 0, 0, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:otherwise>AllBinaryJ2SEImageRotationAnimationFactory().jinit_AllBinaryJ2SEImageRotationAnimationFactory(<xsl:value-of select="$image"/>,
                    <xsl:value-of select="$image"/>.getWidth(), <xsl:value-of select="$image"/>.getHeight(), 1, <xsl:value-of select="$behavior"/>, true)</xsl:otherwise>
                </xsl:choose>)<xsl:if test="position()!=last()">,</xsl:if>
</xsl:for-each>        };
        Rectangle@ bounds = Rectangle().jinit_Rectangle(this.pointFactory.createXY(<xsl:choose>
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
        Rectangle@[]@[]@ masks = array&lt;array&lt;Rectangle@&gt;@&gt;(animations.length());
<xsl:choose>
    <xsl:when test="$mask">        float factor = <xsl:if test="name='Player'">0.125f * </xsl:if>this.scale;
        Rectangle@ collision = Rectangle().jinit_Rectangle(this.pointFactory.createXY(
            int(<xsl:value-of select="$mask/array[1]/x"/> * factor), int(<xsl:value-of select="$mask/array[1]/y"/> * factor)),
            int((<xsl:value-of select="$mask/array[3]/x"/> - <xsl:value-of select="$mask/array[1]/x"/>) * factor),
            int((<xsl:value-of select="$mask/array[4]/y"/> - <xsl:value-of select="$mask/array[1]/y"/>) * factor));
</xsl:when>
    <xsl:otherwise>        float newX = (bounds.getWidth() * 1.44f - bounds.getWidth()) / 2;
        float newY = (bounds.getHeight() * 1.44f - bounds.getHeight()) / 2;
        Rectangle@ collision = Rectangle().jinit_Rectangle(this.pointFactory.createXY(int(newX * 3), int(newY * 3)),
            bounds.getWidth() * 3, bounds.getHeight() * 3);
</xsl:otherwise>
</xsl:choose>
<xsl:choose>
    <xsl:when test="$sheet"><xsl:for-each select="animations">        @masks[<xsl:value-of select="position()-1"/>] = array&lt;Rectangle@&gt;(<xsl:value-of select="count(directions[1]/sprites)"/>, collision);
        
</xsl:for-each></xsl:when>
    <xsl:otherwise>        for (int i = 0; i &lt; int(masks.length()); i++)
        {
            @masks[i] = array&lt;Rectangle@&gt;(360, collision);
            
        }
</xsl:otherwise>
</xsl:choose>        this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME, masks);
    </xsl:template>
</xsl:stylesheet>
