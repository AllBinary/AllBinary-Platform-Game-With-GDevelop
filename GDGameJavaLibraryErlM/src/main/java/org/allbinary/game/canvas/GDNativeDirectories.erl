% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.io.File
% import java.io.IOException
% import org.allbinary.logic.io.file.AbFileSystem
% import org.allbinary.logic.io.file.FileSystem

-module('GDNativeDirectories').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDDirectories']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDDirectories', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'desktop_pGDNativeDirectories', undefined),
    allbinary_java:init_field(This, 'documents_pGDNativeDirectories', undefined),
    ok.

'$fields'() -> ['desktop_pGDNativeDirectories', 'documents_pGDNativeDirectories'].


installConfigured() ->
        try
        Root = 'System':getProperty("allbinary.gd.directoryRoot", ""),
        case (Root =:= "") of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        try
            'GDDirectories':install('GDNativeDirectories':new('JavaFile':new(Root)))
        catch Class_N65871:Exception_N65871:Stack_N65871 when Exception_N65871 =/= '$break', Exception_N65871 =/= '$continue', (not is_tuple(Exception_N65871) orelse (element(1, Exception_N65871) =/= '$return' andalso element(1, Exception_N65871) =/= '$break' andalso element(1, Exception_N65871) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N65871, [['IOException', 'SecurityException']]) of
            1 -> InvalidRoot = Exception_N65871,
            'GDDirectories':install('GDDirectories':new());
            _ -> erlang:raise(Class_N65871, Exception_N65871, Stack_N65871) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Root) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Root),
    This.

'$init'(This, Root) ->
    'GDDirectories':'$init'(This),
    init_fields(This),
        Approved = 'GDNativeDirectories':existing(Root),
        allbinary_java:rput({This, 'desktop_pGDNativeDirectories'}, 'GDNativeDirectories':existing('JavaFile':new(Approved, "Desktop"))),
        allbinary_java:rput({This, 'documents_pGDNativeDirectories'}, 'GDNativeDirectories':existing('JavaFile':new(Approved, "Documents"))).

% throws IOException
existing(Directory) ->
        case ((((not (erlang:get({Directory, '$class'})):isAbsolute(Directory)) orelse ((erlang:get({Directory, '$class'})):getParentFile(Directory) =:= undefined)) orelse (not (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):isDirectory(Target_N66378, (erlang:get({Directory, '$class'})):getPath(Directory)) end)('AbFileSystem':getInstance()))) orelse (not (erlang:get({Directory, '$class'})):equals(Directory, (erlang:get({Directory, '$class'})):getCanonicalFile(Directory)))) of
            true ->
            erlang:error({'IOException', "Expected an existing, canonical directory"});
            false -> ok
        end,
        Directory.

desktopPath(This) ->
        (fun(Target_N66582) -> (erlang:get({Target_N66582, '$class'})):getPath(Target_N66582) end)(erlang:get({This, 'desktop_pGDNativeDirectories'})).

documentsPath(This) ->
        (fun(Target_N66646) -> (erlang:get({Target_N66646, '$class'})):getPath(Target_N66646) end)(erlang:get({This, 'documents_pGDNativeDirectories'})).

validLeaf(Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case ((((Name =:= "") orelse (string:length(Name) > 255)) orelse (not (Name =:= string:trim(Name)))) orelse lists:suffix(".", Name)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            C = lists:nth((Index) + 1, Name),
            case (((((not 'Character':isLetterOrDigit(C)) andalso (C =/= $\s)) andalso (C =/= $_)) andalso (C =/= $-)) andalso (C =/= $.)) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, allbinary_java:seq(0, string:length(Name) - 1)),
        Dot = allbinary_java:index_of(Name, $.),
        Base = (fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):trim(Target_N67194) end)((case (Dot < 0) of true -> Name; false -> string:slice(Name, 0, (Dot) - (0)) end)),
        case (((((Base =:= "") orelse string:equal(Base, "con", true)) orelse string:equal(Base, "prn", true)) orelse string:equal(Base, "aux", true)) orelse string:equal(Base, "nul", true)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (((string:length(Base) =/= 4) orelse (not 'Character':isDigit(lists:nth((3) + 1, Base)))) orelse (((not (erlang:get({Base, '$class'})):regionMatches(Base, true, 0, "com", 0, 3)) andalso (not (erlang:get({Base, '$class'})):regionMatches(Base, true, 0, "lpt", 0, 3)))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
validLeaf(Argument1) ->
    'GDDirectories':validLeaf(Argument1).

makeDirectory(This, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        try
            erlang:put({local, ?MODULE, 'N67661', parent}, undefined),
            case lists:prefix(((erlang:get({This, '$class'})):desktopPath(This) + 'FileSystem':'PathDelimiter'()), Path) of
                true ->
                erlang:put({local, ?MODULE, 'N67661', parent}, erlang:get({This, 'desktop_pGDNativeDirectories'}));
                false ->
                case lists:prefix(((erlang:get({This, '$class'})):documentsPath(This) + 'FileSystem':'PathDelimiter'()), Path) of
                true ->
                erlang:put({local, ?MODULE, 'N67661', parent}, erlang:get({This, 'documents_pGDNativeDirectories'}));
                false ->
                throw({'$return', false})
            end
            end,
            Leaf = string:slice(Path, ((((fun(Target_N67945) -> (erlang:get({Target_N67945, '$class'})):length(Target_N67945) end)((fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):getPath(Target_N67952) end)(erlang:get({local, ?MODULE, 'N67661', parent}))) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            case (not 'GDNativeDirectories':validLeaf(Leaf)) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Child = 'JavaFile':new('GDNativeDirectories':existing(erlang:get({local, ?MODULE, 'N67661', parent})), Leaf),
            case ((not (erlang:get({Child, '$class'})):equals(Child, (erlang:get({Child, '$class'})):getCanonicalFile(Child))) orelse (fun(Target_N68174) -> (erlang:get({Target_N68174, '$class'})):isDirectoryOrFile(Target_N68174, (erlang:get({Child, '$class'})):getPath(Child)) end)('AbFileSystem':getInstance())) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', (erlang:get({Child, '$class'})):mkdir(Child)})
        catch Class_N67669:Exception_N67669:Stack_N67669 when Exception_N67669 =/= '$break', Exception_N67669 =/= '$continue', (not is_tuple(Exception_N67669) orelse (element(1, Exception_N67669) =/= '$return' andalso element(1, Exception_N67669) =/= '$break' andalso element(1, Exception_N67669) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N67669, [['IOException', 'SecurityException']]) of
            1 -> InvalidDirectory = Exception_N67669,
            throw({'$return', false});
            _ -> erlang:raise(Class_N67669, Exception_N67669, Stack_N67669) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
makeDirectory(This, Argument1) ->
    'GDDirectories':makeDirectory(This, Argument1).

