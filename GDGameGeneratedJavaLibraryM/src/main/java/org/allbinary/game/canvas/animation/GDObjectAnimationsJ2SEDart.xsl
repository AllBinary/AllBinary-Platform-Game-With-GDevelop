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
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/animation/AnimationBehaviorFactory.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.dart';
import 'package:allbinary/org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.dart';
import 'package:allbinary/org/allbinary/animation/IndexedAnimationBehaviorFactory.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/animation/image/LazyImageRotationAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimationFactory.dart';
import 'package:allbinary/org/allbinary/animation/text/CustomTextAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD<xsl:value-of select="$layout"/>LayoutUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD<xsl:value-of select="$layout"/>SpecialAnimationResources.dart';
import 'package:allbinary/org/allbinary/game/resource/ResourceLoadingLevelFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/logic/string/StringUtil.dart';
import 'package:allbinary/org/allbinary/media/ScaleProperties.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/animation/image/GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.dart';

class GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    late StringUtil stringUtil;
    late PointFactory pointFactory;
    late GD<xsl:value-of select="$layout"/>SpecialAnimationResources specialAnimationResources;
    double scale = 0.0;
    double halfScale = 0.0;
    double scaleTouchButtons = 0.0;
    int animationScale = 0;
    int NaN = 0;
    int angleIncrement = 0;
    late List&lt;int&gt; sequenceArray;

    // Java field initializers run after the base constructor
    void initFieldsGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
    this.stringUtil = StringUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance();
    this.scale = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance().scale;
    this.halfScale = (this.scale) / 2.0;
    this.scaleTouchButtons = 1.0;
    this.animationScale = 1;
    this.NaN = 0;
    this.angleIncrement = 1;
    this.sequenceArray = jTagJavaArray('INT', &lt;int&gt;[-1]);
    }
    

    GD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {
        this.initFieldsGD<xsl:value-of select="$layout"/>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        
    }
    

    @override
    void init([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) &amp;&amp; jMatchesJavaReference&lt;ImageCache&gt;(p0) &amp;&amp; p1 is int) {
            this.init$2(p0, p1);
            return;
        }
        if (!identical(p0, jnone) &amp;&amp; identical(p1, jnone) &amp;&amp; p0 is int) {
            this.init$1(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'init');
    }

    void init$1(int level) {
        this.init(ImageCacheFactory.getInstance(), level);
    }
    

    void init$2(dynamic imageCache, int level) {
        if (this.isInitialized()) {
            return;
        }

        <xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
        GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.getHashtable(),this.getRectangleHashtable(),this.getRectangleArrayOfArraysHashtable()).init(-1);
        super.init(level);
    }
    bool isLoadingLevel(int level) {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }
    

    bool isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }
    

    void addRectangles() {}
</xsl:when>
<xsl:when test="$global">
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDGlobalSpecialAnimationResources.dart';
import 'package:allbinary/org/allbinary/game/resource/ResourceLoadingLevelFactory.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/logic/StdUtil.dart';
import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';

class GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    late PointFactory pointFactory;
    late GDGlobalSpecialAnimationResources specialAnimationResources;
    double scale = 0.0;
    int NaN = 0;
    int angleIncrement = 0;
    late List&lt;int&gt; sequenceArray;

    // Java field initializers run after the base constructor
    void initFieldsGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GDGlobalSpecialAnimationResources.getInstance();
    this.scale = GDConfig.getInstance().getGameScale(<xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/>, <xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/>, <xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/>);
    this.NaN = 0;
    this.angleIncrement = 1;
    this.sequenceArray = jTagJavaArray('INT', &lt;int&gt;[-1]);
    }
    

    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() : super("Game Image Animations", StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable(), StdUtil.getInstance().createHashtable()) {
        this.initFieldsGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        
    }
    

    @override
    void init([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) &amp;&amp; jMatchesJavaReference&lt;ImageCache&gt;(p0) &amp;&amp; p1 is int) {
            this.init$2(p0, p1);
            return;
        }
        if (!identical(p0, jnone) &amp;&amp; identical(p1, jnone) &amp;&amp; p0 is int) {
            this.init$1(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'init');
    }

    void init$1(int level) {
        this.init(ImageCacheFactory.getInstance(), level);
    }
    

    void init$2(dynamic imageCache, int level) {
        if (this.isInitialized()) {
            return;
        }

        <xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
        super.init(level);
    }
    bool isLoadingLevel(int level) {
        if (level == ResourceLoadingLevelFactory.getInstance().LOAD_GAME.getLevel()) {
            return true;
        } else {
            return super.isLoadingLevel(level);
        }
    }
    

    bool isFeature() {
        Features features = Features.getInstance();
        if (features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_GRAPHICS) &amp;&amp; features.isFeature(GraphicsFeatureFactory.getInstance().IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; !features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }
    

    void addRectangles() {}
</xsl:when>
<xsl:when test="$touch">
// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.animation.image

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/resource/BaseResourceAnimationInterfaceFactoryInterfaceFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD<xsl:value-of select="$layout"/>LayoutUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD<xsl:value-of select="$layout"/>SpecialAnimationResources.dart';
import 'package:allbinary/org/allbinary/graphics/opengles/OpenGLFeatureFactory.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/Features.dart';
import 'package:allbinary/org/allbinary/game/configuration/feature/GraphicsFeatureFactory.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/image/ImageCache.dart';
import 'package:allbinary/org/allbinary/image/ImageCacheFactory.dart';
import 'package:allbinary/org/allbinary/util/ABHashtable.dart';

class GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory {
    late PointFactory pointFactory;
    late GD<xsl:value-of select="$layout"/>SpecialAnimationResources specialAnimationResources;
    double scale = 0.0;
    double halfScale = 0.0;
    double scaleTouchButtons = 0.0;
    int animationScale = 0;

    // Java field initializers run after the base constructor
    void initFieldsGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory() {
    this.pointFactory = PointFactory.getInstance();
    this.specialAnimationResources = GD<xsl:value-of select="$layout"/>SpecialAnimationResources.getInstance();
    this.scale = GD<xsl:value-of select="$layout"/>LayoutUtil.getInstance().scale;
    this.halfScale = (this.scale) / 2.0;
    this.scaleTouchButtons = 1.0;
    this.animationScale = 1;
    }
    

    GD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(ABHashtable hashtable, ABHashtable rectangleHashtable, ABHashtable rectangleArrayHashtable) : super("Game Image Animations", hashtable, rectangleHashtable, rectangleArrayHashtable) {
        this.initFieldsGD<xsl:value-of select="$layout"/>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory();
        
    }
    

    @override
    void init([dynamic p0 = jnone, dynamic p1 = jnone]) {
        if (!identical(p1, jnone) &amp;&amp; jMatchesJavaReference&lt;ImageCache&gt;(p0) &amp;&amp; p1 is int) {
            this.init$2(p0, p1);
            return;
        }
        if (!identical(p0, jnone) &amp;&amp; identical(p1, jnone) &amp;&amp; p0 is int) {
            this.init$1(p0);
            return;
        }
        throw JException('NoSuchMethodError', 'init');
    }

    void init$1(int level) {
        this.init(ImageCacheFactory.getInstance(), level);
    }
    

    void init$2(dynamic imageCache, int level) {
        if (this.isInitialized()) {
            return;
        }

        <xsl:for-each select="$selected">        this.add<xsl:value-of select="name"/>Animations(imageCache);
</xsl:for-each>
        super.init(level);
    }
    bool isLoadingLevel(int level) {
        if (level == 1) {
            return true;
        }
        return false;
    }
    

    bool isFeature() {
        final Features features = Features.getInstance();
        final GraphicsFeatureFactory graphicsFeatureFactory = GraphicsFeatureFactory.getInstance();
        final OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isFeature(graphicsFeatureFactory.IMAGE_GRAPHICS) &amp;&amp; features.isFeature(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS) &amp;&amp; features.isDefault(openGLFeatureFactory.OPENGL) &amp;&amp; (features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            return true;
        } else {
            return false;
        }
    }
    

    void addRectangles() {}
</xsl:when>
</xsl:choose>
        <xsl:for-each select="$selected">
            <xsl:variable name="key" select="translate(name, $lower, $upper)"/>
            <xsl:variable name="layoutNumber"><xsl:choose><xsl:when test="$global">0</xsl:when><xsl:otherwise><xsl:value-of select="$layout + 1"/></xsl:otherwise></xsl:choose></xsl:variable>
    void add<xsl:value-of select="name"/>Animations(ImageCache imageCache)
    {
<xsl:choose>
    <xsl:when test="type='TextObject::Text'">        int size = <xsl:value-of select="characterSize"/> * 3 ~/ 2;
        final animations = &lt;AnimationInterfaceFactoryInterface?&gt;[
            CustomTextAnimationFactory("<xsl:call-template name="quoteText"><xsl:with-param name="text" select="string"/></xsl:call-template>", size, AnimationBehaviorFactory.getInstance())
        ];
        var bounds = Rectangle(this.pointFactory.createXY(0, 0), size * 11, size);
</xsl:when>
    <xsl:otherwise>
        <xsl:call-template name="lazySprite">
            <xsl:with-param name="key" select="$key"/>
            <xsl:with-param name="layout" select="$layoutNumber"/>
            <xsl:with-param name="touch" select="$touch"/>
        </xsl:call-template>
    </xsl:otherwise>
</xsl:choose>        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME,
            AnimationInterfaceFactoryInterfaceComposite(animations));
        this.add(this.specialAnimationResources.<xsl:value-of select="$key"/>_PROCEDURAL_ANIMATION_NAME,
            BaseAnimationInterfaceFactoryInterfaceComposite(&lt;BasicAnimationInterfaceFactoryInterface?&gt;[]));
        this.addRectangle(this.specialAnimationResources.<xsl:value-of select="$key"/>_RECTANGLE_NAME, bounds);
<xsl:if test="type='Sprite' and not($touch) and animations[not(string(name)) or ../name = 'Player']">
    <xsl:call-template name="collisionMasks"><xsl:with-param name="key" select="$key"/></xsl:call-template>
</xsl:if>    }
</xsl:for-each>}
<xsl:if test="$selected[name='Background']">
class GD<xsl:value-of select="$id"/>BackgroundRotationFactory extends LazyImageRotationAnimationFactory {
    GD<xsl:value-of select="$id"/>BackgroundRotationFactory(int layout, int id, dynamic animation) : super(layout, id, animation);
    @override
    void setInitialScale(dynamic original) {
        final copy = ScaleProperties();
        copy.shouldScale = original.shouldScale;
        copy.scaleX = original.scaleX * 116.0 / 100.0;
        copy.scaleY = original.scaleY * 116.0 / 100.0;
        copy.scaleWidth = original.scaleWidth * 116 ~/ 100;
        copy.scaleHeight = original.scaleHeight * 116 ~/ 100;
        super.setInitialScale(copy);
    }
}
</xsl:if>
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
            <xsl:when test="$name='Background'">GD<xsl:if test="$layout != 0"><xsl:value-of select="$layout - 1"/></xsl:if>BackgroundRotationFactory</xsl:when>
            <xsl:otherwise>LazyImageRotationAnimationFactory</xsl:otherwise>
        </xsl:choose></xsl:variable>
        final images = jJavaCast&lt;List&lt;Image?&gt;&gt;(imageCache.getHashtableP().get(this.specialAnimationResources.<xsl:value-of select="$key"/>_IMAGE_ARRAY_NAME));
        if (images == null) throw StateError("<xsl:value-of select="$key"/> image array is missing");
        final animations = &lt;AnimationInterfaceFactoryInterface?&gt;[
<xsl:for-each select="animations">
    <xsl:variable name="image" select="concat('images[', position() - 1, ']!')"/>
    <xsl:variable name="behavior">IndexedAnimationBehaviorFactory(<xsl:choose><xsl:when test="directions[1]/looping='true'">-1</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose>, <xsl:choose><xsl:when test="directions[1]/timeBetweenFrames"><xsl:value-of select="round(number(directions[1]/timeBetweenFrames) * 1000)"/></xsl:when><xsl:otherwise>1000</xsl:otherwise></xsl:choose>)</xsl:variable>
            <xsl:value-of select="$factory"/>(<xsl:value-of select="$layout"/>, <xsl:value-of select="$id"/>,
                <xsl:choose>
                    <xsl:when test="$touch">OneRowSpriteIndexedAnimationFactory.createFactory(<xsl:value-of select="$image"/>, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:when test="$sheet">OneRowSpriteIndexedAnimationFactory(<xsl:value-of select="$image"/>,
                    PrimitiveIntUtil.getArrayInstance(),
                    <xsl:value-of select="$image"/>.getWidth() ~/ <xsl:value-of select="count(directions[1]/sprites)"/>, <xsl:value-of select="$image"/>.getHeight(), 0, 0, <xsl:value-of select="$behavior"/>)</xsl:when>
                    <xsl:otherwise>AllBinaryJ2SEImageRotationAnimationFactory(<xsl:value-of select="$image"/>,
                    <xsl:value-of select="$image"/>.getWidth(), <xsl:value-of select="$image"/>.getHeight(), 1, <xsl:value-of select="$behavior"/>, true)</xsl:otherwise>
                </xsl:choose>),
</xsl:for-each>        ];
        var bounds = Rectangle(this.pointFactory.createXY(<xsl:choose>
            <xsl:when test="$origin/x and number($origin/x) != 0"><xsl:value-of select="$origin/x"/> * 36 ~/ 25 - <xsl:value-of select="$origin/x"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>, <xsl:choose>
            <xsl:when test="$origin/y and number($origin/y) != 0"><xsl:value-of select="$origin/y"/> * 36 ~/ 25 - <xsl:value-of select="$origin/y"/></xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>),
            <xsl:choose>
                <xsl:when test="$instance/width != 0 and $instance/height != 0"><xsl:value-of select="$instance/width"/>, <xsl:value-of select="$instance/height"/></xsl:when>
                <xsl:when test="$origin/x != 0"><xsl:value-of select="$origin/x"/>, <xsl:value-of select="$origin/y"/></xsl:when>
                <xsl:when test="not($instance) and $touch">0, 0</xsl:when>
                <xsl:when test="not($instance)">images[0]!.getHeight(), images[0]!.getHeight()</xsl:when>
                <xsl:otherwise>images[0]!.getWidth(), images[0]!.getHeight()</xsl:otherwise>
            </xsl:choose>);
    </xsl:template>

    <xsl:template name="collisionMasks">
        <xsl:param name="key"/>
        <xsl:variable name="name" select="name"/>
        <xsl:variable name="sheet" select="animations/directions/sprites[2] or /game/properties/custom[name=$name and rotation]"/>
        <xsl:variable name="mask" select="animations[1]/directions[1]/sprites[1][hasCustomCollisionMask='true']/customCollisionMask[1]"/>
        final masks = &lt;List&lt;Rectangle?&gt;?&gt;[];
<xsl:choose>
    <xsl:when test="$mask">        double factor = <xsl:if test="name='Player'">0.125 * </xsl:if>this.scale;
        var collision = Rectangle(this.pointFactory.createXY(
            JMath.toInt32(<xsl:value-of select="$mask/array[1]/x"/> * factor), JMath.toInt32(<xsl:value-of select="$mask/array[1]/y"/> * factor)),
            JMath.toInt32((<xsl:value-of select="$mask/array[3]/x"/> - <xsl:value-of select="$mask/array[1]/x"/>) * factor),
            JMath.toInt32((<xsl:value-of select="$mask/array[4]/y"/> - <xsl:value-of select="$mask/array[1]/y"/>) * factor));
</xsl:when>
    <xsl:otherwise>        double newX = (bounds.getWidth() * 1.44 - bounds.getWidth()) / 2;
        double newY = (bounds.getHeight() * 1.44 - bounds.getHeight()) / 2;
        var collision = Rectangle(this.pointFactory.createXY(JMath.toInt32(newX * 3), JMath.toInt32(newY * 3)),
            bounds.getWidth() * 3, bounds.getHeight() * 3);
</xsl:otherwise>
</xsl:choose>
<xsl:choose>
    <xsl:when test="$sheet"><xsl:for-each select="animations">        masks.add(List&lt;Rectangle?&gt;.filled(<xsl:value-of select="count(directions[1]/sprites)"/>, collision));
</xsl:for-each></xsl:when>
    <xsl:otherwise>        for (int i = 0; i &lt; animations.length; ++i) {
            masks.add(List&lt;Rectangle?&gt;.filled(360, collision));
        }
</xsl:otherwise>
</xsl:choose>        this.addRectangleArrayOfArrays(this.specialAnimationResources.<xsl:value-of select="$key"/>_ANIMATION_NAME, masks);
    </xsl:template>
</xsl:stylesheet>
