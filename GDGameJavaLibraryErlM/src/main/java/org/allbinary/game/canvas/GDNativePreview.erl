% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.io.File
% import java.io.FileOutputStream
% import java.io.IOException
% import java.io.InputStream
% import java.net.HttpURLConnection
% import java.net.URL
% import java.net.URLEncoder
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.canvas.GDPreview
% import org.allbinary.game.canvas.GDNativePreview.GDNativePreview_Output

-module('GDNativePreview').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
% implements Runnable
-allbinary_super(['GDPreview']).
-allbinary_implements(['Runnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDPreview', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'LOAD'}, "load?project="),
    erlang:put({?MODULE, 'EDITED'}, "&game="),
    erlang:put({?MODULE, 'STOP'}, "stop"),
    erlang:put({?MODULE, 'PROTOCOL'}, "\"protocol\":3"),
    erlang:put({?MODULE, 'ENCODING'}, "UTF-8"),
    erlang:put({?MODULE, 'STATUS'}, "status"),
    erlang:put({?MODULE, 'SHOW'}, "show"),
    erlang:put({?MODULE, 'OPEN'}, "open"),
    erlang:put({?MODULE, 'HELD_MILLIS'}, 500),
    erlang:put({?MODULE, 'TRIES'}, 100),
    erlang:put({?MODULE, 'TRY_MILLIS'}, 200),
    erlang:put({?MODULE, 'CONNECT_MILLIS'}, 1000),
    erlang:put({?MODULE, 'READ_MILLIS'}, 5000),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'logUtil_pGDNativePreview'}, 'LogUtil':getInstance()),
    allbinary_java:rput({This,'lockObject_pGDNativePreview'}, 'Any':new()),
    allbinary_java:init_field(This, 'home_pGDNativePreview', undefined),
    allbinary_java:init_field(This, 'address_pGDNativePreview', undefined),
    allbinary_java:init_field(This, 'project_pGDNativePreview', undefined),
    allbinary_java:init_field(This, 'edited_pGDNativePreview', undefined),
    allbinary_java:init_field(This, 'shownEdited_pGDNativePreview', undefined),
    allbinary_java:init_field(This, 'isShown_pGDNativePreview', false),
    allbinary_java:init_field(This, 'lastShow_pGDNativePreview', 0),
    allbinary_java:init_field(This, 'isRunning_pGDNativePreview', false),
    allbinary_java:init_field(This, 'process_pGDNativePreview', undefined),
    erlang:put({This,'lastProject_pGDNativePreview'}, ""),
    ok.

'$fields'() -> ['logUtil_pGDNativePreview', 'lockObject_pGDNativePreview', 'home_pGDNativePreview', 'address_pGDNativePreview', 'project_pGDNativePreview', 'edited_pGDNativePreview', 'shownEdited_pGDNativePreview', 'isShown_pGDNativePreview', 'lastShow_pGDNativePreview', 'isRunning_pGDNativePreview', 'process_pGDNativePreview', 'lastProject_pGDNativePreview'].


installConfigured() ->
        try
        Home = 'System':getProperty("allbinary.gd.preview", ""),
        case (((erlang:get({Home, '$class'})):length(Home) =:= 0) orelse (not (fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):isFile(Target_N66869) end)('GDNativePreview':library('JavaFile':new(Home))))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        'GDPreview':install('GDNativePreview':new('JavaFile':new(Home), (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):intValue(Target_N66988) end)('Integer':getInteger("allbinary.gd.preview.port", 8097)))),
        (fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):load(Target_N67031, "") end)('GDPreview':getInstance())
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Home, Port) when is_integer(Port) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Home, Port),
    This.

'$init'(This, Home, Port) when is_integer(Port) ->
    'GDPreview':'$init'(This),
    init_fields(This),
        allbinary_java:rput({This, 'home_pGDNativePreview'}, (erlang:get({Home, '$class'})):getAbsoluteFile(Home)),
        allbinary_java:rput({This, 'address_pGDNativePreview'}, allbinary_java:string_concat([allbinary_java:string_concat(["http://127.0.0.1:", Port]), "/"])).

library(Home) ->
        'JavaFile':new('JavaFile':new(Home, "lib"), "preview.jar").

load(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        begin % synchronized
            allbinary_java:rput({This, 'project_pGDNativePreview'}, Path),
            erlang:put({This, 'edited_pGDNativePreview'}, undefined),
            erlang:put({This, 'shownEdited_pGDNativePreview'}, undefined),
            (erlang:get({This, '$class'})):start(This)
        end;
load(This, Argument1) ->
    'GDPreview':load(This, Argument1).

show(This) ->
        try
        begin % synchronized
            case (erlang:get({This, '$class'})):isHeld(This) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({This, 'isShown_pGDNativePreview'}, true),
            (erlang:get({This, '$class'})):start(This)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

show(This, Path, Text) when (is_list(Path) orelse Path =:= undefined), (is_list(Text) orelse Text =:= undefined) ->
        try
        begin % synchronized
            case (erlang:get({This, '$class'})):isHeld(This) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            IsSame = case (Text =:= undefined) of true -> (erlang:get({This, 'shownEdited_pGDNativePreview'}) =:= undefined); false -> (Text =:= erlang:get({This, 'shownEdited_pGDNativePreview'})) end,
            case (not IsSame) of
                true ->
                allbinary_java:rput({This, 'project_pGDNativePreview'}, Path),
                allbinary_java:rput({This, 'edited_pGDNativePreview'}, Text),
                allbinary_java:rput({This, 'shownEdited_pGDNativePreview'}, Text);
                false -> ok
            end,
            erlang:put({This, 'isShown_pGDNativePreview'}, true),
            (erlang:get({This, '$class'})):start(This)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
show(This, Argument1, Argument2) ->
    'GDPreview':show(This, Argument1, Argument2).

isHeld(This) ->
        Time = erlang:system_time(millisecond),
        IsHeld = ((((Time - erlang:get({This, 'lastShow_pGDNativePreview'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) < erlang:get(allbinary_java:static_key('GDNativePreview', 'HELD_MILLIS'))),
        erlang:put({This, 'lastShow_pGDNativePreview'}, Time),
        IsHeld.

start(This) ->
        case (not erlang:get({This, 'isRunning_pGDNativePreview'})) of
            true ->
            erlang:put({This, 'isRunning_pGDNativePreview'}, true),
            Thread = 'Thread':new(This, "GDPreview"),
            (erlang:get({Thread, '$class'})):setDaemon(Thread, true),
            (erlang:get({Thread, '$class'})):start(Thread);
            false -> ok
        end.

run(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68392'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68392'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68392', nextProject}, {local, ?MODULE, 'N68392', nextEdited}, {local, ?MODULE, 'N68392', isNextShown}, {local, ?MODULE, 'N68392', command}]] end,
        try
        try
        (fun Loop() -> case true of true ->
            erlang:put({local, ?MODULE, 'N68392', nextProject}, undefined),
            erlang:put({local, ?MODULE, 'N68392', nextEdited}, undefined),
            erlang:put({local, ?MODULE, 'N68392', isNextShown}, false),
            begin % synchronized
                erlang:put({local, ?MODULE, 'N68392', nextProject}, erlang:get({This, 'project_pGDNativePreview'})),
                erlang:put({local, ?MODULE, 'N68392', nextEdited}, erlang:get({This, 'edited_pGDNativePreview'})),
                erlang:put({local, ?MODULE, 'N68392', isNextShown}, erlang:get({This, 'isShown_pGDNativePreview'})),
                erlang:put({This, 'project_pGDNativePreview'}, undefined),
                erlang:put({This, 'edited_pGDNativePreview'}, undefined),
                erlang:put({This, 'isShown_pGDNativePreview'}, false),
                case ((erlang:get({local, ?MODULE, 'N68392', nextProject}) =:= undefined) andalso (not erlang:get({local, ?MODULE, 'N68392', isNextShown}))) of
                    true ->
                    erlang:put({This, 'isRunning_pGDNativePreview'}, false),
                    throw({'$return', ok});
                    false -> ok
                end
            end,
            try
                IsNew = (erlang:get({This, '$class'})):connect(This),
                Path = case ((erlang:get({local, ?MODULE, 'N68392', nextProject}) =:= undefined) andalso IsNew) of true -> erlang:get({This, 'lastProject_pGDNativePreview'}); false -> erlang:get({local, ?MODULE, 'N68392', nextProject}) end,
                case ((Path =/= undefined) andalso (string:length(Path) > 0)) of
                    true ->
                    allbinary_java:rput({This, 'lastProject_pGDNativePreview'}, Path),
                    File = 'JavaFile':new(Path),
                    erlang:put({local, ?MODULE, 'N68392', command}, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('GDNativePreview', 'LOAD')), 'URLEncoder':encode((fun(Target_N69076) -> (erlang:get({Target_N69076, '$class'})):getParent(Target_N69076) end)((erlang:get({File, '$class'})):getAbsoluteFile(File)), erlang:get(allbinary_java:static_key('GDNativePreview', 'ENCODING')))])),
                    case (erlang:get({local, ?MODULE, 'N68392', nextEdited}) =/= undefined) of
                        true ->
                        erlang:put({local, ?MODULE, 'N68392', command}, allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N68392', command}), erlang:get(allbinary_java:static_key('GDNativePreview', 'EDITED'))]), 'URLEncoder':encode((fun(Target_N69224) -> (erlang:get({Target_N69224, '$class'})):getPath(Target_N69224) end)((erlang:get({This, '$class'})):write(This, erlang:get({local, ?MODULE, 'N68392', nextEdited}))), erlang:get(allbinary_java:static_key('GDNativePreview', 'ENCODING')))]));
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):request(This, allbinary_java:handout({local, ?MODULE, 'N68392', command}));
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N68392', isNextShown}) andalso (not (fun(Target_N69326) -> (erlang:get({Target_N69326, '$class'})):equals(Target_N69326, erlang:get(allbinary_java:static_key('GDNativePreview', 'OPEN'))) end)((erlang:get({This, '$class'})):request(This, erlang:get(allbinary_java:static_key('GDNativePreview', 'SHOW')))))) of
                    true ->
                    (erlang:get({This, '$class'})):open(This);
                    false -> ok
                end
            catch Class_N68754:Exception_N68754:Stack_N68754 when Exception_N68754 =/= '$break', Exception_N68754 =/= '$continue', (not is_tuple(Exception_N68754) orelse (element(1, Exception_N68754) =/= '$return' andalso element(1, Exception_N68754) =/= '$break' andalso element(1, Exception_N68754) =/= '$continue')) ->
                case allbinary_java:catch_index(Exception_N68754, [['Exception']]) of
                1 -> E = Exception_N68754,
                (fun(Target_N69423) -> (erlang:get({Target_N69423, '$class'})):put(Target_N69423, "The preview server did not answer", This, "run", E) end)(erlang:get({This, 'logUtil_pGDNativePreview'}));
                _ -> erlang:raise(Class_N68754, Exception_N68754, Stack_N68754) end
            end,
            Loop();
        false -> ok end end)()
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68392'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws IOException
write(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        Folder = 'JavaFile':new('JavaFile':new(erlang:get({This, 'home_pGDNativePreview'}), "work"), "edited"),
        (erlang:get({Folder, '$class'})):mkdirs(Folder),
        File = 'JavaFile':new(Folder, "game.json"),
        Output = 'FileOutputStream':new(File),
        try
            (erlang:get({Output, '$class'})):write(Output, (erlang:get({Text, '$class'})):getBytes(Text, erlang:get(allbinary_java:static_key('GDNativePreview', 'ENCODING'))))
        after
            (erlang:get({Output, '$class'})):close(Output)
        end,
        File;
write(This, Argument1) ->
    'GDPreview':write(This, Argument1).

% throws Exception
connect(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69919'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69919'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69919', index}]] end,
        try
        try
        case (erlang:get({This, '$class'})):isAnswering(This) of
            true ->
            case ((fun(Target_N69953) -> (erlang:get({Target_N69953, '$class'})):indexOf(Target_N69953, erlang:get(allbinary_java:static_key('GDNativePreview', 'PROTOCOL'))) end)((erlang:get({This, '$class'})):request(This, erlang:get(allbinary_java:static_key('GDNativePreview', 'STATUS')))) >= 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            (erlang:get({This, '$class'})):request(This, erlang:get(allbinary_java:static_key('GDNativePreview', 'STOP'))),
            erlang:put({local, ?MODULE, 'N69919', index}, 0),
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N69919', index}) < erlang:get(allbinary_java:static_key('GDNativePreview', 'TRIES'))) andalso (erlang:get({This, '$class'})):isAnswering(This)) of true ->
                begin allbinary_java:rc_drain(), timer:sleep(erlang:get(allbinary_java:static_key('GDNativePreview', 'TRY_MILLIS'))) end,
                erlang:put({local, ?MODULE, 'N69919', index}, ((erlang:get({local, ?MODULE, 'N69919', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)();
            false -> ok
        end,
        Java = 'System':getProperty("allbinary.gd.preview.java", (fun(Target_N70244) -> (erlang:get({Target_N70244, '$class'})):getPath(Target_N70244) end)('JavaFile':new('JavaFile':new('System':getProperty("java.home"), "bin"), "java"))),
        Builder = 'ProcessBuilder':new(array:from_list([allbinary_java:rc_slot(Java), "-Xmx2500m", "-Dallbinary.preview.parent=true", allbinary_java:rc_slot(allbinary_java:string_concat(["-Djava.io.tmpdir=", (fun(Target_N70402) -> (erlang:get({Target_N70402, '$class'})):getPath(Target_N70402) end)('JavaFile':new(erlang:get({This, 'home_pGDNativePreview'}), "work"))])), "-jar", allbinary_java:rc_slot((fun(Target_N70445) -> (erlang:get({Target_N70445, '$class'})):getPath(Target_N70445) end)('GDNativePreview':library(erlang:get({This, 'home_pGDNativePreview'})))), allbinary_java:rc_slot(allbinary_java:string_concat([(fun(Target_N70487) -> (erlang:get({Target_N70487, '$class'})):getPort(Target_N70487) end)('URL':new(erlang:get({This, 'address_pGDNativePreview'}))), ""])), allbinary_java:rc_slot((fun(Target_N70526) -> (erlang:get({Target_N70526, '$class'})):getPath(Target_N70526) end)(erlang:get({This, 'home_pGDNativePreview'})))])),
        (erlang:get({Builder, '$class'})):directory(Builder, 'JavaFile':new('JavaFile':new(erlang:get({This, 'home_pGDNativePreview'}), "templates"), "GDToolJavaLibraryM")),
        (erlang:get({Builder, '$class'})):redirectErrorStream(Builder, true),
        allbinary_java:rput({This, 'process_pGDNativePreview'}, (erlang:get({Builder, '$class'})):start(Builder)),
        Output = 'Thread':new('GDNativePreview_Output':new((fun(Target_N70756) -> (erlang:get({Target_N70756, '$class'})):getInputStream(Target_N70756) end)(erlang:get({This, 'process_pGDNativePreview'}))), "GDPreviewOutput"),
        (erlang:get({Output, '$class'})):setDaemon(Output, true),
        (erlang:get({Output, '$class'})):start(Output),
        lists:foreach(fun(Index) ->
            begin allbinary_java:rc_drain(), timer:sleep(erlang:get(allbinary_java:static_key('GDNativePreview', 'TRY_MILLIS'))) end,
            case (erlang:get({This, '$class'})):isAnswering(This) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, erlang:get(allbinary_java:static_key('GDNativePreview', 'TRIES')) - 1)),
        (fun(Target_N71000) -> (erlang:get({Target_N71000, '$class'})):destroy(Target_N71000) end)(erlang:get({This, 'process_pGDNativePreview'})),
        erlang:error({'IOException', erlang:get({This, 'address_pGDNativePreview'})})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69919'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

isAnswering(This) ->
        try
        try
            (erlang:get({This, '$class'})):request(This, erlang:get(allbinary_java:static_key('GDNativePreview', 'STATUS'))),
            throw({'$return', true})
        catch Class_N71091:Exception_N71091:Stack_N71091 when Exception_N71091 =/= '$break', Exception_N71091 =/= '$continue', (not is_tuple(Exception_N71091) orelse (element(1, Exception_N71091) =/= '$return' andalso element(1, Exception_N71091) =/= '$break' andalso element(1, Exception_N71091) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N71091, [['IOException']]) of
            1 -> NotStarted = Exception_N71091,
            throw({'$return', false});
            _ -> erlang:raise(Class_N71091, Exception_N71091, Stack_N71091) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws IOException
request(This, Command) when (is_list(Command) orelse Command =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71208'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71208'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71208', next}]] end,
        try
        try
        Connection = (fun(Target_N71237) -> (erlang:get({Target_N71237, '$class'})):openConnection(Target_N71237) end)('URL':new(allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'address_pGDNativePreview'}), "preview/"]), Command]))),
        (erlang:get({Connection, '$class'})):setConnectTimeout(Connection, erlang:get(allbinary_java:static_key('GDNativePreview', 'CONNECT_MILLIS'))),
        (erlang:get({Connection, '$class'})):setReadTimeout(Connection, erlang:get(allbinary_java:static_key('GDNativePreview', 'READ_MILLIS'))),
        try
            case ((erlang:get({Connection, '$class'})):getResponseCode(Connection) =/= erlang:get(allbinary_java:static_key('HttpURLConnection', 'HTTP_OK'))) of
                true ->
                erlang:error({'IOException', allbinary_java:string_concat([allbinary_java:string_concat([Command, " "]), (erlang:get({Connection, '$class'})):getResponseCode(Connection)])});
                false -> ok
            end,
            Answer = 'StringBuilder':new(),
            Input = (erlang:get({Connection, '$class'})):getInputStream(Connection),
            try
                erlang:put({local, ?MODULE, 'N71208', next}, (erlang:get({Input, '$class'})):read(Input)),
                (fun Loop() -> case (erlang:get({local, ?MODULE, 'N71208', next}) =/= (-1)) of true ->
                    (erlang:get({Answer, '$class'})):append(Answer, [((erlang:get({local, ?MODULE, 'N71208', next})) band 16#FFFF)]),
                    erlang:put({local, ?MODULE, 'N71208', next}, (erlang:get({Input, '$class'})):read(Input)),
                    Loop();
                false -> ok end end)()
            after
                (erlang:get({Input, '$class'})):close(Input)
            end,
            throw({'$return', begin ReleaseValue_N71814 = (erlang:get({Answer, '$class'})):toString(Answer), allbinary_java:release(Answer), ReleaseValue_N71814 end})
        after
            (erlang:get({Connection, '$class'})):disconnect(Connection)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71208'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
request(This, Argument1) ->
    'GDPreview':request(This, Argument1).

% throws IOException
open(This) ->
        try
        case ("true" =:= 'System':getProperty("allbinary.test.blockExternalLaunch")) of
            true ->
            (fun(Target_N71954) -> (erlang:get({Target_N71954, '$class'})):putF(Target_N71954, allbinary_java:string_concat(["Blocked ", erlang:get({This, 'address_pGDNativePreview'})]), This, "open") end)(erlang:get({This, 'logUtil_pGDNativePreview'})),
            throw({'$return', ok});
            false -> ok
        end,
        System = (fun(Target_N72028) -> (erlang:get({Target_N72028, '$class'})):toLowerCase(Target_N72028) end)('System':getProperty("os.name", "")),
        erlang:put({local, ?MODULE, 'N71897', command}, undefined),
        case lists:prefix("windows", System) of
            true ->
            erlang:put({local, ?MODULE, 'N71897', command}, array:from_list(["rundll32", "url.dll,FileProtocolHandler", allbinary_java:rc_slot(erlang:get({This, 'address_pGDNativePreview'}))]));
            false ->
            case lists:prefix("mac", System) of
            true ->
            erlang:put({local, ?MODULE, 'N71897', command}, array:from_list(["open", allbinary_java:rc_slot(erlang:get({This, 'address_pGDNativePreview'}))]));
            false ->
            erlang:put({local, ?MODULE, 'N71897', command}, array:from_list(["xdg-open", allbinary_java:rc_slot(erlang:get({This, 'address_pGDNativePreview'}))]))
        end
        end,
        (fun(Target_N72371) -> (erlang:get({Target_N72371, '$class'})):start(Target_N72371) end)('ProcessBuilder':new(allbinary_java:handout({local, ?MODULE, 'N71897', command})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

