% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.behavior.topview
% import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.physics.acceleration.GravityUtil
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.view.ViewPositionBase

-module('GeographicMapTopViewMaskGameLayerBehavior').
-allbinary_package('org.allbinary.game.behavior.topview').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GeographicMapTopViewLayerBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GeographicMapTopViewLayerBehavior', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior'}, 'GravityUtil':getInstance()),
    erlang:put({This, 'geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior'}, 'MultiGeographicMapBehavior':new()),
    erlang:put({This, unsafeGeographicMapCellPositionList}, 'BasicArrayListD':new()),
    erlang:put({This, unsafePossibleGeographicMapCellPositionList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, 'autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior', false),
    ok.


new(MaxGravityActionIndex, AutoStepBlocks, OffsetY) when is_integer(MaxGravityActionIndex), is_boolean(AutoStepBlocks), is_integer(OffsetY) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxGravityActionIndex, AutoStepBlocks, OffsetY),
    This.

'$init'(This, MaxGravityActionIndex, AutoStepBlocks, OffsetY) when is_integer(MaxGravityActionIndex), is_boolean(AutoStepBlocks), is_integer(OffsetY) ->
        'GeographicMapTopViewLayerBehavior':'$init'(This, MaxGravityActionIndex),
        init_fields(This),
        erlang:put({This, 'autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior'}, AutoStepBlocks).

% throws Exception
gravity(This, VelocityProperties, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66520', geographicMapInterfaceArray}, GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N66520', geographicMapCellTypeArray}, GeographicMapCellTypeArray),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            begin erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 1}, true), erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 2}, true), OutArrayCall_N66568 = (fun(Target_N66568) -> (erlang:get({Target_N66568, '$class'})):getCellTypeAt(Target_N66568, erlang:get({local, ?MODULE, 'N66520', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N66520', geographicMapCellTypeArray}), GeographicMapCellPosition) end)(erlang:get({This, 'geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior'})), erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 1}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}) of undefined -> ok; OutArray_N66588 -> erlang:put({local, ?MODULE, 'N66520', geographicMapInterfaceArray}, OutArray_N66588), erlang:put({'$out_array', 'gravity', 4, 2}, OutArray_N66588) end, erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 2}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}) of undefined -> ok; OutArray_N66596 -> erlang:put({local, ?MODULE, 'N66520', geographicMapCellTypeArray}, OutArray_N66596), erlang:put({'$out_array', 'gravity', 4, 3}, OutArray_N66596) end, OutArrayCall_N66568 end,
            HasSolidBlock = begin erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 1}, true), erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 2}, true), OutArrayCall_N66633 = (erlang:get({This, '$class'})):hasSolidBlock(This, erlang:get({local, ?MODULE, 'N66520', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N66520', geographicMapCellTypeArray})), erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 1}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}) of undefined -> ok; OutArray_N66645 -> erlang:put({local, ?MODULE, 'N66520', geographicMapInterfaceArray}, OutArray_N66645), erlang:put({'$out_array', 'gravity', 4, 2}, OutArray_N66645) end, erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 2}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}) of undefined -> ok; OutArray_N66653 -> erlang:put({local, ?MODULE, 'N66520', geographicMapCellTypeArray}, OutArray_N66653), erlang:put({'$out_array', 'gravity', 4, 3}, OutArray_N66653) end, OutArrayCall_N66633 end,
            case (not HasSolidBlock) of
                true ->
                (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):process(Target_N66702, VelocityProperties, erlang:get({erlang:get({This, 'gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior'}), 'GAME_GRAVITY_VELOCITY'})) end)(erlang:get({This, 'gravityUtil_pGeographicMapTopViewMaskGameLayerBehavior'})),
                (erlang:get({VelocityProperties, '$class'})):limitXYToForwardAndReverseMaxVelocity(VelocityProperties),
                (erlang:get({This, '$class'})):gravity(This);
                false ->
                ok
            end;
            false -> ok
        end;
gravity(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':gravity(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
get(This, GeographicMapInterfaceArray, GeographicMapCellPositionList, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), is_integer(X), is_integer(Y) ->
        CustomGameLayer = Layer,
        Frame = (fun(Target_N67025) -> (erlang:get({Target_N67025, '$class'})):getFrame(Target_N67025) end)((erlang:get({CustomGameLayer, '$class'})):getIndexedAnimationInterface(CustomGameLayer)),
        MaskRectangle = array:get(Frame, array:get(erlang:get({erlang:get({CustomGameLayer, gdObject}), animation}), erlang:get({CustomGameLayer, rectangleArrayOfArrays}))),
        MaskPoint = (erlang:get({MaskRectangle, '$class'})):getPoint(MaskRectangle),
        ViewPosition = (erlang:get({CustomGameLayer, '$class'})):getViewPosition(CustomGameLayer),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        XCellPosition = ((ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)) + (-X)),
        YCellPosition = ((ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)) + (-Y)),
        X2CellPosition = (((ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)) + (-X)) + (erlang:get({MaskRectangle, '$class'})):getWidth(MaskRectangle)),
        Y2CellPosition = (((ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)) + (-Y)) + (erlang:get({MaskRectangle, '$class'})):getHeight(MaskRectangle)),
        (fun(Target_N67701) -> (erlang:get({Target_N67701, '$class'})):getCellPositionAtNoThrow(Target_N67701, XCellPosition, YCellPosition, X2CellPosition, Y2CellPosition, GeographicMapCellPositionList) end)(array:get(0, GeographicMapInterfaceArray));
get(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GeographicMapTopViewLayerBehavior':get(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
getLeftPosition(This, GeographicMapInterfaceArray, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        CustomGameLayer = Layer,
        Frame = (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):getFrame(Target_N68002) end)((erlang:get({CustomGameLayer, '$class'})):getIndexedAnimationInterface(CustomGameLayer)),
        MaskRectangle = array:get(Frame, array:get(erlang:get({erlang:get({CustomGameLayer, gdObject}), animation}), erlang:get({CustomGameLayer, rectangleArrayOfArrays}))),
        MaskPoint = (erlang:get({MaskRectangle, '$class'})):getPoint(MaskRectangle),
        ViewPosition = (erlang:get({CustomGameLayer, '$class'})):getViewPosition(CustomGameLayer),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        XCellPosition = (ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)),
        YCellPosition = ((ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getHeight(MaskRectangle)),
        (fun(Target_N68463) -> (erlang:get({Target_N68463, '$class'})):getCellPositionAtXYNoThrow(Target_N68463, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getLeftPosition(This, Argument1, Argument2) ->
    'GeographicMapTopViewLayerBehavior':getLeftPosition(This, Argument1, Argument2).

% throws Exception
getRightPosition(This, GeographicMapInterfaceArray, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined) ->
        CustomGameLayer = Layer,
        Frame = (fun(Target_N68676) -> (erlang:get({Target_N68676, '$class'})):getFrame(Target_N68676) end)((erlang:get({CustomGameLayer, '$class'})):getIndexedAnimationInterface(CustomGameLayer)),
        MaskRectangle = array:get(Frame, array:get(erlang:get({erlang:get({CustomGameLayer, gdObject}), animation}), erlang:get({CustomGameLayer, rectangleArrayOfArrays}))),
        MaskPoint = (erlang:get({MaskRectangle, '$class'})):getPoint(MaskRectangle),
        ViewPosition = (erlang:get({CustomGameLayer, '$class'})):getViewPosition(CustomGameLayer),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        XCellPosition = ((ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getWidth(MaskRectangle)),
        YCellPosition = ((ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getHeight(MaskRectangle)),
        (fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):getCellPositionAtXYNoThrow(Target_N69158, XCellPosition, YCellPosition) end)(array:get(0, GeographicMapInterfaceArray));
getRightPosition(This, Argument1, Argument2) ->
    'GeographicMapTopViewLayerBehavior':getRightPosition(This, Argument1, Argument2).

% throws Exception
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        try
        GeographicMapCellPositionList = erlang:get({This, unsafeGeographicMapCellPositionList}),
        (erlang:get({This, '$class'})):get(This, GeographicMapInterfaceArray, GeographicMapCellPositionList, Layer, X, Y),
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPositionList, VelocityProperties, Layer),
        case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))});
            false ->
            ok
        end,
        GeographicMapCellPosition
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GeographicMapTopViewLayerBehavior':getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPositionList, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69759'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69759'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69759', geographicMapInterfaceArray}, {local, ?MODULE, 'N69759', geographicMapCellTypeArray}]] end,
        try
        erlang:put({local, ?MODULE, 'N69759', geographicMapInterfaceArray}, GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N69759', geographicMapCellTypeArray}, GeographicMapCellTypeArray),
        try
        (fun(Target_N69770) -> (erlang:get({Target_N69770, '$class'})):clear(Target_N69770) end)(erlang:get({This, unsafePossibleGeographicMapCellPositionList})),
        case ((erlang:get({GeographicMapCellPositionList, '$class'})):size(GeographicMapCellPositionList) > 0) of
            true ->
            Size = (erlang:get({GeographicMapCellPositionList, '$class'})):size(GeographicMapCellPositionList),
            lists:foreach(fun(Index) ->
                PossibleStepGeographicMapCellPosition = (erlang:get({GeographicMapCellPositionList, '$class'})):get(GeographicMapCellPositionList, Index),
                TiledLayer = (fun(Target_N69975) -> (erlang:get({Target_N69975, '$class'})):getAllBinaryTiledLayer(Target_N69975) end)(array:get(0, erlang:get({local, ?MODULE, 'N69759', geographicMapInterfaceArray}))),
                case (((((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getColumn(PossibleStepGeographicMapCellPosition) > 0) andalso ((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getRow(PossibleStepGeographicMapCellPosition) > 0)) andalso ((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getColumn(PossibleStepGeographicMapCellPosition) < (erlang:get({TiledLayer, '$class'})):getColumns(TiledLayer))) andalso ((erlang:get({PossibleStepGeographicMapCellPosition, '$class'})):getRow(PossibleStepGeographicMapCellPosition) < (erlang:get({TiledLayer, '$class'})):getRows(TiledLayer))) of
                    true ->
                    begin erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 1}, true), erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 2}, true), OutArrayCall_N70169 = (fun(Target_N70169) -> (erlang:get({Target_N70169, '$class'})):getCellTypeAt(Target_N70169, erlang:get({local, ?MODULE, 'N69759', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N69759', geographicMapCellTypeArray}), PossibleStepGeographicMapCellPosition) end)(erlang:get({This, 'geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior'})), erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 1}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}) of undefined -> ok; OutArray_N70189 -> erlang:put({local, ?MODULE, 'N69759', geographicMapInterfaceArray}, OutArray_N70189), erlang:put({'$out_array', 'getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap', 5, 1}, OutArray_N70189) end, erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 2}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}) of undefined -> ok; OutArray_N70197 -> erlang:put({local, ?MODULE, 'N69759', geographicMapCellTypeArray}, OutArray_N70197), erlang:put({'$out_array', 'getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap', 5, 2}, OutArray_N70197) end, OutArrayCall_N70169 end,
                    HasSolidBlock = begin erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 1}, true), erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 2}, true), OutArrayCall_N70234 = (erlang:get({This, '$class'})):hasSolidBlock(This, erlang:get({local, ?MODULE, 'N69759', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N69759', geographicMapCellTypeArray})), erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 1}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}) of undefined -> ok; OutArray_N70246 -> erlang:put({local, ?MODULE, 'N69759', geographicMapInterfaceArray}, OutArray_N70246), erlang:put({'$out_array', 'getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap', 5, 1}, OutArray_N70246) end, erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 2}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}) of undefined -> ok; OutArray_N70254 -> erlang:put({local, ?MODULE, 'N69759', geographicMapCellTypeArray}, OutArray_N70254), erlang:put({'$out_array', 'getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap', 5, 2}, OutArray_N70254) end, OutArrayCall_N70234 end,
                    HasOffMap = begin erlang:erase({'$out_array', 'isOffMap', 2, 1}), erlang:put({'$out_array_taking', 'isOffMap', 2, 1}, true), erlang:erase({'$out_array', 'isOffMap', 2, 2}), erlang:put({'$out_array_taking', 'isOffMap', 2, 2}, true), OutArrayCall_N70294 = (erlang:get({This, '$class'})):isOffMap(This, erlang:get({local, ?MODULE, 'N69759', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N69759', geographicMapCellTypeArray})), erlang:erase({'$out_array_taking', 'isOffMap', 2, 1}), case erlang:erase({'$out_array', 'isOffMap', 2, 1}) of undefined -> ok; OutArray_N70306 -> erlang:put({local, ?MODULE, 'N69759', geographicMapInterfaceArray}, OutArray_N70306), erlang:put({'$out_array', 'getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap', 5, 1}, OutArray_N70306) end, erlang:erase({'$out_array_taking', 'isOffMap', 2, 2}), case erlang:erase({'$out_array', 'isOffMap', 2, 2}) of undefined -> ok; OutArray_N70314 -> erlang:put({local, ?MODULE, 'N69759', geographicMapCellTypeArray}, OutArray_N70314), erlang:put({'$out_array', 'getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap', 5, 2}, OutArray_N70314) end, OutArrayCall_N70294 end,
                    case (HasSolidBlock orelse HasOffMap) of
                        true ->
                        throw({'$return', erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))});
                        false ->
                        (fun(Target_N70368) -> (erlang:get({Target_N70368, '$class'})):add(Target_N70368, PossibleStepGeographicMapCellPosition) end)(erlang:get({This, unsafePossibleGeographicMapCellPositionList}))
                    end;
                    false -> ok
                end
            end, allbinary_java:seq(0, Size - 1)),
            case ((fun(Target_N70521) -> (erlang:get({Target_N70521, '$class'})):size(Target_N70521) end)(erlang:get({This, unsafePossibleGeographicMapCellPositionList})) > 0) of
                true ->
                throw({'$return', (fun(Target_N70556) -> (erlang:get({Target_N70556, '$class'})):get(Target_N70556, 0) end)(erlang:get({This, unsafePossibleGeographicMapCellPositionList}))});
                false -> ok
            end;
            false ->
            ok
        end,
        erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69759'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GeographicMapTopViewLayerBehavior':getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
moveAndLand(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N70807', geographicMapInterfaceArray}, GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N70807', geographicMapCellTypeArray}, GeographicMapCellTypeArray),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            TopViewCharacterInterface = (Layer),
            begin erlang:erase({'$out_array', 'terrainMove', 4, 1}), erlang:put({'$out_array_taking', 'terrainMove', 4, 1}, true), erlang:erase({'$out_array', 'terrainMove', 4, 2}), erlang:put({'$out_array_taking', 'terrainMove', 4, 2}, true), OutArrayCall_N70916 = (erlang:get({TopViewCharacterInterface, '$class'})):terrainMove(TopViewCharacterInterface, erlang:get({local, ?MODULE, 'N70807', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N70807', geographicMapCellTypeArray}), X, Y), erlang:erase({'$out_array_taking', 'terrainMove', 4, 1}), case erlang:erase({'$out_array', 'terrainMove', 4, 1}) of undefined -> ok; OutArray_N70933 -> erlang:put({local, ?MODULE, 'N70807', geographicMapInterfaceArray}, OutArray_N70933), erlang:put({'$out_array', 'moveAndLand', 7, 1}, OutArray_N70933) end, erlang:erase({'$out_array_taking', 'terrainMove', 4, 2}), case erlang:erase({'$out_array', 'terrainMove', 4, 2}) of undefined -> ok; OutArray_N70941 -> erlang:put({local, ?MODULE, 'N70807', geographicMapCellTypeArray}, OutArray_N70941), erlang:put({'$out_array', 'moveAndLand', 7, 2}, OutArray_N70941) end, OutArrayCall_N70916 end;
            false ->
            ok
        end;
moveAndLand(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'GeographicMapTopViewLayerBehavior':moveAndLand(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

% throws Exception
move(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined), is_integer(X), is_integer(Y) ->
        try
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer, X, Y),
        (erlang:get({This, '$class'})):moveAndLand(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, GeographicMapCellPosition, VelocityProperties, Layer, X, Y),
        case (GeographicMapCellPosition =:= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
move(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GeographicMapTopViewLayerBehavior':move(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
left(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N71621', geographicMapInterfaceArray}, GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N71621', geographicMapCellTypeArray}, GeographicMapCellTypeArray),
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getLeftPosition(This, erlang:get({local, ?MODULE, 'N71621', geographicMapInterfaceArray}), Layer),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            PossibleStepGeographicMapCellPosition = (fun(Target_N71748) -> (erlang:get({Target_N71748, '$class'})):getAt(Target_N71748, (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) - 1)) end)((fun(Target_N71755) -> (erlang:get({Target_N71755, '$class'})):getGeographicMapCellPositionFactory(Target_N71755) end)(array:get(0, erlang:get({local, ?MODULE, 'N71621', geographicMapInterfaceArray})))),
            begin erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 1}, true), erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 2}, true), OutArrayCall_N71843 = (fun(Target_N71843) -> (erlang:get({Target_N71843, '$class'})):getCellTypeAt(Target_N71843, erlang:get({local, ?MODULE, 'N71621', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N71621', geographicMapCellTypeArray}), PossibleStepGeographicMapCellPosition) end)(erlang:get({This, 'geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior'})), erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 1}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}) of undefined -> ok; OutArray_N71863 -> erlang:put({local, ?MODULE, 'N71621', geographicMapInterfaceArray}, OutArray_N71863), erlang:put({'$out_array', 'left', 4, 1}, OutArray_N71863) end, erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 2}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}) of undefined -> ok; OutArray_N71871 -> erlang:put({local, ?MODULE, 'N71621', geographicMapCellTypeArray}, OutArray_N71871), erlang:put({'$out_array', 'left', 4, 2}, OutArray_N71871) end, OutArrayCall_N71843 end,
            HasSolidBlock = begin erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 1}, true), erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 2}, true), OutArrayCall_N71908 = (erlang:get({This, '$class'})):hasSolidBlock(This, erlang:get({local, ?MODULE, 'N71621', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N71621', geographicMapCellTypeArray})), erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 1}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}) of undefined -> ok; OutArray_N71920 -> erlang:put({local, ?MODULE, 'N71621', geographicMapInterfaceArray}, OutArray_N71920), erlang:put({'$out_array', 'left', 4, 1}, OutArray_N71920) end, erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 2}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}) of undefined -> ok; OutArray_N71928 -> erlang:put({local, ?MODULE, 'N71621', geographicMapCellTypeArray}, OutArray_N71928), erlang:put({'$out_array', 'left', 4, 2}, OutArray_N71928) end, OutArrayCall_N71908 end,
            TopViewCharacterInterface = (Layer),
            case HasSolidBlock of
                true ->
                case erlang:get({This, 'autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior'}) of
                    true ->
                    (erlang:get({TopViewCharacterInterface, '$class'})):leftp(TopViewCharacterInterface);
                    false ->
                    (fun(Target_N72073) -> (erlang:get({Target_N72073, '$class'})):setint(Target_N72073, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties))
                end;
                false ->
                (erlang:get({TopViewCharacterInterface, '$class'})):leftp(TopViewCharacterInterface)
            end;
            false -> ok
        end;
left(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':left(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
right(This, GeographicMapInterfaceArray, GeographicMapCellTypeArray, VelocityProperties, Layer) when (is_tuple(GeographicMapInterfaceArray) orelse GeographicMapInterfaceArray =:= undefined), (is_tuple(GeographicMapCellTypeArray) orelse GeographicMapCellTypeArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N72289', geographicMapInterfaceArray}, GeographicMapInterfaceArray),
        erlang:put({local, ?MODULE, 'N72289', geographicMapCellTypeArray}, GeographicMapCellTypeArray),
        GeographicMapCellPosition = (erlang:get({This, '$class'})):getRightPosition(This, erlang:get({local, ?MODULE, 'N72289', geographicMapInterfaceArray}), Layer),
        case (GeographicMapCellPosition =/= erlang:get(allbinary_java:static_key('SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'))) of
            true ->
            PossibleStepGeographicMapCellPosition = (fun(Target_N72416) -> (erlang:get({Target_N72416, '$class'})):getAt(Target_N72416, (erlang:get({GeographicMapCellPosition, '$class'})):getColumn(GeographicMapCellPosition), ((erlang:get({GeographicMapCellPosition, '$class'})):getRow(GeographicMapCellPosition) - 1)) end)((fun(Target_N72423) -> (erlang:get({Target_N72423, '$class'})):getGeographicMapCellPositionFactory(Target_N72423) end)(array:get(0, erlang:get({local, ?MODULE, 'N72289', geographicMapInterfaceArray})))),
            begin erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 1}, true), erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}), erlang:put({'$out_array_taking', 'getCellTypeAt', 3, 2}, true), OutArrayCall_N72511 = (fun(Target_N72511) -> (erlang:get({Target_N72511, '$class'})):getCellTypeAt(Target_N72511, erlang:get({local, ?MODULE, 'N72289', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N72289', geographicMapCellTypeArray}), PossibleStepGeographicMapCellPosition) end)(erlang:get({This, 'geographicMapBehavior_pGeographicMapTopViewMaskGameLayerBehavior'})), erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 1}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 1}) of undefined -> ok; OutArray_N72531 -> erlang:put({local, ?MODULE, 'N72289', geographicMapInterfaceArray}, OutArray_N72531), erlang:put({'$out_array', 'right', 4, 1}, OutArray_N72531) end, erlang:erase({'$out_array_taking', 'getCellTypeAt', 3, 2}), case erlang:erase({'$out_array', 'getCellTypeAt', 3, 2}) of undefined -> ok; OutArray_N72539 -> erlang:put({local, ?MODULE, 'N72289', geographicMapCellTypeArray}, OutArray_N72539), erlang:put({'$out_array', 'right', 4, 2}, OutArray_N72539) end, OutArrayCall_N72511 end,
            HasSolidBlock = begin erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 1}, true), erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}), erlang:put({'$out_array_taking', 'hasSolidBlock', 2, 2}, true), OutArrayCall_N72576 = (erlang:get({This, '$class'})):hasSolidBlock(This, erlang:get({local, ?MODULE, 'N72289', geographicMapInterfaceArray}), erlang:get({local, ?MODULE, 'N72289', geographicMapCellTypeArray})), erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 1}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 1}) of undefined -> ok; OutArray_N72588 -> erlang:put({local, ?MODULE, 'N72289', geographicMapInterfaceArray}, OutArray_N72588), erlang:put({'$out_array', 'right', 4, 1}, OutArray_N72588) end, erlang:erase({'$out_array_taking', 'hasSolidBlock', 2, 2}), case erlang:erase({'$out_array', 'hasSolidBlock', 2, 2}) of undefined -> ok; OutArray_N72596 -> erlang:put({local, ?MODULE, 'N72289', geographicMapCellTypeArray}, OutArray_N72596), erlang:put({'$out_array', 'right', 4, 2}, OutArray_N72596) end, OutArrayCall_N72576 end,
            TopViewCharacterInterface = (Layer),
            case HasSolidBlock of
                true ->
                case erlang:get({This, 'autoStepBlocks_pGeographicMapTopViewMaskGameLayerBehavior'}) of
                    true ->
                    (erlang:get({TopViewCharacterInterface, '$class'})):rightp(TopViewCharacterInterface);
                    false ->
                    (fun(Target_N72741) -> (erlang:get({Target_N72741, '$class'})):setint(Target_N72741, 0) end)((erlang:get({VelocityProperties, '$class'})):getVelocityXBasicDecimalP(VelocityProperties))
                end;
                false ->
                (erlang:get({TopViewCharacterInterface, '$class'})):rightp(TopViewCharacterInterface)
            end;
            false -> ok
        end;
right(This, Argument1, Argument2, Argument3, Argument4) ->
    'GeographicMapTopViewLayerBehavior':right(This, Argument1, Argument2, Argument3, Argument4).

