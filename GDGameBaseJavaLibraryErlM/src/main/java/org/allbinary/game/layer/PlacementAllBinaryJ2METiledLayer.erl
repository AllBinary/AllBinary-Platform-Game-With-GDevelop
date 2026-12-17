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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.graphics.color.BasicColorFactory

-module('PlacementAllBinaryJ2METiledLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryJ2METiledLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryJ2METiledLayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'colorArray_pPlacementAllBinaryJ2METiledLayer'}, array:from_list([(fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):intValue(Target_N66107) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'})), (fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):intValue(Target_N66139) end)(erlang:get({'BasicColorFactory':getInstance(), 'GREEN'})), (fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):intValue(Target_N66171) end)(erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})), (fun(Target_N66203) -> (erlang:get({Target_N66203, '$class'})):intValue(Target_N66203) end)(erlang:get({'BasicColorFactory':getInstance(), 'BLUE'}))])),
    ok.


new(DataId, TiledLayer, I_Map2DArray, DebugColor) when (is_tuple(I_Map2DArray) orelse I_Map2DArray =:= undefined), is_integer(DebugColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DataId, TiledLayer, I_Map2DArray, DebugColor),
    This.

'$init'(This, DataId, TiledLayer, I_Map2DArray, DebugColor) when (is_tuple(I_Map2DArray) orelse I_Map2DArray =:= undefined), is_integer(DebugColor) ->
        'AllBinaryJ2METiledLayer':'$init'(This, DataId, TiledLayer, I_Map2DArray, DebugColor),
        init_fields(This).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        'AllBinaryJ2METiledLayer':setPosition(This, X, Y, Z);
setPosition(This, Argument1, Argument2, Argument3) ->
    'AllBinaryJ2METiledLayer':setPosition(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        'AllBinaryJ2METiledLayer':paint(This, Graphics).

paintPlacementDebug(This, Graphics) ->
        ok.

