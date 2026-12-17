%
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
% package org.allbinary.game.layer
% import org.allbinary.game.GameInfo
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler

-module('GDGameLayerManager').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GeographicMapCompositeInterface
-allbinary_super(['AllBinaryGameLayerManager']).
-allbinary_implements(['GeographicMapCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryGameLayerManager', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'MAX_LEVEL'}, 7),
    ok.

init_fields(This) ->
    erlang:put({This, 'geographicMapInterfaceArray_pGDGameLayerManager'}, erlang:get(allbinary_java:static_key('BasicGeographicMap', 'NULL_BASIC_GEOGRAPHIC_MAP_ARRAY'))),
    erlang:put({This, 'geographicMapCellTypeArray_pGDGameLayerManager'}, erlang:get(allbinary_java:static_key('GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY'))),
    erlang:put({This, layout}, 0),
    ok.


new(BackgroundBasicColor, ForegroundBasicColor, GameInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BackgroundBasicColor, ForegroundBasicColor, GameInfo),
    This.

'$init'(This, BackgroundBasicColor, ForegroundBasicColor, GameInfo) ->
        'AllBinaryGameLayerManager':'$init'(This, BackgroundBasicColor, ForegroundBasicColor, GameInfo),
        init_fields(This).

% throws Exception
remove(This, LayerInterface) ->
        try
        case (LayerInterface =:= undefined) of
            true ->
            (fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):putF(Target_N66208, "Remove: null", This, "remove") end)(erlang:get({This, logUtil})),
            throw({'$return', ok});
            false -> ok
        end,
        'AllBinaryGameLayerManager':remove(This, LayerInterface)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getGeographicMapInterface(This) ->
        erlang:get({This, 'geographicMapInterfaceArray_pGDGameLayerManager'}).

setGeographicMapInterface(This, GeographicMapInterfaceArray) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66462) -> (erlang:get({Target_N66462, '$class'})):putF(Target_N66462, (erlang:get({CommonStrings, 'START'}) + This), This, erlang:get({CommonStrings, 'PROCESS'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, 'geographicMapInterfaceArray_pGDGameLayerManager'}, GeographicMapInterfaceArray),
        erlang:put({This, 'geographicMapCellTypeArray_pGDGameLayerManager'}, array:new(array:size(erlang:get({This, 'geographicMapInterfaceArray_pGDGameLayerManager'})), {default, undefined})),
        GeographicMapEventHandler = 'GeographicMapEventHandler':getInstance(),
        (erlang:get({GeographicMapEventHandler, '$class'})):fireEvent(GeographicMapEventHandler),
        (erlang:get({GeographicMapEventHandler, '$class'})):removeAllListeners(GeographicMapEventHandler);
setGeographicMapInterface(This, Argument1) ->
    'AllBinaryGameLayerManager':setGeographicMapInterface(This, Argument1).

geographicMapCellTypeArray(This) ->
        erlang:get({This, 'geographicMapCellTypeArray_pGDGameLayerManager'}).

