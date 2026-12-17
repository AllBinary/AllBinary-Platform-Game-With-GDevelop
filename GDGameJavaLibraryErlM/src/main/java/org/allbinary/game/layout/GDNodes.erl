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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.NullRunnable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDNodes').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, runnableList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


process(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65798'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65798'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65798', gdNode}]] end,
        try
        erlang:put({local, ?MODULE, 'N65798', gdNode}, undefined),
        Size2 = (fun(Target_N65855) -> (erlang:get({Target_N65855, '$class'})):size(Target_N65855) end)(erlang:get({This, runnableList})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65798', gdNode}, (fun(Target_N65912) -> (erlang:get({Target_N65912, '$class'})):get(Target_N65912, Index) end)(erlang:get({This, runnableList}))),
            (fun(Target_N65956) -> (erlang:get({Target_N65956, '$class'})):run(Target_N65956) end)(erlang:get({erlang:get({local, ?MODULE, 'N65798', gdNode}), currentRunnable}))
        end, allbinary_java:seq(0, Size2 - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65798'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

clear(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66068'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66068'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66068', gdNode}]] end,
        try
        erlang:put({local, ?MODULE, 'N66068', gdNode}, undefined),
        Size2 = (fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):size(Target_N66121) end)(erlang:get({This, runnableList})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66068', gdNode}, (fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):get(Target_N66178, Index) end)(erlang:get({This, runnableList}))),
            erlang:put({erlang:get({local, ?MODULE, 'N66068', gdNode}), currentRunnable}, 'NullRunnable':getInstance())
        end, allbinary_java:seq(0, Size2 - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66068'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

