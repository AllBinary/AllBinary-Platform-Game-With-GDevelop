% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.project
% import org.allbinary.logic.string.StringUtil

-module('GDProjectBehaviorsSharedData').
-allbinary_package('org.allbinary.gdevelop.project').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_GDBEHAVIORSHAREDDATA'}, 'GDProjectBehaviorsSharedData':new(erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, type, undefined),
    ok.


new(Type) when (is_list(Type) orelse Type =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type),
    This.

'$init'(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
    init_fields(This),
        erlang:put({This, type}, Type).

