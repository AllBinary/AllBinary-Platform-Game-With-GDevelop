% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDDialogueBox.GDDialogueBox_Line
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDSettingsDialog

-module('GDDialogueBox').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDDialogueBox':new(0, false, false, false, false, false, false, false, "", 0, array:new(0, {default, 0}))),
    erlang:put({?MODULE, 'WIDTH'}, 0),
    erlang:put({?MODULE, 'HEIGHT'}, 1),
    erlang:put({?MODULE, 'BODY_LEFT'}, 2),
    erlang:put({?MODULE, 'BODY_TOP'}, 3),
    erlang:put({?MODULE, 'BODY_WIDTH'}, 4),
    erlang:put({?MODULE, 'FULL_LEFT'}, 5),
    erlang:put({?MODULE, 'BUTTON_WIDTH'}, 6),
    erlang:put({?MODULE, 'BUTTON_HEIGHT'}, 7),
    erlang:put({?MODULE, 'SIDE_MARGIN'}, 8),
    erlang:put({?MODULE, 'MINIMUM_WIDTH'}, 9),
    erlang:put({?MODULE, 'GAP'}, 10),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'lines_pGDDialogueBox'}, 'ArrayList':new()),
    allbinary_java:rput({This,'ids_pGDDialogueBox'}, 'ArrayList':new()),
    allbinary_java:rput({This,'labels_pGDDialogueBox'}, 'ArrayList':new()),
    allbinary_java:rput({This,'starts_pGDDialogueBox'}, 'ArrayList':new()),
    allbinary_java:rput({This,'ends_pGDDialogueBox'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'initialSpeed_pGDDialogueBox', 0.0),
    allbinary_java:init_field(This, 'openOnAdd_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'anywhere_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'initialPause_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'escape_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'initialPortrait_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'closeAtEnd_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'controls_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'widthMode_pGDDialogueBox', undefined),
    allbinary_java:init_field(This, 'spacing_pGDDialogueBox', 0),
    allbinary_java:init_field(This, 'style_pGDDialogueBox', undefined),
    erlang:put({This,'bounds_pGDDialogueBox'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'current_pGDDialogueBox', 0),
    allbinary_java:init_field(This, 'focused_pGDDialogueBox', 0),
    allbinary_java:init_field(This, 'speed_pGDDialogueBox', 0.0),
    allbinary_java:init_field(This, 'revealed_pGDDialogueBox', 0.0),
    erlang:put({This,'priorScale_pGDDialogueBox'}, 1.0),
    allbinary_java:init_field(This, 'open_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'pause_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'portrait_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'pendingClose_pGDDialogueBox', false),
    allbinary_java:init_field(This, 'layoutDirty_pGDDialogueBox', false),
    erlang:put({This,'picked_pGDDialogueBox'}, ""),
    allbinary_java:rput({This,'inputFrame_pGDDialogueBox'}, (-1)),
    allbinary_java:rput({This,'openedFrame_pGDDialogueBox'}, (-1)),
    allbinary_java:rput({This,'pickedFrame_pGDDialogueBox'}, (-1)),
    allbinary_java:rput({This,'advancedFrame_pGDDialogueBox'}, (-1)),
    allbinary_java:rput({This,'typedFrame_pGDDialogueBox'}, (-1)),
    allbinary_java:rput({This,'finishedFrame_pGDDialogueBox'}, (-1)),
    ok.

'$fields'() -> ['lines_pGDDialogueBox', 'ids_pGDDialogueBox', 'labels_pGDDialogueBox', 'starts_pGDDialogueBox', 'ends_pGDDialogueBox', 'initialSpeed_pGDDialogueBox', 'openOnAdd_pGDDialogueBox', 'anywhere_pGDDialogueBox', 'initialPause_pGDDialogueBox', 'escape_pGDDialogueBox', 'initialPortrait_pGDDialogueBox', 'closeAtEnd_pGDDialogueBox', 'controls_pGDDialogueBox', 'widthMode_pGDDialogueBox', 'spacing_pGDDialogueBox', 'style_pGDDialogueBox', 'bounds_pGDDialogueBox', 'current_pGDDialogueBox', 'focused_pGDDialogueBox', 'speed_pGDDialogueBox', 'revealed_pGDDialogueBox', 'priorScale_pGDDialogueBox', 'open_pGDDialogueBox', 'pause_pGDDialogueBox', 'portrait_pGDDialogueBox', 'pendingClose_pGDDialogueBox', 'layoutDirty_pGDDialogueBox', 'picked_pGDDialogueBox', 'inputFrame_pGDDialogueBox', 'openedFrame_pGDDialogueBox', 'pickedFrame_pGDDialogueBox', 'advancedFrame_pGDDialogueBox', 'typedFrame_pGDDialogueBox', 'finishedFrame_pGDDialogueBox'].


new(Speed, OpenOnAdd, Anywhere, Pause, Escape, Portrait, CloseAtEnd, Controls, WidthMode, Spacing, Style) when is_number(Speed), is_boolean(OpenOnAdd), is_boolean(Anywhere), is_boolean(Pause), is_boolean(Escape), is_boolean(Portrait), is_boolean(CloseAtEnd), is_boolean(Controls), (is_list(WidthMode) orelse WidthMode =:= undefined), is_integer(Spacing), (is_tuple(Style) orelse Style =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Speed, OpenOnAdd, Anywhere, Pause, Escape, Portrait, CloseAtEnd, Controls, WidthMode, Spacing, Style),
    This.

'$init'(This, Speed, OpenOnAdd, Anywhere, Pause, Escape, Portrait, CloseAtEnd, Controls, WidthMode, Spacing, Style) when is_number(Speed), is_boolean(OpenOnAdd), is_boolean(Anywhere), is_boolean(Pause), is_boolean(Escape), is_boolean(Portrait), is_boolean(CloseAtEnd), is_boolean(Controls), (is_list(WidthMode) orelse WidthMode =:= undefined), is_integer(Spacing), (is_tuple(Style) orelse Style =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'initialSpeed_pGDDialogueBox'}, Speed),
        erlang:put({This, 'openOnAdd_pGDDialogueBox'}, OpenOnAdd),
        erlang:put({This, 'anywhere_pGDDialogueBox'}, Anywhere),
        erlang:put({This, 'initialPause_pGDDialogueBox'}, Pause),
        erlang:put({This, 'escape_pGDDialogueBox'}, Escape),
        erlang:put({This, 'initialPortrait_pGDDialogueBox'}, Portrait),
        erlang:put({This, 'closeAtEnd_pGDDialogueBox'}, CloseAtEnd),
        erlang:put({This, 'controls_pGDDialogueBox'}, Controls),
        allbinary_java:rput({This, 'widthMode_pGDDialogueBox'}, WidthMode),
        erlang:put({This, 'spacing_pGDDialogueBox'}, Spacing),
        allbinary_java:took({This, 'style_pGDDialogueBox'}, Style),
        (erlang:get({This, '$class'})):reset(This).

reset(This) ->
        (erlang:get({This, '$class'})):clear(This),
        erlang:put({This, 'open_pGDDialogueBox'}, false),
        erlang:put({This, 'pause_pGDDialogueBox'}, erlang:get({This, 'initialPause_pGDDialogueBox'})),
        erlang:put({This, 'portrait_pGDDialogueBox'}, erlang:get({This, 'initialPortrait_pGDDialogueBox'})),
        erlang:put({This, 'speed_pGDDialogueBox'}, erlang:get({This, 'initialSpeed_pGDDialogueBox'})),
        erlang:put({This, 'inputFrame_pGDDialogueBox'}, (-1)),
        erlang:put({This, 'openedFrame_pGDDialogueBox'}, (-1)),
        erlang:put({This, 'pickedFrame_pGDDialogueBox'}, (-1)),
        erlang:put({This, 'finishedFrame_pGDDialogueBox'}, (-1)),
        erlang:put({This, 'advancedFrame_pGDDialogueBox'}, (-1)),
        erlang:put({This, 'typedFrame_pGDDialogueBox'}, (-1)),
        erlang:put({This, 'picked_pGDDialogueBox'}, "").

clear(This) ->
        (fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):clear(Target_N67993) end)(erlang:get({This, 'lines_pGDDialogueBox'})),
        (fun(Target_N68016) -> (erlang:get({Target_N68016, '$class'})):clear(Target_N68016) end)(erlang:get({This, 'ids_pGDDialogueBox'})),
        (fun(Target_N68039) -> (erlang:get({Target_N68039, '$class'})):clear(Target_N68039) end)(erlang:get({This, 'labels_pGDDialogueBox'})),
        erlang:put({This, 'current_pGDDialogueBox'}, 0),
        erlang:put({This, 'focused_pGDDialogueBox'}, 0),
        erlang:put({This, 'revealed_pGDDialogueBox'}, 0.0),
        erlang:put({This, 'layoutDirty_pGDDialogueBox'}, true),
        erlang:put({This, 'bounds_pGDDialogueBox'}, array:new(0, {default, 0})).

setPause(This, State, Pause) when is_boolean(Pause) ->
        case (erlang:get({This, 'open_pGDDialogueBox'}) andalso (erlang:get({This, 'pause_pGDDialogueBox'}) =/= Pause)) of
            true ->
            case Pause of
                true ->
                erlang:put({This, 'priorScale_pGDDialogueBox'}, allbinary_java:handout({State, timeScale})),
                erlang:put({State, timeScale}, 0);
                false ->
                allbinary_java:rput({State, timeScale}, erlang:get({This, 'priorScale_pGDDialogueBox'}))
            end;
            false -> ok
        end,
        erlang:put({This, 'pause_pGDDialogueBox'}, Pause).

setPortrait(This, Portrait) when is_boolean(Portrait) ->
        erlang:put({This, 'portrait_pGDDialogueBox'}, Portrait),
        erlang:put({This, 'layoutDirty_pGDDialogueBox'}, true).

setSpeed(This, Speed) when is_number(Speed) ->
        erlang:put({This, 'speed_pGDDialogueBox'}, Speed),
        case (Speed =< 0.0) of
            true ->
            (erlang:get({This, '$class'})):skip(This);
            false -> ok
        end.

open(This, State) ->
        case ((not erlang:get({This, 'open_pGDDialogueBox'})) andalso erlang:get({This, 'pause_pGDDialogueBox'})) of
            true ->
            erlang:put({This, 'priorScale_pGDDialogueBox'}, allbinary_java:handout({State, timeScale})),
            erlang:put({State, timeScale}, 0);
            false -> ok
        end,
        erlang:put({This, 'open_pGDDialogueBox'}, true),
        erlang:put({This, 'openedFrame_pGDDialogueBox'}, (erlang:get({State, '$class'})):frameIndex(State)),
        erlang:put({This, 'inputFrame_pGDDialogueBox'}, erlang:get({This, 'openedFrame_pGDDialogueBox'})),
        erlang:put({This, 'pendingClose_pGDDialogueBox'}, false),
        erlang:put({This, 'current_pGDDialogueBox'}, 0),
        (erlang:get({This, '$class'})):loadLine(This).

close(This, State) ->
        case (erlang:get({This, 'open_pGDDialogueBox'}) andalso erlang:get({This, 'pause_pGDDialogueBox'})) of
            true ->
            allbinary_java:rput({State, timeScale}, erlang:get({This, 'priorScale_pGDDialogueBox'}));
            false -> ok
        end,
        erlang:put({This, 'open_pGDDialogueBox'}, false),
        erlang:put({This, 'pendingClose_pGDDialogueBox'}, false).

addLine(This, State, Speaker, Body, Portrait, Replace) when (is_list(Speaker) orelse Speaker =:= undefined), (is_list(Body) orelse Body =:= undefined), (is_list(Portrait) orelse Portrait =:= undefined), is_boolean(Replace) ->
        case Replace of
            true ->
            (erlang:get({This, '$class'})):clear(This);
            false -> ok
        end,
        (fun(Target_N69199) -> (erlang:get({Target_N69199, '$class'})):add(Target_N69199, 'GDDialogueBox_Line':new(Speaker, Body, Portrait)) end)(erlang:get({This, 'lines_pGDDialogueBox'})),
        erlang:put({This, 'pendingClose_pGDDialogueBox'}, false),
        case ((not erlang:get({This, 'open_pGDDialogueBox'})) andalso ((erlang:get({This, 'openOnAdd_pGDDialogueBox'}) orelse Replace))) of
            true ->
            (erlang:get({This, '$class'})):open(This, State);
            false ->
            case ((fun(Target_N69345) -> (erlang:get({Target_N69345, '$class'})):size(Target_N69345) end)(erlang:get({This, 'lines_pGDDialogueBox'})) =:= 1) of
            true ->
            (erlang:get({This, '$class'})):loadLine(This);
            false -> ok
        end
        end.

addChoice(This, Id, Label) when (is_list(Id) orelse Id =:= undefined), (is_list(Label) orelse Label =:= undefined) ->
        (fun(Target_N69566) -> (erlang:get({Target_N69566, '$class'})):add(Target_N69566, Id) end)(erlang:get({This, 'ids_pGDDialogueBox'})),
        (fun(Target_N69600) -> (erlang:get({Target_N69600, '$class'})):add(Target_N69600, Label) end)(erlang:get({This, 'labels_pGDDialogueBox'})),
        erlang:put({This, 'layoutDirty_pGDDialogueBox'}, true).

loadLine(This) ->
        erlang:put({This, 'focused_pGDDialogueBox'}, 0),
        erlang:put({This, 'revealed_pGDDialogueBox'}, 0.0),
        erlang:put({This, 'layoutDirty_pGDDialogueBox'}, true),
        case (erlang:get({This, 'speed_pGDDialogueBox'}) =< 0.0) of
            true ->
            (erlang:get({This, '$class'})):skip(This);
            false -> ok
        end.

skip(This) ->
        case (erlang:get({This, 'current_pGDDialogueBox'}) < (fun(Target_N69885) -> (erlang:get({Target_N69885, '$class'})):size(Target_N69885) end)(erlang:get({This, 'lines_pGDDialogueBox'}))) of
            true ->
            erlang:put({This, 'revealed_pGDDialogueBox'}, float((fun(Target_N69928) -> (erlang:get({Target_N69928, '$class'})):length(Target_N69928) end)(erlang:get({(fun(Target_N69942) -> (erlang:get({Target_N69942, '$class'})):get(Target_N69942, erlang:get({This, 'current_pGDDialogueBox'})) end)(erlang:get({This, 'lines_pGDDialogueBox'})), body}))));
            false -> ok
        end.

typing(This) ->
        ((erlang:get({This, 'open_pGDDialogueBox'}) andalso (erlang:get({This, 'current_pGDDialogueBox'}) < (fun(Target_N70037) -> (erlang:get({Target_N70037, '$class'})):size(Target_N70037) end)(erlang:get({This, 'lines_pGDDialogueBox'})))) andalso (erlang:get({This, 'revealed_pGDDialogueBox'}) < float((fun(Target_N70073) -> (erlang:get({Target_N70073, '$class'})):length(Target_N70073) end)(erlang:get({(fun(Target_N70087) -> (erlang:get({Target_N70087, '$class'})):get(Target_N70087, erlang:get({This, 'current_pGDDialogueBox'})) end)(erlang:get({This, 'lines_pGDDialogueBox'})), body}))))).

waiting(This) ->
        (((erlang:get({This, 'open_pGDDialogueBox'}) andalso (not (erlang:get({This, '$class'})):typing(This))) andalso ((((erlang:get({This, 'current_pGDDialogueBox'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =:= (fun(Target_N70211) -> (erlang:get({Target_N70211, '$class'})):size(Target_N70211) end)(erlang:get({This, 'lines_pGDDialogueBox'})))) andalso (not (fun(Target_N70236) -> (erlang:get({Target_N70236, '$class'})):isEmpty(Target_N70236) end)(erlang:get({This, 'ids_pGDDialogueBox'})))).

isOpen(This) ->
        erlang:get({This, 'open_pGDDialogueBox'}).

finished(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'finishedFrame_pGDDialogueBox'}) =:= Frame).

advanced(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'advancedFrame_pGDDialogueBox'}) =:= Frame).

typed(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'typedFrame_pGDDialogueBox'}) =:= Frame).

chose(This, Frame) when is_integer(Frame) ->
        (erlang:get({This, 'pickedFrame_pGDDialogueBox'}) =:= Frame).

picked(This, Frame) when is_integer(Frame) ->
        case (erlang:get({This, '$class'})):chose(This, Frame) of true -> erlang:get({This, 'picked_pGDDialogueBox'}); false -> "" end.

focusedChoice(This) ->
        case (erlang:get({This, '$class'})):waiting(This) of true -> (fun(Target_N70703) -> (erlang:get({Target_N70703, '$class'})):get(Target_N70703, erlang:get({This, 'focused_pGDDialogueBox'})) end)(erlang:get({This, 'ids_pGDDialogueBox'})); false -> "" end.

speaker(This) ->
        case (fun(Target_N70767) -> (erlang:get({Target_N70767, '$class'})):isEmpty(Target_N70767) end)(erlang:get({This, 'lines_pGDDialogueBox'})) of true -> ""; false -> erlang:get({(fun(Target_N70793) -> (erlang:get({Target_N70793, '$class'})):get(Target_N70793, erlang:get({This, 'current_pGDDialogueBox'})) end)(erlang:get({This, 'lines_pGDDialogueBox'})), speaker}) end.

portrait(This) ->
        case (fun(Target_N70862) -> (erlang:get({Target_N70862, '$class'})):isEmpty(Target_N70862) end)(erlang:get({This, 'lines_pGDDialogueBox'})) of true -> ""; false -> erlang:get({(fun(Target_N70888) -> (erlang:get({Target_N70888, '$class'})):get(Target_N70888, erlang:get({This, 'current_pGDDialogueBox'})) end)(erlang:get({This, 'lines_pGDDialogueBox'})), portrait}) end.

lineIndex(This) ->
        erlang:get({This, 'current_pGDDialogueBox'}).

lineCount(This) ->
        (fun(Target_N70988) -> (erlang:get({Target_N70988, '$class'})):size(Target_N70988) end)(erlang:get({This, 'lines_pGDDialogueBox'})).

advance(This, State) ->
        try
        case ((not erlang:get({This, 'open_pGDDialogueBox'})) orelse (fun(Target_N71050) -> (erlang:get({Target_N71050, '$class'})):isEmpty(Target_N71050) end)(erlang:get({This, 'lines_pGDDialogueBox'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, '$class'})):typing(This) of
            true ->
            (erlang:get({This, '$class'})):skip(This);
            false ->
            case (erlang:get({This, '$class'})):waiting(This) of
            true ->
            allbinary_java:rput({This, 'picked_pGDDialogueBox'}, (fun(Target_N71364) -> (erlang:get({Target_N71364, '$class'})):get(Target_N71364, erlang:get({This, 'focused_pGDDialogueBox'})) end)(erlang:get({This, 'ids_pGDDialogueBox'}))),
            erlang:put({This, 'pickedFrame_pGDDialogueBox'}, (erlang:get({State, '$class'})):frameIndex(State)),
            (erlang:get({This, '$class'})):clear(This),
            erlang:put({This, 'pendingClose_pGDDialogueBox'}, erlang:get({This, 'closeAtEnd_pGDDialogueBox'}));
            false ->
            case ((((erlang:get({This, 'current_pGDDialogueBox'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < (fun(Target_N71136) -> (erlang:get({Target_N71136, '$class'})):size(Target_N71136) end)(erlang:get({This, 'lines_pGDDialogueBox'}))) of
            true ->
            erlang:put({This, 'current_pGDDialogueBox'}, ((erlang:get({This, 'current_pGDDialogueBox'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({This, 'advancedFrame_pGDDialogueBox'}, (erlang:get({State, '$class'})):frameIndex(State)),
            (erlang:get({This, '$class'})):loadLine(This);
            false ->
            erlang:put({This, 'finishedFrame_pGDDialogueBox'}, (erlang:get({State, '$class'})):frameIndex(State)),
            (erlang:get({This, '$class'})):clear(This),
            case erlang:get({This, 'closeAtEnd_pGDDialogueBox'}) of
                true ->
                (erlang:get({This, '$class'})):close(This, State);
                false -> ok
            end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

input(This, State, Layer) ->
        try
        Frame = (erlang:get({State, '$class'})):frameIndex(State),
        case ((not erlang:get({This, 'open_pGDDialogueBox'})) orelse (erlang:get({This, 'inputFrame_pGDDialogueBox'}) =:= Frame)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'inputFrame_pGDDialogueBox'}, Frame),
        case erlang:get({This, 'pendingClose_pGDDialogueBox'}) of
            true ->
            (erlang:get({This, '$class'})):close(This, State),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, '$class'})):typing(This) of
            true ->
            Before = allbinary_java:d2i(erlang:get({This, 'revealed_pGDDialogueBox'})),
            erlang:put({This, 'revealed_pGDDialogueBox'}, erlang:min((fun(Target_N71839) -> (erlang:get({Target_N71839, '$class'})):length(Target_N71839) end)(erlang:get({(fun(Target_N71853) -> (erlang:get({Target_N71853, '$class'})):get(Target_N71853, erlang:get({This, 'current_pGDDialogueBox'})) end)(erlang:get({This, 'lines_pGDDialogueBox'})), body})), (erlang:get({This, 'revealed_pGDDialogueBox'}) + (erlang:get({This, 'speed_pGDDialogueBox'}) * erlang:get({State, dialogueDelta}))))),
            case (allbinary_java:d2i(erlang:get({This, 'revealed_pGDDialogueBox'})) > Before) of
                true ->
                erlang:put({This, 'typedFrame_pGDDialogueBox'}, Frame);
                false -> ok
            end;
            false -> ok
        end,
        case ((((not erlang:get({This, 'controls_pGDDialogueBox'})) orelse (not (erlang:get({Layer, '$class'})):isVisible(Layer))) orelse (not (erlang:get({State, '$class'})):layerVisible(State, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName})))) orelse ((((Frame - erlang:get({This, 'openedFrame_pGDDialogueBox'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) < 2)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, 'escape_pGDDialogueBox'}) andalso (erlang:get({State, '$class'})):justPressed(State, "Escape")) of
            true ->
            (erlang:get({This, '$class'})):close(This, State),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, '$class'})):waiting(This) of
            true ->
            case (array:size(erlang:get({This, 'bounds_pGDDialogueBox'})) =/= (((2 + (4 * (fun(Target_N72399) -> (erlang:get({Target_N72399, '$class'})):size(Target_N72399) end)(erlang:get({This, 'ids_pGDDialogueBox'})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
                true ->
                (erlang:get({This, '$class'})):choiceBounds(This, (erlang:get({Layer, '$class'})):getYP(Layer), array:new(0, {default, 0}));
                false -> ok
            end,
            Hit = begin erlang:erase({'$out_array', 'titleHit', 2, 2}), erlang:put({'$out_array_taking', 'titleHit', 2, 2}, true), OutArrayCall_N72500 = (erlang:get({State, '$class'})):titleHit(State, Layer, allbinary_java:handout({This, 'bounds_pGDDialogueBox'})), erlang:erase({'$out_array_taking', 'titleHit', 2, 2}), case erlang:erase({'$out_array', 'titleHit', 2, 2}) of undefined -> ok; OutArray_N72525 -> allbinary_java:out_array_back({This, 'bounds_pGDDialogueBox'}, OutArray_N72525) end, OutArrayCall_N72500 end,
            case (Hit >= 0) of
                true ->
                erlang:put({This, 'focused_pGDDialogueBox'}, Hit),
                (erlang:get({This, '$class'})):advance(This, State),
                throw({'$return', ok});
                false -> ok
            end,
            case ((erlang:get({State, '$class'})):justPressed(State, "Up") orelse (erlang:get({State, '$class'})):justPressed(State, "w")) of
                true ->
                erlang:put({This, 'focused_pGDDialogueBox'}, ((((((erlang:get({This, 'focused_pGDDialogueBox'}) + (fun(Target_N72868) -> (erlang:get({Target_N72868, '$class'})):size(Target_N72868) end)(erlang:get({This, 'ids_pGDDialogueBox'}))) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem (fun(Target_N72894) -> (erlang:get({Target_N72894, '$class'})):size(Target_N72894) end)(erlang:get({This, 'ids_pGDDialogueBox'}))));
                false ->
                case ((erlang:get({State, '$class'})):justPressed(State, "Down") orelse (erlang:get({State, '$class'})):justPressed(State, "s")) of
                true ->
                erlang:put({This, 'focused_pGDDialogueBox'}, (((((erlang:get({This, 'focused_pGDDialogueBox'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem (fun(Target_N72794) -> (erlang:get({Target_N72794, '$class'})):size(Target_N72794) end)(erlang:get({This, 'ids_pGDDialogueBox'}))));
                false -> ok
            end
            end;
            false ->
            case case erlang:get({This, 'anywhere_pGDDialogueBox'}) of true -> (erlang:get({State, '$class'})):hasDialogueClick(State); false -> (erlang:get({State, '$class'})):clicked(State, Layer) end of
            true ->
            (erlang:get({This, '$class'})):advance(This, State),
            throw({'$return', ok});
            false -> ok
        end
        end,
        case ((erlang:get({State, '$class'})):justPressed(State, "Space") orelse (erlang:get({State, '$class'})):justPressed(State, "Return")) of
            true ->
            (erlang:get({This, '$class'})):advance(This, State);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

choiceBounds(This, OriginY, Measured) when is_integer(OriginY), (is_tuple(Measured) orelse Measured =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73489'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73489'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73489', shape}, {local, ?MODULE, 'N73489', widest}, {local, ?MODULE, 'N73489', w}]] end,
        try
        Width = array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'WIDTH')), erlang:get({This, 'style_pGDDialogueBox'})),
        Height = array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'HEIGHT')), erlang:get({This, 'style_pGDDialogueBox'})),
        Margin = array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'SIDE_MARGIN')), erlang:get({This, 'style_pGDDialogueBox'})),
        H = array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BUTTON_HEIGHT')), erlang:get({This, 'style_pGDDialogueBox'})),
        Stack = (((((fun(Target_N73767) -> (erlang:get({Target_N73767, '$class'})):size(Target_N73767) end)(erlang:get({This, 'ids_pGDDialogueBox'})) * ((H + erlang:get({This, 'spacing_pGDDialogueBox'})))) - erlang:get({This, 'spacing_pGDDialogueBox'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Gap = array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'GAP')), erlang:get({This, 'style_pGDDialogueBox'})),
        Top = case (OriginY >= ((((Stack + Gap) + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of true -> ((((((-Stack) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - Gap) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> (((Height + Gap) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        erlang:put({local, ?MODULE, 'N73489', shape}, array:new((((2 + (4 * (fun(Target_N74070) -> (erlang:get({Target_N74070, '$class'})):size(Target_N74070) end)(erlang:get({This, 'ids_pGDDialogueBox'})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        OutWriterOld_N74114 = erlang:get({local, ?MODULE, 'N73489', shape}),
            erlang:put({local, ?MODULE, 'N73489', shape}, array:set(0, Width, erlang:get({local, ?MODULE, 'N73489', shape}))), allbinary_java:publish_array_update(OutWriterOld_N74114, erlang:get({local, ?MODULE, 'N73489', shape}), {local, ?MODULE, 'N73489', shape}),
        OutWriterOld_N74147 = erlang:get({local, ?MODULE, 'N73489', shape}),
            erlang:put({local, ?MODULE, 'N73489', shape}, array:set(1, Height, erlang:get({local, ?MODULE, 'N73489', shape}))), allbinary_java:publish_array_update(OutWriterOld_N74147, erlang:get({local, ?MODULE, 'N73489', shape}), {local, ?MODULE, 'N73489', shape}),
        erlang:put({local, ?MODULE, 'N73489', widest}, 0),
        lists:foreach(fun(Label) ->
            erlang:put({local, ?MODULE, 'N73489', widest}, erlang:max(erlang:get({local, ?MODULE, 'N73489', widest}), Label))
        end, allbinary_java:for_each_list(Measured)),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N73489', w}, array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BUTTON_WIDTH')), erlang:get({This, 'style_pGDDialogueBox'}))),
            case ((I < array:size(Measured)) andalso lists:prefix("Fit to", erlang:get({This, 'widthMode_pGDDialogueBox'}))) of
                true ->
                Text = case (erlang:get({This, 'widthMode_pGDDialogueBox'}) =:= "Fit to each label") of true -> array:get(I, Measured); false -> erlang:get({local, ?MODULE, 'N73489', widest}) end,
                erlang:put({local, ?MODULE, 'N73489', w}, erlang:min((((Width - (2 * Margin)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:max(array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'MINIMUM_WIDTH')), erlang:get({This, 'style_pGDDialogueBox'})), (((Text + H) + 16#80000000) band 16#FFFFFFFF - 16#80000000))));
                false -> ok
            end,
            Start = (((2 + (I * 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            OutWriterOld_N74718 = erlang:get({local, ?MODULE, 'N73489', shape}),
            erlang:put({local, ?MODULE, 'N73489', shape}, array:set(Start, ((((Width - Margin) - erlang:get({local, ?MODULE, 'N73489', w})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N73489', shape}))), allbinary_java:publish_array_update(OutWriterOld_N74718, erlang:get({local, ?MODULE, 'N73489', shape}), {local, ?MODULE, 'N73489', shape}),
            OutWriterOld_N74781 = erlang:get({local, ?MODULE, 'N73489', shape}),
            erlang:put({local, ?MODULE, 'N73489', shape}, array:set((((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (I * ((H + erlang:get({This, 'spacing_pGDDialogueBox'}))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N73489', shape}))), allbinary_java:publish_array_update(OutWriterOld_N74781, erlang:get({local, ?MODULE, 'N73489', shape}), {local, ?MODULE, 'N73489', shape}),
            OutWriterOld_N74873 = erlang:get({local, ?MODULE, 'N73489', shape}),
            erlang:put({local, ?MODULE, 'N73489', shape}, array:set((((Start + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N73489', w}), erlang:get({local, ?MODULE, 'N73489', shape}))), allbinary_java:publish_array_update(OutWriterOld_N74873, erlang:get({local, ?MODULE, 'N73489', shape}), {local, ?MODULE, 'N73489', shape}),
            OutWriterOld_N74919 = erlang:get({local, ?MODULE, 'N73489', shape}),
            erlang:put({local, ?MODULE, 'N73489', shape}, array:set((((Start + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), H, erlang:get({local, ?MODULE, 'N73489', shape}))), allbinary_java:publish_array_update(OutWriterOld_N74919, erlang:get({local, ?MODULE, 'N73489', shape}), {local, ?MODULE, 'N73489', shape})
        end, allbinary_java:seq(0, (fun(Target_N74976) -> (erlang:get({Target_N74976, '$class'})):size(Target_N74976) end)(erlang:get({This, 'ids_pGDDialogueBox'})) - 1)),
        allbinary_java:took({This, 'bounds_pGDDialogueBox'}, allbinary_java:handout({local, ?MODULE, 'N73489', shape}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73489'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

layoutBodyText(This, Text, Font, Width) when (is_list(Text) orelse Text =:= undefined), is_integer(Width) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N75132'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N75132'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N75132', first}, {local, ?MODULE, 'N75132', 'end'}, {local, ?MODULE, 'N75132', space}]] end,
        try
        (fun(Target_N75143) -> (erlang:get({Target_N75143, '$class'})):clear(Target_N75143) end)(erlang:get({This, 'starts_pGDDialogueBox'})),
        (fun(Target_N75166) -> (erlang:get({Target_N75166, '$class'})):clear(Target_N75166) end)(erlang:get({This, 'ends_pGDDialogueBox'})),
        erlang:put({local, ?MODULE, 'N75132', first}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N75132', first}) < (erlang:get({Text, '$class'})):length(Text)) of true ->
            erlang:put({local, ?MODULE, 'N75132', 'end'}, erlang:get({local, ?MODULE, 'N75132', first})),
            erlang:put({local, ?MODULE, 'N75132', space}, (-1)),
            try (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N75132', 'end'}) < (erlang:get({Text, '$class'})):length(Text)) andalso ((erlang:get({Text, '$class'})):charAt(Text, erlang:get({local, ?MODULE, 'N75132', 'end'})) =/= $\n)) of true ->
                case ((erlang:get({local, ?MODULE, 'N75132', 'end'}) > erlang:get({local, ?MODULE, 'N75132', first})) andalso ((erlang:get({Font, '$class'})):stringWidth(Font, (erlang:get({Text, '$class'})):substring(Text, erlang:get({local, ?MODULE, 'N75132', first}), (((erlang:get({local, ?MODULE, 'N75132', 'end'}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) > Width)) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                case ((erlang:get({Text, '$class'})):charAt(Text, erlang:get({local, ?MODULE, 'N75132', 'end'})) =:= $\s) of
                    true ->
                    erlang:put({local, ?MODULE, 'N75132', space}, erlang:get({local, ?MODULE, 'N75132', 'end'}));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N75132', 'end'}, ((erlang:get({local, ?MODULE, 'N75132', 'end'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end,
            case (((erlang:get({local, ?MODULE, 'N75132', 'end'}) < (erlang:get({Text, '$class'})):length(Text)) andalso ((erlang:get({Text, '$class'})):charAt(Text, erlang:get({local, ?MODULE, 'N75132', 'end'})) =/= $\n)) andalso (erlang:get({local, ?MODULE, 'N75132', space}) > erlang:get({local, ?MODULE, 'N75132', first}))) of
                true ->
                erlang:put({local, ?MODULE, 'N75132', 'end'}, erlang:get({local, ?MODULE, 'N75132', space}));
                false -> ok
            end,
            (fun(Target_N75705) -> (erlang:get({Target_N75705, '$class'})):add(Target_N75705, erlang:get({local, ?MODULE, 'N75132', first})) end)(erlang:get({This, 'starts_pGDDialogueBox'})),
            (fun(Target_N75739) -> (erlang:get({Target_N75739, '$class'})):add(Target_N75739, erlang:get({local, ?MODULE, 'N75132', 'end'})) end)(erlang:get({This, 'ends_pGDDialogueBox'})),
            erlang:put({local, ?MODULE, 'N75132', first}, erlang:get({local, ?MODULE, 'N75132', 'end'})),
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N75132', first}) < (erlang:get({Text, '$class'})):length(Text)) andalso ((erlang:get({Text, '$class'})):charAt(Text, erlang:get({local, ?MODULE, 'N75132', first})) =:= $\s)) of true ->
                erlang:put({local, ?MODULE, 'N75132', first}, ((erlang:get({local, ?MODULE, 'N75132', first}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                Loop();
            false -> ok end end)(),
            case ((erlang:get({local, ?MODULE, 'N75132', first}) < (erlang:get({Text, '$class'})):length(Text)) andalso ((erlang:get({Text, '$class'})):charAt(Text, erlang:get({local, ?MODULE, 'N75132', first})) =:= $\n)) of
                true ->
                erlang:put({local, ?MODULE, 'N75132', first}, ((erlang:get({local, ?MODULE, 'N75132', first}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N75132'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

paint(This, Graphics, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N76116'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N76116'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N76116', widths}, {local, ?MODULE, 'N76116', start}, {local, ?MODULE, 'N76116', start}]] end,
        try
        try
        case ((((not erlang:get({This, 'open_pGDDialogueBox'})) orelse (fun(Target_N76155) -> (erlang:get({Target_N76155, '$class'})):isEmpty(Target_N76155) end)(erlang:get({This, 'lines_pGDDialogueBox'}))) orelse (Width =< 0)) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Line = (fun(Target_N76240) -> (erlang:get({Target_N76240, '$class'})):get(Target_N76240, erlang:get({This, 'current_pGDDialogueBox'})) end)(erlang:get({This, 'lines_pGDDialogueBox'})),
        Previous = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        Color = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        Sx = (float(Width) / float(array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'WIDTH')), erlang:get({This, 'style_pGDDialogueBox'})))),
        Sy = (float(Height) / float(array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'HEIGHT')), erlang:get({This, 'style_pGDDialogueBox'})))),
        HasPortrait = ((erlang:get({This, 'portrait_pGDDialogueBox'}) andalso (not (fun(Target_N76592) -> (erlang:get({Target_N76592, '$class'})):isEmpty(Target_N76592) end)(erlang:get({Line, portrait})))) andalso (array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'FULL_LEFT')), erlang:get({This, 'style_pGDDialogueBox'})) < array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BODY_LEFT')), erlang:get({This, 'style_pGDDialogueBox'})))),
        Left = case HasPortrait of true -> array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BODY_LEFT')), erlang:get({This, 'style_pGDDialogueBox'})); false -> array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'FULL_LEFT')), erlang:get({This, 'style_pGDDialogueBox'})) end,
        TextWidth = erlang:max(1, allbinary_java:d2i(((float((((((array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BODY_WIDTH')), erlang:get({This, 'style_pGDDialogueBox'})) + array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BODY_LEFT')), erlang:get({This, 'style_pGDDialogueBox'}))) - Left) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Sx)))),
        Top = (((Y + allbinary_java:d2i(((float(array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'BODY_TOP')), erlang:get({This, 'style_pGDDialogueBox'}))) * Sy)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Accent = case (array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'WIDTH')), erlang:get({This, 'style_pGDDialogueBox'})) > 800) of true -> 16#296451; false -> 16#246181 end,
        try
            Normal = 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), erlang:max(10, (Height div 11))),
            Bold = 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), erlang:max(10, (Height div 11))),
            case erlang:get({This, 'layoutDirty_pGDDialogueBox'}) of
                true ->
                (erlang:get({This, '$class'})):layoutBodyText(This, erlang:get({Line, body}), Normal, TextWidth),
                erlang:put({local, ?MODULE, 'N76116', widths}, array:new((fun(Target_N77579) -> (erlang:get({Target_N77579, '$class'})):size(Target_N77579) end)(erlang:get({This, 'labels_pGDDialogueBox'})), {default, 0})),
                lists:foreach(fun(I) ->
                    OutWriterOld_N77629 = erlang:get({local, ?MODULE, 'N76116', widths}),
            erlang:put({local, ?MODULE, 'N76116', widths}, array:set(I, trunc(erlang:ceil(((erlang:get({Bold, '$class'})):stringWidth(Bold, (fun(Target_N77694) -> (erlang:get({Target_N77694, '$class'})):get(Target_N77694, I) end)(erlang:get({This, 'labels_pGDDialogueBox'}))) / Sx))), erlang:get({local, ?MODULE, 'N76116', widths}))), allbinary_java:publish_array_update(OutWriterOld_N77629, erlang:get({local, ?MODULE, 'N76116', widths}), {local, ?MODULE, 'N76116', widths})
                end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N76116', widths})) - 1)),
                (erlang:get({This, '$class'})):choiceBounds(This, allbinary_java:d2i(((float(Y) / Sy))), allbinary_java:handout({local, ?MODULE, 'N76116', widths})),
                erlang:put({This, 'layoutDirty_pGDDialogueBox'}, false);
                false -> ok
            end,
            'GDSettingsDialog':box(Graphics, X, (((Y + (Height div 8)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Width, ((((Height * 7) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 8), Accent),
            'GDSettingsDialog':box(Graphics, (((X + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + (Height div 8)) + 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Width - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((((((Height * 7) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 8) - 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#162338),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Bold),
            case (not (fun(Target_N78196) -> (erlang:get({Target_N78196, '$class'})):isEmpty(Target_N78196) end)(erlang:get({Line, speaker}))) of
                true ->
                Plate = erlang:min(((((Width * 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5), erlang:max((Width div 4), ((erlang:get({Bold, '$class'})):stringWidth(Bold, erlang:get({Line, speaker})) + 40))),
                'GDSettingsDialog':box(Graphics, (((X + (Width div 16)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Y, Plate, (Height div 4), Accent),
                'GDSettingsDialog':center(Graphics, erlang:get({Line, speaker}), ((((X + (Width div 16)) + (Plate div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (Height div 8)) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            case HasPortrait of
                true ->
                Inset = (((X + allbinary_java:d2i(((float(array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'FULL_LEFT')), erlang:get({This, 'style_pGDDialogueBox'}))) * Sx)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Size = (((allbinary_java:d2i(((float(((((Left - array:get(erlang:get(allbinary_java:static_key('GDDialogueBox', 'FULL_LEFT')), erlang:get({This, 'style_pGDDialogueBox'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Sx))) - 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                'GDSettingsDialog':box(Graphics, Inset, Top, Size, Size, Accent),
                'GDSettingsDialog':center(Graphics, erlang:get({Line, portrait}), (((Inset + (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (Size div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Normal),
            lists:foreach(fun(I) ->
                try
                erlang:put({local, ?MODULE, 'N76116', start}, (fun(Target_N79080) -> (erlang:get({Target_N79080, '$class'})):get(Target_N79080, I) end)(erlang:get({This, 'starts_pGDDialogueBox'}))),
                End = erlang:min((fun(Target_N79157) -> (erlang:get({Target_N79157, '$class'})):get(Target_N79157, I) end)(erlang:get({This, 'ends_pGDDialogueBox'})), allbinary_java:d2i(erlang:get({This, 'revealed_pGDDialogueBox'}))),
                case (End =< erlang:get({local, ?MODULE, 'N76116', start})) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                'GDSettingsDialog':text(Graphics, (fun(Target_N79283) -> (erlang:get({Target_N79283, '$class'})):substring(Target_N79283, erlang:get({local, ?MODULE, 'N76116', start}), End) end)(erlang:get({Line, body})), (((X + allbinary_java:d2i(((float(Left) * Sx)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((Top + (I * (erlang:get({Normal, '$class'})):getHeight(Normal))) + allbinary_java:divide((erlang:get({Normal, '$class'})):getHeight(Normal), 2)), 16#ffffff)
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (fun(Target_N79465) -> (erlang:get({Target_N79465, '$class'})):size(Target_N79465) end)(erlang:get({This, 'starts_pGDDialogueBox'})) - 1)),
            case (erlang:get({This, '$class'})):waiting(This) of
                true ->
                (erlang:get({Graphics, '$class'})):setFont(Graphics, Bold),
                lists:foreach(fun(I) ->
                    erlang:put({local, ?MODULE, 'N76116', start}, (((2 + (4 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    Bx = (((X + allbinary_java:d2i(((float(array:get(erlang:get({local, ?MODULE, 'N76116', start}), erlang:get({This, 'bounds_pGDDialogueBox'}))) * Sx)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    By = (((Y + allbinary_java:d2i(((float(array:get((((erlang:get({local, ?MODULE, 'N76116', start}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDDialogueBox'}))) * Sy)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    W = allbinary_java:d2i(((float(array:get((((erlang:get({local, ?MODULE, 'N76116', start}) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDDialogueBox'}))) * Sx))),
                    H = allbinary_java:d2i(((float(array:get((((erlang:get({local, ?MODULE, 'N76116', start}) + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDDialogueBox'}))) * Sy))),
                    'GDSettingsDialog':box(Graphics, Bx, By, W, H, case (I =:= erlang:get({This, 'focused_pGDDialogueBox'})) of true -> 16#8c5b26; false -> Accent end),
                    'GDSettingsDialog':center(Graphics, (fun(Target_N80264) -> (erlang:get({Target_N80264, '$class'})):get(Target_N80264, I) end)(erlang:get({This, 'labels_pGDDialogueBox'})), (((Bx + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((By + (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))
                end, allbinary_java:seq(0, (fun(Target_N80371) -> (erlang:get({Target_N80371, '$class'})):size(Target_N80371) end)(erlang:get({This, 'ids_pGDDialogueBox'})) - 1));
                false ->
                case (not (erlang:get({This, '$class'})):typing(This)) of
                true ->
                'GDSettingsDialog':text(Graphics, ">", ((((X + Width) - 46) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Y + Height) - 34) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 16#ffdc84);
                false -> ok
            end
            end
        after
            (erlang:get({Graphics, '$class'})):setFont(Graphics, Previous),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, Color)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N76116'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

