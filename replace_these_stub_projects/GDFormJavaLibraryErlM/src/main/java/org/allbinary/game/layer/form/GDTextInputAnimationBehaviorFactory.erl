% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.layer.form
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory

-module('GDTextInputAnimationBehaviorFactory').
-allbinary_package('org.allbinary.game.layer.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDAnimationBehaviorBaseFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDAnimationBehaviorBaseFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDTextInputAnimationBehaviorFactory':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDAnimationBehaviorBaseFactory':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDTextInputAnimationBehaviorFactory', instance)).

create(This) ->
        'GDTextInputAnimationBehavior':new().

