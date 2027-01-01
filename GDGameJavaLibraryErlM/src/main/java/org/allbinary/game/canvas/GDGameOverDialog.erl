% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer

-module('GDGameOverDialog').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDGameOverDialog':new("", "", "", 0, array:new(0, {default, 0}))),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'header_pGDGameOverDialog', undefined),
    allbinary_java:init_field(This, 'highScore_pGDGameOverDialog', undefined),
    allbinary_java:init_field(This, 'retry_pGDGameOverDialog', undefined),
    allbinary_java:init_field(This, 'maximum_pGDGameOverDialog', 0),
    allbinary_java:init_field(This, 'bounds_pGDGameOverDialog', undefined),
    allbinary_java:init_field(This, 'ready_pGDGameOverDialog', false),
    erlang:put({This,'scoreLabel_pGDGameOverDialog'}, ""),
    erlang:put({This,'challenge_pGDGameOverDialog'}, ""),
    ok.

'$fields'() -> ['header_pGDGameOverDialog', 'highScore_pGDGameOverDialog', 'retry_pGDGameOverDialog', 'maximum_pGDGameOverDialog', 'bounds_pGDGameOverDialog', 'ready_pGDGameOverDialog', 'scoreLabel_pGDGameOverDialog', 'challenge_pGDGameOverDialog'].


new(Header, HighScore, Retry, Maximum, Bounds) when (is_list(Header) orelse Header =:= undefined), (is_list(HighScore) orelse HighScore =:= undefined), (is_list(Retry) orelse Retry =:= undefined), is_integer(Maximum), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Header, HighScore, Retry, Maximum, Bounds),
    This.

'$init'(This, Header, HighScore, Retry, Maximum, Bounds) when (is_list(Header) orelse Header =:= undefined), (is_list(HighScore) orelse HighScore =:= undefined), (is_list(Retry) orelse Retry =:= undefined), is_integer(Maximum), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, 'header_pGDGameOverDialog'}, Header),
        allbinary_java:rput({This, 'highScore_pGDGameOverDialog'}, HighScore),
        allbinary_java:rput({This, 'retry_pGDGameOverDialog'}, Retry),
        erlang:put({This, 'maximum_pGDGameOverDialog'}, Maximum),
        allbinary_java:took({This, 'bounds_pGDGameOverDialog'}, Bounds).

reset(This) ->
        erlang:put({This, 'ready_pGDGameOverDialog'}, false).

setScore(This, Score) when is_integer(Score) ->
        allbinary_java:rput({This, 'scoreLabel_pGDGameOverDialog'}, allbinary_java:string_concat([allbinary_java:string_concat(["You got ", Score]), " points!"])),
        allbinary_java:rput({This, 'challenge_pGDGameOverDialog'}, case (Score < erlang:get({This, 'maximum_pGDGameOverDialog'})) of true -> allbinary_java:string_concat([allbinary_java:string_concat(["Can you get ", erlang:get({This, 'maximum_pGDGameOverDialog'})]), " points?"]); false -> erlang:get({This, 'highScore_pGDGameOverDialog'}) end),
        erlang:put({This, 'ready_pGDGameOverDialog'}, true).

retryClicked(This, State, Layer) ->
        ((erlang:get({This, 'ready_pGDGameOverDialog'}) andalso (erlang:get({Layer, '$class'})):isVisible(Layer)) andalso (begin erlang:erase({'$out_array', 'titleHit', 2, 2}), erlang:put({'$out_array_taking', 'titleHit', 2, 2}, true), OutArrayCall_N66594 = (erlang:get({State, '$class'})):titleHit(State, Layer, allbinary_java:handout({This, 'bounds_pGDGameOverDialog'})), erlang:erase({'$out_array_taking', 'titleHit', 2, 2}), case erlang:erase({'$out_array', 'titleHit', 2, 2}) of undefined -> ok; OutArray_N66619 -> allbinary_java:out_array_back({This, 'bounds_pGDGameOverDialog'}, OutArray_N66619) end, OutArrayCall_N66594 end =:= 0)).

paint(This, Graphics, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        try
        case (((((not erlang:get({This, 'ready_pGDGameOverDialog'})) orelse (Width =< 0)) orelse (Height =< 0)) orelse (array:get(0, erlang:get({This, 'bounds_pGDGameOverDialog'})) =< 0)) orelse (array:get(1, erlang:get({This, 'bounds_pGDGameOverDialog'})) =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        Color = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        try
            Center = (((X + (Width div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            'GDSettingsDialog':box(Graphics, X, Y, Width, Height, 16#20213b),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), erlang:max(12, (Height div 11)))),
            'GDSettingsDialog':center(Graphics, erlang:get({This, 'header_pGDGameOverDialog'}), Center, (((Y + (Height div 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), erlang:max(10, (Height div 16)))),
            'GDSettingsDialog':center(Graphics, erlang:get({This, 'scoreLabel_pGDGameOverDialog'}), Center, (((Y + ((((Height * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            'GDSettingsDialog':center(Graphics, erlang:get({This, 'challenge_pGDGameOverDialog'}), Center, (((Y + ((((Height * 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Left = (((X + ((((array:get(2, erlang:get({This, 'bounds_pGDGameOverDialog'})) * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div array:get(0, erlang:get({This, 'bounds_pGDGameOverDialog'})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Top = (((Y + ((((array:get(3, erlang:get({This, 'bounds_pGDGameOverDialog'})) * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div array:get(1, erlang:get({This, 'bounds_pGDGameOverDialog'})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            W = ((((((array:get(4, erlang:get({This, 'bounds_pGDGameOverDialog'})) * Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div array:get(0, erlang:get({This, 'bounds_pGDGameOverDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            H = ((((((array:get(5, erlang:get({This, 'bounds_pGDGameOverDialog'})) * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div array:get(1, erlang:get({This, 'bounds_pGDGameOverDialog'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            'GDSettingsDialog':box(Graphics, Left, Top, W, H, 16#783ac2),
            'GDSettingsDialog':center(Graphics, erlang:get({This, 'retry_pGDGameOverDialog'}), (((Left + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
        after
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Font),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, Color)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

