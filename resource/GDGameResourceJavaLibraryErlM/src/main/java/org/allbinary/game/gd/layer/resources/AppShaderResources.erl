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
% package org.allbinary.game.gd.layer.resources

-module('AppShaderResources').
-allbinary_package('org.allbinary.game.gd.layer.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AppShaderResources':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER'}, "like2_fixed_pipeline_lighting_vertex_shader_glsl"),
    erlang:put({This, 'LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER'}, "like2_fixed_pipeline_lighting_fragment_shader_glsl"),
    erlang:put({This, 'VERTEX_ARRAY_pAppShaderResources'}, array:from_list([erlang:get({This, 'LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER'})])),
    erlang:put({This, 'FRAGMENT_ARRAY_pAppShaderResources'}, array:from_list([erlang:get({This, 'LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER'})])),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AppShaderResources', instance)).

getVertexShader(This, ShaderIndex) when is_integer(ShaderIndex) ->
        array:get(ShaderIndex, erlang:get({This, 'VERTEX_ARRAY_pAppShaderResources'})).

getFragmentShader(This, ShaderIndex) when is_integer(ShaderIndex) ->
        array:get(ShaderIndex, erlang:get({This, 'FRAGMENT_ARRAY_pAppShaderResources'})).

