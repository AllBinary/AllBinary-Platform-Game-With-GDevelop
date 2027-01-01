% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.Random

-module('GDNoise2D').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'SKEW'}, allbinary_java:divide(((math:sqrt(3) - 1)), 2)),
    allbinary_java:rput({?MODULE, 'UNSKEW'}, allbinary_java:divide(((3 - math:sqrt(3))), 6)),
    erlang:put({?MODULE, 'X'}, array:from_list([1, (-1), 1, (-1), 1, (-1), 1, (-1), 0, 0, 0, 0])),
    erlang:put({?MODULE, 'Y'}, array:from_list([1, 1, (-1), (-1), 0, 0, 0, 0, 1, (-1), 1, (-1)])),
    ok.

init_fields(This) ->
    erlang:put({This,'permutation_pGDNoise2D'}, array:new(256, {default, 0})),
    allbinary_java:init_field(This, 'seed_pGDNoise2D', 0),
    ok.

'$fields'() -> ['permutation_pGDNoise2D', 'seed_pGDNoise2D'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setSeed(This, 0).

seed(This) ->
        erlang:get({This, 'seed_pGDNoise2D'}).

setSeed(This, Seed) when is_integer(Seed) ->
        erlang:put({This, 'seed_pGDNoise2D'}, Seed),
        Random = 'JavaRandom':new(Seed),
        lists:foreach(fun(I) ->
            J = (erlang:get({Random, '$class'})):nextInt(Random, (((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            OutWriterOld_N66324 = erlang:get({This, 'permutation_pGDNoise2D'}),
            erlang:put({This, 'permutation_pGDNoise2D'}, array:set(I, array:get(J, erlang:get({This, 'permutation_pGDNoise2D'})), erlang:get({This, 'permutation_pGDNoise2D'}))), allbinary_java:publish_array_update(OutWriterOld_N66324, erlang:get({This, 'permutation_pGDNoise2D'}), {This, 'permutation_pGDNoise2D'}),
            OutWriterOld_N66379 = erlang:get({This, 'permutation_pGDNoise2D'}),
            erlang:put({This, 'permutation_pGDNoise2D'}, array:set(J, I, erlang:get({This, 'permutation_pGDNoise2D'}))), allbinary_java:publish_array_update(OutWriterOld_N66379, erlang:get({This, 'permutation_pGDNoise2D'}), {This, 'permutation_pGDNoise2D'})
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'permutation_pGDNoise2D'})) - 1)).

contribution(This, I, J, X, Y) when is_integer(I), is_integer(J), is_number(X), is_number(Y) ->
        try
        Weight = ((0.5 - (X * X)) - (Y * Y)),
        case (Weight =< 0.0) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        Gradient = (array:get((((((I + array:get((J band 255), erlang:get({This, 'permutation_pGDNoise2D'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) band 255), erlang:get({This, 'permutation_pGDNoise2D'})) rem array:size(erlang:get(allbinary_java:static_key('GDNoise2D', 'X')))),
        Square = (Weight * Weight),
        ((Square * Square) * (((X * array:get(Gradient, erlang:get(allbinary_java:static_key('GDNoise2D', 'X')))) + (Y * array:get(Gradient, erlang:get(allbinary_java:static_key('GDNoise2D', 'Y')))))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

value(This, X, Y) when is_number(X), is_number(Y) ->
        Skew = (((X + Y)) * erlang:get(allbinary_java:static_key('GDNoise2D', 'SKEW'))),
        I = trunc(erlang:floor((X + Skew))),
        J = trunc(erlang:floor((Y + Skew))),
        Unskew = (((((I + J) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * erlang:get(allbinary_java:static_key('GDNoise2D', 'UNSKEW'))),
        A = ((X - float(I)) + Unskew),
        B = ((Y - float(J)) + Unskew),
        StepX = case (A > B) of true -> 1; false -> 0 end,
        StepY = (((1 - StepX) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Far = ((2 * erlang:get(allbinary_java:static_key('GDNoise2D', 'UNSKEW'))) - 1),
        Total = (((erlang:get({This, '$class'})):contribution(This, I, J, A, B) + (erlang:get({This, '$class'})):contribution(This, (((I + StepX) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((J + StepY) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((A - float(StepX)) + erlang:get(allbinary_java:static_key('GDNoise2D', 'UNSKEW'))), ((B - float(StepY)) + erlang:get(allbinary_java:static_key('GDNoise2D', 'UNSKEW'))))) + (erlang:get({This, '$class'})):contribution(This, (((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((J + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (A + Far), (B + Far))),
        erlang:max((-1.0), erlang:min(1.0, (70.0 * Total))).

