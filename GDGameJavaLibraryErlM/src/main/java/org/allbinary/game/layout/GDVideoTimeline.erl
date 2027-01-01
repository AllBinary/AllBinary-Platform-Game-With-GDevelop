% Generated Code Do Not Modify
% package org.allbinary.game.layout

-module('GDVideoTimeline').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDVideoTimeline':new(0, 1, 1, false, 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'frames_pGDVideoTimeline', 0),
    allbinary_java:init_field(This, 'stripSize_pGDVideoTimeline', 0),
    allbinary_java:init_field(This, 'rate_pGDVideoTimeline', 0.0),
    allbinary_java:init_field(This, 'time_pGDVideoTimeline', 0.0),
    allbinary_java:init_field(This, 'playing_pGDVideoTimeline', false),
    allbinary_java:init_field(This, 'loop_pGDVideoTimeline', false),
    allbinary_java:init_field(This, 'muted_pGDVideoTimeline', false),
    allbinary_java:init_field(This, 'toggleHeld_pGDVideoTimeline', false),
    allbinary_java:init_field(This, 'playingAtToggle_pGDVideoTimeline', false),
    allbinary_java:init_field(This, 'volume_pGDVideoTimeline', 0.0),
    ok.

'$fields'() -> ['frames_pGDVideoTimeline', 'stripSize_pGDVideoTimeline', 'rate_pGDVideoTimeline', 'time_pGDVideoTimeline', 'playing_pGDVideoTimeline', 'loop_pGDVideoTimeline', 'muted_pGDVideoTimeline', 'toggleHeld_pGDVideoTimeline', 'playingAtToggle_pGDVideoTimeline', 'volume_pGDVideoTimeline'].


new(Frames, StripSize, Rate, Loop, Volume) when is_integer(Frames), is_integer(StripSize), is_number(Rate), is_boolean(Loop), is_number(Volume) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Frames, StripSize, Rate, Loop, Volume),
    This.

'$init'(This, Frames, StripSize, Rate, Loop, Volume) when is_integer(Frames), is_integer(StripSize), is_number(Rate), is_boolean(Loop), is_number(Volume) ->
    init_fields(This),
        case (((Frames < 0) orelse (StripSize < 1)) orelse (not (Rate > 0.0))) of
            true ->
            erlang:error({'IllegalArgumentException', "Invalid video dimensions"});
            false -> ok
        end,
        erlang:put({This, 'frames_pGDVideoTimeline'}, Frames),
        erlang:put({This, 'stripSize_pGDVideoTimeline'}, StripSize),
        erlang:put({This, 'rate_pGDVideoTimeline'}, Rate),
        erlang:put({This, 'loop_pGDVideoTimeline'}, Loop),
        erlang:put({This, 'volume_pGDVideoTimeline'}, erlang:max(0, erlang:min(100, Volume))).

toggleRequested(This, Down) when is_boolean(Down) ->
        Edge = ((Down andalso (not erlang:get({This, 'toggleHeld_pGDVideoTimeline'}))) andalso (erlang:get({This, 'frames_pGDVideoTimeline'}) > 0)),
        case Edge of
            true ->
            erlang:put({This, 'playingAtToggle_pGDVideoTimeline'}, erlang:get({This, 'playing_pGDVideoTimeline'}));
            false -> ok
        end,
        erlang:put({This, 'toggleHeld_pGDVideoTimeline'}, (Down andalso (erlang:get({This, 'frames_pGDVideoTimeline'}) > 0))),
        Edge.

play(This) ->
        try
        case (erlang:get({This, 'frames_pGDVideoTimeline'}) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, 'time_pGDVideoTimeline'}) >= (erlang:get({This, '$class'})):duration(This)) of
            true ->
            erlang:put({This, 'time_pGDVideoTimeline'}, 0.0);
            false -> ok
        end,
        erlang:put({This, 'playing_pGDVideoTimeline'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

pause(This) ->
        erlang:put({This, 'playing_pGDVideoTimeline'}, false).

playing(This) ->
        erlang:get({This, 'playing_pGDVideoTimeline'}).

wasPlaying(This) ->
        erlang:get({This, 'playingAtToggle_pGDVideoTimeline'}).

looping(This) ->
        erlang:get({This, 'loop_pGDVideoTimeline'}).

muted(This) ->
        erlang:get({This, 'muted_pGDVideoTimeline'}).

loop(This, Enabled) when is_boolean(Enabled) ->
        case (erlang:get({This, 'frames_pGDVideoTimeline'}) > 0) of
            true ->
            erlang:put({This, 'loop_pGDVideoTimeline'}, Enabled);
            false -> ok
        end.

mute(This, Enabled) when is_boolean(Enabled) ->
        case (erlang:get({This, 'frames_pGDVideoTimeline'}) > 0) of
            true ->
            erlang:put({This, 'muted_pGDVideoTimeline'}, Enabled);
            false -> ok
        end.

volume(This, Value) when is_number(Value) ->
        case (erlang:get({This, 'frames_pGDVideoTimeline'}) > 0) of
            true ->
            erlang:put({This, 'volume_pGDVideoTimeline'}, erlang:max(0, erlang:min(100, Value)));
            false -> ok
        end.

volume(This) ->
        erlang:get({This, 'volume_pGDVideoTimeline'}).

duration(This) ->
        (float(erlang:get({This, 'frames_pGDVideoTimeline'})) / erlang:get({This, 'rate_pGDVideoTimeline'})).

time(This) ->
        erlang:get({This, 'time_pGDVideoTimeline'}).

seek(This, Seconds) when is_number(Seconds) ->
        case ((erlang:get({This, 'frames_pGDVideoTimeline'}) > 0) andalso (not 'Double':isNaN(Seconds))) of
            true ->
            erlang:put({This, 'time_pGDVideoTimeline'}, erlang:max(0, erlang:min((erlang:get({This, '$class'})):duration(This), Seconds)));
            false -> ok
        end.

advance(This, Milliseconds) when is_integer(Milliseconds) ->
        try
        case ((not erlang:get({This, 'playing_pGDVideoTimeline'})) orelse (Milliseconds =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'time_pGDVideoTimeline'}, (erlang:get({This, 'time_pGDVideoTimeline'}) + (float(Milliseconds) * 0.001))),
        case (erlang:get({This, 'time_pGDVideoTimeline'}) >= (erlang:get({This, '$class'})):duration(This)) of
            true ->
            case erlang:get({This, 'loop_pGDVideoTimeline'}) of
                true ->
                erlang:put({This, 'time_pGDVideoTimeline'}, (erlang:get({This, 'time_pGDVideoTimeline'}) rem (erlang:get({This, '$class'})):duration(This)));
                false ->
                erlang:put({This, 'time_pGDVideoTimeline'}, (erlang:get({This, '$class'})):duration(This)),
                erlang:put({This, 'playing_pGDVideoTimeline'}, false)
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

frame(This) ->
        erlang:max(0, erlang:min((((erlang:get({This, 'frames_pGDVideoTimeline'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), allbinary_java:d2i(((erlang:get({This, 'time_pGDVideoTimeline'}) * erlang:get({This, 'rate_pGDVideoTimeline'})))))).

strip(This) ->
        ((((erlang:get({This, '$class'})):frame(This) div erlang:get({This, 'stripSize_pGDVideoTimeline'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000).

offset(This) ->
        ((erlang:get({This, '$class'})):frame(This) rem erlang:get({This, 'stripSize_pGDVideoTimeline'})).

