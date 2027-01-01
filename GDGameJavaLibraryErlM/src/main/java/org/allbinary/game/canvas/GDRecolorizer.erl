% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.HashMap
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDRecolorizer.Rule
% import org.allbinary.game.canvas.GDRecolorizer.Hsl

-module('GDRecolorizer').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDRecolorizer':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'rules_pGDRecolorizer', undefined),
    allbinary_java:init_field(This, 'sources_pGDRecolorizer', undefined),
    allbinary_java:rput({This,'rendered_pGDRecolorizer'}, 'HashMap':new()),
    ok.

'$fields'() -> ['rules_pGDRecolorizer', 'sources_pGDRecolorizer', 'rendered_pGDRecolorizer'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, 'rules_pGDRecolorizer'}, array:new(0, {default, undefined})),
        erlang:put({This, 'sources_pGDRecolorizer'}, array:new(0, {default, array:new(0, {default, undefined})})).

new(Previous, Sources, Rule) when (is_tuple(Sources) orelse Sources =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Previous, Sources, Rule),
    This.

'$init'(This, Previous, Sources, Rule) when (is_tuple(Sources) orelse Sources =:= undefined) ->
    init_fields(This),
        allbinary_java:took({This, 'sources_pGDRecolorizer'}, Sources),
        erlang:put({This, 'rules_pGDRecolorizer'}, array:new((((array:size(erlang:get({Previous, 'rules_pGDRecolorizer'})) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        allbinary_java:array_copy_into({This, 'rules_pGDRecolorizer'}, erlang:get({Previous, 'rules_pGDRecolorizer'}), 0, erlang:get({This, 'rules_pGDRecolorizer'}), 0, array:size(erlang:get({Previous, 'rules_pGDRecolorizer'}))),
        OutWriterOld_N66212 = erlang:get({This, 'rules_pGDRecolorizer'}),
            erlang:put({This, 'rules_pGDRecolorizer'}, allbinary_java:rc_set(array:size(erlang:get({Previous, 'rules_pGDRecolorizer'})), Rule, erlang:get({This, 'rules_pGDRecolorizer'}))), allbinary_java:publish_array_update(OutWriterOld_N66212, erlang:get({This, 'rules_pGDRecolorizer'}), {This, 'rules_pGDRecolorizer'}).

apply(Pixels, Rules) when (is_tuple(Pixels) orelse Pixels =:= undefined), (is_tuple(Rules) orelse Rules =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66357'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66357'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66357', pixels}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N66357', pixels}, Pixels),
        try
        Pixel = 'Hsl':new(0),
        lists:foreach(fun(I) ->
            try
            Color = array:get(I, erlang:get({local, ?MODULE, 'N66357', pixels})),
            case (((((Color) band 16#FFFFFFFF) bsr (24))) =:= 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Pixel, '$class'})):set(Pixel, Color),
            try lists:foreach(fun(J) ->
                case (fun(Target_N66562) -> (erlang:get({Target_N66562, '$class'})):matches(Target_N66562, Pixel) end)(array:get(J, Rules)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66357', pixels}, array:set(I, (((Color band 16#ff000000)) bor (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):rgb(Target_N66658, Pixel) end)(array:get(J, Rules))), erlang:get({local, ?MODULE, 'N66357', pixels}))), erlang:put({'$out_array', 'apply', 2, 1}, erlang:get({local, ?MODULE, 'N66357', pixels})),
                    throw('$break');
                    false -> ok
                end
            end, allbinary_java:seq((((array:size(Rules) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)) catch throw:'$break' -> ok end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N66357', pixels})) - 1))
        after
            case erlang:get({'$out_array_taking', 'apply', 2, 1}) of true -> erlang:put({'$out_array', 'apply', 2, 1}, erlang:get({local, ?MODULE, 'N66357', pixels})); _ -> allbinary_java:publish_array_update(Pixels, erlang:get({local, ?MODULE, 'N66357', pixels})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66357'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

frame(This, Animation, Frame) when is_integer(Animation), is_integer(Frame) ->
        allbinary_java:took({local, ?MODULE, 'N66937', frames}, allbinary_java:handout_element({This, 'sources_pGDRecolorizer'}, erlang:max(0, erlang:min(Animation, (((array:size(erlang:get({This, 'sources_pGDRecolorizer'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
        Source = array:get(allbinary_java:math_floorMod(Frame, array:size(erlang:get({local, ?MODULE, 'N66937', frames}))), erlang:get({local, ?MODULE, 'N66937', frames})),
        case (not (fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):containsKey(Target_N67173, Source) end)(erlang:get({This, 'rendered_pGDRecolorizer'}))) of
            true ->
            Image = (erlang:get({Source, '$class'})):getSource(Source),
            Width = (erlang:get({Image, '$class'})):getWidth(Image),
            Height = (erlang:get({Image, '$class'})):getHeight(Image),
            erlang:put({local, ?MODULE, 'N66937', pixels}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N67426 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({local, ?MODULE, 'N66937', pixels}), 0, Width, 0, 0, Width, Height), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N67443 -> allbinary_java:out_array_back({local, ?MODULE, 'N66937', pixels}, OutArray_N67443) end, OutArrayCall_N67426 end,
            begin OutArrayCall_N67493 = 'GDRecolorizer':apply(allbinary_java:handout({local, ?MODULE, 'N66937', pixels}), allbinary_java:handout({This, 'rules_pGDRecolorizer'})), allbinary_java:out_array_back({local, ?MODULE, 'N66937', pixels}, erlang:get({local, ?MODULE, 'N66357', pixels})), OutArrayCall_N67493 end,
            Mapped = 'GDWorldImage':new(Image),
            begin erlang:erase({'$out_array', 'setFrame', 1, 1}), erlang:put({'$out_array_taking', 'setFrame', 1, 1}, true), OutArrayCall_N67592 = (erlang:get({Mapped, '$class'})):setFrame(Mapped, allbinary_java:handout({local, ?MODULE, 'N66937', pixels})), erlang:erase({'$out_array_taking', 'setFrame', 1, 1}), case erlang:erase({'$out_array', 'setFrame', 1, 1}) of undefined -> ok; OutArray_N67609 -> allbinary_java:out_array_back({local, ?MODULE, 'N66937', pixels}, OutArray_N67609) end, OutArrayCall_N67592 end,
            (fun(Target_N67623) -> (erlang:get({Target_N67623, '$class'})):put(Target_N67623, Source, Mapped) end)(erlang:get({This, 'rendered_pGDRecolorizer'}));
            false -> ok
        end,
        (fun(Target_N67668) -> (erlang:get({Target_N67668, '$class'})):get(Target_N67668, Source) end)(erlang:get({This, 'rendered_pGDRecolorizer'})).

