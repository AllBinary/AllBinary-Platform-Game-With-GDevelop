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


'PathExists'(Path) when (is_list(Path) orelse Path =:= undefined) ->
        (fun(Target_N65818) -> (erlang:get({Target_N65818, '$class'})):isDirectoryOrFile(Target_N65818, Path) end)('AbFileSystem':getInstance()).

'LoadStringFromFileSync'(Path) when (is_list(Path) orelse Path =:= undefined) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, Path, CommonStrings, erlang:get({CommonStrings, 'PROCESS'})),
        (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):readAsString(Target_N66069, Path) end)('AbFileSystem':getInstance()).

'DirectoryName'(CurrentDirPath) when (is_list(CurrentDirPath) orelse CurrentDirPath =:= undefined) ->
        Name = (fun(Target_N66184) -> (erlang:get({Target_N66184, '$class'})):removeNameFromPath(Target_N66184, CurrentDirPath) end)('AbPathData':getInstance()),
        Name.

'ReadDirectory'(CurrentDirPath, FileList) when (is_list(CurrentDirPath) orelse CurrentDirPath =:= undefined), (is_tuple(FileList) orelse FileList =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66308'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66308'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66308', fileList}]] end,
        try
        erlang:put({local, ?MODULE, 'N66308', fileList}, FileList),
        try
        PAGE_SIZE = 15,
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        StringUtil = 'StringUtil':getInstance(),
        Path = 'FileSystem':'FixPath'(CurrentDirPath),
        RealFilePathAsStringArray = (fun(Target_N66583) -> (erlang:get({Target_N66583, '$class'})):getFilesAsStringArrayForPath(Target_N66583, Path) end)('AbFileSystem':getInstance()),
        case (RealFilePathAsStringArray =:= undefined) of
            true ->
            throw({'$return', array:new(PAGE_SIZE, {default, undefined})});
            false -> ok
        end,
        TotalPages = (((array:size(RealFilePathAsStringArray) div PAGE_SIZE)) + 1),
        erlang:put({local, ?MODULE, 'N66308', fileList}, array:new((TotalPages * PAGE_SIZE), {default, undefined})),
        Size = array:size(RealFilePathAsStringArray),
        (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66896) -> (erlang:get({Target_N66896, '$class'})):toString(Target_N66896) end)((fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):appendint(Target_N66903, Size) end)((fun(Target_N66910) -> (erlang:get({Target_N66910, '$class'})):append(Target_N66910, "FileSystem::ReadDirectory - total files: ") end)('StringMaker':new()))), CurrentDirPath, erlang:get({CommonStrings, 'PROCESS'})),
        RemainingPageSize = (array:size(erlang:get({local, ?MODULE, 'N66308', fileList})) - array:size(RealFilePathAsStringArray)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66308', fileList}, array:set(Index, erlang:get({StringUtil, 'EMPTY_STRING'}), erlang:get({local, ?MODULE, 'N66308', fileList}))), erlang:put({'$out_array', 'ReadDirectory', 2, 2}, erlang:get({local, ?MODULE, 'N66308', fileList}))
        end, allbinary_java:seq(Size, RemainingPageSize - 1)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66308', fileList}, array:set(Index, array:get(Index, RealFilePathAsStringArray), erlang:get({local, ?MODULE, 'N66308', fileList}))), erlang:put({'$out_array', 'ReadDirectory', 2, 2}, erlang:get({local, ?MODULE, 'N66308', fileList}))
        end, allbinary_java:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66308', fileList})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66308'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

'FixPath'(Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case lists:suffix(erlang:get({'CommonSeps':getInstance(), 'COLON'}), Path) of
            true ->
            throw({'$return', allbinary_java:string_concat([Path, erlang:get({'FilePathData':getInstance(), 'SEPARATORCHAR'})])});
            false -> ok
        end,
        Path
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

'UserHomePath'() ->
        (fun(Target_N67558) -> (erlang:get({Target_N67558, '$class'})):getUserHomePath(Target_N67558) end)('SystemProperties':getInstance()).

'PathDelimiter'() ->
        SEPARATOR = erlang:get({'FilePathData':getInstance(), 'SEPARATORCHAR'}),
        SEPARATOR.

'ExtensionName'(FullPath) when (is_list(FullPath) orelse FullPath =:= undefined) ->
        try
        PathData = 'AbPathData':getInstance(),
        Name = (erlang:get({PathData, '$class'})):getNameFromPath(PathData, FullPath),
        case lists:prefix(erlang:get({PathData, 'EXTENSION_SEP'}), Name) of
            true ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})});
            false ->
            throw({'$return', (erlang:get({PathData, '$class'})):getExtensionWithDot(PathData, Name)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        ok.

