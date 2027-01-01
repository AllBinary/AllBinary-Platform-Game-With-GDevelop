% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDWeaponHud.GDWeaponHud_Slot
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDSettingsDialog

-module('GDWeaponHud').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDWeaponHud':new(0, 0, false)),
    erlang:put({?MODULE, 'PANEL'}, 16#142231),
    erlang:put({?MODULE, 'TEXT'}, 16#f3f6ff),
    erlang:put({?MODULE, 'ACTIVE'}, 16#52dcff),
    erlang:put({?MODULE, 'LOW'}, 16#ff9455),
    erlang:put({?MODULE, 'DISABLED'}, 16#405063),
    erlang:put({?MODULE, 'FLASH_MILLIS'}, 120),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'slots_pGDWeaponHud'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'hotkeys_pGDWeaponHud', false),
    allbinary_java:init_field(This, 'width_pGDWeaponHud', 0),
    allbinary_java:init_field(This, 'height_pGDWeaponHud', 0),
    erlang:put({This,'bounds_pGDWeaponHud'}, array:new(2, {default, 0})),
    allbinary_java:init_field(This, 'selected_pGDWeaponHud', 0),
    allbinary_java:rput({This,'changedFrame_pGDWeaponHud'}, (-1)),
    allbinary_java:rput({This,'lastInput_pGDWeaponHud'}, (-1)),
    allbinary_java:init_field(This, 'flashUntil_pGDWeaponHud', 0),
    allbinary_java:init_field(This, 'flashColor_pGDWeaponHud', 0),
    allbinary_java:init_field(This, 'remaining_pGDWeaponHud', 0.0),
    allbinary_java:init_field(This, 'duration_pGDWeaponHud', 0.0),
    ok.

'$fields'() -> ['slots_pGDWeaponHud', 'hotkeys_pGDWeaponHud', 'width_pGDWeaponHud', 'height_pGDWeaponHud', 'bounds_pGDWeaponHud', 'selected_pGDWeaponHud', 'changedFrame_pGDWeaponHud', 'lastInput_pGDWeaponHud', 'flashUntil_pGDWeaponHud', 'flashColor_pGDWeaponHud', 'remaining_pGDWeaponHud', 'duration_pGDWeaponHud'].


new(Width, Height, Hotkeys) when is_integer(Width), is_integer(Height), is_boolean(Hotkeys) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height, Hotkeys),
    This.

'$init'(This, Width, Height, Hotkeys) when is_integer(Width), is_integer(Height), is_boolean(Hotkeys) ->
    init_fields(This),
        erlang:put({This, 'width_pGDWeaponHud'}, Width),
        erlang:put({This, 'height_pGDWeaponHud'}, Height),
        erlang:put({This, 'hotkeys_pGDWeaponHud'}, Hotkeys).

setSlot(This, Index, Name, Magazine, Capacity, Reserve, Locked) when is_integer(Index), (is_list(Name) orelse Name =:= undefined), is_integer(Magazine), is_integer(Capacity), is_integer(Reserve), is_boolean(Locked) ->
        try
        case ((Index < 1) orelse (Index > 64)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun Loop() -> case ((fun(Target_N66695) -> (erlang:get({Target_N66695, '$class'})):size(Target_N66695) end)(erlang:get({This, 'slots_pGDWeaponHud'})) < Index) of true ->
            (fun(Target_N66653) -> (erlang:get({Target_N66653, '$class'})):add(Target_N66653, 'GDWeaponHud_Slot':new()) end)(erlang:get({This, 'slots_pGDWeaponHud'})),
            Loop();
        false -> ok end end)(),
        Slot = (fun(Target_N66742) -> (erlang:get({Target_N66742, '$class'})):get(Target_N66742, (((Index - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'slots_pGDWeaponHud'})),
        allbinary_java:rput({Slot, name}, Name),
        allbinary_java:rput({Slot, locked}, Locked),
        'GDWeaponHud':ammo(Slot, Magazine, Capacity, Reserve),
        case ((erlang:get({This, 'selected_pGDWeaponHud'}) =:= 0) andalso (not Locked)) of
            true ->
            erlang:put({This, 'selected_pGDWeaponHud'}, Index);
            false -> ok
        end,
        erlang:put({This, 'bounds_pGDWeaponHud'}, array:new((((2 + ((fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):size(Target_N67038) end)(erlang:get({This, 'slots_pGDWeaponHud'})) * 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        Step = (((erlang:get({This, 'width_pGDWeaponHud'}) div (fun(Target_N67101) -> (erlang:get({Target_N67101, '$class'})):size(Target_N67101) end)(erlang:get({This, 'slots_pGDWeaponHud'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(I) ->
            At = (((2 + (4 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            OutWriterOld_N67200 = erlang:get({This, 'bounds_pGDWeaponHud'}),
            erlang:put({This, 'bounds_pGDWeaponHud'}, array:set(At, (((Step * I) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDWeaponHud'}))), allbinary_java:publish_array_update(OutWriterOld_N67200, erlang:get({This, 'bounds_pGDWeaponHud'}), {This, 'bounds_pGDWeaponHud'}),
            OutWriterOld_N67253 = erlang:get({This, 'bounds_pGDWeaponHud'}),
            erlang:put({This, 'bounds_pGDWeaponHud'}, array:set((((At + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((erlang:get({This, 'height_pGDWeaponHud'}) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 3), erlang:get({This, 'bounds_pGDWeaponHud'}))), allbinary_java:publish_array_update(OutWriterOld_N67253, erlang:get({This, 'bounds_pGDWeaponHud'}), {This, 'bounds_pGDWeaponHud'}),
            OutWriterOld_N67323 = erlang:get({This, 'bounds_pGDWeaponHud'}),
            erlang:put({This, 'bounds_pGDWeaponHud'}, array:set((((At + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Step - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDWeaponHud'}))), allbinary_java:publish_array_update(OutWriterOld_N67323, erlang:get({This, 'bounds_pGDWeaponHud'}), {This, 'bounds_pGDWeaponHud'}),
            OutWriterOld_N67381 = erlang:get({This, 'bounds_pGDWeaponHud'}),
            erlang:put({This, 'bounds_pGDWeaponHud'}, array:set((((At + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({This, 'height_pGDWeaponHud'}) div 3), erlang:get({This, 'bounds_pGDWeaponHud'}))), allbinary_java:publish_array_update(OutWriterOld_N67381, erlang:get({This, 'bounds_pGDWeaponHud'}), {This, 'bounds_pGDWeaponHud'})
        end, allbinary_java:seq(0, (fun(Target_N67453) -> (erlang:get({Target_N67453, '$class'})):size(Target_N67453) end)(erlang:get({This, 'slots_pGDWeaponHud'})) - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

ammo(Slot, Magazine, Capacity, Reserve) when is_integer(Magazine), is_integer(Capacity), is_integer(Reserve) ->
        allbinary_java:rput({Slot, capacity}, erlang:max(1, Capacity)),
        allbinary_java:rput({Slot, magazine}, erlang:min(erlang:get({Slot, capacity}), Magazine)),
        allbinary_java:rput({Slot, reserve}, Reserve);
ammo(This, Magazine, Capacity, Reserve) when is_integer(Magazine), is_integer(Capacity), is_integer(Reserve) ->
        case (erlang:get({This, 'selected_pGDWeaponHud'}) > 0) of
            true ->
            'GDWeaponHud':ammo((fun(Target_N68998) -> (erlang:get({Target_N68998, '$class'})):get(Target_N68998, (((erlang:get({This, 'selected_pGDWeaponHud'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'slots_pGDWeaponHud'})), Magazine, Capacity, Reserve);
            false -> ok
        end.

select(This, Index, Frame) when is_integer(Index), is_integer(Frame) ->
        try
        case ((((Index < 1) orelse (Index > (fun(Target_N67979) -> (erlang:get({Target_N67979, '$class'})):size(Target_N67979) end)(erlang:get({This, 'slots_pGDWeaponHud'})))) orelse (erlang:get({This, 'selected_pGDWeaponHud'}) =:= Index)) orelse erlang:get({(fun(Target_N68032) -> (erlang:get({Target_N68032, '$class'})):get(Target_N68032, (((Index - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'slots_pGDWeaponHud'})), locked})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'selected_pGDWeaponHud'}, Index),
        erlang:put({This, 'changedFrame_pGDWeaponHud'}, Frame)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

selected(This) ->
        erlang:get({This, 'selected_pGDWeaponHud'}).

changed(This, State, Layer) ->
        Frame = (erlang:get({State, '$class'})):frameIndex(State),
        case ((erlang:get({This, 'lastInput_pGDWeaponHud'}) =/= Frame) andalso (erlang:get({State, '$class'})):layerVisible(State, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName}))) of
            true ->
            erlang:put({This, 'lastInput_pGDWeaponHud'}, Frame),
            Hit = begin erlang:erase({'$out_array', 'titleHit', 2, 2}), erlang:put({'$out_array_taking', 'titleHit', 2, 2}, true), OutArrayCall_N68407 = (erlang:get({State, '$class'})):titleHit(State, Layer, allbinary_java:handout({This, 'bounds_pGDWeaponHud'})), erlang:erase({'$out_array_taking', 'titleHit', 2, 2}), case erlang:erase({'$out_array', 'titleHit', 2, 2}) of undefined -> ok; OutArray_N68432 -> allbinary_java:out_array_back({This, 'bounds_pGDWeaponHud'}, OutArray_N68432) end, OutArrayCall_N68407 end,
            case (Hit >= 0) of
                true ->
                (erlang:get({This, '$class'})):select(This, (((Hit + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Frame);
                false ->
                case erlang:get({This, 'hotkeys_pGDWeaponHud'}) of
                true ->
                case ((erlang:get({State, '$class'})):justPressed(State, "q") andalso (not (fun(Target_N68530) -> (erlang:get({Target_N68530, '$class'})):isEmpty(Target_N68530) end)(erlang:get({This, 'slots_pGDWeaponHud'})))) of
                    true ->
                    (erlang:get({This, '$class'})):select(This, ((((erlang:get({This, 'selected_pGDWeaponHud'}) rem (fun(Target_N68590) -> (erlang:get({Target_N68590, '$class'})):size(Target_N68590) end)(erlang:get({This, 'slots_pGDWeaponHud'}))) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Frame);
                    false -> ok
                end,
                lists:foreach(fun(I) ->
                    case (erlang:get({State, '$class'})):justPressed(State, allbinary_java:string_concat(["Num", I])) of
                        true ->
                        (erlang:get({This, '$class'})):select(This, I, Frame);
                        false -> ok
                    end
                end, allbinary_java:seq(1, (fun(Target_N68732) -> (erlang:get({Target_N68732, '$class'})):size(Target_N68732) end)(erlang:get({This, 'slots_pGDWeaponHud'}))));
                false -> ok
            end
            end;
            false -> ok
        end,
        (erlang:get({This, 'changedFrame_pGDWeaponHud'}) =:= Frame).


reload(This, Remaining, Duration) when is_number(Remaining), is_number(Duration) ->
        erlang:put({This, 'remaining_pGDWeaponHud'}, erlang:max(0, Remaining)),
        erlang:put({This, 'duration_pGDWeaponHud'}, erlang:max(0, Duration)).

flash(This, Now, Empty) when is_integer(Now), is_boolean(Empty) ->
        erlang:put({This, 'flashUntil_pGDWeaponHud'}, (Now + erlang:get(allbinary_java:static_key('GDWeaponHud', 'FLASH_MILLIS')))),
        erlang:put({This, 'flashColor_pGDWeaponHud'}, case Empty of true -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'LOW')); false -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'TEXT')) end).

paint(This, Graphics, X, Y, Now) when is_integer(X), is_integer(Y), is_integer(Now) ->
        try
        case (erlang:get({This, 'selected_pGDWeaponHud'}) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Slot = (fun(Target_N69540) -> (erlang:get({Target_N69540, '$class'})):get(Target_N69540, (((erlang:get({This, 'selected_pGDWeaponHud'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'slots_pGDWeaponHud'})),
        Color = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        Accent = case (Now < erlang:get({This, 'flashUntil_pGDWeaponHud'})) of true -> erlang:get({This, 'flashColor_pGDWeaponHud'}); false -> case ((erlang:get({Slot, magazine}) >= 0) andalso ((erlang:get({Slot, magazine}) * 4) =< erlang:get({Slot, capacity}))) of true -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'LOW')); false -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'ACTIVE')) end end,
        'GDSettingsDialog':box(Graphics, X, Y, erlang:get({This, 'width_pGDWeaponHud'}), erlang:get({This, 'height_pGDWeaponHud'}), erlang:get(allbinary_java:static_key('GDWeaponHud', 'PANEL'))),
        Label = case (erlang:get({Slot, magazine}) < 0) of true -> "Unlimited"; false -> allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({Slot, magazine}), " / "]), (case (erlang:get({Slot, reserve}) < 0) of true -> "Unlimited"; false -> erlang:get({Slot, reserve}) end)]) end,
        'GDSettingsDialog':text(Graphics, erlang:get({Slot, name}), (((X + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + (erlang:get({This, 'height_pGDWeaponHud'}) div 6)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get(allbinary_java:static_key('GDWeaponHud', 'TEXT'))),
        'GDSettingsDialog':text(Graphics, Label, (((X + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + ((((erlang:get({This, 'height_pGDWeaponHud'}) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 5)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Accent),
        Fill = case ((erlang:get({This, 'remaining_pGDWeaponHud'}) > 0.0) andalso (erlang:get({This, 'duration_pGDWeaponHud'}) > 0.0)) of true -> erlang:max(0, (1.0 - (erlang:get({This, 'remaining_pGDWeaponHud'}) / erlang:get({This, 'duration_pGDWeaponHud'})))); false -> case (erlang:get({Slot, magazine}) < 0) of true -> 1; false -> (float(erlang:get({Slot, magazine})) / erlang:get({Slot, capacity})) end end,
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (16#ff000000 bor Accent)),
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, (((X + 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + ((((erlang:get({This, 'height_pGDWeaponHud'}) * 11) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 20)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), allbinary_java:d2i(((float(((((erlang:get({This, 'width_pGDWeaponHud'}) - 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * Fill))), 4),
        lists:foreach(fun(I) ->
            At = (((2 + (4 * I)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Left = (((X + array:get(At, erlang:get({This, 'bounds_pGDWeaponHud'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Top = (((Y + array:get((((At + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDWeaponHud'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            W = array:get((((At + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDWeaponHud'})),
            H = array:get((((At + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'bounds_pGDWeaponHud'})),
            'GDSettingsDialog':box(Graphics, Left, Top, W, H, case (erlang:get({This, 'selected_pGDWeaponHud'}) =:= (((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of true -> Accent; false -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'DISABLED')) end),
            'GDSettingsDialog':text(Graphics, case erlang:get({(fun(Target_N71162) -> (erlang:get({Target_N71162, '$class'})):get(Target_N71162, I) end)(erlang:get({This, 'slots_pGDWeaponHud'})), locked}) of true -> "-"; false -> allbinary_java:to_string((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end, ((((Left + (W div 2)) - 4) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Top + (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case (erlang:get({This, 'selected_pGDWeaponHud'}) =:= (((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of true -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'PANEL')); false -> erlang:get(allbinary_java:static_key('GDWeaponHud', 'TEXT')) end)
        end, allbinary_java:seq(0, (fun(Target_N71389) -> (erlang:get({Target_N71389, '$class'})):size(Target_N71389) end)(erlang:get({This, 'slots_pGDWeaponHud'})) - 1)),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, Color)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

