% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.HashMap
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDSkeletalSprite.Factory
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.layer.GDGameLayer

-module('GDSkeletalSprite').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDSkeletalSprite':new()),
    allbinary_java:rput({?MODULE, 'FACTORIES'}, 'HashMap':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'fractionalMillis_pGDSkeletalSprite', 0.0),
    allbinary_java:init_field(This, horizontalAnchor, 0.0),
    allbinary_java:init_field(This, verticalAnchor, 0.0),
    ok.

'$fields'() -> ['fractionalMillis_pGDSkeletalSprite', horizontalAnchor, verticalAnchor].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


offsetX(This, Width) when is_integer(Width) ->
        erlang:round((float(Width) * erlang:get({This, horizontalAnchor}))).

offsetY(This, Height) when is_integer(Height) ->
        erlang:round((float(Height) * erlang:get({This, verticalAnchor}))).

scaledMillis(This, Elapsed, Speed) when is_integer(Elapsed), is_number(Speed) ->
        try
        case ((Elapsed =< 0) orelse (Speed == 0.0)) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        Scaled = (erlang:get({This, 'fractionalMillis_pGDSkeletalSprite'}) + (Elapsed * erlang:abs(Speed))),
        Whole = allbinary_java:d2l(Scaled),
        erlang:put({This, 'fractionalMillis_pGDSkeletalSprite'}, (Scaled - float(Whole))),
        Whole
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

register(Key, Factory) when (is_list(Key) orelse Key =:= undefined) ->
        (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):put(Target_N66419, Key, Factory) end)(erlang:get(allbinary_java:static_key('GDSkeletalSprite', 'FACTORIES'))).

% throws Exception
update(Layer, Key, Millis) when (is_list(Key) orelse Key =:= undefined), is_integer(Millis) ->
        try
        case (erlang:get({Layer, skeleton}) =:= erlang:get(allbinary_java:static_key('GDSkeletalSprite', 'EMPTY'))) of
            true ->
            Factory = (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):get(Target_N66606, Key) end)(erlang:get(allbinary_java:static_key('GDSkeletalSprite', 'FACTORIES'))),
            case (Factory =:= undefined) of
                true ->
                erlang:error({'IllegalStateException', allbinary_java:string_concat(["Missing skeletal sprite factory ", Key])});
                false -> ok
            end,
            Width = erlang:get({erlang:get({Layer, gdObject}), width}),
            Height = erlang:get({erlang:get({Layer, gdObject}), height}),
            case ((Width =< 0) orelse (Height =< 0)) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            allbinary_java:took({Layer, skeleton}, (erlang:get({Factory, '$class'})):create(Factory, Width, Height));
            false -> ok
        end,
        Clip = (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):getAnimationFromIndex(Target_N66962, allbinary_java:handout({erlang:get({Layer, gdObject}), animation})) end)(erlang:get({Layer, gdObject})),
        (fun(Target_N67032) -> (erlang:get({Target_N67032, '$class'})):setMixDuration(Target_N67032, allbinary_java:handout({erlang:get({Layer, gdObject}), animationMixingDuration})) end)(erlang:get({Layer, skeleton})),
        allbinary_java:took({local, ?MODULE, 'N66535', pixels}, (fun(Target_N67102) -> (erlang:get({Target_N67102, '$class'})):advance(Target_N67102, Clip, case erlang:get({Layer, animationPaused}) of true -> 0; false -> (fun(Target_N67154) -> (erlang:get({Target_N67154, '$class'})):scaledMillis(Target_N67154, Millis, allbinary_java:handout({erlang:get({Layer, gdObject}), timeScale})) end)(erlang:get({Layer, skeleton})) end) end)(erlang:get({Layer, skeleton}))),
        case (array:size(erlang:get({local, ?MODULE, 'N66535', pixels})) =/= 0) of
            true ->
            case (array:size(erlang:get({Layer, worldImage})) =:= 0) of
                true ->
                First = begin erlang:erase({'$out_array', 'createRGBImage', 4, 1}), erlang:put({'$out_array_taking', 'createRGBImage', 4, 1}, true), OutArrayCall_N67329 = 'MidpImage':createRGBImage(allbinary_java:handout({local, ?MODULE, 'N66535', pixels}), erlang:get({erlang:get({Layer, gdObject}), width}), erlang:get({erlang:get({Layer, gdObject}), height}), true), erlang:erase({'$out_array_taking', 'createRGBImage', 4, 1}), case erlang:erase({'$out_array', 'createRGBImage', 4, 1}) of undefined -> ok; OutArray_N67347 -> allbinary_java:out_array_back({local, ?MODULE, 'N66535', pixels}, OutArray_N67347) end, OutArrayCall_N67329 end,
                erlang:put({Layer, worldImage}, array:from_list([allbinary_java:rc_slot('GDWorldImage':new(First))]));
                false -> ok
            end,
            begin erlang:erase({'$out_array', 'setFrame', 1, 1}), erlang:put({'$out_array_taking', 'setFrame', 1, 1}, true), OutArrayCall_N67505 = (fun(Target_N67505) -> (erlang:get({Target_N67505, '$class'})):setFrame(Target_N67505, allbinary_java:handout({local, ?MODULE, 'N66535', pixels})) end)(array:get(0, erlang:get({Layer, worldImage}))), erlang:erase({'$out_array_taking', 'setFrame', 1, 1}), case erlang:erase({'$out_array', 'setFrame', 1, 1}) of undefined -> ok; OutArray_N67538 -> allbinary_java:out_array_back({local, ?MODULE, 'N66535', pixels}, OutArray_N67538) end, OutArrayCall_N67505 end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setMixDuration(This, Seconds) when is_number(Seconds) ->
        ok.

% throws Exception
advance(This, Clip, Millis) when (is_list(Clip) orelse Clip =:= undefined), is_integer(Millis) ->
        array:new(0, {default, 0}).

