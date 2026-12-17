% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions
% import org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata
% import org.allbinary.gdevelop.project.GDProjectBehavior
% import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
% import org.allbinary.logic.string.StringUtil

-module('GDPlatformExtension').
-allbinary_package('org.allbinary.gdevelop.extensions').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDBehaviorMetadata']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDBehaviorMetadata', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDPlatformExtension':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAMESPACE_SEP'}, "::"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GDPlatformExtension', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GDBehaviorMetadata':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get(allbinary_java:static_key('GDProjectBehavior', 'NULL_GDBEHAVIOR')), erlang:get(allbinary_java:static_key('GDProjectBehaviorsSharedData', 'NULL_GDBEHAVIORSHAREDDATA'))),
        init_fields(This).

