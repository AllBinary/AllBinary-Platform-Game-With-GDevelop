% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDInstructionState
% import java.io.ByteArrayOutputStream
% import java.io.InputStream
% import java.io.OutputStream
% import java.net.HttpURLConnection
% import java.net.URL
% import java.util.ArrayList
% import java.util.ArrayDeque
% import java.util.HashMap
% import java.util.Iterator
% import java.util.HashSet
% import java.util.Random
% import java.util.WeakHashMap
% import java.util.concurrent.ConcurrentLinkedQueue
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDStrokeSurface
% import org.allbinary.game.layer.GDLightMap
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.game.layer.GDViewControl
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.layer.GDButtonEffect
% import org.allbinary.game.layer.GDBitmapText
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDPointer
% import org.allbinary.graphics.GPoint
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.json.me.JSONObject
% import org.json.me.JSONTokener
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDInstructionState.Response

-module('GDInstructionState_Anon_request_1').
-allbinary_package('org.allbinary.game.canvas.GDInstructionState').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, url, undefined),
    allbinary_java:init_field(This, method, undefined),
    allbinary_java:init_field(This, contentType, undefined),
    allbinary_java:init_field(This, body, undefined),
    allbinary_java:init_field(This, token, 0),
    allbinary_java:init_field(This, result, undefined),
    allbinary_java:init_field(This, continuation, undefined),
    allbinary_java:init_field(This, error, undefined),
    allbinary_java:init_field(This, jouter, undefined),
    ok.

'$fields'() -> [url, method, contentType, body, token, result, continuation, error, jouter].


new(Url, Method, ContentType, Body, Token, Result, Continuation, Error, Jouter) when (is_list(Url) orelse Url =:= undefined), (is_list(Method) orelse Method =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined), (is_list(Body) orelse Body =:= undefined), is_integer(Token), (is_list(Result) orelse Result =:= undefined), (is_tuple(Continuation) orelse Continuation =:= undefined), (is_list(Error) orelse Error =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Url, Method, ContentType, Body, Token, Result, Continuation, Error, Jouter),
    This.

'$init'(This, Url, Method, ContentType, Body, Token, Result, Continuation, Error, Jouter) when (is_list(Url) orelse Url =:= undefined), (is_list(Method) orelse Method =:= undefined), (is_list(ContentType) orelse ContentType =:= undefined), (is_list(Body) orelse Body =:= undefined), is_integer(Token), (is_list(Result) orelse Result =:= undefined), (is_tuple(Continuation) orelse Continuation =:= undefined), (is_list(Error) orelse Error =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, url}, Url),
        allbinary_java:rput({This, method}, Method),
        allbinary_java:rput({This, contentType}, ContentType),
        allbinary_java:rput({This, body}, Body),
        erlang:put({This, token}, Token),
        allbinary_java:rput({This, result}, Result),
        allbinary_java:took({This, continuation}, Continuation),
        allbinary_java:rput({This, error}, Error),
        allbinary_java:rput({This, jouter}, Jouter).

run(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67180'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67180'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67180', buffer}, {local, ?MODULE, 'N67180', length}]] end,
        try
        try
            Connection = (fun(Target_N67217) -> (erlang:get({Target_N67217, '$class'})):openConnection(Target_N67217) end)('URL':new(erlang:get({This, url}))),
            try
                (erlang:get({Connection, '$class'})):setConnectTimeout(Connection, 10000),
                (erlang:get({Connection, '$class'})):setReadTimeout(Connection, 15000),
                (erlang:get({Connection, '$class'})):setRequestMethod(Connection, case (string:length(erlang:get({This, method})) =:= 0) of true -> "GET"; false -> erlang:get({This, method}) end),
                (erlang:get({Connection, '$class'})):setRequestProperty(Connection, "Content-Type", case (string:length(erlang:get({This, contentType})) =:= 0) of true -> "application/x-www-form-urlencoded"; false -> erlang:get({This, contentType}) end),
                case ((string:length(erlang:get({This, body})) =/= 0) andalso (not string:equal("GET", (erlang:get({Connection, '$class'})):getRequestMethod(Connection), true))) of
                    true ->
                    (erlang:get({Connection, '$class'})):setDoOutput(Connection, true),
                    Output = (erlang:get({Connection, '$class'})):getOutputStream(Connection),
                    try
                        (erlang:get({Output, '$class'})):write(Output, (fun(Target_N67700) -> (erlang:get({Target_N67700, '$class'})):getBytes(Target_N67700, "UTF-8") end)(erlang:get({This, body})))
                    after
                        (erlang:get({Output, '$class'})):close(Output)
                    end;
                    false -> ok
                end,
                Input = (erlang:get({Connection, '$class'})):getInputStream(Connection),
                try
                    Data = 'ByteArrayOutputStream':new(),
                    erlang:put({local, ?MODULE, 'N67180', buffer}, array:new(4096, {default, 0})),
                    erlang:put({local, ?MODULE, 'N67180', length}, 0),
                    (fun Loop() -> case ((begin erlang:put({local, ?MODULE, 'N67180', length}, (erlang:get({Input, '$class'})):read(Input, allbinary_java:handout({local, ?MODULE, 'N67180', buffer}))), erlang:get({local, ?MODULE, 'N67180', length}) end) =/= (-1)) of true ->
                        (erlang:get({Data, '$class'})):write(Data, allbinary_java:handout({local, ?MODULE, 'N67180', buffer}), 0, erlang:get({local, ?MODULE, 'N67180', length})),
                        Loop();
                    false -> ok end end)(),
                    (fun(Target_N68055) -> (erlang:get({Target_N68055, '$class'})):add(Target_N68055, 'Response':new(erlang:get({This, token}), erlang:get({This, result}), (erlang:get({Data, '$class'})):toString(Data, "UTF-8"), allbinary_java:handout({This, continuation}))) end)(erlang:get({erlang:get({This, jouter}), 'responses_pGDInstructionState'}))
                after
                    (erlang:get({Input, '$class'})):close(Input)
                end
            after
                (erlang:get({Connection, '$class'})):disconnect(Connection)
            end
        catch Class_N67188:Exception_N67188:Stack_N67188 when Exception_N67188 =/= '$break', Exception_N67188 =/= '$continue', (not is_tuple(Exception_N67188) orelse (element(1, Exception_N67188) =/= '$return' andalso element(1, Exception_N67188) =/= '$break' andalso element(1, Exception_N67188) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N67188, [['Exception']]) of
            1 -> Problem = Exception_N67188,
            (fun(Target_N68164) -> (erlang:get({Target_N68164, '$class'})):add(Target_N68164, 'Response':new(erlang:get({This, token}), erlang:get({This, error}), (erlang:get({Problem, '$class'})):toString(Problem), allbinary_java:handout({This, continuation}))) end)(erlang:get({erlang:get({This, jouter}), 'responses_pGDInstructionState'}));
            _ -> erlang:raise(Class_N67188, Exception_N67188, Stack_N67188) end
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67180'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

