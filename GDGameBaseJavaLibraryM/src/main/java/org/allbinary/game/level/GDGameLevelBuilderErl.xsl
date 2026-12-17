<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl"/>
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:for-each select="layouts">
  <xsl:if test="position() - 1 = <GD_CURRENT_INDEX>">
    <xsl:variable name="layoutIndex" select="position() - 1"/>
    <xsl:variable name="layoutName">
      <xsl:call-template name="camelcase"><xsl:with-param name="text" select="translate(name, '_', ' ')"/></xsl:call-template>
    </xsl:variable>
    <xsl:variable name="className" select="translate($layoutName, ' ', '')"/>
<xsl:text>%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.game.level
% import java.io.ByteArrayInputStream
% import java.io.InputStream
% import java.util.Arrays
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.J2MEUtil
% import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>GDObjectsFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>SpecialAnimationGlobals
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.AllBinaryJ2METiledLayer
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.special.TempMapMovementBehavior
% import org.allbinary.game.layer.special.TempNoMapMovementBehavior
% import org.allbinary.game.layer.special.TempMovementBehaviorFactory
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.map.GDGeographicMap
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.game.gd.resource.GDLazyResources
% import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.graphics.displayable.event.DisplayChangeEvent
% import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler
% import org.allbinary.graphics.displayable.event.DisplayChangeEventListener
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.LayerInterfaceFactory
% import org.allbinary.layer.LayerInterfaceVisitor
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.PlatformAssetManager
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.GeographicMapInterface
% import org.allbinary.media.graphics.geography.map.platform.TileSetToGeographicMapUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.mapeditor.loader.TiledMapLoaderFromJSONFactory
% import org.mapeditor.core.TileLayer
% import org.mapeditor.core.TileSet
% import org.mapeditor.core.TiledMap
% import org.mapeditor.io.GDJSONMapReader
% import org.mapeditor.io.TiledJSONUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layout.GDConfig

-module('GDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder').
-allbinary_package('org.allbinary.game.level').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LayerInterfaceVisitor
-allbinary_implements(['LayerInterfaceVisitor']).

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'commonSeps_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'}, 'CommonSeps':getInstance()),
    erlang:put({This, 'COLORS_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'}, array:from_list([erlang:get({'BasicColorFactory':getInstance(), 'RED'}), erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})])),
    erlang:put({This, 'gdResources_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'}, 'GDResources':getInstance()),
    allbinary_java:init_field(This, 'layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder', undefined),
    allbinary_java:init_field(This, 'generatedWidth_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder', 0),
    allbinary_java:init_field(This, 'generatedHeight_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder', 0),
    ok.


new(LayerManager) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerManager),
    This.

'$init'(This, LayerManager) -&gt;
    init_fields(This),
        erlang:put({This, 'layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'}, LayerManager).

% throws Exception
init(This) -&gt;
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$layoutIndex"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = </xsl:text><xsl:value-of select="1 + number(contains(name,'Scaled'))"/><xsl:text>,
</xsl:text>
<xsl:choose><xsl:when test="$layoutIndex = 0"><xsl:text>        ScaleTouchButtons = 1.0,
        LayerInterfaceFactory = 'LayerInterfaceFactory':getInstance(),
        (erlang:get({LayerInterfaceFactory, '$class'})):init(LayerInterfaceFactory),
        erlang:put({'TempMovementBehaviorFactory':getInstance(), movementBehavior}, 'TempNoMapMovementBehavior':getInstance()),
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory = 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory':getInstance(),
        (erlang:get({ArtificialIntelligenceInterfaceFactoryInterfaceFactory, '$class'})):clear(ArtificialIntelligenceInterfaceFactoryInterfaceFactory).

% throws Exception
build(This) -&gt;
        (erlang:get({This, '$class'})):init(This).

% throws Exception
visit(This, LayerInterface) -&gt;
        (erlang:get({LayerInterface, '$class'})):setVisible(LayerInterface, true),
        (fun(Target_N68437) -&gt; (erlang:get({Target_N68437, '$class'})):append(Target_N68437, LayerInterface) end)(erlang:get({This, 'layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'})).
</xsl:text></xsl:when><xsl:otherwise><xsl:text>        ScaleTouchButtons = (fun(Target_N68099) -&gt; (erlang:get({Target_N68099, '$class'})):getGameScale(Target_N68099, </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>) end)('GDConfig':getInstance()),
        LayerInterfaceFactory = 'LayerInterfaceFactory':getInstance(),
        (erlang:get({LayerInterfaceFactory, '$class'})):init(LayerInterfaceFactory),
        erlang:put({'TempMovementBehaviorFactory':getInstance(), movementBehavior}, 'TempNoMapMovementBehavior':getInstance()),
        ArtificialIntelligenceInterfaceFactoryInterfaceFactory = 'ArtificialIntelligenceInterfaceFactoryInterfaceFactory':getInstance(),
        (erlang:get({ArtificialIntelligenceInterfaceFactoryInterfaceFactory, '$class'})):clear(ArtificialIntelligenceInterfaceFactoryInterfaceFactory).

% throws Exception
build(This) -&gt;
        (erlang:get({This, '$class'})):init(This).

% throws Exception
visit(This, LayerInterface) -&gt;
        (erlang:get({LayerInterface, '$class'})):setVisible(LayerInterface, true),
        (fun(Target_N68472) -&gt; (erlang:get({Target_N68472, '$class'})):append(Target_N68472, LayerInterface) end)(erlang:get({This, 'layerManager_pGDGame</xsl:text><xsl:value-of select="$className"/><xsl:text>LevelBuilder'})).
</xsl:text></xsl:otherwise></xsl:choose>
<xsl:text>
</xsl:text>
</xsl:if></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
