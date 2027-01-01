% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.logic.io.file
% import org.allbinary.game.layout.GDScreenshot
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.os.SystemProperties
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('FileSystem').
-allbinary_package('org.allbinary.logic.io.file').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    ok.

'$fields'() -> [].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


'PathExists'(Path) when (is_list(Path) orelse Path =:= undefined) ->
        (fun(Target_N65848) -> (erlang:get({Target_N65848, '$class'})):isDirectoryOrFile(Target_N65848, Path) end)('AbFileSystem':getInstance()).

'LoadStringFromFileSync'(Path) when (is_list(Path) orelse Path =:= undefined) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, Path, CommonStrings, allbinary_java:handout({CommonStrings, 'PROCESS'})),
        (fun(Target_N66099) -> (erlang:get({Target_N66099, '$class'})):readAsString(Target_N66099, Path) end)('AbFileSystem':getInstance()).

'DirectoryName'(CurrentDirPath) when (is_list(CurrentDirPath) orelse CurrentDirPath =:= undefined) ->
        Name = (fun(Target_N66214) -> (erlang:get({Target_N66214, '$class'})):removeNameFromPath(Target_N66214, CurrentDirPath) end)('AbPathData':getInstance()),
        Name.

'ReadDirectory'(CurrentDirPath, FileList) when (is_list(CurrentDirPath) orelse CurrentDirPath =:= undefined), (is_tuple(FileList) orelse FileList =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66338'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66338'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66338', realFilePathAsStringArray}, {local, ?MODULE, 'N66338', fileList}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N66338', fileList}, FileList),
        try
        PAGE_SIZE = 15,
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        StringUtil = 'StringUtil':getInstance(),
        Path = 'FileSystem':'FixPath'(CurrentDirPath),
        allbinary_java:took({local, ?MODULE, 'N66338', realFilePathAsStringArray}, (fun(Target_N66613) -> (erlang:get({Target_N66613, '$class'})):getFilesAsStringArrayForPath(Target_N66613, Path) end)('AbFileSystem':getInstance())),
        case (erlang:get({local, ?MODULE, 'N66338', realFilePathAsStringArray}) =:= undefined) of
            true ->
            throw({'$return', array:new(PAGE_SIZE, {default, undefined})});
            false -> ok
        end,
        TotalPages = (((((array:size(erlang:get({local, ?MODULE, 'N66338', realFilePathAsStringArray})) div PAGE_SIZE)) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({local, ?MODULE, 'N66338', fileList}, array:new((((TotalPages * PAGE_SIZE) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        Size = array:size(erlang:get({local, ?MODULE, 'N66338', realFilePathAsStringArray})),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):toString(Target_N66926) end)((fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):appendint(Target_N66933, Size) end)((fun(Target_N66940) -> (erlang:get({Target_N66940, '$class'})):append(Target_N66940, "FileSystem::ReadDirectory - total files: ") end)('StringMaker':new()))), CurrentDirPath, allbinary_java:handout({CommonStrings, 'PROCESS'})),
        RemainingPageSize = (((array:size(erlang:get({local, ?MODULE, 'N66338', fileList})) - array:size(erlang:get({local, ?MODULE, 'N66338', realFilePathAsStringArray}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66338', fileList}, allbinary_java:rc_set(Index, allbinary_java:handout({StringUtil, 'EMPTY_STRING'}), erlang:get({local, ?MODULE, 'N66338', fileList}))), erlang:put({'$out_array', 'ReadDirectory', 2, 2}, erlang:get({local, ?MODULE, 'N66338', fileList}))
        end, allbinary_java:seq(Size, RemainingPageSize - 1)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66338', fileList}, allbinary_java:rc_set(Index, array:get(Index, erlang:get({local, ?MODULE, 'N66338', realFilePathAsStringArray})), erlang:get({local, ?MODULE, 'N66338', fileList}))), erlang:put({'$out_array', 'ReadDirectory', 2, 2}, erlang:get({local, ?MODULE, 'N66338', fileList}))
        end, allbinary_java:seq(0, Size - 1)),
        allbinary_java:handout({local, ?MODULE, 'N66338', fileList})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66338'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

'FixPath'(Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case lists:suffix(allbinary_java:handout({'CommonSeps':getInstance(), 'COLON'}), Path) of
            true ->
            throw({'$return', allbinary_java:string_concat([Path, erlang:get({'FilePathData':getInstance(), 'SEPARATORCHAR'})])});
            false -> ok
        end,
        Path
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'DesktopPath'() ->
        (fun(Target_N67588) -> (erlang:get({Target_N67588, '$class'})):desktopPath(Target_N67588) end)('GDScreenshot':getInstance()).

'UserHomePath'() ->
        (fun(Target_N67650) -> (erlang:get({Target_N67650, '$class'})):getUserHomePath(Target_N67650) end)('SystemProperties':getInstance()).

'PathDelimiter'() ->
        SEPARATOR = allbinary_java:handout({'FilePathData':getInstance(), 'SEPARATORCHAR'}),
        SEPARATOR.

'ExtensionName'(FullPath) when (is_list(FullPath) orelse FullPath =:= undefined) ->
        try
        PathData = 'AbPathData':getInstance(),
        Name = (erlang:get({PathData, '$class'})):getNameFromPath(PathData, FullPath),
        case lists:prefix(allbinary_java:handout({PathData, 'EXTENSION_SEP'}), Name) of
            true ->
            throw({'$return', allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})});
            false ->
            throw({'$return', (erlang:get({PathData, '$class'})):getExtensionWithDot(PathData, Name)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        ok.

