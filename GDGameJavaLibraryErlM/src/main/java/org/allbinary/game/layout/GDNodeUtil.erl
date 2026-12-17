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
% package org.allbinary.game.layout
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDNodeUtil').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDNodeUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NULL_GDNODE'}, 'GDNode':new('Integer':'MIN_VALUE'())),
    erlang:put({This, gdNodesList}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('GDNodeUtil', instance)).

getOrCreateInstance(This, Index) when is_integer(Index) ->
        (fun Loop() -> case (Index > ((fun(Target_N65928) -> (erlang:get({Target_N65928, '$class'})):size(Target_N65928) end)(erlang:get({This, gdNodesList})) - 1)) of true ->
            (fun(Target_N65875) -> (erlang:get({Target_N65875, '$class'})):add(Target_N65875, 'GDNodes':new()) end)(erlang:get({This, gdNodesList})),
            Loop();
        false -> ok end end)(),
        (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):get(Target_N65960, Index) end)(erlang:get({This, gdNodesList})).

