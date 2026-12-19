<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimationInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.text.TextInterface
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.GameTypeFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupCommonFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehavior
% import org.allbinary.game.layer.form.GDTextInputAnimationBehavior
% import org.allbinary.game.layer.behavior.GDBehaviorUtil
% import org.allbinary.game.input.GameInputProcessor
% import org.allbinary.game.input.GameInputProcessorUtil
% import org.allbinary.game.input.GameKeyEventSourceInterface
% import org.allbinary.game.input.InputFactory
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.layer.special.Special1GameInputProcessor
% import org.allbinary.game.layer.special.Special2GameInputProcessor
% import org.allbinary.game.layer.special.SpecialFireGameInputProcessor
% import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor
% import org.allbinary.game.layer.special.SpecialRightGameInputProcessor
% import org.allbinary.game.layer.special.SpecialUpGameInputProcessor
% import org.allbinary.game.layer.special.TempMapMovementBehavior
% import org.allbinary.game.layer.special.TempMovementBehaviorFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.physics.acceleration.BasicAccelerationProperties
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.game.view.StaticTileLayerIntoPositionViewPosition
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.util.ABHashtable
</xsl:text><xsl:for-each select="layouts"><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil
</xsl:text></xsl:for-each><xsl:text>
-module('GDCustomGameLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TopViewCharacterInterface
-allbinary_super(['GDGameLayer']).
-allbinary_implements(['TopViewCharacterInterface']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('GDGameLayer', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'basicGeographicMapUtil_pGDCustomGameLayer'}, 'BasicGeographicMapUtil':getInstance()),
    erlang:put({This, 'gdBehaviorUtil_pGDCustomGameLayer'}, 'GDBehaviorUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGDCustomGameLayer'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGDCustomGameLayer'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'groupCommonFactory_pGDCustomGameLayer'}, 'GroupCommonFactory':getInstance()),
    allbinary_java:init_field(This, 'scale_pGDCustomGameLayer', 0.0),
    ok.


new(LayoutIndex, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, GdObject, AnimationBehavior, ResetAnimationBehavior) when is_integer(LayoutIndex), (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(GdName) orelse GdName =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(ResetAnimationBehavior) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayoutIndex, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, GdObject, AnimationBehavior, ResetAnimationBehavior),
    This.

'$init'(This, LayoutIndex, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, GdObject, AnimationBehavior, ResetAnimationBehavior) when is_integer(LayoutIndex), (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(GdName) orelse GdName =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(ResetAnimationBehavior) -&gt;
        'GDGameLayer':'$init'(This, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, 'VelocityProperties':new(9600, 9600), RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, 'ViewPosition':getInstanceD(), GdObject, AnimationBehavior, ResetAnimationBehavior),
        init_fields(This),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N68099', isThreed}, false),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true -&gt;
            erlang:put({local, ?MODULE, 'N68099', isThreed}, true);
            false -&gt; ok
        end,
</xsl:text><xsl:for-each select="layouts"><xsl:text>        case (LayoutIndex =:= </xsl:text><xsl:value-of select="position()-1"/><xsl:text>) of
            true -&gt;
            (erlang:get({This, '$class'})):handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>(This),
            erlang:put({This, 'scale_pGDCustomGameLayer'}, (fun(Target_N68570) -&gt; (erlang:get({Target_N68570, '$class'})):getScaleThreed(Target_N68570, erlang:get({'GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil':getInstance(), scale})) end)('GDConfig':getInstance()));
            false -&gt; ok
        end</xsl:text><xsl:if test="position()!=last()"><xsl:text>,
</xsl:text></xsl:if></xsl:for-each><xsl:text>.

onMeasure(This) -&gt;
        TextInterface = (array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        erlang:put({erlang:get({This, gdObject}), width}, trunc((((erlang:get({TextInterface, '$class'})):getWidth(TextInterface) / erlang:get({This, 'scale_pGDCustomGameLayer'}))))),
        erlang:put({erlang:get({This, gdObject}), height}, (erlang:get({TextInterface, '$class'})):getFontHeight(TextInterface)),
        (erlang:get({This, '$class'})):setWidth(This, erlang:get({erlang:get({This, gdObject}), width})),
        (erlang:get({This, '$class'})):setHeight(This, erlang:get({erlang:get({This, gdObject}), height})).

upp(This) -&gt;
        ok.

leftp(This) -&gt;
        ok.

rightp(This) -&gt;
        ok.

% throws Exception
reset(This) -&gt;
        ok.

terrainMove(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, Dx, Dy) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(Dx), is_integer(Dy) -&gt;
        ok;
terrainMove(This, Argument1, Argument2, Argument3, Argument4) -&gt;
    'GDGameLayer':terrainMove(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
terrainEvent(This, Dx, Dy, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) when is_integer(Dx), is_integer(Dy), (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) -&gt;
        ok;
terrainEvent(This, Argument1, Argument2, Argument3, Argument4, Argument5) -&gt;
    'GDGameLayer':terrainEvent(This, Argument1, Argument2, Argument3, Argument4, Argument5).

setValue(This, Value) when is_integer(Value) -&gt;
        (fun(Target_N69898) -&gt; (erlang:get({Target_N69898, '$class'})):setValue(Target_N69898, Value) end)(((fun(Target_N69911) -&gt; (erlang:get({Target_N69911, '$class'})):getAnimationBehavior(Target_N69911) end)((erlang:get({This, '$class'})):getDimensionalBehavior(This))));
setValue(This, Argument1) -&gt;
    'GDGameLayer':setValue(This, Argument1).

'Value'(This) -&gt;
        (fun(Target_N70019) -&gt; (erlang:get({Target_N70019, '$class'})):'Value'(Target_N70019) end)(((fun(Target_N70032) -&gt; (erlang:get({Target_N70032, '$class'})):getAnimationBehavior(Target_N70032) end)((erlang:get({This, '$class'})):getDimensionalBehavior(This)))).

</xsl:text><xsl:for-each select="layouts"><xsl:text>handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>(This) -&gt;
        ok.

</xsl:text></xsl:for-each><xsl:text></xsl:text>
</xsl:template></xsl:stylesheet>
