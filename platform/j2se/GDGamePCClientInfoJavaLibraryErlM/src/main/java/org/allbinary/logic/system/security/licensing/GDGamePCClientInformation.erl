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
% package org.allbinary.logic.system.security.licensing
% import org.allbinary.string.CommonSeps
% import org.allbinary.game.canvas.GDGameSoftwareInfo

-module('GDGamePCClientInformation').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbeClientInformation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbeClientInformation', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDGamePCClientInformation':new()),
    erlang:put({?MODULE, 'PC_DESC'}, "PC"),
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
        'AbeClientInformation':'$init'(This, allbinary_java:string_concat([(fun(Target_N65769) -> (erlang:get({Target_N65769, '$class'})):getName(Target_N65769) end)('GDGameSoftwareInfo':getInstance()), erlang:get(allbinary_java:static_key('GDGamePCClientInformation', 'PC_DESC'))]), (fun(Target_N65810) -> (erlang:get({Target_N65810, '$class'})):getVersion(Target_N65810) end)('GDGameSoftwareInfo':getInstance()), allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([(fun(Target_N65846) -> (erlang:get({Target_N65846, '$class'})):getName(Target_N65846) end)('GDGameSoftwareInfo':getInstance()), erlang:get(allbinary_java:static_key('GDGamePCClientInformation', 'PC_DESC'))]), erlang:get({'CommonSeps':getInstance(), 'SPACE'})]), (fun(Target_N65912) -> (erlang:get({Target_N65912, '$class'})):getVersion(Target_N65912) end)('GDGameSoftwareInfo':getInstance())]), (fun(Target_N65937) -> (erlang:get({Target_N65937, '$class'})):toShortString(Target_N65937) end)('GDGameSoftwareInfo':getInstance())),
        init_fields(This).

