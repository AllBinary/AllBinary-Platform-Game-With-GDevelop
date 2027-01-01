% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDNativePreview
% import java.io.File
% import java.io.FileOutputStream
% import java.io.IOException
% import java.io.InputStream
% import java.net.HttpURLConnection
% import java.net.URL
% import java.net.URLEncoder
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.canvas.GDNativePreview

-module('GDNativePreview_Output').
-allbinary_package('org.allbinary.game.canvas.GDNativePreview').
-allbinary_java_name('Output').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, 'input_pGDNativePreview_Output', undefined),
    ok.

'$fields'() -> ['input_pGDNativePreview_Output'].


new(Input) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Input),
    This.

'$init'(This, Input) ->
    init_fields(This),
        allbinary_java:rput({This, 'input_pGDNativePreview_Output'}, Input).

run(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65896'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65896'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65896', bytes}]] end,
        try
        erlang:put({local, ?MODULE, 'N65896', bytes}, array:new(4096, {default, 0})),
        try
            (fun Loop() -> case ((fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):read(Target_N65976, allbinary_java:handout({local, ?MODULE, 'N65896', bytes})) end)(erlang:get({This, 'input_pGDNativePreview_Output'})) >= 0) of true ->
                ok,
                Loop();
            false -> ok end end)()
        catch Class_N65958:Exception_N65958:Stack_N65958 when Exception_N65958 =/= '$break', Exception_N65958 =/= '$continue', (not is_tuple(Exception_N65958) orelse (element(1, Exception_N65958) =/= '$return' andalso element(1, Exception_N65958) =/= '$break' andalso element(1, Exception_N65958) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N65958, [['IOException']]) of
            1 -> Closed = Exception_N65958,
            ok;
            _ -> erlang:raise(Class_N65958, Exception_N65958, Stack_N65958) end
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65896'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

