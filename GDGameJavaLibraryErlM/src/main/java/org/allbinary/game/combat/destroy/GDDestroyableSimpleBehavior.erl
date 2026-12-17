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
% package org.allbinary.game.combat.destroy
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.logic.communication.log.LogUtil

-module('GDDestroyableSimpleBehavior').
-allbinary_package('org.allbinary.game.combat.destroy').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DestroyableSimpleBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DestroyableSimpleBehavior', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(OwnerLayer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayer),
    This.

'$init'(This, OwnerLayer) ->
        'DestroyableSimpleBehavior':'$init'(This, OwnerLayer),
        init_fields(This).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        'DestroyableSimpleBehavior':setDestroyed(This, Destroyed);
setDestroyed(This, Argument1) ->
    'DestroyableSimpleBehavior':setDestroyed(This, Argument1).

