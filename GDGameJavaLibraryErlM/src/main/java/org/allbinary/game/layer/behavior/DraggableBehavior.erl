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
% import org.allbinary.util.BasicArrayList

-module('DraggableBehavior').
-allbinary_package('org.allbinary.game.layer.behavior').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDBehavior', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'DraggableBehavior':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DraggableBehavior', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDBehavior':'$init'(This),
    init_fields(This),
        ok.

process(This, GameLayerList, Index, Graphics) when is_integer(Index) ->
        false;
process(This, Argument1, Argument2, Argument3) ->
    'GDBehavior':process(This, Argument1, Argument2, Argument3).

