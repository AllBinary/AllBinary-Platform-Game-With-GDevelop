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
-allbinary_rc(1).
-allbinary_super(['BasicPersitance']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicPersitance', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'JSON_'}, "JSON "),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'tsUtil_pJSONPersistance'}, 'TsUtil':getInstance()),
    ok.

'$fields'() -> ['tsUtil_pJSONPersistance'].


new(RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RecordId),
    This.

'$init'(This, RecordId) when (is_list(RecordId) orelse RecordId =:= undefined) ->
        'BasicPersitance':'$init'(This, RecordId),
        init_fields(This).

getRecordId(This, Client) ->
        'JSONPersistance':recordName('BasicPersitance':getRecordId(This, Client)).

recordName(FullName) when (is_list(FullName) orelse FullName =:= undefined) ->
        try
        case (string:length(FullName) =< 32) of
            true ->
            throw({'$return', FullName});
            false -> ok
        end,
        Suffix = integer_to_list((erlang:get({FullName, '$class'})):hashCode(FullName), 16),
        allbinary_java:string_concat([allbinary_java:string_concat([string:slice(FullName, 0, ((((31 - string:length(Suffix)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), "_"]), Suffix])
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
recordName(Argument1) ->
    'BasicPersitance':recordName(Argument1).

% throws Exception
loadAll(This, AbeClientInformation) ->
        (erlang:get({This, '$class'})):loadAll(This, AbeClientInformation, 1).

% throws Exception
loadAll(This, AbeClientInformation, Size) when is_integer(Size) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66494'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66494'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66494', byteArrayInputStream}, {local, ?MODULE, 'N66494', inputStream}, {local, ?MODULE, 'N66494', value}, {local, ?MODULE, 'N66494', id}]] end,
        try
        RecordStore = 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true),
        RecordEnum = (erlang:get({RecordStore, '$class'})):enumerateRecords(RecordStore, allbinary_java:handout(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), allbinary_java:handout(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), true),
        (fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):putF(Target_N66673, (fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):toString(Target_N66693) end)((fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):appendint(Target_N66700, trunc((erlang:get({RecordEnum, '$class'})):numRecords(RecordEnum))) end)((fun(Target_N66707) -> (erlang:get({Target_N66707, '$class'})):append(Target_N66707, allbinary_java:handout({erlang:get({This, persistanceStrings}), 'NUMBER_OF_RECORDS'})) end)('StringMaker':new()))), This, allbinary_java:handout({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        StringBuffer = 'StringMaker':new(),
        erlang:put({local, ?MODULE, 'N66494', byteArrayInputStream}, undefined),
        erlang:put({local, ?MODULE, 'N66494', inputStream}, undefined),
        erlang:put({local, ?MODULE, 'N66494', value}, undefined),
        erlang:put({local, ?MODULE, 'N66494', id}, 0),
        (fun Loop() -> case (erlang:get({RecordEnum, '$class'})):hasNextElement(RecordEnum) of true ->
            erlang:put({local, ?MODULE, 'N66494', id}, (erlang:get({RecordEnum, '$class'})):nextRecordId(RecordEnum)),
            (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
            (fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):putF(Target_N67082, (fun(Target_N67102) -> (erlang:get({Target_N67102, '$class'})):toString(Target_N67102) end)((fun(Target_N67109) -> (erlang:get({Target_N67109, '$class'})):appendint(Target_N67109, erlang:get({local, ?MODULE, 'N66494', id})) end)((fun(Target_N67116) -> (erlang:get({Target_N67116, '$class'})):append(Target_N67116, allbinary_java:handout({erlang:get({This, persistanceStrings}), 'LOADING_ID'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('JSONPersistance', 'JSON_')))))), This, allbinary_java:handout({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
            erlang:put({local, ?MODULE, 'N66494', byteArrayInputStream}, 'ByteArrayInputStream':new((fun(Target_N67247) -> (erlang:get({Target_N67247, '$class'})):getRecord(Target_N67247, RecordStore, erlang:get({local, ?MODULE, 'N66494', id})) end)(erlang:get({This, 'tsUtil_pJSONPersistance'})))),
            erlang:put({local, ?MODULE, 'N66494', inputStream}, 'DataInputStream':new(erlang:get({local, ?MODULE, 'N66494', byteArrayInputStream}))),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66494', value}, (fun(Target_N67352) -> (erlang:get({Target_N67352, '$class'})):readUTF(Target_N67352) end)(erlang:get({local, ?MODULE, 'N66494', inputStream}))),
                (fun(Target_N67373) -> (erlang:get({Target_N67373, '$class'})):putF(Target_N67373, erlang:get({local, ?MODULE, 'N66494', value}), This, allbinary_java:handout({erlang:get({This, persistanceStrings}), 'LOAD_ALL'})) end)(erlang:get({This, logUtil})),
                (fun(Target_N67429) -> (erlang:get({Target_N67429, '$class'})):add(Target_N67429, erlang:get({local, ?MODULE, 'N66494', value})) end)(erlang:get({This, valueList}))
            end, allbinary_java:seq(0, Size - 1)),
            (fun(Target_N67529) -> (erlang:get({Target_N67529, '$class'})):add(Target_N67529, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, erlang:get({local, ?MODULE, 'N66494', id}))) end)(erlang:get({This, idList})),
            Loop();
        false -> ok end end)(),
        (erlang:get({RecordStore, '$class'})):closeRecordStore(RecordStore)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66494'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
loadAll(This, Argument1, Argument2) ->
    'BasicPersitance':loadAll(This, Argument1, Argument2).

% throws Exception
save(This, AbeClientInformation, StringAsJSON) when (is_list(StringAsJSON) orelse StringAsJSON =:= undefined) ->
        (fun(Target_N67697) -> (erlang:get({Target_N67697, '$class'})):putF(Target_N67697, (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):toString(Target_N67717) end)((fun(Target_N67724) -> (erlang:get({Target_N67724, '$class'})):append(Target_N67724, StringAsJSON) end)((fun(Target_N67731) -> (erlang:get({Target_N67731, '$class'})):append(Target_N67731, allbinary_java:handout({erlang:get({This, persistanceStrings}), 'SAVING'})) end)((fun(Target_N67738) -> (erlang:get({Target_N67738, '$class'})):append(Target_N67738, erlang:get(allbinary_java:static_key('JSONPersistance', 'JSON_'))) end)('StringMaker':new())))), This, allbinary_java:handout({erlang:get({This, commonStrings}), 'SAVE'})) end)(erlang:get({This, logUtil})),
        RecordStore = 'RecordStore':openRecordStore((erlang:get({This, '$class'})):getRecordId(This, AbeClientInformation), true),
        ByteArrayOutputStream = 'ByteArrayOutputStream':new(),
        OutputStream = 'DataOutputStream':new(ByteArrayOutputStream),
        (erlang:get({OutputStream, '$class'})):writeUTF(OutputStream, StringAsJSON),
        allbinary_java:took({local, ?MODULE, 'N67686', savedGameBytes}, (erlang:get({ByteArrayOutputStream, '$class'})):toByteArray(ByteArrayOutputStream)),
        try
            Records = (erlang:get({RecordStore, '$class'})):enumerateRecords(RecordStore, allbinary_java:handout(allbinary_java:static_key('NullRecordFilter', 'NULL_RECORD_FILTER')), allbinary_java:handout(allbinary_java:static_key('NullRecordComparator', 'NULL_RECORD_COMPARATOR')), false),
            try
                case (erlang:get({Records, '$class'})):hasNextElement(Records) of
                    true ->
                    begin erlang:erase({'$out_array', 'setRecord', 4, 2}), erlang:put({'$out_array_taking', 'setRecord', 4, 2}, true), OutArrayCall_N68362 = (erlang:get({RecordStore, '$class'})):setRecord(RecordStore, (erlang:get({Records, '$class'})):nextRecordId(Records), allbinary_java:handout({local, ?MODULE, 'N67686', savedGameBytes}), 0, array:size(erlang:get({local, ?MODULE, 'N67686', savedGameBytes}))), erlang:erase({'$out_array_taking', 'setRecord', 4, 2}), case erlang:erase({'$out_array', 'setRecord', 4, 2}) of undefined -> ok; OutArray_N68395 -> allbinary_java:out_array_back({local, ?MODULE, 'N67686', savedGameBytes}, OutArray_N68395) end, OutArrayCall_N68362 end;
                    false ->
                    begin erlang:erase({'$out_array', 'addRecord', 3, 1}), erlang:put({'$out_array_taking', 'addRecord', 3, 1}, true), OutArrayCall_N68304 = (erlang:get({RecordStore, '$class'})):addRecord(RecordStore, allbinary_java:handout({local, ?MODULE, 'N67686', savedGameBytes}), 0, array:size(erlang:get({local, ?MODULE, 'N67686', savedGameBytes}))), erlang:erase({'$out_array_taking', 'addRecord', 3, 1}), case erlang:erase({'$out_array', 'addRecord', 3, 1}) of undefined -> ok; OutArray_N68321 -> allbinary_java:out_array_back({local, ?MODULE, 'N67686', savedGameBytes}, OutArray_N68321) end, OutArrayCall_N68304 end
                end
            after
                (erlang:get({Records, '$class'})):destroy(Records)
            end
        after
            (erlang:get({RecordStore, '$class'})):closeRecordStore(RecordStore)
        end;
save(This, Argument1, Argument2) ->
    'BasicPersitance':save(This, Argument1, Argument2).

getJSONAsString(This) ->
        try
        case ((fun(Target_N68533) -> (erlang:get({Target_N68533, '$class'})):size(Target_N68533) end)(erlang:get({This, valueList})) > 0) of
            true ->
            throw({'$return', (fun(Target_N68568) -> (erlang:get({Target_N68568, '$class'})):get(Target_N68568, 0) end)(erlang:get({This, valueList}))});
            false -> ok
        end,
        allbinary_java:handout({'StringUtil':getInstance(), 'EMPTY_STRING'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

