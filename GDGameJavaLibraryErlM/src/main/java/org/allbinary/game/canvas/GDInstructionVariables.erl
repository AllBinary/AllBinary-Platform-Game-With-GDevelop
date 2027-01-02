% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.lang.reflect.Array
% import java.lang.reflect.Field
% import java.lang.reflect.Modifier
% import java.util.ArrayList
% import java.util.Arrays
% import java.util.HashMap
% import java.util.Map
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.util.BasicArrayList

-module('GDInstructionVariables').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'dynamic_pGDInstructionVariables'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'fields_pGDInstructionVariables'}, 'HashMap':new()),
    allbinary_java:rput({This,'removed_pGDInstructionVariables'}, 'Any':new()),
    ok.

'$fields'() -> ['dynamic_pGDInstructionVariables', 'fields_pGDInstructionVariables', 'removed_pGDInstructionVariables'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


reset(This) ->
        (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):clear(Target_N66048) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})).

field(This, Owner, Key) when (is_list(Key) orelse Key =:= undefined) ->
        try
        Type = erlang:get({Owner, '$class'}),
        case (not (fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):containsKey(Target_N66149, Type) end)(erlang:get({This, 'fields_pGDInstructionVariables'}))) of
            true ->
            Names = 'HashMap':new(),
            lists:foreach(fun(Field) ->
                case (not 'Modifier':isStatic((erlang:get({Field, '$class'})):getModifiers(Field))) of
                    true ->
                    Previous = (erlang:get({Names, '$class'})):get(Names, (erlang:get({Field, '$class'})):getName(Field)),
                    case ((Previous =:= undefined) orelse (fun(Target_N66404) -> (erlang:get({Target_N66404, '$class'})):isAssignableFrom(Target_N66404, (erlang:get({Field, '$class'})):getDeclaringClass(Field)) end)((erlang:get({Previous, '$class'})):getDeclaringClass(Previous))) of
                        true ->
                        (erlang:get({Names, '$class'})):put(Names, (erlang:get({Field, '$class'})):getName(Field), Field);
                        false -> ok
                    end;
                    false -> ok
                end
            end, allbinary_java:for_each_list('Class':getFields(Type))),
            (fun(Target_N66558) -> (erlang:get({Target_N66558, '$class'})):put(Target_N66558, Type, Names) end)(erlang:get({This, 'fields_pGDInstructionVariables'}));
            false -> ok
        end,
        case ((not (Key =:= "")) andalso 'Character':isDigit(lists:nth((0) + 1, Key))) of
            true ->
            throw({'$return', (fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):get(Target_N66679, allbinary_java:string_concat(["_", Key])) end)((fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):get(Target_N66686, Type) end)(erlang:get({This, 'fields_pGDInstructionVariables'})))});
            false -> ok
        end,
        (fun(Target_N66744) -> (erlang:get({Target_N66744, '$class'})):get(Target_N66744, Key) end)((fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):get(Target_N66751, Type) end)(erlang:get({This, 'fields_pGDInstructionVariables'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
get(This, Owner, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case ((Owner =:= undefined) orelse (Owner =:= erlang:get({This, 'removed_pGDInstructionVariables'}))) of
            true ->
            throw({'$return', allbinary_java:handout({This, 'removed_pGDInstructionVariables'})});
            false -> ok
        end,
        Dot = allbinary_java:index_of(Path, $.),
        case (Dot > 0) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):get(This, (erlang:get({This, '$class'})):get(This, Owner, string:slice(Path, 0, (Dot) - (0))), string:slice(Path, (((Dot + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))});
            false -> ok
        end,
        case (((fun(Target_N67149) -> (erlang:get({Target_N67149, '$class'})):isArray(Target_N67149) end)(erlang:get({Owner, '$class'})) andalso (not (Path =:= ""))) andalso 'Character':isDigit(lists:nth((0) + 1, Path))) of
            true ->
            erlang:put({local, ?MODULE, 'N66867', index}, 'Integer':parseInt(Path)),
            case ((erlang:get({local, ?MODULE, 'N66867', index}) >= 0) andalso (erlang:get({local, ?MODULE, 'N66867', index}) < 'JavaArray':getLength(Owner))) of
                true ->
                throw({'$return', 'JavaArray':get(Owner, erlang:get({local, ?MODULE, 'N66867', index}))});
                false -> ok
            end;
            false -> ok
        end,
        case ((((allbinary_java:instance_of(Owner, 'ArrayList') orelse allbinary_java:instance_of(Owner, 'BasicArrayList'))) andalso (not (Path =:= ""))) andalso 'Character':isDigit(lists:nth((0) + 1, Path))) of
            true ->
            erlang:put({local, ?MODULE, 'N66867', index}, 'Integer':parseInt(Path)),
            case allbinary_java:instance_of(Owner, 'ArrayList') of
                true ->
                erlang:put({local, ?MODULE, 'N66867', list}, Owner),
                throw({'$return', case (erlang:get({local, ?MODULE, 'N66867', index}) < (fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):size(Target_N67714) end)(erlang:get({local, ?MODULE, 'N66867', list}))) of true -> (fun(Target_N67742) -> (erlang:get({Target_N67742, '$class'})):get(Target_N67742, erlang:get({local, ?MODULE, 'N66867', index})) end)(erlang:get({local, ?MODULE, 'N66867', list})); false -> allbinary_java:handout({This, 'removed_pGDInstructionVariables'}) end});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66867', list}, Owner),
            throw({'$return', case (erlang:get({local, ?MODULE, 'N66867', index}) < (fun(Target_N67846) -> (erlang:get({Target_N67846, '$class'})):size(Target_N67846) end)(erlang:get({local, ?MODULE, 'N66867', list}))) of true -> (fun(Target_N67874) -> (erlang:get({Target_N67874, '$class'})):get(Target_N67874, erlang:get({local, ?MODULE, 'N66867', index})) end)(erlang:get({local, ?MODULE, 'N66867', list})); false -> allbinary_java:handout({This, 'removed_pGDInstructionVariables'}) end});
            false -> ok
        end,
        case allbinary_java:instance_of(Owner, 'Map') of
            true ->
            throw({'$return', (erlang:get({(Owner), '$class'})):get((Owner), Path)});
            false -> ok
        end,
        case ((fun(Target_N68000) -> (erlang:get({Target_N68000, '$class'})):containsKey(Target_N68000, Owner) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})) andalso (fun(Target_N68030) -> (erlang:get({Target_N68030, '$class'})):containsKey(Target_N68030, Path) end)((fun(Target_N68037) -> (erlang:get({Target_N68037, '$class'})):get(Target_N68037, Owner) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})))) of
            true ->
            throw({'$return', (fun(Target_N68088) -> (erlang:get({Target_N68088, '$class'})):get(Target_N68088, Path) end)((fun(Target_N68095) -> (erlang:get({Target_N68095, '$class'})):get(Target_N68095, Owner) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})))});
            false -> ok
        end,
        Field = (erlang:get({This, '$class'})):field(This, Owner, Path),
        case (Field =:= undefined) of
            true ->
            case allbinary_java:instance_of(Owner, 'GDVariableNames') of
                true ->
                Value = (erlang:get({(Owner), '$class'})):getVariableByName((Owner), Path),
                case (Value =/= erlang:get({'GDVariableNameUtil':getInstance(), 'NOT_FOUND'})) of
                    true ->
                    throw({'$return', Value});
                    false -> ok
                end;
                false -> ok
            end,
            throw({'$return', allbinary_java:handout({This, 'removed_pGDInstructionVariables'})});
            false -> ok
        end,
        (erlang:get({Field, '$class'})):get(Field, Owner)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
has(This, Owner, Path) when (is_list(Path) orelse Path =:= undefined) ->
        try
        case (allbinary_java:index_of(Path, $.) > 0) of
            true ->
            Dot = allbinary_java:index_of(Path, $.),
            throw({'$return', ((erlang:get({This, '$class'})):has(This, Owner, string:slice(Path, 0, (Dot) - (0))) andalso (erlang:get({This, '$class'})):has(This, (erlang:get({This, '$class'})):get(This, Owner, string:slice(Path, 0, (Dot) - (0))), string:slice(Path, (((Dot + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))});
            false -> ok
        end,
        Value = (erlang:get({This, '$class'})):get(This, Owner, Path),
        ((Value =/= erlang:get({This, 'removed_pGDInstructionVariables'})) andalso (Value =/= undefined))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

convert(Type, Value) ->
        try
        case (Type =:= 'String') of
            true ->
            throw({'$return', (erlang:get({Value, '$class'})):toString(Value)});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'Number') of
            true ->
            Number = Value,
            case (Type =:= 'Integer':'TYPE'()) of
                true ->
                throw({'$return', (erlang:get({Number, '$class'})):intValue(Number)});
                false -> ok
            end,
            case (Type =:= 'Long':'TYPE'()) of
                true ->
                throw({'$return', (erlang:get({Number, '$class'})):longValue(Number)});
                false -> ok
            end,
            case (Type =:= 'Float':'TYPE'()) of
                true ->
                throw({'$return', (erlang:get({Number, '$class'})):floatValue(Number)});
                false -> ok
            end,
            case (Type =:= 'Double':'TYPE'()) of
                true ->
                throw({'$return', (erlang:get({Number, '$class'})):doubleValue(Number)});
                false -> ok
            end,
            case (Type =:= 'Short':'TYPE'()) of
                true ->
                throw({'$return', (erlang:get({Number, '$class'})):shortValue(Number)});
                false -> ok
            end;
            false -> ok
        end,
        Value
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
set(This, Owner, Path, Value) when (is_list(Path) orelse Path =:= undefined) ->
        erlang:put({local, ?MODULE, 'N69522', owner}, Owner),
        try
        case (Path =:= "") of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Dot = allbinary_java:index_of(Path, $.),
        case (Dot > 0) of
            true ->
            Name = string:slice(Path, 0, (Dot) - (0)),
            case (not (erlang:get({This, '$class'})):has(This, allbinary_java:handout({local, ?MODULE, 'N69522', owner}), Name)) of
                true ->
                (erlang:get({This, '$class'})):set(This, allbinary_java:handout({local, ?MODULE, 'N69522', owner}), Name, 'HashMap':new());
                false -> ok
            end,
            (erlang:get({This, '$class'})):set(This, (erlang:get({This, '$class'})):get(This, allbinary_java:handout({local, ?MODULE, 'N69522', owner}), Name), string:slice(Path, (((Dot + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), Value),
            throw({'$return', ok});
            false -> ok
        end,
        case (((fun(Target_N69923) -> (erlang:get({Target_N69923, '$class'})):isArray(Target_N69923) end)(erlang:get({erlang:get({local, ?MODULE, 'N69522', owner}), '$class'})) andalso 'Character':isDigit(lists:nth((0) + 1, Path))) andalso (Value =/= erlang:get({This, 'removed_pGDInstructionVariables'}))) of
            true ->
            Index = 'Integer':parseInt(Path),
            case ((Index >= 0) andalso (Index < 'JavaArray':getLength(allbinary_java:handout({local, ?MODULE, 'N69522', owner})))) of
                true ->
                allbinary_java:array_changed({local, ?MODULE, 'N69522', owner}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N69522', owner}), Index, 'GDInstructionVariables':convert((fun(Target_N70200) -> (erlang:get({Target_N70200, '$class'})):getComponentType(Target_N70200) end)(erlang:get({erlang:get({local, ?MODULE, 'N69522', owner}), '$class'})), Value))),
                throw({'$return', ok});
                false -> ok
            end;
            false -> ok
        end,
        case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N69522', owner}), 'Map') of
            true ->
            Values = allbinary_java:handout({local, ?MODULE, 'N69522', owner}),
            case (Value =:= erlang:get({This, 'removed_pGDInstructionVariables'})) of
                true ->
                (erlang:get({Values, '$class'})):remove(Values, Path);
                false ->
                (erlang:get({Values, '$class'})):put(Values, Path, Value)
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Field = (erlang:get({This, '$class'})):field(This, allbinary_java:handout({local, ?MODULE, 'N69522', owner}), Path),
        case ((((Field =:= undefined) andalso (Value =/= erlang:get({This, 'removed_pGDInstructionVariables'}))) andalso allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N69522', owner}), 'GDVariableNames')) andalso (fun(Target_N70625) -> (erlang:get({Target_N70625, '$class'})):setVariableByName(Target_N70625, Path, Value) end)((allbinary_java:handout({local, ?MODULE, 'N69522', owner})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (((((Field =/= undefined) andalso (Value =/= erlang:get({This, 'removed_pGDInstructionVariables'}))) andalso (not 'Modifier':isFinal((erlang:get({Field, '$class'})):getModifiers(Field)))) andalso (((not (fun(Target_N70800) -> (erlang:get({Target_N70800, '$class'})):isPrimitive(Target_N70800) end)((erlang:get({Field, '$class'})):getType(Field))) orelse (not allbinary_java:instance_of(Value, 'String'))))) andalso (((not (fun(Target_N70868) -> (erlang:get({Target_N70868, '$class'})):isArray(Target_N70868) end)(erlang:get({Value, '$class'}))) orelse (fun(Target_N70893) -> (erlang:get({Target_N70893, '$class'})):isAssignableFrom(Target_N70893, erlang:get({Value, '$class'})) end)((erlang:get({Field, '$class'})):getType(Field))))) of
            true ->
            (erlang:get({Field, '$class'})):set(Field, allbinary_java:handout({local, ?MODULE, 'N69522', owner}), 'GDInstructionVariables':convert((erlang:get({Field, '$class'})):getType(Field), Value)),
            case (fun(Target_N71070) -> (erlang:get({Target_N71070, '$class'})):containsKey(Target_N71070, allbinary_java:handout({local, ?MODULE, 'N69522', owner})) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})) of
                true ->
                (fun(Target_N71108) -> (erlang:get({Target_N71108, '$class'})):remove(Target_N71108, Path) end)((fun(Target_N71115) -> (erlang:get({Target_N71115, '$class'})):get(Target_N71115, allbinary_java:handout({local, ?MODULE, 'N69522', owner})) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})));
                false -> ok
            end;
            false ->
            (erlang:get({This, '$class'})):putDynamic(This, allbinary_java:handout({local, ?MODULE, 'N69522', owner}), Path, Value)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'set', 3, 1}) of true -> erlang:put({'$out_array', 'set', 3, 1}, erlang:get({local, ?MODULE, 'N69522', owner})); _ -> allbinary_java:publish_array_update(Owner, erlang:get({local, ?MODULE, 'N69522', owner})) end,
            ok end.

putDynamic(This, Owner, Path, Value) when (is_list(Path) orelse Path =:= undefined) ->
        case (not (fun(Target_N71290) -> (erlang:get({Target_N71290, '$class'})):containsKey(Target_N71290, Owner) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'}))) of
            true ->
            (fun(Target_N71329) -> (erlang:get({Target_N71329, '$class'})):put(Target_N71329, Owner, 'HashMap':new()) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'}));
            false -> ok
        end,
        (fun(Target_N71397) -> (erlang:get({Target_N71397, '$class'})):put(Target_N71397, Path, Value) end)((fun(Target_N71404) -> (erlang:get({Target_N71404, '$class'})):get(Target_N71404, Owner) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'}))).

% throws Exception
appendAll(This, Owner, Source, Name) when (is_list(Source) orelse Source =:= undefined), (is_list(Name) orelse Name =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71540'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71540'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71540', rows}, {local, ?MODULE, 'N71540', previous}, {local, ?MODULE, 'N71540', joined}, {local, ?MODULE, 'N71540', result}]] end,
        try
        try
        Array = (erlang:get({This, '$class'})):get(This, Owner, Source),
        Target = (erlang:get({This, '$class'})):get(This, Owner, Name),
        case (allbinary_java:instance_of(Array, '') andalso allbinary_java:instance_of(Target, '')) of
            true ->
            allbinary_java:took({local, ?MODULE, 'N71540', rows}, Array),
            allbinary_java:took({local, ?MODULE, 'N71540', previous}, Target),
            erlang:put({local, ?MODULE, 'N71540', joined}, array:new((((array:size(erlang:get({local, ?MODULE, 'N71540', previous})) + array:size(erlang:get({local, ?MODULE, 'N71540', rows}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
            allbinary_java:array_copy_into({local, ?MODULE, 'N71540', joined}, erlang:get({local, ?MODULE, 'N71540', previous}), 0, erlang:get({local, ?MODULE, 'N71540', joined}), 0, array:size(erlang:get({local, ?MODULE, 'N71540', previous}))),
            lists:foreach(fun(Index) ->
                OutWriterOld_N72074 = erlang:get({local, ?MODULE, 'N71540', joined}),
            erlang:put({local, ?MODULE, 'N71540', joined}, allbinary_java:rc_set((((array:size(erlang:get({local, ?MODULE, 'N71540', previous})) + Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 'Arrays':copyOf(allbinary_java:handout_element({local, ?MODULE, 'N71540', rows}, Index), array:size(array:get(Index, erlang:get({local, ?MODULE, 'N71540', rows})))), erlang:get({local, ?MODULE, 'N71540', joined}))), allbinary_java:publish_array_update(OutWriterOld_N72074, erlang:get({local, ?MODULE, 'N71540', joined}), {local, ?MODULE, 'N71540', joined})
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N71540', rows})) - 1)),
            (erlang:get({This, '$class'})):set(This, Owner, Name, allbinary_java:handout({local, ?MODULE, 'N71540', joined})),
            throw({'$return', ok});
            false -> ok
        end,
        Start = 'JavaArray':getLength(Target),
        Size = 'JavaArray':getLength(Array),
        allbinary_java:took({local, ?MODULE, 'N71540', result}, 'JavaArray':newInstance((fun(Target_N72459) -> (erlang:get({Target_N72459, '$class'})):getComponentType(Target_N72459) end)(erlang:get({Target, '$class'})), (((Start + Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        allbinary_java:array_copy_into({local, ?MODULE, 'N71540', result}, Target, 0, erlang:get({local, ?MODULE, 'N71540', result}), 0, Start),
        lists:foreach(fun(I) ->
            Value = 'JavaArray':get(Array, I),
            case allbinary_java:instance_of(Value, '') of
                true ->
                allbinary_java:array_changed({local, ?MODULE, 'N71540', result}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N71540', result}), (((Start + I) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 'Arrays':copyOf(Value, array:size((Value)))));
                false ->
                allbinary_java:array_changed({local, ?MODULE, 'N71540', result}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N71540', result}), (((Start + I) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Value))
            end
        end, allbinary_java:seq(0, Size - 1)),
        (erlang:get({This, '$class'})):set(This, Owner, Name, allbinary_java:handout({local, ?MODULE, 'N71540', result}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71540'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
reorder(This, Owner, Name, Shuffle) when (is_list(Name) orelse Name =:= undefined), is_boolean(Shuffle) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73094'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73094'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73094', array}, {local, ?MODULE, 'N73094', minimum}, {local, ?MODULE, 'N73094', value}, {local, ?MODULE, 'N73094', value}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N73094', array}, (erlang:get({This, '$class'})):get(This, Owner, Name)),
        lists:foreach(fun(I) ->
            case Shuffle of
                true ->
                Pick = trunc(((rand:uniform() * ((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                allbinary_java:took({local, ?MODULE, 'N73094', value}, 'JavaArray':get(allbinary_java:handout({local, ?MODULE, 'N73094', array}), I)),
                allbinary_java:array_changed({local, ?MODULE, 'N73094', array}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N73094', array}), I, 'JavaArray':get(allbinary_java:handout({local, ?MODULE, 'N73094', array}), Pick))),
                allbinary_java:array_changed({local, ?MODULE, 'N73094', array}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N73094', array}), Pick, allbinary_java:handout({local, ?MODULE, 'N73094', value})));
                false ->
                erlang:put({local, ?MODULE, 'N73094', minimum}, I),
                lists:foreach(fun(J) ->
                    case ('Double':parseDouble((fun(Target_N73253) -> (erlang:get({Target_N73253, '$class'})):toString(Target_N73253) end)('JavaArray':get(allbinary_java:handout({local, ?MODULE, 'N73094', array}), J))) < 'Double':parseDouble((fun(Target_N73315) -> (erlang:get({Target_N73315, '$class'})):toString(Target_N73315) end)('JavaArray':get(allbinary_java:handout({local, ?MODULE, 'N73094', array}), erlang:get({local, ?MODULE, 'N73094', minimum}))))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N73094', minimum}, J);
                        false -> ok
                    end
                end, allbinary_java:seq(0, I - 1)),
                allbinary_java:took({local, ?MODULE, 'N73094', value}, 'JavaArray':get(allbinary_java:handout({local, ?MODULE, 'N73094', array}), I)),
                allbinary_java:array_changed({local, ?MODULE, 'N73094', array}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N73094', array}), I, 'JavaArray':get(allbinary_java:handout({local, ?MODULE, 'N73094', array}), erlang:get({local, ?MODULE, 'N73094', minimum})))),
                allbinary_java:array_changed({local, ?MODULE, 'N73094', array}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N73094', array}), erlang:get({local, ?MODULE, 'N73094', minimum}), allbinary_java:handout({local, ?MODULE, 'N73094', value})))
            end
        end, allbinary_java:seq(('JavaArray':getLength(allbinary_java:handout({local, ?MODULE, 'N73094', array})) - 1), 0 + 1, -1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73094'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
pushString(This, Owner, Path, Value) when (is_list(Path) orelse Path =:= undefined), (is_list(Value) orelse Value =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74120'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74120'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N74120', result}]] end,
        try
        Current = (erlang:get({This, '$class'})):get(This, Owner, Path),
        Size = case ((Current =/= undefined) andalso (fun(Target_N74233) -> (erlang:get({Target_N74233, '$class'})):isArray(Target_N74233) end)(erlang:get({Current, '$class'}))) of true -> 'JavaArray':getLength(Current); false -> 0 end,
        erlang:put({local, ?MODULE, 'N74120', result}, array:new((((Size + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        lists:foreach(fun(Index) ->
            OutWriterOld_N74388 = erlang:get({local, ?MODULE, 'N74120', result}),
            erlang:put({local, ?MODULE, 'N74120', result}, allbinary_java:rc_set(Index, allbinary_java:to_string('JavaArray':get(Current, Index)), erlang:get({local, ?MODULE, 'N74120', result}))), allbinary_java:publish_array_update(OutWriterOld_N74388, erlang:get({local, ?MODULE, 'N74120', result}), {local, ?MODULE, 'N74120', result})
        end, allbinary_java:seq(0, Size - 1)),
        OutWriterOld_N74537 = erlang:get({local, ?MODULE, 'N74120', result}),
            erlang:put({local, ?MODULE, 'N74120', result}, allbinary_java:rc_set(Size, Value, erlang:get({local, ?MODULE, 'N74120', result}))), allbinary_java:publish_array_update(OutWriterOld_N74537, erlang:get({local, ?MODULE, 'N74120', result}), {local, ?MODULE, 'N74120', result}),
        (erlang:get({This, '$class'})):set(This, Owner, Path, allbinary_java:handout({local, ?MODULE, 'N74120', result}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74120'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
removeChild(This, Owner, Path, Child) when (is_list(Path) orelse Path =:= undefined), (is_list(Child) orelse Child =:= undefined) ->
        case (erlang:get({This, '$class'})):has(This, Owner, Path) of
            true ->
            (erlang:get({This, '$class'})):set(This, (erlang:get({This, '$class'})):get(This, Owner, Path), Child, allbinary_java:handout({This, 'removed_pGDInstructionVariables'}));
            false -> ok
        end.

% throws Exception
childKeys(This, Owner, Path) when (is_list(Path) orelse Path =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74921'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74921'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N74921', names}, {local, ?MODULE, 'N74921', indices}, {local, ?MODULE, 'N74921', names}]] end,
        try
        try
        case (not (erlang:get({This, '$class'})):has(This, Owner, Path)) of
            true ->
            throw({'$return', array:new(0, {default, undefined})});
            false -> ok
        end,
        Value = (erlang:get({This, '$class'})):get(This, Owner, Path),
        case allbinary_java:instance_of(Value, 'Map') of
            true ->
            erlang:put({local, ?MODULE, 'N74921', names}, 'ArrayList':new()),
            lists:foreach(fun(Key) ->
                (fun(Target_N75164) -> (erlang:get({Target_N75164, '$class'})):add(Target_N75164, allbinary_java:to_string(Key)) end)(erlang:get({local, ?MODULE, 'N74921', names}))
            end, allbinary_java:for_each_list((erlang:get({(Value), '$class'})):keySet((Value)))),
            throw({'$return', (fun(Target_N75288) -> (erlang:get({Target_N75288, '$class'})):toArray(Target_N75288, array:new(0, {default, undefined})) end)(erlang:get({local, ?MODULE, 'N74921', names}))});
            false -> ok
        end,
        case (((fun(Target_N75345) -> (erlang:get({Target_N75345, '$class'})):isArray(Target_N75345) end)(erlang:get({Value, '$class'})) orelse allbinary_java:instance_of(Value, 'ArrayList')) orelse allbinary_java:instance_of(Value, 'BasicArrayList')) of
            true ->
            erlang:put({local, ?MODULE, 'N74921', indices}, array:new((erlang:get({This, '$class'})):count(This, Owner, Path), {default, undefined})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N74921', indices}, allbinary_java:rc_set(Index, allbinary_java:to_string(Index), erlang:get({local, ?MODULE, 'N74921', indices})))
            end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N74921', indices})) - 1)),
            throw({'$return', allbinary_java:handout({local, ?MODULE, 'N74921', indices})});
            false -> ok
        end,
        case ((allbinary_java:instance_of(Value, 'String') orelse allbinary_java:instance_of(Value, 'Boolean')) orelse allbinary_java:instance_of(Value, 'Number')) of
            true ->
            throw({'$return', array:new(0, {default, undefined})});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N74921', names}, 'ArrayList':new()),
        lists:foreach(fun(Field) ->
            case (not 'Modifier':isStatic((erlang:get({Field, '$class'})):getModifiers(Field))) of
                true ->
                (fun(Target_N75883) -> (erlang:get({Target_N75883, '$class'})):add(Target_N75883, (erlang:get({Field, '$class'})):getName(Field)) end)(erlang:get({local, ?MODULE, 'N74921', names}));
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N75924) -> (erlang:get({Target_N75924, '$class'})):getFields(Target_N75924) end)(erlang:get({Value, '$class'})))),
        (erlang:get({This, '$class'})):structureKeys(This, Value, (fun(Target_N76002) -> (erlang:get({Target_N76002, '$class'})):toArray(Target_N76002, array:new(0, {default, undefined})) end)(erlang:get({local, ?MODULE, 'N74921', names})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74921'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
structureKeys(This, Structure, Declared) when (is_tuple(Declared) orelse Declared =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76129'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76129'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76129', name}, {local, ?MODULE, 'N76129', name}]] end,
        try
        Names = 'ArrayList':new(),
        lists:foreach(fun(Item_N76196) -> erlang:put({local, ?MODULE, 'N76129', name}, Item_N76196),
            case (erlang:get({This, '$class'})):has(This, Structure, erlang:get({local, ?MODULE, 'N76129', name})) of
                true ->
                (erlang:get({Names, '$class'})):add(Names, erlang:get({local, ?MODULE, 'N76129', name}));
                false -> ok
            end
        end, allbinary_java:for_each_list(Declared)),
        case (fun(Target_N76320) -> (erlang:get({Target_N76320, '$class'})):containsKey(Target_N76320, Structure) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})) of
            true ->
            lists:foreach(fun(Item_N76355) -> erlang:put({local, ?MODULE, 'N76129', name}, Item_N76355),
                case ((not (erlang:get({Names, '$class'})):contains(Names, erlang:get({local, ?MODULE, 'N76129', name}))) andalso (erlang:get({This, '$class'})):has(This, Structure, erlang:get({local, ?MODULE, 'N76129', name}))) of
                    true ->
                    (erlang:get({Names, '$class'})):add(Names, erlang:get({local, ?MODULE, 'N76129', name}));
                    false -> ok
                end
            end, allbinary_java:for_each_list((fun(Target_N76474) -> (erlang:get({Target_N76474, '$class'})):keySet(Target_N76474) end)((fun(Target_N76481) -> (erlang:get({Target_N76481, '$class'})):get(Target_N76481, Structure) end)(erlang:get({This, 'dynamic_pGDInstructionVariables'})))));
            false -> ok
        end,
        (erlang:get({Names, '$class'})):toArray(Names, array:new(0, {default, undefined}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76129'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
count(This, Owner, Name) when (is_list(Name) orelse Name =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76679'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76679'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76679', count}]] end,
        try
        try
        case (not (erlang:get({This, '$class'})):has(This, Owner, Name)) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        Value = (erlang:get({This, '$class'})):get(This, Owner, Name),
        case (fun(Target_N76808) -> (erlang:get({Target_N76808, '$class'})):isArray(Target_N76808) end)(erlang:get({Value, '$class'})) of
            true ->
            throw({'$return', 'JavaArray':getLength(Value)});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'Map') of
            true ->
            throw({'$return', (erlang:get({(Value), '$class'})):size((Value))});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'ArrayList') of
            true ->
            throw({'$return', (erlang:get({(Value), '$class'})):size((Value))});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'BasicArrayList') of
            true ->
            throw({'$return', (erlang:get({(Value), '$class'})):size((Value))});
            false -> ok
        end,
        case ((allbinary_java:instance_of(Value, 'Number') orelse allbinary_java:instance_of(Value, 'String')) orelse allbinary_java:instance_of(Value, 'Boolean')) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N76679', count}, 0),
        lists:foreach(fun(Field) ->
            case (('Modifier':isPublic((erlang:get({Field, '$class'})):getModifiers(Field)) andalso (not 'Modifier':isStatic((erlang:get({Field, '$class'})):getModifiers(Field)))) andalso (erlang:get({This, '$class'})):has(This, Value, (erlang:get({Field, '$class'})):getName(Field))) of
                true ->
                erlang:put({local, ?MODULE, 'N76679', count}, ((erlang:get({local, ?MODULE, 'N76679', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N77364) -> (erlang:get({Target_N77364, '$class'})):getDeclaredFields(Target_N77364) end)(erlang:get({Value, '$class'})))),
        erlang:get({local, ?MODULE, 'N76679', count})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76679'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
removeAt(This, Owner, Path, Index) when (is_list(Path) orelse Path =:= undefined), is_integer(Index) ->
        try
        case (not (erlang:get({This, '$class'})):has(This, Owner, Path)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Current = (erlang:get({This, '$class'})):get(This, Owner, Path),
        case (((not (fun(Target_N77640) -> (erlang:get({Target_N77640, '$class'})):isArray(Target_N77640) end)(erlang:get({Current, '$class'}))) andalso (not allbinary_java:instance_of(Current, 'BasicArrayList'))) andalso (not allbinary_java:instance_of(Current, 'ArrayList'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Size = (erlang:get({This, '$class'})):count(This, Owner, Path),
        Position = case (Index < 0) of true -> erlang:max(0, (((Size + Index) + 16#80000000) band 16#FFFFFFFF - 16#80000000)); false -> Index end,
        case (Position >= Size) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case allbinary_java:instance_of(Current, 'ArrayList') of
            true ->
            (erlang:get({(Current), '$class'})):remove((Current), Position),
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({This, '$class'})):resize(This, Owner, Path, Position, 0, false)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
resize(This, Owner, Name, Index, Number, Push) when (is_list(Name) orelse Name =:= undefined), is_integer(Index), is_number(Number), is_boolean(Push) ->
        try
        case (not (erlang:get({This, '$class'})):has(This, Owner, Name)) of
            true ->
            case Push of
                true ->
                (erlang:get({This, '$class'})):set(This, Owner, Name, array:from_list([Number]));
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Array = (erlang:get({This, '$class'})):get(This, Owner, Name),
        Size = (erlang:get({This, '$class'})):count(This, Owner, Name),
        case ((not Push) andalso (((Index < 0) orelse (Index >= Size)))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case allbinary_java:instance_of(Array, 'BasicArrayList') of
            true ->
            List = Array,
            case Push of
                true ->
                (erlang:get({List, '$class'})):add(List, 'Double':valueOf(Number));
                false ->
                (erlang:get({List, '$class'})):remove(List, Index)
            end,
            throw({'$return', ok});
            false -> ok
        end,
        Type = (fun(Target_N78718) -> (erlang:get({Target_N78718, '$class'})):getComponentType(Target_N78718) end)(erlang:get({Array, '$class'})),
        case (Type =:= undefined) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Expected array ", Name])});
            false -> ok
        end,
        allbinary_java:took({local, ?MODULE, 'N78163', result}, 'JavaArray':newInstance(Type, case Push of true -> (((Size + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> (((Size - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end)),
        case Push of
            true ->
            allbinary_java:array_copy_into({local, ?MODULE, 'N78163', result}, Array, 0, erlang:get({local, ?MODULE, 'N78163', result}), 0, Size),
            allbinary_java:array_changed({local, ?MODULE, 'N78163', result}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N78163', result}), Size, 'GDInstructionVariables':convert(Type, Number)));
            false ->
            allbinary_java:array_copy_into({local, ?MODULE, 'N78163', result}, Array, 0, erlang:get({local, ?MODULE, 'N78163', result}), 0, Index),
            allbinary_java:array_copy_into({local, ?MODULE, 'N78163', result}, Array, (((Index + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N78163', result}), Index, ((((Size - Index) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        end,
        (erlang:get({This, '$class'})):set(This, Owner, Name, allbinary_java:handout({local, ?MODULE, 'N78163', result}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
collect(This, Owner, AnyType, Layers) when (is_list(AnyType) orelse AnyType =:= undefined) ->
        List = allbinary_java:string_concat([AnyType, "GDGameLayerList"]),
        case (erlang:get({This, '$class'})):has(This, Owner, List) of
            true ->
            (erlang:get({This, '$class'})):collectList(This, (erlang:get({This, '$class'})):get(This, Owner, List), Layers);
            false ->
            case (erlang:get({This, '$class'})):has(This, Owner, allbinary_java:string_concat([List, "OfList"])) of
            true ->
            (erlang:get({This, '$class'})):collectList(This, (erlang:get({This, '$class'})):get(This, Owner, allbinary_java:string_concat([List, "OfList"])), Layers);
            false ->
            case allbinary_java:instance_of(Owner, 'GDSceneGlobals') of
            true ->
            State = allbinary_java:handout({(Owner), instructions}),
            case (fun(Target_N79647) -> (erlang:get({Target_N79647, '$class'})):containsKey(Target_N79647, AnyType) end)(erlang:get({State, layerListMap})) of
                true ->
                (erlang:get({This, '$class'})):collectList(This, (fun(Target_N79702) -> (erlang:get({Target_N79702, '$class'})):get(Target_N79702, AnyType) end)(erlang:get({State, layerListMap})), Layers);
                false -> ok
            end;
            false -> ok
        end
        end
        end.

collectList(This, List, Layers) ->
        lists:foreach(fun(Index) ->
            Element = (erlang:get({List, '$class'})):get(List, Index),
            case allbinary_java:instance_of(Element, 'GDGameLayer') of
                true ->
                (erlang:get({Layers, '$class'})):add(Layers, Element);
                false ->
                case allbinary_java:instance_of(Element, 'BasicArrayList') of
                true ->
                (erlang:get({This, '$class'})):collectList(This, Element, Layers);
                false -> ok
            end
            end
        end, allbinary_java:seq(0, (erlang:get({List, '$class'})):size(List) - 1)).

