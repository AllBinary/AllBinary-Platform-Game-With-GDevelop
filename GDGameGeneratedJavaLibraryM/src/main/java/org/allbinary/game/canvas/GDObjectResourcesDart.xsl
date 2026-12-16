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
        <xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas

</xsl:text>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text>import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/org/allbinary/animation/text/CustomTextAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDAnimationBehaviorBaseFactory.dart';
import 'package:allbinary/org/allbinary/graphics/PointFactory.dart';
import 'package:allbinary/org/allbinary/graphics/color/BasicColorUtil.dart';
import 'package:allbinary/org/allbinary/graphics/color/SmallBasicColorCacheFactory.dart';
</xsl:text>
        </xsl:if>
        <xsl:text>import 'package:allbinary/org/allbinary/animation/AnimationBehavior.dart';
import 'package:allbinary/org/allbinary/animation/special/SpecialAnimation.dart';
import 'package:allbinary/org/allbinary/animation/image/</xsl:text><xsl:value-of select="$factory" /><xsl:text>.dart';
</xsl:text>
        <xsl:if test="objects">
        <xsl:text>import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/AnimationInterfaceFactoryInterfaceComposite.dart';
import 'package:allbinary/org/allbinary/animation/BasicAnimationInterfaceFactoryInterface.dart';
import 'package:allbinary/org/allbinary/animation/BaseAnimationInterfaceFactoryInterfaceComposite.dart';
import 'package:allbinary/org/allbinary/animation/NullAnimationFactory.dart';
import 'package:allbinary/org/allbinary/game/canvas/</xsl:text><xsl:value-of select="$resources" /><xsl:text>.dart';
import 'package:allbinary/org/allbinary/game/identification/Group.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCustomGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/game/layer/NullGDGameLayerFactory.dart';
import 'package:allbinary/org/allbinary/graphics/Rectangle.dart';
import 'package:allbinary/org/allbinary/util/BasicArrayListD.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="objects[type != 'TextObject::Text']">
        <xsl:text>import 'package:allbinary/org/allbinary/game/layer/GDRotationBehaviorFactory.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="objects or $index != -1">
        <xsl:text>import 'package:allbinary/org/allbinary/game/layout/GDConfig.dart';
</xsl:text>
        </xsl:if>
        <xsl:if test="objectsGroups or objects[type = 'TextObject::Text']">
        <xsl:text>import 'package:allbinary/org/allbinary/util/BasicArrayList.dart';
</xsl:text>
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>import 'package:allbinary/org/allbinary/game/canvas/GDGameGlobals.dart';
</xsl:text>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.dart';
import 'package:allbinary/org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals.dart';
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:text>
class </xsl:text><xsl:value-of select="$class" /><xsl:text> extends SpecialAnimation {
</xsl:text>
        <xsl:call-template name="dart-singleton"><xsl:with-param name="class" select="$class" /></xsl:call-template>
        <xsl:for-each select="objectsGroups">
        <xsl:text>    final BasicArrayList </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactoryList = BasicArrayListD();
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objects">
        <xsl:text>    late List&lt;AnimationInterfaceFactoryInterface?> </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray;
    late List&lt;BasicAnimationInterfaceFactoryInterface?> </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray;
    late Rectangle </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo;
    late List&lt;List&lt;Rectangle?>?> </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays;
    GDGameLayerFactory </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
</xsl:text>
        </xsl:for-each>
        <xsl:text>    final imageFactory = </xsl:text><xsl:value-of select="$factory" /><xsl:text>();

    </xsl:text><xsl:value-of select="$class" /><xsl:text>() : super(AnimationBehavior.getInstance()) {
</xsl:text>
        <xsl:if test="objects">
        <xsl:text>        final keys = </xsl:text><xsl:value-of select="$resources" /><xsl:text>.getInstance();
</xsl:text>
        </xsl:if>
        <xsl:choose>
            <xsl:when test="$index = -1">
        <xsl:text>        GDGameGlobals.getInstance();
        imageFactory.init(-1);
</xsl:text>
                <xsl:if test="objects">
        <xsl:text>        final globals = GDGameGlobals.getInstance();
        final scale = GDConfig.getInstance().getGameScale(</xsl:text><xsl:value-of select="translate(properties/scale/android,'f','')" /><xsl:text>, </xsl:text><xsl:value-of select="translate(properties/scale/html,'f','')" /><xsl:text>, </xsl:text><xsl:value-of select="translate(properties/scale/j2se,'f','')" /><xsl:text>);
</xsl:text>
                </xsl:if>
            </xsl:when>
            <xsl:otherwise>
        <xsl:text>        final globals = GD</xsl:text><xsl:value-of select="$index" /><xsl:text>SpecialAnimationGlobals.getInstance();
        final scale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="$index" /><xsl:text>LayoutUtil.getInstance().scale);
        imageFactory.init(</xsl:text><xsl:value-of select="$index" /><xsl:text>);
</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
        <xsl:for-each select="objects">
            <xsl:variable name="object" select="name" />
            <xsl:variable name="groups" select="../objectsGroups[objects/name = $object]" />
            <xsl:variable name="key" select="translate(name, $dart-lower, $dart-upper)" />
        <xsl:text>        {
            final animations = imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME)
                as AnimationInterfaceFactoryInterfaceComposite;
            </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray = animations.getAnimationInterfaceFactoryInterfaceArray();
            final procedural = imageFactory.getBasicAnimationInterfaceFactoryInstance(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_PROCEDURAL_ANIMATION_NAME)
                as BaseAnimationInterfaceFactoryInterfaceComposite;
            </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = procedural.getBasicAnimationInterfaceFactoryInterfaceArray();
            </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo = imageFactory.getRectangle(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_RECTANGLE_NAME);
            </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays = imageFactory.getRectangleArrayOfArrays(keys.</xsl:text><xsl:value-of select="$key" /><xsl:text>_ANIMATION_NAME);
            final groups = &lt;Group?>[
</xsl:text>
            <xsl:for-each select="$groups">
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface,
</xsl:text>
            </xsl:for-each>
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GroupInterface,
            ];
</xsl:text>
            <xsl:choose>
                <xsl:when test="type = 'TextObject::Text'">
        <xsl:text>            final color = BasicColorUtil.getInstance().getARGB(255, </xsl:text><xsl:value-of select="color/r" /><xsl:text>, </xsl:text><xsl:value-of select="color/g" /><xsl:text>, </xsl:text><xsl:value-of select="color/b" /><xsl:text>);
            final text = </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray[0] as CustomTextAnimationFactory;
            text.basicColor = SmallBasicColorCacheFactory.getInstance().getAndOrCreate(color);
            </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setWidth(JMath.toInt32(text.getWidth() / scale));
            </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo.setHeight(text.getHeight());
            </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = _TextFactory(scale,
</xsl:text>
                </xsl:when>
                <xsl:otherwise>
        <xsl:text>            </xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory = GDCustomGameLayerFactory(NullAnimationFactory.getFactoryInstance(),
</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        <xsl:text>                globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerList, globals.</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerDestroyedList,
                groups, BasicArrayListD(), </xsl:text><xsl:value-of select="name" /><xsl:text>AnimationInterfaceFactoryInterfaceArray,
                </xsl:text><xsl:value-of select="name" /><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray, </xsl:text><xsl:value-of select="name" /><xsl:text>LayerInfo, </xsl:text><xsl:value-of select="name" /><xsl:text>RectangleArrayOfArrays,
</xsl:text>
            <xsl:if test="type != 'TextObject::Text'">
        <xsl:text>                GDRotationBehaviorFactory.getInstance(),
</xsl:text>
            </xsl:if>
        <xsl:text>            );
        }
</xsl:text>
        </xsl:for-each>
        <xsl:for-each select="objectsGroups/objects">
        <xsl:text>        </xsl:text><xsl:value-of select="../name" /><xsl:text>GDGameLayerFactoryList.add(</xsl:text><xsl:value-of select="name" /><xsl:text>GDGameLayerFactory);
</xsl:text>
        </xsl:for-each>
        <xsl:text>    }
}
</xsl:text>
        <xsl:if test="objects[type = 'TextObject::Text']">
        <xsl:text>class _TextFactory extends GDCustomGameLayerFactory {
    final double textScale;
    _TextFactory(this.textScale, BasicArrayList layers, BasicArrayList destroyed,
        List&lt;Group?> groups, BasicArrayList behaviors, List&lt;AnimationInterfaceFactoryInterface?> animations,
        List&lt;BasicAnimationInterfaceFactoryInterface?> procedural, Rectangle bounds, List&lt;List&lt;Rectangle?>?> rectangles)
        : super(NullAnimationFactory.getFactoryInstance(), layers, destroyed, groups, behaviors,
                animations, procedural, bounds, rectangles, GDAnimationBehaviorBaseFactory.getInstance());

    @override
    Rectangle init(dynamic gdObject, dynamic scaleX, dynamic scaleY) {
        final text = animationInterfaceFactoryInterfaceArray[0] as CustomTextAnimationFactory;
        gdObject.width = JMath.toInt32(text.getWidth() / textScale);
        gdObject.height = text.getHeight();
        return Rectangle(PointFactory.getInstance().ZERO_ZERO, layerInfo.getWidth(), layerInfo.getHeight());
    }
}
</xsl:text>
        </xsl:if>
    </xsl:template>
</xsl:stylesheet>
