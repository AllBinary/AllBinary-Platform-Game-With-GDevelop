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
        <xsl:variable name="state"><xsl:choose><xsl:when test="$index = -1">gameGlobals</xsl:when><xsl:otherwise>globals</xsl:otherwise></xsl:choose></xsl:variable>
        <xsl:text>// Generated Code Do Not Modify
class </xsl:text><xsl:value-of select="$class" /><xsl:text> : SpecialAnimation
{
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    BasicArrayList@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList;
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    AnimationInterfaceFactoryInterface@[]@ </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray;
    BasicAnimationInterfaceFactoryInterface@[]@ </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;
    Rectangle@ </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo;
    Rectangle@[]@[]@ </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays;
    GDGameLayerFactory@ </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory;
</xsl:text>
        </xsl:for-each>
        <xsl:text>    </xsl:text><xsl:value-of select="$factory" /><xsl:text>@ imageFactory;

    </xsl:text><xsl:value-of select="$class" /><xsl:text>@ jinit_</xsl:text><xsl:value-of select="$class" /><xsl:text>()
    {
        this.jinit_SpecialAnimation(AnimationBehavior::getInstance());
</xsl:text>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>        GDGameGlobals@ globals = GDGameGlobals::getInstance();
        GDUtil::getInstance();
        GDExtensionGDNodes::getInstance();
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>        GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals@ globals = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals::getInstance();
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>        </xsl:text><xsl:value-of select="$resources" /><xsl:text>@ keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>::getInstance();
        @this.imageFactory = </xsl:text><xsl:value-of select="$factory" /><xsl:text>().jinit_</xsl:text><xsl:value-of select="$factory" /><xsl:text>();
</xsl:text>
        <xsl:for-each select="objectsGroups">
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList = BasicArrayListD().jinit_BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>        @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory::NULL_GD_GAME_LAYER_FACTORY;
</xsl:text>
        </xsl:for-each>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>        this.imageFactory.init(-1);
        float scale = GDConfig::getInstance().getGameScale(</xsl:text><xsl:value-of select="properties/scale/android" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/html" /><xsl:text>, </xsl:text><xsl:value-of select="properties/scale/j2se" /><xsl:text>);
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>        float scale = GDConfig::getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil::getInstance().scale);
        this.imageFactory.init(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="name" />
            <xsl:variable name="groups" select="../objectsGroups[objects/name = $object]" />
            <xsl:variable name="key" select="translate(name, $as-lower, $as-upper)" />
        <xsl:text>        {
            AnimationInterfaceFactoryInterfaceComposite@ animations = cast&lt;AnimationInterfaceFactoryInterfaceComposite>(
                this.imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME));
            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray = animations.getAnimationInterfaceFactoryInterfaceArray();
            BaseAnimationInterfaceFactoryInterfaceComposite@ procedural = cast&lt;BaseAnimationInterfaceFactoryInterfaceComposite>(
                this.imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_PROCEDURAL_ANIMATION_NAME));
            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = procedural.getBasicAnimationInterfaceFactoryInterfaceArray();
            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo = this.imageFactory.getRectangle(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_RECTANGLE_NAME);
            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays = this.imageFactory.getRectangleArrayOfArrays(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME);
            Group@[]@ groups = array&lt;Group@>(</xsl:text><xsl:value-of select="count($groups) + 1" /><xsl:text>);
</xsl:text>
            <xsl:for-each select="$groups">
        <xsl:text>            @groups[</xsl:text><xsl:value-of select="position() - 1" /><xsl:text>] = globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
</xsl:text>
            </xsl:for-each>
        <xsl:text>            @groups[</xsl:text><xsl:value-of select="count($groups)" /><xsl:text>] = globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface;
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>            int color = BasicColorUtil::getInstance().getARGB(255, </xsl:text><xsl:value-of select="color/r" /><xsl:text>, </xsl:text><xsl:value-of select="color/g" /><xsl:text>, </xsl:text><xsl:value-of select="color/b" /><xsl:text>);
            CustomTextAnimationFactory@ text = cast&lt;CustomTextAnimationFactory>(this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray[0]);
            @text.basicColor = SmallBasicColorCacheFactory::getInstance().getAndOrCreate(color);
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setWidth(int(text.getWidth() / scale));
            this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setHeight(int(text.getHeight()));
            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = </xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory().jinit_TextFactory(scale,
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>            @this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory(
                NullAnimationFactory::getFactoryInstance(),
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList,
                groups, BasicArrayListD().jinit_BasicArrayListD(), this.</xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray,
                this.</xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, this.</xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, this.</xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>            );
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>                , GDRotationBehaviorFactory::getInstance());
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>        }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>        this.</xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList.add(this.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>        return this;
    }
}
</xsl:text>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text>class </xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory : GDCustomGameLayerFactory
{
    float textScale;

    </xsl:text><xsl:value-of select="$class" /><xsl:text>_TextFactory@ jinit_TextFactory(float scale, BasicArrayList@ layers, BasicArrayList@ destroyed,
        Group@[]@ groups, BasicArrayList@ behaviors, AnimationInterfaceFactoryInterface@[]@ animations,
        BasicAnimationInterfaceFactoryInterface@[]@ procedural, Rectangle@ bounds, Rectangle@[]@[]@ rectangles)
    {
        this.jinit_GDCustomGameLayerFactory(NullAnimationFactory::getFactoryInstance(), layers, destroyed,
            groups, behaviors, animations, procedural, bounds, rectangles, GDAnimationBehaviorBaseFactory::getInstance());
        this.textScale = scale;
        return this;
    }

    Rectangle@ init(GDObject@ gdObject, float scaleX, float scaleY)
    {
        CustomTextAnimationFactory@ text = cast&lt;CustomTextAnimationFactory>(this.animationInterfaceFactoryInterfaceArray[0]);
        gdObject.width = int(text.getWidth() / this.textScale);
        gdObject.height = text.getHeight();
        return Rectangle().jinit_Rectangle(PointFactory::getInstance().ZERO_ZERO, this.layerInfo.getWidth(), this.layerInfo.getHeight());
    }
}
</xsl:text>
        </xsl:if>
        <xsl:call-template name="as-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
    </xsl:template>
</xsl:stylesheet>
