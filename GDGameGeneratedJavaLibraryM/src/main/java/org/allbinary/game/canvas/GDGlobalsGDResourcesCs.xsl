<?xml version="1.0" encoding="UTF-8"?>
<!--
AllBinary Open License Version 1
Copyright (c) 2011 AllBinary

By agreeing to this license you and any business entity you represent are
legally bound to the AllBinary Open License Version 1 legal agreement.

You may obtain the AllBinary Open License Version 1 legal agreement from
AllBinary or the root directory of AllBinary's AllBinary Platform repository.

Created By: Travis Berthelot
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="text" />

    <xsl:template match="/game">
        <xsl:call-template name="gd-resources" />
    </xsl:template>

    <xsl:template name="gd-resources">
        <xsl:param name="index" select="-1" />
        <xsl:param name="class" select="'GDGlobalsGDResources'" />
        <xsl:param name="factory" select="'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'" />
        <xsl:param name="resources" select="'GDGlobalSpecialAnimationResources'" />
        <xsl:variable name="state"><xsl:choose>
            <xsl:when test="$index = -1">gameGlobals</xsl:when>
            <xsl:otherwise>globals</xsl:otherwise>
        </xsl:choose></xsl:variable>
        <xsl:text>// Generated Code Do Not Modify
using org.allbinary.animation;
using org.allbinary.animation.image;
using org.allbinary.animation.special;
using org.allbinary.animation.text;
using org.allbinary.game.identification;
using org.allbinary.game.layer;
using org.allbinary.game.layout;
using org.allbinary.graphics;
using org.allbinary.graphics.color;
using org.allbinary.logic;
using org.allbinary.util;
</xsl:text>
        <xsl:if test="$index = -1">
            <xsl:text>using org.allbinary.game.configuration.feature;
using org.allbinary.graphics.opengles;
</xsl:text>
        </xsl:if>
        <xsl:text>
namespace org.allbinary.game.canvas;

public class </xsl:text><xsl:value-of select="$class" /><xsl:text> : SpecialAnimation
{
    private static object instance = NullUtil.getInstance().NULL_OBJECT;

    public static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstanceOrCreate()
    {
        if (instance == NullUtil.getInstance().NULL_OBJECT) {
            instance = new </xsl:text><xsl:value-of select="$class" /><xsl:text>();
        }
        return getInstance();
    }

    public new static </xsl:text><xsl:value-of select="$class" /><xsl:text> getInstance()
    {
        return (</xsl:text><xsl:value-of select="$class" /><xsl:text>) instance;
    }

    private readonly PointFactory pointFactory = PointFactory.getInstance();
    private readonly BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
    private readonly SmallBasicColorCacheFactory smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
                <xsl:text>    private readonly GDUtil gdUtil = GDUtil.getInstance();
    private readonly GDGameGlobals gameGlobals = GDGameGlobals.getInstance();
    private readonly GDExtensionGDNodes gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>    private readonly GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals globals = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals.getInstance();
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>    private readonly </xsl:text><xsl:value-of select="$resources" /><xsl:text> specialAnimationResources = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance();
    private readonly </xsl:text><xsl:value-of select="$factory" /><xsl:text> animationInterfaceFactoryInterfaceFactory = new </xsl:text><xsl:value-of select="$factory" /><xsl:text>();
</xsl:text>
        <xsl:for-each select="objectsGroups">
            <xsl:text>    public readonly BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList = new BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:text>    public readonly AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray;
    public readonly BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;
    public readonly Rectangle </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo;
    public readonly Rectangle[][] </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
            <xsl:text>    public GDGameLayerFactory </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
</xsl:text>
        </xsl:for-each>
        <xsl:text>
    private </xsl:text><xsl:value-of select="$class" /><xsl:text>() : base(AnimationBehavior.getInstance())
    {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
                <xsl:text>        Features features = Features.getInstance();
        OpenGLFeatureFactory openGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        bool isThreed = features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D);
        this.animationInterfaceFactoryInterfaceFactory.init(-1);
        float scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/j2se" /><xsl:text>);
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>        float scale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance().scale);
        this.animationInterfaceFactoryInterfaceFactory.init(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:for-each select="objects">
            <xsl:call-template name="gd-object-resources">
                <xsl:with-param name="state" select="$state" />
            </xsl:call-template>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
            <xsl:text>        this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
    }
</xsl:text>
        <xsl:if test="objects[type = 'TextObject::Text']">
            <xsl:text>
    private sealed class TextLayerFactory : GDCustomGameLayerFactory
    {
        private readonly float scale;

        public TextLayerFactory(float scale, BasicArrayList layers, BasicArrayList destroyed,
            Group[] groups, BasicArrayList behaviors, AnimationInterfaceFactoryInterface[] animations,
            BasicAnimationInterfaceFactoryInterface[] procedural, Rectangle bounds, Rectangle[][] rectangles)
            : base(NullAnimationFactory.getFactoryInstance(), layers, destroyed, groups, behaviors,
                animations, procedural, bounds, rectangles, GDAnimationBehaviorBaseFactory.getInstance())
        {
            this.scale = scale;
        }

        public override Rectangle init(GDObject gdObject, float scaleX, float scaleY)
        {
            var text = (CustomTextAnimationFactory) this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = (int) (text.getWidth() / this.scale);
            gdObject.height = (int) text.getHeight();
            return new Rectangle(PointFactory.getInstance().ZERO_ZERO, this.layerInfo.getWidth(), this.layerInfo.getHeight());
        }
    }
</xsl:text>
        </xsl:if>
        <xsl:text>}
</xsl:text>
    </xsl:template>

    <xsl:template name="gd-object-resources">
        <xsl:param name="state" />
        <xsl:variable name="name" select="name" />
        <xsl:variable name="constant" select="translate($name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')" />
        <xsl:text>        {
            var animations = (AnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.</xsl:text><xsl:value-of select="$constant" /><xsl:text>_ANIMATION_NAME);
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray = (AnimationInterfaceFactoryInterface[]) animations.getAnimationInterfaceFactoryInterfaceArray();
            var procedural = (BaseAnimationInterfaceFactoryInterfaceComposite) this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources.</xsl:text><xsl:value-of select="$constant" /><xsl:text>_PROCEDURAL_ANIMATION_NAME);
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = (BasicAnimationInterfaceFactoryInterface[]) procedural.getBasicAnimationInterfaceFactoryInterfaceArray();
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle(this.specialAnimationResources.</xsl:text><xsl:value-of select="$constant" /><xsl:text>_RECTANGLE_NAME);
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays(this.specialAnimationResources.</xsl:text><xsl:value-of select="$constant" /><xsl:text>_ANIMATION_NAME);
            BasicArrayList behaviors = new BasicArrayListD();
</xsl:text>
        <xsl:choose>
            <xsl:when test="type = 'TextObject::Text'">
                <xsl:text>            int color = this.basicColorUtil.getARGB(255, </xsl:text><xsl:value-of select="color/r" /><xsl:text>, </xsl:text><xsl:value-of select="color/g" /><xsl:text>, </xsl:text><xsl:value-of select="color/b" /><xsl:text>);
            var text = (CustomTextAnimationFactory) this.</xsl:text><xsl:value-of select="$name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray[0];
            text.basicColor = this.smallBasicColorCacheFactory.getAndOrCreate(color);
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>LayerInfo.setWidth((int) (text.getWidth() / scale));
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>LayerInfo.setHeight((int) text.getHeight());
            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerFactory = new TextLayerFactory(scale, </xsl:text>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>            this.</xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(), </xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerList, this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="$name" /><xsl:text>GDGameLayerDestroyedList,
                new Group[] { </xsl:text>
        <xsl:for-each select="../objectsGroups[objects/name = $name]">
            <xsl:text>this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface, </xsl:text>
        </xsl:for-each>
        <xsl:text>this.</xsl:text><xsl:value-of select="$state" /><xsl:text>.</xsl:text><xsl:value-of select="$name" /><xsl:text>GroupInterface }, behaviors,
                this.</xsl:text><xsl:value-of select="$name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="$name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray,
                this.</xsl:text><xsl:value-of select="$name" /><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="$name" /><xsl:text>RectangleArrayOfArrays</xsl:text>
        <xsl:if test="type != 'TextObject::Text'">
            <xsl:text>, GDRotationBehaviorFactory.getInstance()</xsl:text>
        </xsl:if>
        <xsl:text>);
        }
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
