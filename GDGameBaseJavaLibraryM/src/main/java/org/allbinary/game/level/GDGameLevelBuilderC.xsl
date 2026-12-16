<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
<xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
<xsl:if test="objects[type = 'TileMap::TileMap' or type = 'TiledSpriteObject::TiledSprite' or behaviors/type = 'PathfindingBehavior::PathfindingBehavior']">
    <xsl:message terminate="yes">C23 desktop rendering requires a non-tiled layout without pathfinding.</xsl:message>
</xsl:if>
<xsl:variable name="layoutName">
    <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
</xsl:variable>
<xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:variable name="layoutIndex" select="position() - 1"/>
<xsl:text>#ifndef ORG_ALLBINARY_GAME_LEVEL_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>LEVELBUILDER_H
#define ORG_ALLBINARY_GAME_LEVEL_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>LEVELBUILDER_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.level

#include &lt;ctype.h&gt;
#include &lt;math.h&gt;
#include &lt;stdint.h&gt;
#include &lt;stdio.h&gt;
#include &lt;stdlib.h&gt;
#include &lt;string.h&gt;
#include &lt;strings.h&gt;
#include "allbinary_java.h"
typedef struct ArtificialIntelligenceInterfaceFactoryInterfaceFactory ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
typedef struct GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct TempNoMapMovementBehavior TempNoMapMovementBehavior;
typedef struct TempMovementBehaviorFactory TempMovementBehaviorFactory;
typedef struct GDResources GDResources;
typedef struct BasicColor BasicColor;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct LayerInterfaceFactory LayerInterfaceFactory;
typedef struct LayerInterfaceVisitor LayerInterfaceVisitor;
typedef struct CommonSeps CommonSeps;
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct GDConfig GDConfig;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
// #include "java/io/ByteArrayInputStream.h"
// #include "java/io/InputStream.h"
// #include "java/util/Arrays.h"
// #include "javax/microedition/lcdui/Image.h"
// #include "javax/microedition/lcdui/game/TiledLayer.h"
// #include "org/allbinary/J2MEUtil.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals.h"
// #include "org/allbinary/game/canvas/GDGameGlobals.h"
// #include "org/allbinary/game/configuration/feature/Features.h"
// #include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
// #include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
// #include "org/allbinary/game/layer/GDCustomGameLayer.h"
// #include "org/allbinary/game/layer/GDGameLayer.h"
// #include "org/allbinary/game/layer/special/TempMapMovementBehavior.h"
// #include "org/allbinary/game/layout/GDObject.h"
// #include "org/allbinary/game/map/GDGeographicMap.h"
// #include "org/allbinary/game/rand/MyRandomFactory.h"
// #include "org/allbinary/game/gd/resource/GDLazyResources.h"
// #include "org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h"
// #include "org/allbinary/graphics/displayable/DisplayInfoSingleton.h"
// #include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
// #include "org/allbinary/graphics/displayable/event/DisplayChangeEvent.h"
// #include "org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h"
// #include "org/allbinary/graphics/displayable/event/DisplayChangeEventListener.h"
// #include "org/allbinary/image/ImageCache.h"
// #include "org/allbinary/image/ImageCacheFactory.h"
#include "org/allbinary/layer/LayerInterfaceVisitor.h"
// #include "org/allbinary/logic/string/StringMaker.h"
// #include "org/allbinary/logic/util/event/AllBinaryEventObject.h"
// #include "org/allbinary/logic/system/PlatformAssetManager.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapInterface.h"
// #include "org/allbinary/media/graphics/geography/map/platform/TileSetToGeographicMapUtil.h"
// #include "org/allbinary/util/ArrayUtil.h"
// #include "org/allbinary/util/BasicArrayList.h"
// #include "org/allbinary/util/BasicArrayListD.h"
// #include "org/mapeditor/loader/TiledMapLoaderFromJSONFactory.h"
// #include "org/mapeditor/core/TileLayer.h"
// #include "org/mapeditor/core/TileSet.h"
// #include "org/mapeditor/core/TiledMap.h"
// #include "org/mapeditor/io/GDJSONMapReader.h"
// #include "org/mapeditor/io/TiledJSONUtil.h"
// #include "org/allbinary/util/ABHashtable.h"
// #include "org/allbinary/AndroidUtil.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder;
struct GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder {
    LayerInterfaceVisitor LayerInterfaceVisitor_interface;
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    CommonSeps* commonSeps;
    BasicColor** COLORS;
    GDResources* gdResources;
    AllBinaryGameLayerManager* layerManager;
    int32_t generatedWidth;
    int32_t generatedHeight;
};


GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_new(AllBinaryGameLayerManager* layerManager);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_init(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this, AllBinaryGameLayerManager* layerManager);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_build(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this);

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_visit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this, AllBinaryLayer* layerInterface);
#define GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_new1 GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_new
#define GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_init1 GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_register(void);


#endif // ORG_ALLBINARY_GAME_LEVEL_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>LEVELBUILDER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LEVEL_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>LEVELBUILDER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LEVEL_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>LEVELBUILDER_H_AFTER_STRUCT

// #include "java/io/ByteArrayInputStream.h"
// #include "java/io/InputStream.h"
// #include "java/util/Arrays.h"
// #include "javax/microedition/lcdui/Image.h"
// #include "javax/microedition/lcdui/game/TiledLayer.h"
// #include "org/allbinary/J2MEUtil.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources.h"
// #include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals.h"
// #include "org/allbinary/game/canvas/GDGameGlobals.h"
// #include "org/allbinary/game/configuration/feature/Features.h"
// #include "org/allbinary/game/layer/AllBinaryJ2METiledLayer.h"
// #include "org/allbinary/game/layer/AllBinaryTiledLayer.h"
// #include "org/allbinary/game/layer/GDCustomGameLayer.h"
// #include "org/allbinary/game/layer/GDGameLayer.h"
// #include "org/allbinary/game/layer/special/TempMapMovementBehavior.h"
// #include "org/allbinary/game/layout/GDObject.h"
// #include "org/allbinary/game/map/GDGeographicMap.h"
// #include "org/allbinary/game/rand/MyRandomFactory.h"
// #include "org/allbinary/game/gd/resource/GDLazyResources.h"
// #include "org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition.h"
// #include "org/allbinary/graphics/displayable/DisplayInfoSingleton.h"
// #include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
// #include "org/allbinary/graphics/displayable/event/DisplayChangeEvent.h"
// #include "org/allbinary/graphics/displayable/event/DisplayChangeEventHandler.h"
// #include "org/allbinary/graphics/displayable/event/DisplayChangeEventListener.h"
// #include "org/allbinary/image/ImageCache.h"
// #include "org/allbinary/image/ImageCacheFactory.h"
#include "org/allbinary/layer/LayerInterfaceVisitor.h"
// #include "org/allbinary/logic/string/StringMaker.h"
// #include "org/allbinary/logic/util/event/AllBinaryEventObject.h"
// #include "org/allbinary/logic/system/PlatformAssetManager.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.h"
// #include "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface.h"
// #include "org/allbinary/media/graphics/geography/map/GeographicMapInterface.h"
// #include "org/allbinary/media/graphics/geography/map/platform/TileSetToGeographicMapUtil.h"
// #include "org/allbinary/util/ArrayUtil.h"
// #include "org/allbinary/util/BasicArrayList.h"
// #include "org/allbinary/util/BasicArrayListD.h"
// #include "org/mapeditor/loader/TiledMapLoaderFromJSONFactory.h"
// #include "org/mapeditor/core/TileLayer.h"
// #include "org/mapeditor/core/TileSet.h"
// #include "org/mapeditor/core/TiledMap.h"
// #include "org/mapeditor/io/GDJSONMapReader.h"
// #include "org/mapeditor/io/TiledJSONUtil.h"
// #include "org/allbinary/util/ABHashtable.h"
// #include "org/allbinary/AndroidUtil.h"

#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/game/gd/resource/GDResources.h")
#include "org/allbinary/game/gd/resource/GDResources.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_LEVEL_GDGAME</xsl:text><xsl:value-of select="translate($className, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>LEVELBUILDER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
//@@ABSOURCE@@
// Generated Code Do Not Modify
#include "org/allbinary/game/level/GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder.h"
#include "org/allbinary/game/ai/ArtificialIntelligenceInterfaceFactoryInterfaceFactory.h"
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.h"
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#include "org/allbinary/game/layer/special/TempNoMapMovementBehavior.h"
#include "org/allbinary/game/layer/special/TempMovementBehaviorFactory.h"
#include "org/allbinary/game/gd/resource/GDResources.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/layer/LayerInterfaceFactory.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/game/layout/GDConfig.h"
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.h")
#include "org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil.h"
#endif
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#endif
#if __has_include("org/allbinary/game/layer/special/TempMovementBehaviorFactory.h")
#include "org/allbinary/game/layer/special/TempMovementBehaviorFactory.h"
#endif







void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", nullptr);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "init", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "init()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "init@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "build", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_build);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "build()", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_build);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "build@1", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_build);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "visit", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_visit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "visit(AllBinaryLayer|)", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_visit);
    java_register_method("GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder", "visit@2", (void*) GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_visit);
}

static void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initFields(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this) {
    this-&gt;logUtil = LogUtil_getInstance();
    this-&gt;commonStrings = CommonStrings_getInstance();
    this-&gt;commonSeps = CommonSeps_getInstance();
    this-&gt;COLORS = ((BasicColor**) java_array_from(sizeof(BasicColor*), sizeof((BasicColor*[]){ BasicColorFactory_getInstance()-&gt;RED, BasicColorFactory_getInstance()-&gt;GREEN }) / sizeof(BasicColor*), (BasicColor*[]){ BasicColorFactory_getInstance()-&gt;RED, BasicColorFactory_getInstance()-&gt;GREEN }));
    this-&gt;gdResources = GDResources_getInstance();
    
    
    
}


void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_init(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this, AllBinaryGameLayerManager* layerManager) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_register();
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_staticInit();
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initFields(this);
        this-&gt;layerManager = layerManager;
}

GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_new(AllBinaryGameLayerManager* layerManager) {
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this = java_object_alloc(sizeof(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder), "GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder");
    GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_init(this, layerManager);
    return this;
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this) {
        float scale = GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil_getInstance()-&gt;scale;
        int32_t scaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name, 'Scaled'))"/><xsl:text>;
        float scaleTouchButtons = </xsl:text>
<xsl:if test="$layoutIndex = 1"><xsl:text>GDConfig_getGameScale(GDConfig_getInstance(), </xsl:text><xsl:value-of select="/game/properties/scale/android"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/html"/><xsl:text>, </xsl:text><xsl:value-of select="/game/properties/scale/j2se"/><xsl:text>)</xsl:text></xsl:if>
<xsl:text></xsl:text>
<xsl:if test="$layoutIndex != 1"><xsl:text>1.0f</xsl:text></xsl:if>
<xsl:text>;
        LayerInterfaceFactory* layerInterfaceFactory = LayerInterfaceFactory_getInstance();
        LayerInterfaceFactory_initMethod(layerInterfaceFactory);
        TempMovementBehaviorFactory_getInstance()-&gt;movementBehavior = TempNoMapMovementBehavior_getInstance();
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory* artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory_getInstance();
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory_clear(artificialIntelligenceInterfaceFactoryInterfaceFactory);
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_build(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this) {
        ((typeof(&amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod)) java_virtual_method(this, "init", "init()", (void*) &amp;GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_initMethod))(this);
}


// throws Exception
void GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder_visit(GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder* this, AllBinaryLayer* layerInterface) {
        AllBinaryLayer_setVisible(layerInterface, true);
        AllBinaryGameLayerManager_append(this-&gt;layerManager, layerInterface);
}

</xsl:text>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>
