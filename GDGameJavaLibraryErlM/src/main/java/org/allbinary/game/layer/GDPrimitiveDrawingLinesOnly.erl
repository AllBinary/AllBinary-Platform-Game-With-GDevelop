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
% import org.allbinary.animation.Animation
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDPrimitiveDrawingLinesOnly').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGDPrimitiveDrawingLinesOnly'}, 'PointFactory':getInstance()),
    erlang:put({This, 'NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly'}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    erlang:put({This, 'colorAnimation_pGDPrimitiveDrawingLinesOnly'}, 'Animation':new()),
    erlang:put({This, 'linePathAnimation_pGDPrimitiveDrawingLinesOnly'}, 'LinePathAnimation':new()),
    erlang:put({This, 'pointList_pGDPrimitiveDrawingLinesOnly'}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Animation':'$init'(This),
    init_fields(This).


nextFrame(This) ->
        ok.

clear(This) ->
        (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):clear(Target_N66173) end)(erlang:get({This, 'pointList_pGDPrimitiveDrawingLinesOnly'})).

addFillColor(This, BasicColor) ->
        (fun(Target_N66221) -> (erlang:get({Target_N66221, '$class'})):setBasicColorP(Target_N66221, BasicColor) end)(erlang:get({This, 'colorAnimation_pGDPrimitiveDrawingLinesOnly'})).

addLineV2(This, X, Y, X2, Y2, Thickness) when is_integer(X), is_integer(Y), is_integer(X2), is_integer(Y2), is_integer(Thickness) ->
        (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):add(Target_N66307, (fun(Target_N66327) -> (erlang:get({Target_N66327, '$class'})):createXY(Target_N66327, X, Y) end)(erlang:get({This, 'pointFactory_pGDPrimitiveDrawingLinesOnly'}))) end)(erlang:get({This, 'pointList_pGDPrimitiveDrawingLinesOnly'})),
        (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):add(Target_N66371, (fun(Target_N66391) -> (erlang:get({Target_N66391, '$class'})):createXY(Target_N66391, X2, Y2) end)(erlang:get({This, 'pointFactory_pGDPrimitiveDrawingLinesOnly'}))) end)(erlang:get({This, 'pointList_pGDPrimitiveDrawingLinesOnly'}));
addLineV2(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'Animation':addLineV2(This, Argument1, Argument2, Argument3, Argument4, Argument5).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66552'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66552'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66552', point}, {local, ?MODULE, 'N66552', nextPoint}]] end,
        try
        (fun(Target_N66563) -> (erlang:get({Target_N66563, '$class'})):paintXY(Target_N66563, Graphics, X, Y) end)(erlang:get({This, 'colorAnimation_pGDPrimitiveDrawingLinesOnly'})),
        Size = (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):size(Target_N66628) end)(erlang:get({This, 'pointList_pGDPrimitiveDrawingLinesOnly'})),
        erlang:put({local, ?MODULE, 'N66552', point}, undefined),
        erlang:put({local, ?MODULE, 'N66552', nextPoint}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66552', point}, (fun(Target_N66739) -> (erlang:get({Target_N66739, '$class'})):get(Target_N66739, (Index - 1)) end)(erlang:get({This, 'pointList_pGDPrimitiveDrawingLinesOnly'}))),
            erlang:put({local, ?MODULE, 'N66552', nextPoint}, (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):get(Target_N66807, Index) end)(erlang:get({This, 'pointList_pGDPrimitiveDrawingLinesOnly'}))),
            (fun(Target_N66851) -> (erlang:get({Target_N66851, '$class'})):paint(Target_N66851, Graphics, erlang:get({local, ?MODULE, 'N66552', point}), erlang:get({local, ?MODULE, 'N66552', nextPoint}), erlang:get({This, 'NULL_ALLBINARY_LAYER_pGDPrimitiveDrawingLinesOnly'})) end)(erlang:get({This, 'linePathAnimation_pGDPrimitiveDrawingLinesOnly'}))
        end, allbinary_java:seq(1, Size - 1, 2))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66552'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

