% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage

-module('GDLevelSelector').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'NONE'}, 'GDLevelSelector':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'positions_pGDLevelSelector', undefined),
    allbinary_java:init_field(This, 'total_pGDLevelSelector', 0),
    allbinary_java:init_field(This, 'slots_pGDLevelSelector', 0),
    allbinary_java:init_field(This, 'atlas_pGDLevelSelector', undefined),
    allbinary_java:init_field(This, 'showStars_pGDLevelSelector', false),
    erlang:put({This,'stars_pGDLevelSelector'}, array:new(0, {default, undefined})),
    allbinary_java:init_field(This, unlocked, 0),
    allbinary_java:init_field(This, chosen, 0),
    allbinary_java:init_field(This, page, 0),
    ok.

'$fields'() -> ['positions_pGDLevelSelector', 'total_pGDLevelSelector', 'slots_pGDLevelSelector', 'atlas_pGDLevelSelector', 'showStars_pGDLevelSelector', 'stars_pGDLevelSelector', unlocked, chosen, page].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, 'positions_pGDLevelSelector'}, array:new(0, {default, 0})),
        erlang:put({This, 'total_pGDLevelSelector'}, 0),
        erlang:put({This, 'slots_pGDLevelSelector'}, 0),
        erlang:put({This, 'atlas_pGDLevelSelector'}, array:new(0, {default, undefined})),
        erlang:put({This, 'showStars_pGDLevelSelector'}, false).

new(Resource, Count, Available, ShowStars, Positions) when (is_list(Resource) orelse Resource =:= undefined), is_integer(Count), is_integer(Available), is_boolean(ShowStars), (is_tuple(Positions) orelse Positions =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resource, Count, Available, ShowStars, Positions),
    This.

'$init'(This, Resource, Count, Available, ShowStars, Positions) when (is_list(Resource) orelse Resource =:= undefined), is_integer(Count), is_integer(Available), is_boolean(ShowStars), (is_tuple(Positions) orelse Positions =:= undefined) ->
    init_fields(This),
        allbinary_java:took({This, 'positions_pGDLevelSelector'}, Positions),
        erlang:put({This, 'total_pGDLevelSelector'}, Count),
        erlang:put({This, unlocked}, Available),
        erlang:put({This, 'slots_pGDLevelSelector'}, ((((array:size(Positions) div 2) - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        erlang:put({This, 'showStars_pGDLevelSelector'}, ShowStars),
        erlang:put({This, 'atlas_pGDLevelSelector'}, array:from_list([allbinary_java:rc_slot('GDWorldImage':load(Resource))])).

setStars(This, Values) when (is_tuple(Values) orelse Values =:= undefined) ->
        allbinary_java:took({This, 'stars_pGDLevelSelector'}, Values).

goToLevel(This, Level) when is_integer(Level) ->
        case (erlang:get({This, 'slots_pGDLevelSelector'}) > 0) of
            true ->
            erlang:put({This, page}, allbinary_java:divide(erlang:max(0, (erlang:min(Level, erlang:get({This, 'total_pGDLevelSelector'})) - 1)), erlang:get({This, 'slots_pGDLevelSelector'})));
            false -> ok
        end.

click(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
        lists:foreach(fun(I) ->
            try
            Dx = (((X - array:get((((I * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Dy = (((Y - array:get(((((I * 2) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Size = case (I < erlang:get({This, 'slots_pGDLevelSelector'})) of true -> 96; false -> 64 end,
            case ((((Dx < 0) orelse (Dy < 0)) orelse (Dx >= Size)) orelse (Dy >= Size)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (I =:= erlang:get({This, 'slots_pGDLevelSelector'})) of
                true ->
                erlang:put({This, page}, erlang:max(0, (((erlang:get({This, page}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
                false ->
                case (I > erlang:get({This, 'slots_pGDLevelSelector'})) of
                true ->
                case ((((((erlang:get({This, page}) + 1)) * erlang:get({This, 'slots_pGDLevelSelector'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < erlang:get({This, 'total_pGDLevelSelector'})) of
                    true ->
                    erlang:put({This, page}, ((erlang:get({This, page}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                    false -> ok
                end;
                false ->
                Level = (((((erlang:get({This, page}) * erlang:get({This, 'slots_pGDLevelSelector'})) + I) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                case ((Level =< erlang:get({This, unlocked})) andalso (Level =< erlang:get({This, 'total_pGDLevelSelector'}))) of
                    true ->
                    erlang:put({This, chosen}, Level);
                    false -> ok
                end
            end
            end,
            throw({'$return', ok})
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (((erlang:get({This, 'slots_pGDLevelSelector'}) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

region(This, Graphics, Index, Width, Height, X, Y) when is_integer(Index), is_integer(Width), is_integer(Height), is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawRegion(Graphics, array:get(0, erlang:get({This, 'atlas_pGDLevelSelector'})), ((((Index rem 10) * 96) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Index div 10) * 96) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Width, Height, 0, X, Y, (erlang:get(allbinary_java:static_key('Graphics', 'TOP')) bor erlang:get(allbinary_java:static_key('Graphics', 'LEFT')))).

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try lists:foreach(fun(I) ->
            Level = (((((erlang:get({This, page}) * erlang:get({This, 'slots_pGDLevelSelector'})) + I) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case (Level > erlang:get({This, 'total_pGDLevelSelector'})) of
                true ->
                throw('$break');
                false -> ok
            end,
            Left = (((X + array:get((((2 * I) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Top = (((Y + array:get(((((2 * I) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            (erlang:get({This, '$class'})):region(This, Graphics, case (Level =< erlang:get({This, unlocked})) of true -> Level; false -> 0 end, 96, 96, Left, Top),
            case erlang:get({This, 'showStars_pGDLevelSelector'}) of
                true ->
                Score = case ((Level =< array:size(erlang:get({This, 'stars_pGDLevelSelector'}))) andalso allbinary_java:instance_of(array:get((((Level - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'stars_pGDLevelSelector'})), 'Number')) of true -> (fun(Target_N68527) -> (erlang:get({Target_N68527, '$class'})):intValue(Target_N68527) end)((allbinary_java:handout_element({This, 'stars_pGDLevelSelector'}, (((Level - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))); false -> 0 end,
                (erlang:get({This, '$class'})):region(This, Graphics, ((((erlang:get({This, 'total_pGDLevelSelector'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) + erlang:max(0, erlang:min(3, Score))), 91, 35, (((Left + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + 98) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:seq(0, erlang:get({This, 'slots_pGDLevelSelector'}) - 1)) catch throw:'$break' -> ok end,
        case (erlang:get({This, 'total_pGDLevelSelector'}) > erlang:get({This, 'slots_pGDLevelSelector'})) of
            true ->
            (erlang:get({This, '$class'})):region(This, Graphics, ((((erlang:get({This, 'total_pGDLevelSelector'}) + 7) + erlang:get({This, page})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 96, 40, (((X + array:get((((array:size(erlang:get({This, 'positions_pGDLevelSelector'})) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + array:get((((array:size(erlang:get({This, 'positions_pGDLevelSelector'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            lists:foreach(fun(I) ->
                Offset = (((2 * ((erlang:get({This, 'slots_pGDLevelSelector'}) + I))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                (erlang:get({This, '$class'})):region(This, Graphics, ((((erlang:get({This, 'total_pGDLevelSelector'}) + 5) + I) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 64, 64, (((X + array:get(Offset, erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + array:get((((Offset + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'positions_pGDLevelSelector'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
            end, allbinary_java:seq(0, 2 - 1));
            false -> ok
        end.

