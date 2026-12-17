% 
% To change this template, choose Tools | Templates 
% and open the template in the editor.  
% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.LayerInterfaceFactoryInterface
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDFlagLayerInterfaceFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LayerInterfaceFactoryInterface
-allbinary_implements(['LayerInterfaceFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDFlagLayerInterfaceFactory':new()),
    erlang:put({?MODULE, 'NAME'}, "GDFlagLayerInterfaceFactory"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'index_pGDFlagLayerInterfaceFactory'}, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GDFlagLayerInterfaceFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getNextInstance(This, Hashtable, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        GameLayerList = 'BasicArrayListD':new(),
        GameLayerDestroyedList = 'BasicArrayListD':new(),
        BehaviorList = 'BasicArrayListD':new(),
        GroupInterface = array:from_list([]),
        AnimationInterfaceFactoryInterfaceArray = array:from_list(['NullRotationAnimationFactory':getFactoryInstance()]),
        ProceduralAnimationInterfaceFactoryInterfaceArray = array:from_list(['NullRotationAnimationFactory':getFactoryInstance()]),
        LayerInfo = erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON')),
        RectangleArrayOfArrays = erlang:get(allbinary_java:static_key('RectangleFactory', 'ARRAY_OF_ARRAYS')),
        GameLayerFactory = 'GDGameLayerFactory':new(GameLayerList, GameLayerDestroyedList, GroupInterface, BehaviorList, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, 'GDRotationBehaviorFactory':getInstance(), false),
        GdObject = 'GDObject':new(0, 0, erlang:get(allbinary_java:static_key('GDFlagLayerInterfaceFactory', 'NAME')), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        (erlang:get({GdObject, '$class'})):set(GdObject, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), X, Y, Z),
        Layer = (erlang:get({GameLayerFactory, '$class'})):create(GameLayerFactory, (-1), erlang:get(allbinary_java:static_key('GDFlagLayerInterfaceFactory', 'NAME')), GdObject, 0.0, 0.0, 'GDConditionWithGroupActions':new()),
        (erlang:get({Layer, '$class'})):setAllBinaryGameLayerManager(Layer, (erlang:get({Hashtable, '$class'})):get(Hashtable, erlang:get(allbinary_java:static_key('AllBinaryGameLayerManager', 'ID')))),
        Layer.

