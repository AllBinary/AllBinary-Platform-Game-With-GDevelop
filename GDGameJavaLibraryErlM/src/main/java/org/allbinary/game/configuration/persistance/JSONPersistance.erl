%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.game.configuration.persistance
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.DataInputStream
% import java.io.DataOutputStream
% import javax.microedition.rms.RecordEnumeration
% import javax.microedition.rms.RecordStore
% import org.allbinary.TsUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

-module('JSONPersistance').
-allbinary_package('org.allbinary.game.configuration.persistance').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicPersitance']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicPersitance', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'JSON_'}, "JSON "),
    ok.

init_fields(This) ->
    erlang:put({This, 'tsUtil_pJSONPersistance'}, 'TsUtil':getInstance()),
    ok.


new(RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RecordId),
    This.

'$init'(This, RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
        'BasicPersitance':'$init'(This, RecordId),
        init_fields(This).

% throws Exception
loadAll(This, AbeClientInformation) ->
        (erlang:get({This, '$class'})):loadAll(This, AbeClientInformation, 1).

% throws Exception
loadAll(This, AbeClientInformation, Size) when is_integer(Size) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66129'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66129'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66129', byteArrayInputStream}, {local, ?MODULE, 'N66129', inputStream}, {local, ?MODULE, 'N66129', value}, {local, ?MODULE, 'N66129', id}]] end,
        try
        RecordStore = 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true),
        RecordEnum = (erlang:get({RecordStore, '$class'})):enumerateRecords(RecordStore, erlang:get(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), erlang:get(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true),
        (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):putF(Target_N66308, (fun(Target_N66328) -> (erlang:get({Target_N66328, '$class'})):toString(Target_N66328) end)((fun(Target_N66335) -> (erlang:get({Target_N66335, '$class'})):appendint(Target_N66335, trunc((erlang:get({RecordEnum, '$class'})):numRecords(RecordEnum))) end)((fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):append(Target_N66342, erlang:get({erlang:get({This, persistanceStrings}), 'NUMBER_OF_RECORDS'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        StringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N66129', byteArrayInputStream}, undefined),
        erlang:put({local, ?MODULE, 'N66129', inputStream}, undefined),
        erlang:put({local, ?MODULE, 'N66129', value}, undefined),
        erlang:put({local, ?MODULE, 'N66129', id}, 0),
        (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
            erlang:put({local, ?MODULE, 'N66129', id}, (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum)),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (fun(Target_N66717) -> (erlang:get({Target_N66717, '$class'})):putF(Target_N66717, (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):toString(Target_N66737) end)((fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):appendint(Target_N66744, erlang:get({local, ?MODULE, 'N66129', id})) end)((fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):append(Target_N66751, erlang:get({erlang:get({This, persistanceStrings}), 'LOADING_ID'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('JSONPersistance', 'JSON_')))))), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N66129', byteArrayInputStream}, 'ByteArrayInputStream':new((fun(Target_N66882) -> (erlang:get({Target_N66882, '$class'})):getRecord(Target_N66882, RecordStore, erlang:get({local, ?MODULE, 'N66129', id})) end)(erlang:get({This, 'tsUtil_pJSONPersistance'})))),
            erlang:put({local, ?MODULE, 'N66129', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N66129', byteArrayInputStream}))),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66129', value}, (fun(Target_N66987) -> (erlang:get({Target_N66987, '$class'})):readUTF(Target_N66987) end)(erlang:get({local, ?MODULE, 'N66129', inputStream}))),
                (fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):putF(Target_N67008, erlang:get({local, ?MODULE, 'N66129', value}), This, erlang:get({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):add(Target_N67064, erlang:get({local, ?MODULE, 'N66129', value})) end)(erlang:get({This, valueList}))
            end, allbinary_java:seq(0, Size - 1)),
            (fun(Target_N67164) -> (erlang:get({Target_N67164, '$class'})):add(Target_N67164, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, erlang:get({local, ?MODULE, 'N66129', id}))) end)(erlang:get({This, idList})),
            Loop();
        false -> ok end end)(),
        (erlang:get({RecordStore, '$class'})):closeRecordStore(RecordStore)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66129'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
loadAll(This, Argument1, Argument2) ->
    'BasicPersitance':loadAll(This, Argument1, Argument2).

% throws Exception
save(This, AbeClientInformation, StringAsJSON) when (is_list(StringAsJSON) orelse StringAsJSON =:= undefined) ->
        (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):putF(Target_N67332, (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):toString(Target_N67352) end)((fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):append(Target_N67359, StringAsJSON) end)((fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):append(Target_N67366, erlang:get({erlang:get({This, persistanceStrings}), 'SAVING'})) end)((fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):append(Target_N67373, erlang:get(allbinary_java:static_key('JSONPersistance', 'JSON_'))) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
        RecordStore = 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true),
        ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
        OutputStream = 'DataOutputStream':new(ByteArrayOutputStream),
        (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, StringAsJSON),
        erlang:put({local, ?MODULE, 'N67321', savedGameBytes}, (erlang:get({ByteArrayOutputStream, '$class'})):toByteArray(ByteArrayOutputStream)),
        begin erlang:erase({'$out_array', 'addRecord', 3, 1}), erlang:put({'$out_array_taking', 'addRecord', 3, 1}, true), OutArrayCall_N67756 = (erlang:get({RecordStore, '$class'})):addRecord(RecordStore, erlang:get({local, ?MODULE, 'N67321', savedGameBytes}), 0, array:size(erlang:get({local, ?MODULE, 'N67321', savedGameBytes}))), erlang:erase({'$out_array_taking', 'addRecord', 3, 1}), case erlang:erase({'$out_array', 'addRecord', 3, 1}) of undefined -> ok; OutArray_N67773 -> erlang:put({local, ?MODULE, 'N67321', savedGameBytes}, OutArray_N67773) end, OutArrayCall_N67756 end,
        (erlang:get({RecordStore, '$class'})):closeRecordStore(RecordStore);
save(This, Argument1, Argument2) ->
    'BasicPersitance':save(This, Argument1, Argument2).

getJSONAsString(This) ->
        try
        case ((fun(Target_N67918) -> (erlang:get({Target_N67918, '$class'})):size(Target_N67918) end)(erlang:get({This, valueList})) > 0) of
            true ->
            throw({'$return', (fun(Target_N67953) -> (erlang:get({Target_N67953, '$class'})):get(Target_N67953, 0) end)(erlang:get({This, valueList}))});
            false -> ok
        end,
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

