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
<xsl:template name="gd-resources">
        <xsl:param name="index" select="-1" />
        <xsl:param name="class" select="'GDGlobalsGDResources'" />
        <xsl:param name="factory" select="'GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'" />
        <xsl:param name="resources" select="'GDGlobalSpecialAnimationResources'" />
        <xsl:variable name="globals"><xsl:choose><xsl:when test="$index = -1">GDGameGlobals</xsl:when><xsl:otherwise><xsl:value-of select="concat('GD', $index, 'SpecialAnimationGlobals')" /></xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>// Generated Code Do Not Modify
module org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$class" /><xsl:text>;
import jall;
static import org_allbinary_animation_AnimationBehavior;
static import org_allbinary_animation_special_SpecialAnimation;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_AnimationInterfaceFactoryInterfaceComposite;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BaseAnimationInterfaceFactoryInterfaceComposite;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_animation_text_CustomTextAnimationFactory;
static import org_allbinary_animation_image_</xsl:text><xsl:value-of select="$factory" /><xsl:text>;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$resources" /><xsl:text>;
static import org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$globals" /><xsl:text>;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_GDGameLayerFactory;
static import org_allbinary_game_layer_GDCustomGameLayerFactory;
static import org_allbinary_game_layer_GDRotationBehaviorFactory;
static import org_allbinary_game_layer_GDAnimationBehaviorBaseFactory;
static import org_allbinary_game_layer_NullGDGameLayerFactory;
static import org_allbinary_game_layout_GDConfig;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_color_BasicColorUtil;
static import org_allbinary_graphics_color_SmallBasicColorCacheFactory;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;

class </xsl:text><xsl:value-of select="$class" /><xsl:text> : org_allbinary_animation_special_SpecialAnimation.SpecialAnimation {
    alias AnimationBehavior = org_allbinary_animation_AnimationBehavior.AnimationBehavior;
    alias SpecialAnimation = org_allbinary_animation_special_SpecialAnimation.SpecialAnimation;
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias AnimationInterfaceFactoryInterfaceComposite = org_allbinary_animation_AnimationInterfaceFactoryInterfaceComposite.AnimationInterfaceFactoryInterfaceComposite;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias BaseAnimationInterfaceFactoryInterfaceComposite = org_allbinary_animation_BaseAnimationInterfaceFactoryInterfaceComposite.BaseAnimationInterfaceFactoryInterfaceComposite;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias CustomTextAnimationFactory = org_allbinary_animation_text_CustomTextAnimationFactory.CustomTextAnimationFactory;
    alias </xsl:text><xsl:value-of select="$factory" /><xsl:text> = org_allbinary_animation_image_</xsl:text><xsl:value-of select="$factory" /><xsl:text>.</xsl:text><xsl:value-of select="$factory" /><xsl:text>;
    alias </xsl:text><xsl:value-of select="$resources" /><xsl:text> = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$resources" /><xsl:text>.</xsl:text><xsl:value-of select="$resources" /><xsl:text>;
    alias </xsl:text><xsl:value-of select="$globals" /><xsl:text> = org_allbinary_game_canvas_</xsl:text><xsl:value-of select="$globals" /><xsl:text>.</xsl:text><xsl:value-of select="$globals" /><xsl:text>;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GDGameLayerFactory = org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory;
    alias GDCustomGameLayerFactory = org_allbinary_game_layer_GDCustomGameLayerFactory.GDCustomGameLayerFactory;
    alias GDRotationBehaviorFactory = org_allbinary_game_layer_GDRotationBehaviorFactory.GDRotationBehaviorFactory;
    alias GDAnimationBehaviorBaseFactory = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory;
    alias NullGDGameLayerFactory = org_allbinary_game_layer_NullGDGameLayerFactory.NullGDGameLayerFactory;
    alias GDConfig = org_allbinary_game_layout_GDConfig.GDConfig;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias BasicColorUtil = org_allbinary_graphics_color_BasicColorUtil.BasicColorUtil;
    alias SmallBasicColorCacheFactory = org_allbinary_graphics_color_SmallBasicColorCacheFactory.SmallBasicColorCacheFactory;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;

</xsl:text>
        <xsl:call-template name="d-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    AnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray;
    BasicAnimationInterfaceFactoryInterface[] </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;
    Rectangle </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo;
    Rectangle[][] </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays;
    GDGameLayerFactory </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:text>    private </xsl:text><xsl:value-of select="$factory" /><xsl:text> imageFactory;

    this() {
        super(AnimationBehavior.getInstance());
        auto globals = </xsl:text><xsl:value-of select="$globals" /><xsl:text>.getInstance();
        auto keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance();
        this.imageFactory = new </xsl:text><xsl:value-of select="$factory" /><xsl:text>();
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList = new BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
</xsl:text>
        </xsl:for-each>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>        this.imageFactory.init_(-1);
        float scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/j2se" /><xsl:text>);
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>        float scale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance().scale);
        this.imageFactory.init_(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="name" />
            <xsl:variable name="groups" select="../objectsGroups[objects/name = $object]" />
            <xsl:variable name="key" select="translate(name, $d-lower, $d-upper)" />
        <xsl:text>        {
            auto animations = jcast!(AnimationInterfaceFactoryInterfaceComposite)(
                this.imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME));
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray = jarrayOf!(AnimationInterfaceFactoryInterface[])(animations.getAnimationInterfaceFactoryInterfaceArray());
            auto procedural = jcast!(BaseAnimationInterfaceFactoryInterfaceComposite)(
                this.imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_PROCEDURAL_ANIMATION_NAME));
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = jarrayOf!(BasicAnimationInterfaceFactoryInterface[])(procedural.getBasicAnimationInterfaceFactoryInterfaceArray());
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo = this.imageFactory.getRectangle(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_RECTANGLE_NAME);
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays = this.imageFactory.getRectangleArrayOfArrays(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME);
            auto groups = jtyped(cast(Group[])[
</xsl:text>
            <xsl:for-each select="$groups">
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface,
</xsl:text>
            </xsl:for-each>
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface
            ]);
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>            int color = BasicColorUtil.getInstance().getARGB(255, </xsl:text><xsl:value-of select="color/r" /><xsl:text>, </xsl:text><xsl:value-of select="color/g" /><xsl:text>, </xsl:text><xsl:value-of select="color/b" /><xsl:text>);
            auto text = jcast!(CustomTextAnimationFactory)(this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
            text.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(color);
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setWidth(jdoubleToInt(cast(float) text.getWidth() / scale));
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setHeight(text.getHeight());
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = new TextFactory(scale,
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>            this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = new GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(),
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList, groups, new BasicArrayListD(),
                this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray,
                this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays
</xsl:text>
            <xsl:if test="type != 'TextObject::Text'">
        <xsl:text>                , GDRotationBehaviorFactory.getInstance()
</xsl:text>
            </xsl:if>
        <xsl:text>            );
        }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }

</xsl:text>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text>    private static final class TextFactory : org_allbinary_game_layer_GDCustomGameLayerFactory.GDCustomGameLayerFactory {
        private float textScale;
        this(float scale, BasicArrayList layers, BasicArrayList destroyed, Group[] groups, BasicArrayList behaviors,
             AnimationInterfaceFactoryInterface[] animations, BasicAnimationInterfaceFactoryInterface[] procedural,
             Rectangle bounds, Rectangle[][] rectangles) {
            super(NullAnimationFactory.getFactoryInstance(), layers, destroyed, groups, behaviors,
                  animations, procedural, bounds, rectangles, GDAnimationBehaviorBaseFactory.getInstance());
            this.textScale = scale;
        }

        override Rectangle init_(GDObject gdObject, float scaleX, float scaleY) {
            auto text = jcast!(CustomTextAnimationFactory)(this.animationInterfaceFactoryInterfaceArray[0]);
            gdObject.width = jdoubleToInt(cast(float) text.getWidth() / textScale);
            gdObject.height = text.getHeight();
            return new Rectangle(PointFactory.getInstance().ZERO_ZERO, this.layerInfo.getWidth(), this.layerInfo.getHeight());
        }
    }
</xsl:text>
        </xsl:if>
        <xsl:text>}
</xsl:text>
    </xsl:template>
</xsl:stylesheet>
