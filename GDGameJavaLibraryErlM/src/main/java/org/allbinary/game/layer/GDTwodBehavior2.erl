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

-module('GDTwodBehavior2').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDTwodBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDTwodBehavior', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'rotationRemainder_pGDTwodBehavior2', 0.0),
    ok.


new(AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationBehavior),
    This.

'$init'(This, AnimationBehavior) ->
        'GDTwodBehavior':'$init'(This, AnimationBehavior),
        init_fields(This).

