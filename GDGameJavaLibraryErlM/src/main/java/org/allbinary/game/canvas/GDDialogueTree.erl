% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.io.IOException
% import java.util.ArrayList
% import java.util.HashMap
% import java.util.HashSet
% import org.json.me.JSONArray
% import org.json.me.JSONObject

-module('GDDialogueTree').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'RESOURCES'}, 'HashMap':new()),
    erlang:put({?MODULE, 'HEX'}, "0123456789abcdef"),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'branches_pGDDialogueTree'}, 'HashMap':new()),
    allbinary_java:rput({This,'visited_pGDDialogueTree'}, 'HashSet':new()),
    allbinary_java:rput({This,'flags_pGDDialogueTree'}, 'HashMap':new()),
    allbinary_java:rput({This,'lines_pGDDialogueTree'}, 'ArrayList':new()),
    allbinary_java:rput({This,'choices_pGDDialogueTree'}, 'ArrayList':new()),
    allbinary_java:rput({This,'destinations_pGDDialogueTree'}, 'ArrayList':new()),
    allbinary_java:rput({This,'enabled_pGDDialogueTree'}, 'ArrayList':new()),
    allbinary_java:rput({This,'offsets_pGDDialogueTree'}, 'ArrayList':new()),
    allbinary_java:rput({This,'directives_pGDDialogueTree'}, 'ArrayList':new()),
    allbinary_java:rput({This,'commands_pGDDialogueTree'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'nextDirective_pGDDialogueTree', 0),
    erlang:put({This,'kind_pGDDialogueTree'}, ""),
    erlang:put({This,'line_pGDDialogueTree'}, ""),
    erlang:put({This,'command_pGDDialogueTree'}, ""),
    erlang:put({This,'parameters_pGDDialogueTree'}, ""),
    allbinary_java:init_field(This, 'cursor_pGDDialogueTree', 0),
    allbinary_java:init_field(This, 'visible_pGDDialogueTree', 0),
    allbinary_java:init_field(This, 'selected_pGDDialogueTree', 0),
    allbinary_java:rput({This,'changed_pGDDialogueTree'}, (-1)),
    allbinary_java:rput({This,'called_pGDDialogueTree'}, (-1)),
    allbinary_java:init_field(This, 'waitUntil_pGDDialogueTree', 0),
    ok.

'$fields'() -> ['branches_pGDDialogueTree', 'visited_pGDDialogueTree', 'flags_pGDDialogueTree', 'lines_pGDDialogueTree', 'choices_pGDDialogueTree', 'destinations_pGDDialogueTree', 'enabled_pGDDialogueTree', 'offsets_pGDDialogueTree', 'directives_pGDDialogueTree', 'commands_pGDDialogueTree', 'nextDirective_pGDDialogueTree', 'kind_pGDDialogueTree', 'line_pGDDialogueTree', 'command_pGDDialogueTree', 'parameters_pGDDialogueTree', 'cursor_pGDDialogueTree', 'visible_pGDDialogueTree', 'selected_pGDDialogueTree', 'changed_pGDDialogueTree', 'called_pGDDialogueTree', 'waitUntil_pGDDialogueTree'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws IOException
register(Name, Chunks) when (is_list(Name) orelse Name =:= undefined), (is_tuple(Chunks) orelse Chunks =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65843'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65843'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65843', count}, {local, ?MODULE, 'N65843', chunk}, {local, ?MODULE, 'N65843', bytes}, {local, ?MODULE, 'N65843', index}, {local, ?MODULE, 'N65843', chunk}]] end,
        try
        erlang:put({local, ?MODULE, 'N65843', count}, 0),
        lists:foreach(fun(Item_N65878) -> erlang:put({local, ?MODULE, 'N65843', chunk}, Item_N65878),
            case (((string:length(erlang:get({local, ?MODULE, 'N65843', chunk})) band 1)) =/= 0) of
                true ->
                erlang:error({'IOException', "Incomplete dialogue data"});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N65843', count}, (((erlang:get({local, ?MODULE, 'N65843', count}) + (string:length(erlang:get({local, ?MODULE, 'N65843', chunk})) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        end, allbinary_java:for_each_list(Chunks)),
        erlang:put({local, ?MODULE, 'N65843', bytes}, array:new(erlang:get({local, ?MODULE, 'N65843', count}), {default, 0})),
        erlang:put({local, ?MODULE, 'N65843', index}, 0),
        lists:foreach(fun(Item_N66126) -> erlang:put({local, ?MODULE, 'N65843', chunk}, Item_N66126),
            lists:foreach(fun(I) ->
                High = (fun(Target_N66160) -> (erlang:get({Target_N66160, '$class'})):indexOf(Target_N66160, lists:nth((I) + 1, erlang:get({local, ?MODULE, 'N65843', chunk}))) end)(erlang:get(allbinary_java:static_key('GDDialogueTree', 'HEX'))),
                Low = (fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):indexOf(Target_N66244, lists:nth(((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 1, erlang:get({local, ?MODULE, 'N65843', chunk}))) end)(erlang:get(allbinary_java:static_key('GDDialogueTree', 'HEX'))),
                case ((High < 0) orelse (Low < 0)) of
                    true ->
                    erlang:error({'IOException', "Invalid dialogue data"});
                    false -> ok
                end,
                OutWriterOld_N66395 = erlang:get({local, ?MODULE, 'N65843', bytes}),
            erlang:put({local, ?MODULE, 'N65843', bytes}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N65843', index}), erlang:put({local, ?MODULE, 'N65843', index}, ((erlang:get({local, ?MODULE, 'N65843', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), ((((((((High bsl 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor Low)) + 16#80) band 16#FF - 16#80), erlang:get({local, ?MODULE, 'N65843', bytes}))), allbinary_java:publish_array_update(OutWriterOld_N66395, erlang:get({local, ?MODULE, 'N65843', bytes}), {local, ?MODULE, 'N65843', bytes})
            end, allbinary_java:seq(0, string:length(erlang:get({local, ?MODULE, 'N65843', chunk})) - 1, 2))
        end, allbinary_java:for_each_list(Chunks)),
        (fun(Target_N66594) -> (erlang:get({Target_N66594, '$class'})):put(Target_N66594, Name, allbinary_java:to_string(allbinary_java:handout({local, ?MODULE, 'N65843', bytes}), "UTF-8")) end)(erlang:get(allbinary_java:static_key('GDDialogueTree', 'RESOURCES')))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65843'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
load(This, File) when (is_list(File) orelse File =:= undefined) ->
        case (((((File =:= "") orelse (string:find(File, "..") =/= nomatch)) orelse (string:find(File, ":") =/= nomatch)) orelse (string:find(File, "/") =/= nomatch)) orelse (string:find(File, "\\") =/= nomatch)) of
            true ->
            erlang:error({'IOException', "Expected a local dialogue resource"});
            false -> ok
        end,
        case (not (fun(Target_N67986) -> (erlang:get({Target_N67986, '$class'})):containsKey(Target_N67986, File) end)(erlang:get(allbinary_java:static_key('GDDialogueTree', 'RESOURCES')))) of
            true ->
            erlang:error({'IOException', allbinary_java:string_concat(["Missing dialogue file ", File])});
            false -> ok
        end,
        (erlang:get({This, '$class'})):read(This, (fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):get(Target_N68081, File) end)(erlang:get(allbinary_java:static_key('GDDialogueTree', 'RESOURCES')))).

% throws Exception
read(This, Data) when (is_list(Data) orelse Data =:= undefined) ->
        Tree = 'JSONArray':new(Data),
        (fun(Target_N68235) -> (erlang:get({Target_N68235, '$class'})):clear(Target_N68235) end)(erlang:get({This, 'branches_pGDDialogueTree'})),
        erlang:put({This, 'kind_pGDDialogueTree'}, ""),
        lists:foreach(fun(I) ->
            Node = (erlang:get({Tree, '$class'})):getJSONObject(Tree, I),
            (fun(Target_N68351) -> (erlang:get({Target_N68351, '$class'})):put(Target_N68351, (fun(Target_N68371) -> (erlang:get({Target_N68371, '$class'})):trim(Target_N68371) end)((erlang:get({Node, '$class'})):getString(Node, "title")), (erlang:get({Node, '$class'})):getString(Node, "body")) end)(erlang:get({This, 'branches_pGDDialogueTree'}))
        end, allbinary_java:seq(0, (erlang:get({Tree, '$class'})):length(Tree) - 1)).

condition(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        try
        And = allbinary_java:index_of(Text, " and "),
        case (And >= 0) of
            true ->
            throw({'$return', ((erlang:get({This, '$class'})):condition(This, string:slice(Text, 0, (And) - (0))) andalso (erlang:get({This, '$class'})):condition(This, string:slice(Text, (((And + 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))});
            false -> ok
        end,
        Eq = allbinary_java:index_of(Text, "=="),
        Key = (fun(Target_N68814) -> (erlang:get({Target_N68814, '$class'})):trim(Target_N68814) end)((fun(Target_N68821) -> (erlang:get({Target_N68821, '$class'})):replace(Target_N68821, "$", "") end)((case (Eq < 0) of true -> Text; false -> string:slice(Text, 0, (Eq) - (0)) end))),
        Expected = ((Eq < 0) orelse string:equal("true", string:trim(string:slice(Text, (((Eq + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), true)),
        ((fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):getOrDefault(Target_N69039, Key, false) end)(erlang:get({This, 'flags_pGDDialogueTree'})) =:= Expected)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

active(This) ->
        ((fun(Target_N69143) -> (erlang:get({Target_N69143, '$class'})):isEmpty(Target_N69143) end)(erlang:get({This, 'enabled_pGDDialogueTree'})) orelse (fun(Target_N69162) -> (erlang:get({Target_N69162, '$class'})):get(Target_N69162, ((((fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):size(Target_N69186) end)(erlang:get({This, 'enabled_pGDDialogueTree'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'enabled_pGDDialogueTree'}))).

start(This, Title, Frame) when (is_list(Title) orelse Title =:= undefined), is_integer(Frame) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69232'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69232'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69232', at}]] end,
        try
        try
        erlang:put({This, 'kind_pGDDialogueTree'}, ""),
        case (not (fun(Target_N69271) -> (erlang:get({Target_N69271, '$class'})):containsKey(Target_N69271, Title) end)(erlang:get({This, 'branches_pGDDialogueTree'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N69316) -> (erlang:get({Target_N69316, '$class'})):add(Target_N69316, Title) end)(erlang:get({This, 'visited_pGDDialogueTree'})),
        (fun(Target_N69350) -> (erlang:get({Target_N69350, '$class'})):clear(Target_N69350) end)(erlang:get({This, 'lines_pGDDialogueTree'})),
        (fun(Target_N69373) -> (erlang:get({Target_N69373, '$class'})):clear(Target_N69373) end)(erlang:get({This, 'enabled_pGDDialogueTree'})),
        (fun(Target_N69396) -> (erlang:get({Target_N69396, '$class'})):clear(Target_N69396) end)(erlang:get({This, 'choices_pGDDialogueTree'})),
        (fun(Target_N69419) -> (erlang:get({Target_N69419, '$class'})):clear(Target_N69419) end)(erlang:get({This, 'destinations_pGDDialogueTree'})),
        erlang:put({This, 'cursor_pGDDialogueTree'}, 0),
        erlang:put({This, 'waitUntil_pGDDialogueTree'}, 0),
        erlang:put({This, 'line_pGDDialogueTree'}, ""),
        erlang:put({This, 'visible_pGDDialogueTree'}, 0),
        Body = (fun(Target_N69553) -> (erlang:get({Target_N69553, '$class'})):get(Target_N69553, Title) end)(erlang:get({This, 'branches_pGDDialogueTree'})),
        erlang:put({local, ?MODULE, 'N69232', at}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N69232', at}) < string:length(Body)) of true ->
            End = allbinary_java:index_of(Body, $\n, erlang:get({local, ?MODULE, 'N69232', at})),
            Line = string:trim(string:slice(Body, erlang:get({local, ?MODULE, 'N69232', at}), (case (End < 0) of true -> string:length(Body); false -> End end) - (erlang:get({local, ?MODULE, 'N69232', at})))),
            case (not (Line =:= "")) of
                true ->
                (fun(Target_N69814) -> (erlang:get({Target_N69814, '$class'})):add(Target_N69814, Line) end)(erlang:get({This, 'lines_pGDDialogueTree'}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N69232', at}, case (End < 0) of true -> string:length(Body); false -> (((End + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, '$class'})):next(This, Frame)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69232'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

command(This, Token, Frame) when (is_list(Token) orelse Token =:= undefined), is_integer(Frame) ->
        Space = allbinary_java:index_of(Token, $\s),
        Name = case (Space < 0) of true -> Token; false -> string:slice(Token, 0, (Space) - (0)) end,
        Arguments = case (Space < 0) of true -> ""; false -> string:trim(string:slice(Token, (((Space + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) end,
        case ("if" =:= Name) of
            true ->
            (fun(Target_N71238) -> (erlang:get({Target_N71238, '$class'})):add(Target_N71238, ((erlang:get({This, '$class'})):active(This) andalso (erlang:get({This, '$class'})):condition(This, Arguments))) end)(erlang:get({This, 'enabled_pGDDialogueTree'}));
            false ->
            case (("else" =:= Name) andalso (not (fun(Target_N70378) -> (erlang:get({Target_N70378, '$class'})):isEmpty(Target_N70378) end)(erlang:get({This, 'enabled_pGDDialogueTree'})))) of
            true ->
            Prior = (fun(Target_N71110) -> (erlang:get({Target_N71110, '$class'})):remove(Target_N71110, ((((fun(Target_N71134) -> (erlang:get({Target_N71134, '$class'})):size(Target_N71134) end)(erlang:get({This, 'enabled_pGDDialogueTree'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'enabled_pGDDialogueTree'})),
            (fun(Target_N71175) -> (erlang:get({Target_N71175, '$class'})):add(Target_N71175, ((erlang:get({This, '$class'})):active(This) andalso (not Prior))) end)(erlang:get({This, 'enabled_pGDDialogueTree'}));
            false ->
            case (("endif" =:= Name) andalso (not (fun(Target_N70433) -> (erlang:get({Target_N70433, '$class'})):isEmpty(Target_N70433) end)(erlang:get({This, 'enabled_pGDDialogueTree'})))) of
            true ->
            (fun(Target_N71033) -> (erlang:get({Target_N71033, '$class'})):remove(Target_N71033, ((((fun(Target_N71057) -> (erlang:get({Target_N71057, '$class'})):size(Target_N71057) end)(erlang:get({This, 'enabled_pGDDialogueTree'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'enabled_pGDDialogueTree'}));
            false ->
            case (erlang:get({This, '$class'})):active(This) of
            true ->
            Separator = allbinary_java:index_of(Arguments, " to "),
            case (("set" =:= Name) andalso (Separator > 0)) of
                true ->
                (fun(Target_N70875) -> (erlang:get({Target_N70875, '$class'})):put(Target_N70875, (fun(Target_N70895) -> (erlang:get({Target_N70895, '$class'})):trim(Target_N70895) end)((fun(Target_N70902) -> (erlang:get({Target_N70902, '$class'})):replace(Target_N70902, "$", "") end)(string:slice(Arguments, 0, (Separator) - (0)))), 'Boolean':valueOf(string:trim(string:slice(Arguments, (((Separator + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))) end)(erlang:get({This, 'flags_pGDDialogueTree'}));
                false ->
                case ("wait" =:= Name) of
                true ->
                erlang:put({This, 'waitUntil_pGDDialogueTree'}, (erlang:system_time(millisecond) + 'Integer':parseInt(Arguments)));
                false ->
                case (erlang:get({This, 'called_pGDDialogueTree'}) =/= Frame) of
                    true ->
                    (fun(Target_N70640) -> (erlang:get({Target_N70640, '$class'})):clear(Target_N70640) end)(erlang:get({This, 'commands_pGDDialogueTree'}));
                    false -> ok
                end,
                (fun(Target_N70666) -> (erlang:get({Target_N70666, '$class'})):put(Target_N70666, Name, Arguments) end)(erlang:get({This, 'commands_pGDDialogueTree'})),
                allbinary_java:rput({This, 'command_pGDDialogueTree'}, Name),
                allbinary_java:rput({This, 'parameters_pGDDialogueTree'}, Arguments),
                erlang:put({This, 'called_pGDDialogueTree'}, Frame)
            end
            end;
            false -> ok
        end
        end
        end
        end.

next(This, Frame) when is_integer(Frame) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71366'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71366'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71366', value}, {local, ?MODULE, 'N71366', close}, {local, ?MODULE, 'N71366', start}, {local, ?MODULE, 'N71366', close}]] end,
        try
        try
        erlang:put({This, 'kind_pGDDialogueTree'}, ""),
        (fun(Target_N71401) -> (erlang:get({Target_N71401, '$class'})):clear(Target_N71401) end)(erlang:get({This, 'choices_pGDDialogueTree'})),
        (fun(Target_N71424) -> (erlang:get({Target_N71424, '$class'})):clear(Target_N71424) end)(erlang:get({This, 'destinations_pGDDialogueTree'})),
        (fun Loop() -> case (erlang:get({This, 'cursor_pGDDialogueTree'}) < (fun(Target_N73464) -> (erlang:get({Target_N73464, '$class'})):size(Target_N73464) end)(erlang:get({This, 'lines_pGDDialogueTree'}))) of true ->
            try
            erlang:put({local, ?MODULE, 'N71366', value}, (fun(Target_N71463) -> (erlang:get({Target_N71463, '$class'})):get(Target_N71463, allbinary_java:first(erlang:get({This, 'cursor_pGDDialogueTree'}), erlang:put({This, 'cursor_pGDDialogueTree'}, ((erlang:get({This, 'cursor_pGDDialogueTree'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, 'lines_pGDDialogueTree'}))),
            (fun Loop() -> case (lists:prefix("<<", erlang:get({local, ?MODULE, 'N71366', value})) andalso (string:find(erlang:get({local, ?MODULE, 'N71366', value}), ">>") =/= nomatch)) of true ->
                End = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71366', value}), ">>"),
                (erlang:get({This, '$class'})):command(This, string:trim(string:slice(erlang:get({local, ?MODULE, 'N71366', value}), 2, (End) - (2))), Frame),
                erlang:put({local, ?MODULE, 'N71366', value}, string:trim(string:slice(erlang:get({local, ?MODULE, 'N71366', value}), (((End + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                Loop();
            false -> ok end end)(),
            case ((not (erlang:get({This, '$class'})):active(This)) orelse (erlang:get({local, ?MODULE, 'N71366', value}) =:= "")) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Option = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71366', value}), "[["),
            case (Option > 0) of
                true ->
                (fun(Target_N71890) -> (erlang:get({Target_N71890, '$class'})):add(Target_N71890, erlang:get({This, 'cursor_pGDDialogueTree'}), string:slice(erlang:get({local, ?MODULE, 'N71366', value}), Option)) end)(erlang:get({This, 'lines_pGDDialogueTree'})),
                erlang:put({local, ?MODULE, 'N71366', value}, string:trim(string:slice(erlang:get({local, ?MODULE, 'N71366', value}), 0, (Option) - (0))));
                false -> ok
            end,
            case (lists:prefix("[[", erlang:get({local, ?MODULE, 'N71366', value})) andalso (string:find(erlang:get({local, ?MODULE, 'N71366', value}), "]]") =/= nomatch)) of
                true ->
                (fun Loop() -> case (lists:prefix("[[", erlang:get({local, ?MODULE, 'N71366', value})) andalso (string:find(erlang:get({local, ?MODULE, 'N71366', value}), "]]") =/= nomatch)) of true ->
                    erlang:put({local, ?MODULE, 'N71366', close}, allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71366', value}), "]]")),
                    Item = string:trim(string:slice(erlang:get({local, ?MODULE, 'N71366', value}), 2, (erlang:get({local, ?MODULE, 'N71366', close})) - (2))),
                    Bar = allbinary_java:index_of(Item, $|),
                    (fun(Target_N72259) -> (erlang:get({Target_N72259, '$class'})):add(Target_N72259, case (Bar < 0) of true -> Item; false -> string:trim(string:slice(Item, 0, (Bar) - (0))) end) end)(erlang:get({This, 'choices_pGDDialogueTree'})),
                    (fun(Target_N72353) -> (erlang:get({Target_N72353, '$class'})):add(Target_N72353, string:trim(string:slice(Item, (((Bar + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, 'destinations_pGDDialogueTree'})),
                    erlang:put({local, ?MODULE, 'N71366', value}, string:trim(string:slice(erlang:get({local, ?MODULE, 'N71366', value}), (((erlang:get({local, ?MODULE, 'N71366', close}) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                    Loop();
                false -> ok end end)(),
                case ((erlang:get({This, 'cursor_pGDDialogueTree'}) < (fun(Target_N72557) -> (erlang:get({Target_N72557, '$class'})):size(Target_N72557) end)(erlang:get({This, 'lines_pGDDialogueTree'}))) andalso (fun(Target_N72577) -> (erlang:get({Target_N72577, '$class'})):startsWith(Target_N72577, "[[") end)((fun(Target_N72584) -> (erlang:get({Target_N72584, '$class'})):get(Target_N72584, erlang:get({This, 'cursor_pGDDialogueTree'})) end)(erlang:get({This, 'lines_pGDDialogueTree'})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({This, 'kind_pGDDialogueTree'}, "options"),
                erlang:put({This, 'selected_pGDDialogueTree'}, 0),
                erlang:put({This, 'changed_pGDDialogueTree'}, Frame),
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({This, 'kind_pGDDialogueTree'}, "text"),
            (fun(Target_N72746) -> (erlang:get({Target_N72746, '$class'})):clear(Target_N72746) end)(erlang:get({This, 'offsets_pGDDialogueTree'})),
            (fun(Target_N72773) -> (erlang:get({Target_N72773, '$class'})):clear(Target_N72773) end)(erlang:get({This, 'directives_pGDDialogueTree'})),
            erlang:put({This, 'nextDirective_pGDDialogueTree'}, 0),
            Content = 'StringBuilder':new(),
            erlang:put({local, ?MODULE, 'N71366', start}, 0),
            try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N71366', start}) < string:length(erlang:get({local, ?MODULE, 'N71366', value}))) of true ->
                Open = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71366', value}), "<<", erlang:get({local, ?MODULE, 'N71366', start})),
                erlang:put({local, ?MODULE, 'N71366', close}, case (Open < 0) of true -> (-1); false -> allbinary_java:index_of(erlang:get({local, ?MODULE, 'N71366', value}), ">>", (((Open + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end),
                case (erlang:get({local, ?MODULE, 'N71366', close}) < 0) of
                    true ->
                    (erlang:get({Content, '$class'})):append(Content, string:slice(erlang:get({local, ?MODULE, 'N71366', value}), erlang:get({local, ?MODULE, 'N71366', start}))),
                    throw('$break');
                    false -> ok
                end,
                (erlang:get({Content, '$class'})):append(Content, string:slice(erlang:get({local, ?MODULE, 'N71366', value}), erlang:get({local, ?MODULE, 'N71366', start}), (Open) - (erlang:get({local, ?MODULE, 'N71366', start})))),
                (fun(Target_N73201) -> (erlang:get({Target_N73201, '$class'})):add(Target_N73201, (erlang:get({Content, '$class'})):length(Content)) end)(erlang:get({This, 'offsets_pGDDialogueTree'})),
                (fun(Target_N73243) -> (erlang:get({Target_N73243, '$class'})):add(Target_N73243, string:trim(string:slice(erlang:get({local, ?MODULE, 'N71366', value}), (((Open + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({local, ?MODULE, 'N71366', close})) - ((((Open + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))) end)(erlang:get({This, 'directives_pGDDialogueTree'})),
                erlang:put({local, ?MODULE, 'N71366', start}, (((erlang:get({local, ?MODULE, 'N71366', close}) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end,
            allbinary_java:rput({This, 'line_pGDDialogueTree'}, (erlang:get({Content, '$class'})):toString(Content))
            , allbinary_java:release(Content),
            erlang:put({This, 'visible_pGDDialogueTree'}, 0),
            throw({'$return', ok})
            catch throw:'$continue' -> ok end,
            Loop();
        false -> ok end end)()
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71366'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

optionCount(This) ->
        (fun(Target_N73529) -> (erlang:get({Target_N73529, '$class'})):size(Target_N73529) end)(erlang:get({This, 'choices_pGDDialogueTree'})).

option(This, Index) when is_integer(Index) ->
        case ((Index >= 0) andalso (Index < (fun(Target_N73607) -> (erlang:get({Target_N73607, '$class'})):size(Target_N73607) end)(erlang:get({This, 'choices_pGDDialogueTree'})))) of true -> (fun(Target_N73632) -> (erlang:get({Target_N73632, '$class'})):get(Target_N73632, Index) end)(erlang:get({This, 'choices_pGDDialogueTree'})); false -> "" end.

expression(This, Function, Argument) when (is_list(Function) orelse Function =:= undefined), (is_list(Argument) orelse Argument =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73702'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73702'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73702', parts}]] end,
        try
        try
        begin
            Switch_N73710 = Function,
            case lists:member(Switch_N73710, ["LineText"]) of true ->
                throw({'$return', erlang:get({This, 'line_pGDDialogueTree'})}); false ->
            case lists:member(Switch_N73710, ["ClippedLineText"]) of true ->
                throw({'$return', string:slice(erlang:get({This, 'line_pGDDialogueTree'}), 0, (erlang:get({This, 'visible_pGDDialogueTree'})) - (0))}); false ->
            case lists:member(Switch_N73710, ["CommandParameter"]) of true ->
                case ("-1" =:= Argument) of
                    true ->
                    throw({'$return', erlang:get({This, 'command_pGDDialogueTree'})});
                    false -> ok
                end,
                allbinary_java:took({local, ?MODULE, 'N73702', parts}, (fun(Target_N73892) -> (erlang:get({Target_N73892, '$class'})):split(Target_N73892, " ") end)(erlang:get({This, 'parameters_pGDDialogueTree'}))),
                Index = 'Integer':parseInt(Argument),
                throw({'$return', case ((Index >= 0) andalso (Index < array:size(erlang:get({local, ?MODULE, 'N73702', parts})))) of true -> array:get(Index, erlang:get({local, ?MODULE, 'N73702', parts})); false -> "" end}); false ->
            case lists:member(Switch_N73710, ["VerticalOptionsList"]) of true ->
                Text = 'StringBuilder':new(),
                lists:foreach(fun(I) ->
                    case (I > 0) of
                        true ->
                        (erlang:get({Text, '$class'})):append(Text, $\n);
                        false -> ok
                    end,
                    (fun(Target_N74207) -> (erlang:get({Target_N74207, '$class'})):append(Target_N74207, (fun(Target_N74275) -> (erlang:get({Target_N74275, '$class'})):get(Target_N74275, I) end)(erlang:get({This, 'choices_pGDDialogueTree'}))) end)((erlang:get({Text, '$class'})):append(Text, case (I =:= erlang:get({This, 'selected_pGDDialogueTree'})) of true -> Argument; false -> " " end))
                end, allbinary_java:seq(0, (fun(Target_N74322) -> (erlang:get({Target_N74322, '$class'})):size(Target_N74322) end)(erlang:get({This, 'choices_pGDDialogueTree'})) - 1)),
                throw({'$return', begin ReleaseValue_N74385 = Text, allbinary_java:release(Text), ReleaseValue_N74385 end}); false ->
            begin
                throw({'$return', ""}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73702'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

select(This, Index, Frame) when is_integer(Index), is_integer(Frame) ->
        try
        Count = (fun(Target_N74518) -> (erlang:get({Target_N74518, '$class'})):size(Target_N74518) end)(erlang:get({This, 'choices_pGDDialogueTree'})),
        case (Count =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Next = (((((((Index rem Count)) + Count) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem Count),
        case (erlang:get({This, 'selected_pGDDialogueTree'}) =/= Next) of
            true ->
            erlang:put({This, 'selected_pGDDialogueTree'}, Next),
            erlang:put({This, 'changed_pGDDialogueTree'}, Frame);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

runDirectives(This, Frame) when is_integer(Frame) ->
        (fun Loop() -> case ((erlang:get({This, 'nextDirective_pGDDialogueTree'}) < (fun(Target_N74917) -> (erlang:get({Target_N74917, '$class'})):size(Target_N74917) end)(erlang:get({This, 'offsets_pGDDialogueTree'}))) andalso ((fun(Target_N74941) -> (erlang:get({Target_N74941, '$class'})):get(Target_N74941, erlang:get({This, 'nextDirective_pGDDialogueTree'})) end)(erlang:get({This, 'offsets_pGDDialogueTree'})) =< erlang:get({This, 'visible_pGDDialogueTree'}))) of true ->
            (erlang:get({This, '$class'})):command(This, (fun(Target_N74847) -> (erlang:get({Target_N74847, '$class'})):get(Target_N74847, allbinary_java:first(erlang:get({This, 'nextDirective_pGDDialogueTree'}), erlang:put({This, 'nextDirective_pGDDialogueTree'}, ((erlang:get({This, 'nextDirective_pGDDialogueTree'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) end)(erlang:get({This, 'directives_pGDDialogueTree'})), Frame),
            Loop();
        false -> ok end end)().

% throws Exception
saveState(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N75028'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N75028'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N75028', name}, {local, ?MODULE, 'N75028', name}]] end,
        try
        Data = 'JSONObject':new(),
        Variables = 'JSONObject':new(),
        Seen = 'JSONObject':new(),
        lists:foreach(fun(Item_N75174) -> erlang:put({local, ?MODULE, 'N75028', name}, Item_N75174),
            (erlang:get({Variables, '$class'})):put(Variables, erlang:get({local, ?MODULE, 'N75028', name}), (fun(Target_N75210) -> (erlang:get({Target_N75210, '$class'})):get(Target_N75210, erlang:get({local, ?MODULE, 'N75028', name})) end)(erlang:get({This, 'flags_pGDDialogueTree'})))
        end, allbinary_java:for_each_list((fun(Target_N75245) -> (erlang:get({Target_N75245, '$class'})):keySet(Target_N75245) end)(erlang:get({This, 'flags_pGDDialogueTree'})))),
        lists:foreach(fun(Item_N75295) -> erlang:put({local, ?MODULE, 'N75028', name}, Item_N75295),
            (erlang:get({Seen, '$class'})):put(Seen, erlang:get({local, ?MODULE, 'N75028', name}), true)
        end, allbinary_java:for_each_list(erlang:get({This, 'visited_pGDDialogueTree'}))),
        (erlang:get({Data, '$class'})):put(Data, "variables", Variables),
        (erlang:get({Data, '$class'})):put(Data, "visited", Seen),
        Data
        after
            erlang:put({'$locals_depth', ?MODULE, 'N75028'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
loadState(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N75505'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N75505'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N75505', key}, {local, ?MODULE, 'N75505', key}]] end,
        try
        try
        case (Value =:= "") of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Data = 'JSONObject':new(Value),
        Variables = (erlang:get({Data, '$class'})):getJSONObject(Data, "variables"),
        Seen = (erlang:get({Data, '$class'})):getJSONObject(Data, "visited"),
        (fun(Target_N75717) -> (erlang:get({Target_N75717, '$class'})):clear(Target_N75717) end)(erlang:get({This, 'flags_pGDDialogueTree'})),
        (fun(Target_N75740) -> (erlang:get({Target_N75740, '$class'})):clear(Target_N75740) end)(erlang:get({This, 'visited_pGDDialogueTree'})),
        lists:foreach(fun(Item_N75760) -> erlang:put({local, ?MODULE, 'N75505', key}, Item_N75760),
            (fun(Target_N75771) -> (erlang:get({Target_N75771, '$class'})):put(Target_N75771, erlang:get({local, ?MODULE, 'N75505', key}), 'Boolean':valueOf((fun(Target_N75824) -> (erlang:get({Target_N75824, '$class'})):toString(Target_N75824) end)((erlang:get({Variables, '$class'})):get(Variables, erlang:get({local, ?MODULE, 'N75505', key}))))) end)(erlang:get({This, 'flags_pGDDialogueTree'}))
        end, allbinary_java:for_each_list((erlang:get({Variables, '$class'})):keysAsArray(Variables))),
        lists:foreach(fun(Item_N75921) -> erlang:put({local, ?MODULE, 'N75505', key}, Item_N75921),
            case (string:lowercase((fun(Target_N75949) -> (erlang:get({Target_N75949, '$class'})):toString(Target_N75949) end)((erlang:get({Seen, '$class'})):get(Seen, erlang:get({local, ?MODULE, 'N75505', key})))) =:= "true") of
                true ->
                (fun(Target_N76002) -> (erlang:get({Target_N76002, '$class'})):add(Target_N76002, erlang:get({local, ?MODULE, 'N75505', key})) end)(erlang:get({This, 'visited_pGDDialogueTree'}));
                false -> ok
            end
        end, allbinary_java:for_each_list((erlang:get({Seen, '$class'})):keysAsArray(Seen)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N75505'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
execute(This, Instruction, Type, Frame) when (is_list(Type) orelse Type =:= undefined), is_integer(Frame) ->
        try
        begin
            Switch_N76156 = Type,
            case lists:member(Switch_N76156, ["KeyPressed"]) of true ->
                throw({'$return', (fun(Target_N76186) -> (erlang:get({Target_N76186, '$class'})):held(Target_N76186, (erlang:get({Instruction, '$class'})):p(Instruction, 1)) end)(erlang:get({Instruction, state}))}); false ->
            case lists:member(Switch_N76156, ["KeyReleased"]) of true ->
                throw({'$return', (fun(Target_N76256) -> (erlang:get({Target_N76256, '$class'})):justReleased(Target_N76256, (erlang:get({Instruction, '$class'})):p(Instruction, 1)) end)(erlang:get({Instruction, state}))}); false ->
            case lists:member(Switch_N76156, ["LoadDialogueFromJsonFile"]) of true ->
                (erlang:get({This, '$class'})):load(This, (erlang:get({Instruction, '$class'})):p(Instruction, 1)),
                ok; false ->
            case lists:member(Switch_N76156, ["StartDialogueFromBranch"]) of true ->
                (erlang:get({This, '$class'})):start(This, (erlang:get({Instruction, '$class'})):text(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0)), Frame),
                ok; false ->
            case lists:member(Switch_N76156, ["IsDialogueRunning"]) of true ->
                throw({'$return', (not (erlang:get({This, 'kind_pGDDialogueTree'}) =:= ""))}); false ->
            case lists:member(Switch_N76156, ["IsDialogueLineType"]) of true ->
                throw({'$return', (erlang:get({This, 'kind_pGDDialogueTree'}) =:= (erlang:get({Instruction, '$class'})):text(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0)))}); false ->
            case lists:member(Switch_N76156, ["IsCommandCalled"]) of true ->
                Requested = (erlang:get({Instruction, '$class'})):text(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0)),
                case ((erlang:get({This, 'called_pGDDialogueTree'}) =/= Frame) orelse (not (fun(Target_N76709) -> (erlang:get({Target_N76709, '$class'})):containsKey(Target_N76709, Requested) end)(erlang:get({This, 'commands_pGDDialogueTree'})))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                allbinary_java:rput({This, 'command_pGDDialogueTree'}, Requested),
                allbinary_java:rput({This, 'parameters_pGDDialogueTree'}, (fun(Target_N76803) -> (erlang:get({Target_N76803, '$class'})):get(Target_N76803, Requested) end)(erlang:get({This, 'commands_pGDDialogueTree'}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N76156, ["GoToNextLine"]) of true ->
                (erlang:get({This, '$class'})):next(This, Frame),
                ok; false ->
            case lists:member(Switch_N76156, ["HasClippedTextScrollingCompleted"]) of true ->
                throw({'$return', (erlang:get({This, 'visible_pGDDialogueTree'}) >= string:length(erlang:get({This, 'line_pGDDialogueTree'})))}); false ->
            case lists:member(Switch_N76156, ["CompleteClippedTextScrolling"]) of true ->
                erlang:put({This, 'visible_pGDDialogueTree'}, string:length(erlang:get({This, 'line_pGDDialogueTree'}))),
                (erlang:get({This, '$class'})):runDirectives(This, Frame),
                ok; false ->
            case lists:member(Switch_N76156, ["ScrollClippedText"]) of true ->
                case ((erlang:get({This, 'visible_pGDDialogueTree'}) < string:length(erlang:get({This, 'line_pGDDialogueTree'}))) andalso (erlang:system_time(millisecond) >= erlang:get({This, 'waitUntil_pGDDialogueTree'}))) of
                    true ->
                    First = lists:nth((allbinary_java:first(erlang:get({This, 'visible_pGDDialogueTree'}), erlang:put({This, 'visible_pGDDialogueTree'}, ((erlang:get({This, 'visible_pGDDialogueTree'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) + 1, erlang:get({This, 'line_pGDDialogueTree'})),
                    case (((First >= 16#d800) andalso (First =< 16#dbff)) andalso (erlang:get({This, 'visible_pGDDialogueTree'}) < string:length(erlang:get({This, 'line_pGDDialogueTree'})))) of
                        true ->
                        erlang:put({This, 'visible_pGDDialogueTree'}, ((erlang:get({This, 'visible_pGDDialogueTree'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):runDirectives(This, Frame);
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N76156, ["SelectPreviousOption"]) of true ->
                (erlang:get({This, '$class'})):select(This, (((erlang:get({This, 'selected_pGDDialogueTree'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Frame),
                ok; false ->
            case lists:member(Switch_N76156, ["SelectNextOption"]) of true ->
                (erlang:get({This, '$class'})):select(This, (((erlang:get({This, 'selected_pGDDialogueTree'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Frame),
                ok; false ->
            case lists:member(Switch_N76156, ["SelectOption"]) of true ->
                (erlang:get({This, '$class'})):select(This, trunc((erlang:get({Instruction, '$class'})):n(Instruction, 0)), Frame),
                ok; false ->
            case lists:member(Switch_N76156, ["ConfirmSelectOption"]) of true ->
                case (not (fun(Target_N77562) -> (erlang:get({Target_N77562, '$class'})):isEmpty(Target_N77562) end)(erlang:get({This, 'destinations_pGDDialogueTree'}))) of
                    true ->
                    (erlang:get({This, '$class'})):start(This, (fun(Target_N77602) -> (erlang:get({Target_N77602, '$class'})):get(Target_N77602, erlang:get({This, 'selected_pGDDialogueTree'})) end)(erlang:get({This, 'destinations_pGDDialogueTree'})), Frame);
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N76156, ["HasSelectedOptionChanged"]) of true ->
                throw({'$return', (Frame =:= erlang:get({This, 'changed_pGDDialogueTree'}))}); false ->
            case lists:member(Switch_N76156, ["WasBranchVisited"]) of true ->
                throw({'$return', (fun(Target_N77715) -> (erlang:get({Target_N77715, '$class'})):contains(Target_N77715, (erlang:get({Instruction, '$class'})):text(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0))) end)(erlang:get({This, 'visited_pGDDialogueTree'}))}); false ->
            case lists:member(Switch_N76156, ["SetBooleanVariable"]) of true ->
                (fun(Target_N77799) -> (erlang:get({Target_N77799, '$class'})):put(Target_N77799, (erlang:get({Instruction, '$class'})):text(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0)), 'Boolean':valueOf((erlang:get({Instruction, '$class'})):p(Instruction, 1))) end)(erlang:get({This, 'flags_pGDDialogueTree'})),
                ok; false ->
            case lists:member(Switch_N76156, ["CompareDialogueStateBooleanVariable"]) of true ->
                throw({'$return', ((fun(Target_N77932) -> (erlang:get({Target_N77932, '$class'})):getOrDefault(Target_N77932, (erlang:get({Instruction, '$class'})):text(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0)), false) end)(erlang:get({This, 'flags_pGDDialogueTree'})) =:= (string:lowercase((erlang:get({Instruction, '$class'})):p(Instruction, 1)) =:= "true"))}); false ->
            case lists:member(Switch_N76156, ["SaveState"]) of true ->
                (fun(Target_N78063) -> (erlang:get({Target_N78063, '$class'})):set(Target_N78063, (erlang:get({Instruction, '$class'})):owner(Instruction, (erlang:get({Instruction, '$class'})):p(Instruction, 0)), (erlang:get({Instruction, '$class'})):p(Instruction, 0), (erlang:get({This, '$class'})):saveState(This)) end)(erlang:get({Instruction, variables})),
                ok; false ->
            case lists:member(Switch_N76156, ["LoadState"]) of true ->
                Path = (erlang:get({Instruction, '$class'})):p(Instruction, 0),
                Owner = (erlang:get({Instruction, '$class'})):owner(Instruction, Path),
                case (fun(Target_N78307) -> (erlang:get({Target_N78307, '$class'})):has(Target_N78307, Owner, Path) end)(erlang:get({Instruction, variables})) of
                    true ->
                    (erlang:get({This, '$class'})):loadState(This, (fun(Target_N78370) -> (erlang:get({Target_N78370, '$class'})):toString(Target_N78370) end)((fun(Target_N78377) -> (erlang:get({Target_N78377, '$class'})):get(Target_N78377, Owner, Path) end)(erlang:get({Instruction, variables}))));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N76156, ["ClearState"]) of true ->
                (fun(Target_N78449) -> (erlang:get({Target_N78449, '$class'})):clear(Target_N78449) end)(erlang:get({This, 'flags_pGDDialogueTree'})),
                (fun(Target_N78472) -> (erlang:get({Target_N78472, '$class'})):clear(Target_N78472) end)(erlang:get({This, 'visited_pGDDialogueTree'})),
                ok; false ->
            begin
                throw({'$return', false}) end end end end end end end end end end end end end end end end end end end end end end end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

