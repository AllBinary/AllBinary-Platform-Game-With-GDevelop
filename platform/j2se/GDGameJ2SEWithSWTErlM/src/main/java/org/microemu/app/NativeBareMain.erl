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
% package org.microemu.app

-module('NativeBareMain').
-allbinary_package('org.microemu.app').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65579', args}, Args),
        begin erlang:erase({'$out_array', 'main2', 7, 1}), erlang:put({'$out_array_taking', 'main2', 7, 1}, true), OutArrayCall_N65590 = 'BareMain':main2(erlang:get({local, ?MODULE, 'N65579', args}), "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false), erlang:erase({'$out_array_taking', 'main2', 7, 1}), case erlang:erase({'$out_array', 'main2', 7, 1}) of undefined -> ok; OutArray_N65607 -> erlang:put({local, ?MODULE, 'N65579', args}, OutArray_N65607), erlang:put({'$out_array', 'main', 1, 1}, OutArray_N65607) end, OutArrayCall_N65590 end.

