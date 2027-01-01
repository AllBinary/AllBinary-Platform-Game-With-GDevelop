% Generated Code Do Not Modify
% package org.allbinary.game.init
% import org.allbinary.game.canvas.GDProjectEditor
% import org.allbinary.game.layout.GDWindow
% import org.eclipse.swt.SWT
% import org.eclipse.swt.widgets.Display
% import org.eclipse.swt.widgets.Event
% import org.eclipse.swt.widgets.Listener
% import org.eclipse.swt.widgets.JShell
% import org.allbinary.game.init.GDSwtWindow.GDSwtWindow_Anon_watchClose_1
% import org.allbinary.game.init.GDSwtWindow.GDSwtWindow_Anon_watch_1
% import org.allbinary.game.init.GDSwtWindow.GDSwtWindow_Anon_close_1

-module('GDSwtWindow').
-allbinary_package('org.allbinary.game.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDWindow']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDWindow', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'isWatching_pGDSwtWindow', false),
    ok.

'$fields'() -> ['isWatching_pGDSwtWindow'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'GDWindow':'$init'(This),
    init_fields(This).


watchClose(This) ->
        try
        Display = 'Display':getDefault(),
        case (erlang:get({Display, '$class'})):isDisposed(Display) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({Display, '$class'})):asyncExec(Display, 'GDSwtWindow_Anon_watchClose_1':new(Display, This))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

watch(This, Display) ->
        try
        case (erlang:get({This, 'isWatching_pGDSwtWindow'}) orelse (erlang:get({Display, '$class'})):isDisposed(Display)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'isWatching_pGDSwtWindow'}, true),
        (erlang:get({Display, '$class'})):addFilter(Display, allbinary_java:handout(allbinary_java:static_key('SWT', 'Close')), 'GDSwtWindow_Anon_watch_1':new())
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

close(This) ->
        try
        Display = 'Display':getDefault(),
        case (erlang:get({Display, '$class'})):isDisposed(Display) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({Display, '$class'})):asyncExec(Display, 'GDSwtWindow_Anon_close_1':new(Display))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

closeShells(Display) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66377'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66377'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66377', shells}]] end,
        try
        try
        case (erlang:get({Display, '$class'})):isDisposed(Display) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N66377', shells}, (erlang:get({Display, '$class'})):getShells(Display)),
        lists:foreach(fun(Index) ->
            case ((not (fun(Target_N66490) -> (erlang:get({Target_N66490, '$class'})):isDisposed(Target_N66490) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66377', shells})))) andalso ((fun(Target_N66523) -> (erlang:get({Target_N66523, '$class'})):getParent(Target_N66523) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66377', shells}))) =:= undefined)) of
                true ->
                (fun(Target_N66564) -> (erlang:get({Target_N66564, '$class'})):dispose(Target_N66564) end)(array:get(Index, erlang:get({local, ?MODULE, 'N66377', shells})));
                false -> ok
            end
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N66377', shells})) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66377'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

