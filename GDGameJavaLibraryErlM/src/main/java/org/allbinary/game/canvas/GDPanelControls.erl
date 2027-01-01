% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.WeakHashMap
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.game.canvas.GDPanelControls.Range
% import org.allbinary.game.canvas.GDInstructionState

-module('GDPanelControls').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'values_pGDPanelControls'}, 'WeakHashMap':new()),
    allbinary_java:rput({This,'pending_pGDPanelControls'}, 'WeakHashMap':new()),
    ok.

'$fields'() -> ['values_pGDPanelControls', 'pending_pGDPanelControls'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


update(This, State, Sliders, Min, Max, Step, Initial) when is_number(Min), is_number(Max), is_number(Step), is_number(Initial) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65833'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65833'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65833', range}, {local, ?MODULE, 'N65833', range}]] end,
        try
        lists:foreach(fun(I) ->
            try
            Slider = (erlang:get({Sliders, '$class'})):get(Sliders, I),
            case (not (fun(Target_N65929) -> (erlang:get({Target_N65929, '$class'})):containsKey(Target_N65929, Slider) end)(erlang:get({This, 'values_pGDPanelControls'}))) of
                true ->
                erlang:put({local, ?MODULE, 'N65833', range}, 'Range':new(Min, Max, Step)),
                (fun(Target_N66041) -> (erlang:get({Target_N66041, '$class'})):put(Target_N66041, Slider, erlang:get({local, ?MODULE, 'N65833', range})) end)(erlang:get({This, 'values_pGDPanelControls'})),
                (fun(Target_N66083) -> (erlang:get({Target_N66083, '$class'})):assign(Target_N66083, Slider, case (fun(Target_N66111) -> (erlang:get({Target_N66111, '$class'})):containsKey(Target_N66111, Slider) end)(erlang:get({This, 'pending_pGDPanelControls'})) of true -> (fun(Target_N66149) -> (erlang:get({Target_N66149, '$class'})):remove(Target_N66149, Slider) end)(erlang:get({This, 'pending_pGDPanelControls'})); false -> Initial end) end)(erlang:get({local, ?MODULE, 'N65833', range}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N65833', range}, (fun(Target_N66204) -> (erlang:get({Target_N66204, '$class'})):get(Target_N66204, Slider) end)(erlang:get({This, 'values_pGDPanelControls'}))),
            case (not (erlang:get({State, '$class'})):enabled(State, Slider, "PanelSpriteSlider")) of
                true ->
                case ((erlang:get({Slider, '$class'})):'Value'(Slider) =/= erlang:get({erlang:get({local, ?MODULE, 'N65833', range}), percent})) of
                    true ->
                    (erlang:get({Slider, '$class'})):setValue(Slider, allbinary_java:handout({erlang:get({local, ?MODULE, 'N65833', range}), percent}));
                    false -> ok
                end,
                throw('$continue');
                false -> ok
            end,
            case (erlang:get({State, '$class'})):pressing(State, Slider) of
                true ->
                X = (erlang:get({State, '$class'})):pressingX(State, Slider),
                Width = erlang:max(1, ((erlang:get({Slider, '$class'})):getX2(Slider) - (erlang:get({Slider, '$class'})):getXP(Slider))),
                (fun(Target_N66719) -> (erlang:get({Target_N66719, '$class'})):assign(Target_N66719, Slider, (Min + allbinary_java:divide((((Max - Min)) * ((X - (erlang:get({Slider, '$class'})):getXP(Slider)))), Width))) end)(erlang:get({local, ?MODULE, 'N65833', range}));
                false ->
                case ((erlang:get({Slider, '$class'})):'Value'(Slider) =/= erlang:get({erlang:get({local, ?MODULE, 'N65833', range}), percent})) of
                true ->
                (fun(Target_N66465) -> (erlang:get({Target_N66465, '$class'})):assign(Target_N66465, Slider, (Min + ((((Max - Min)) * (erlang:get({Slider, '$class'})):'Value'(Slider)) / 100.0))) end)(erlang:get({local, ?MODULE, 'N65833', range}));
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (erlang:get({Sliders, '$class'})):size(Sliders) - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65833'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

set(This, Layer, Value) when is_number(Value) ->
        case (fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):containsKey(Target_N67072, Layer) end)(erlang:get({This, 'values_pGDPanelControls'})) of
            true ->
            (fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):assign(Target_N67159, Layer, Value) end)((fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):get(Target_N67166, Layer) end)(erlang:get({This, 'values_pGDPanelControls'})));
            false ->
            (fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):put(Target_N67110, Layer, Value) end)(erlang:get({This, 'pending_pGDPanelControls'}))
        end.

get(This, Layer) ->
        case (fun(Target_N67291) -> (erlang:get({Target_N67291, '$class'})):containsKey(Target_N67291, Layer) end)(erlang:get({This, 'values_pGDPanelControls'})) of true -> erlang:get({(fun(Target_N67344) -> (erlang:get({Target_N67344, '$class'})):get(Target_N67344, Layer) end)(erlang:get({This, 'values_pGDPanelControls'})), value}); false -> (erlang:get({Layer, '$class'})):'Value'(Layer) end.

reset(This) ->
        (fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):clear(Target_N67426) end)(erlang:get({This, 'values_pGDPanelControls'})),
        (fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):clear(Target_N67449) end)(erlang:get({This, 'pending_pGDPanelControls'})).

