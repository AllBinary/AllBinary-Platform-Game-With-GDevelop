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
% package org.allbinary.game.layer.behavior
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.util.BasicArrayList

-module('DestroyOutsideBehavior').
-allbinary_package('org.allbinary.game.layer.behavior').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDBehavior', Function, Arguments).

init_fields(This) ->
    allbinary_java:rput({This,'gdUtil_pDestroyOutsideBehavior'}, 'GDUtil':getInstance()),
    ok.

'$fields'() -> ['gdUtil_pDestroyOutsideBehavior'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDBehavior':'$init'(This),
    init_fields(This).


process(This, GameLayerList, Index, Graphics) when is_integer(Index) ->
        (erlang:get({This, '$class'})):process(This, GameLayerList, Index, Graphics, 0);
process(This, Argument1, Argument2, Argument3) ->
    'GDBehavior':process(This, Argument1, Argument2, Argument3).

process(This, GameLayerList, Index, Graphics, Border) when is_integer(Index), is_number(Border) ->
        (erlang:get({This, '$class'})):process(This, GameLayerList, Index, Graphics, Border, (erlang:get({This, '$class'})):'SceneWindowWidth'(This), (erlang:get({This, '$class'})):'SceneWindowHeight'(This));
process(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDBehavior':process(This, Argument1, Argument2, Argument3, Argument4).

process(This, GameLayerList, Index, Graphics, Border, SceneWidth, SceneHeight) when is_integer(Index), is_number(Border), is_integer(SceneWidth), is_integer(SceneHeight) ->
        try
        GameLayer = (erlang:get({GameLayerList, '$class'})):get(GameLayerList, Index),
        GdObject = erlang:get({GameLayer, gdObject}),
        case (GdObject =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({GdObject, xP}) > ((SceneWidth + (erlang:get({GdObject, '$class'})):'Width'(GdObject, Graphics)) + Border)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case (erlang:get({GdObject, yP}) > ((SceneHeight + (erlang:get({GdObject, '$class'})):'Height'(GdObject, Graphics)) + Border)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case ((erlang:get({GdObject, yP}) + (erlang:get({GdObject, '$class'})):'Height'(GdObject, Graphics)) < (-Border)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case ((erlang:get({GdObject, xP}) + (erlang:get({GdObject, '$class'})):'Width'(GdObject, Graphics)) < (-Border)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
process(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GDBehavior':process(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

'SceneWindowWidth'(This) ->
        (fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):'SceneWindowWidth'(Target_N66830) end)(erlang:get({This, 'gdUtil_pDestroyOutsideBehavior'})).

'SceneWindowHeight'(This) ->
        (fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):'SceneWindowHeight'(Target_N66879) end)(erlang:get({This, 'gdUtil_pDestroyOutsideBehavior'})).

