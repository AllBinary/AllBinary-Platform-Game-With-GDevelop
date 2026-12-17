% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.event

-module('GDExpression').
-allbinary_package('org.allbinary.gdevelop.json.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, plainString, undefined),
    ok.


new(PlainString) when (is_list(PlainString) orelse PlainString =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PlainString),
    This.

'$init'(This, PlainString) when (is_list(PlainString) orelse PlainString =:= undefined) ->
    init_fields(This),
        erlang:put({This, plainString}, PlainString).

toString(This) ->
        erlang:get({This, plainString}).

