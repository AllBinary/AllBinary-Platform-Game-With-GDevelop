% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDHedgehogMotion
% import java.util.ArrayList
% import java.util.IdentityHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.canvas.GDHedgehogMotion

-module('GDHedgehogMotion_Profile').
-allbinary_package('org.allbinary.game.canvas.GDHedgehogMotion').
-allbinary_java_name('Profile').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'edges_pGDHedgehogMotion_Profile'}, 'ArrayList':new()),
    ok.

'$fields'() -> ['edges_pGDHedgehogMotion_Profile'].


new(Encoded) when (is_list(Encoded) orelse Encoded =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Encoded),
    This.

'$init'(This, Encoded) when (is_list(Encoded) orelse Encoded =:= undefined) ->
    init_fields(This),
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65755'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65755'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65755', index}, {local, ?MODULE, 'N65755', edge}]] end,
        try
        erlang:put({local, ?MODULE, 'N65755', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65755', index}) < string:length(Encoded)) of true ->
            erlang:put({local, ?MODULE, 'N65755', edge}, array:new(4, {default, 0})),
            lists:foreach(fun(I) ->
                End = allbinary_java:index_of(Encoded, $,, erlang:get({local, ?MODULE, 'N65755', index})),
                OutWriterOld_N65924 = erlang:get({local, ?MODULE, 'N65755', edge}),
            erlang:put({local, ?MODULE, 'N65755', edge}, array:set(I, 'Integer':parseInt(string:slice(Encoded, erlang:get({local, ?MODULE, 'N65755', index}), (End) - (erlang:get({local, ?MODULE, 'N65755', index})))), erlang:get({local, ?MODULE, 'N65755', edge}))), allbinary_java:publish_array_update(OutWriterOld_N65924, erlang:get({local, ?MODULE, 'N65755', edge}), {local, ?MODULE, 'N65755', edge}),
                erlang:put({local, ?MODULE, 'N65755', index}, (((End + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N65755', edge})) - 1)),
            begin erlang:erase({'$out_array', 'add', 1, 1}), erlang:put({'$out_array_taking', 'add', 1, 1}, true), OutArrayCall_N66115 = (fun(Target_N66115) -> (erlang:get({Target_N66115, '$class'})):add(Target_N66115, allbinary_java:handout({local, ?MODULE, 'N65755', edge})) end)(erlang:get({This, 'edges_pGDHedgehogMotion_Profile'})), erlang:erase({'$out_array_taking', 'add', 1, 1}), case erlang:erase({'$out_array', 'add', 1, 1}) of undefined -> ok; OutArray_N66135 -> allbinary_java:out_array_back({local, ?MODULE, 'N65755', edge}, OutArray_N66135) end, OutArrayCall_N66115 end,
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65755'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

support(This, X, Bottom, Above, Below) when is_number(X), is_number(Bottom), is_number(Above), is_number(Below) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66219'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66219'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66219', nearest}, {local, ?MODULE, 'N66219', edge}]] end,
        try
        erlang:put({local, ?MODULE, 'N66219', nearest}, 'Double':'POSITIVE_INFINITY'()),
        lists:foreach(fun(I) ->
            try
            erlang:put({local, ?MODULE, 'N66219', edge}, (fun(Target_N66292) -> (erlang:get({Target_N66292, '$class'})):get(Target_N66292, I) end)(erlang:get({This, 'edges_pGDHedgehogMotion_Profile'}))),
            case ((X < float(array:get(0, erlang:get({local, ?MODULE, 'N66219', edge})))) orelse (X >= float(array:get(2, erlang:get({local, ?MODULE, 'N66219', edge}))))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Y = (float(array:get(1, erlang:get({local, ?MODULE, 'N66219', edge}))) + ((((X - float(array:get(0, erlang:get({local, ?MODULE, 'N66219', edge}))))) * float(((((array:get(3, erlang:get({local, ?MODULE, 'N66219', edge})) - array:get(1, erlang:get({local, ?MODULE, 'N66219', edge}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) / float(((((array:get(2, erlang:get({local, ?MODULE, 'N66219', edge})) - array:get(0, erlang:get({local, ?MODULE, 'N66219', edge}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
            case (((Bottom - Above) =< Y) andalso (Y =< (Bottom + Below))) of
                true ->
                erlang:put({local, ?MODULE, 'N66219', nearest}, erlang:min(erlang:get({local, ?MODULE, 'N66219', nearest}), Y));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):size(Target_N66742) end)(erlang:get({This, 'edges_pGDHedgehogMotion_Profile'})) - 1)),
        erlang:get({local, ?MODULE, 'N66219', nearest})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66219'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

