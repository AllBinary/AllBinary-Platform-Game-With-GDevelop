% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDGamepadTester.GDGamepadTester_Control

-module('GDGamepadTester').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'NONE'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'CELL'}, 100),
    erlang:put({?MODULE, 'MARKER'}, 16),
    erlang:put({?MODULE, 'TRAVEL'}, 34),
    erlang:put({?MODULE, 'WHITE'}, 16#ffffff),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'state_pGDGamepadTester', undefined),
    allbinary_java:rput({This,'controls_pGDGamepadTester'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'sceneWidth_pGDGamepadTester', 0),
    allbinary_java:init_field(This, 'sceneHeight_pGDGamepadTester', 0),
    allbinary_java:init_field(This, 'width_pGDGamepadTester', 0),
    allbinary_java:init_field(This, 'height_pGDGamepadTester', 0),
    allbinary_java:init_field(This, player, 0),
    ok.

'$fields'() -> ['state_pGDGamepadTester', 'controls_pGDGamepadTester', 'sceneWidth_pGDGamepadTester', 'sceneHeight_pGDGamepadTester', 'width_pGDGamepadTester', 'height_pGDGamepadTester', player].


new(State, Player, Specs, Width, Height, SceneWidth, SceneHeight) when is_integer(Player), (is_tuple(Specs) orelse Specs =:= undefined), is_integer(Width), is_integer(Height), is_integer(SceneWidth), is_integer(SceneHeight) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, State, Player, Specs, Width, Height, SceneWidth, SceneHeight),
    This.

'$init'(This, State, Player, Specs, Width, Height, SceneWidth, SceneHeight) when is_integer(Player), (is_tuple(Specs) orelse Specs =:= undefined), is_integer(Width), is_integer(Height), is_integer(SceneWidth), is_integer(SceneHeight) ->
    init_fields(This),
        allbinary_java:rput({This, 'state_pGDGamepadTester'}, State),
        erlang:put({This, player}, Player),
        erlang:put({This, 'width_pGDGamepadTester'}, Width),
        erlang:put({This, 'height_pGDGamepadTester'}, Height),
        erlang:put({This, 'sceneWidth_pGDGamepadTester'}, SceneWidth),
        erlang:put({This, 'sceneHeight_pGDGamepadTester'}, SceneHeight),
        lists:foreach(fun(Spec) ->
            case ((array:size(Spec) =:= 5) andalso (not (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):isEmpty(Target_N66434) end)(array:get(2, Spec)))) of
                true ->
                (fun(Target_N66468) -> (erlang:get({Target_N66468, '$class'})):add(Target_N66468, 'GDGamepadTester_Control':new(State, Spec)) end)(erlang:get({This, 'controls_pGDGamepadTester'}));
                false -> ok
            end
        end, allbinary_java:for_each_list(Specs)).

connected(This) ->
        (not (fun(Target_N66766) -> (erlang:get({Target_N66766, '$class'})):isEmpty(Target_N66766) end)((fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):gamepadType(Target_N66773, erlang:get({This, player})) end)(erlang:get({This, 'state_pGDGamepadTester'})))).

direction(This) ->
        try
        case (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):buttonHeld(Target_N66831, erlang:get({This, player}), "Right") end)(erlang:get({This, 'state_pGDGamepadTester'})) of
            true ->
            throw({'$return', "Right"});
            false -> ok
        end,
        case (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):buttonHeld(Target_N66887, erlang:get({This, player}), "Left") end)(erlang:get({This, 'state_pGDGamepadTester'})) of
            true ->
            throw({'$return', "Left"});
            false -> ok
        end,
        case (fun(Target_N66943) -> (erlang:get({Target_N66943, '$class'})):buttonHeld(Target_N66943, erlang:get({This, player}), "Down") end)(erlang:get({This, 'state_pGDGamepadTester'})) of
            true ->
            throw({'$return', "Down"});
            false -> ok
        end,
        case (fun(Target_N66999) -> (erlang:get({Target_N66999, '$class'})):buttonHeld(Target_N66999, erlang:get({This, player}), "Up") end)(erlang:get({This, 'state_pGDGamepadTester'})) of
            true ->
            throw({'$return', "Up"});
            false -> ok
        end,
        "Default"
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

offset(This, Right, Vertical) when is_boolean(Right), is_boolean(Vertical) ->
        erlang:round((erlang:get(allbinary_java:static_key('GDGamepadTester', 'TRAVEL')) * (fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):axisValue(Target_N67123, erlang:get({This, player}), case Right of true -> "Right"; false -> "Left" end, case Vertical of true -> "Vertical"; false -> "Horizontal" end) end)(erlang:get({This, 'state_pGDGamepadTester'})))).

draw(This, Graphics, Control, Left, Top, Scale, Alpha, Direction) when is_integer(Left), is_integer(Top), is_number(Scale), is_integer(Alpha), (is_list(Direction) orelse Direction =:= undefined) ->
        try
        case (("Dpad" =:= allbinary_java:handout({Control, name})) andalso (not (Direction =:= allbinary_java:handout({Control, frame})))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Down = (fun(Target_N67370) -> (erlang:get({Target_N67370, '$class'})):buttonHeld(Target_N67370, erlang:get({This, player}), allbinary_java:handout({Control, button})) end)(erlang:get({This, 'state_pGDGamepadTester'})),
        erlang:put({local, ?MODULE, 'N67254', x}, erlang:get({Control, x})),
        erlang:put({local, ?MODULE, 'N67254', y}, erlang:get({Control, y})),
        erlang:put({local, ?MODULE, 'N67254', w}, erlang:get(allbinary_java:static_key('GDGamepadTester', 'CELL'))),
        erlang:put({local, ?MODULE, 'N67254', h}, erlang:get(allbinary_java:static_key('GDGamepadTester', 'CELL'))),
        case ("Cursor" =:= allbinary_java:handout({Control, frame})) of
            true ->
            Right = ("RightStick" =:= allbinary_java:handout({Control, name})),
            erlang:put({local, ?MODULE, 'N67254', w}, erlang:get(allbinary_java:static_key('GDGamepadTester', 'MARKER'))),
            erlang:put({local, ?MODULE, 'N67254', h}, erlang:get(allbinary_java:static_key('GDGamepadTester', 'MARKER'))),
            erlang:put({local, ?MODULE, 'N67254', x}, (((erlang:get({local, ?MODULE, 'N67254', x}) + (allbinary_java:divide(((erlang:get(allbinary_java:static_key('GDGamepadTester', 'CELL')) - erlang:get({local, ?MODULE, 'N67254', w}))), 2) + (erlang:get({This, '$class'})):offset(This, Right, false))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N67254', y}, (((erlang:get({local, ?MODULE, 'N67254', y}) + (allbinary_java:divide(((erlang:get(allbinary_java:static_key('GDGamepadTester', 'CELL')) - erlang:get({local, ?MODULE, 'N67254', h}))), 2) + (erlang:get({This, '$class'})):offset(This, Right, true))) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false ->
            case ("Bar" =:= allbinary_java:handout({Control, frame})) of
            true ->
            case (not Down) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67254', x}, (((erlang:get({local, ?MODULE, 'N67254', x}) + 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N67254', y}, (((erlang:get({local, ?MODULE, 'N67254', y}) + 90) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            erlang:put({local, ?MODULE, 'N67254', w}, 72),
            erlang:put({local, ?MODULE, 'N67254', h}, 6);
            false -> ok
        end
        end,
        ScreenX = (((Left + trunc(erlang:round((float(erlang:get({local, ?MODULE, 'N67254', x})) * Scale)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        ScreenY = (((Top + trunc(erlang:round((float(erlang:get({local, ?MODULE, 'N67254', y})) * Scale)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        ScreenW = trunc(erlang:round((float(erlang:get({local, ?MODULE, 'N67254', w})) * Scale))),
        ScreenH = trunc(erlang:round((float(erlang:get({local, ?MODULE, 'N67254', h})) * Scale))),
        case (Down andalso (not ("Bar" =:= allbinary_java:handout({Control, frame})))) of
            true ->
            (erlang:get({Graphics, '$class'})):setColor(Graphics, 16#fff7bd53),
            (erlang:get({Graphics, '$class'})):fillRect(Graphics, ScreenX, ScreenY, ScreenW, ScreenH);
            false -> ok
        end,
        case (((Alpha =:= 255) andalso (ScreenW =:= (fun(Target_N68613) -> (erlang:get({Target_N68613, '$class'})):getWidth(Target_N68613) end)((fun(Target_N68620) -> (erlang:get({Target_N68620, '$class'})):getSource(Target_N68620) end)(erlang:get({Control, image}))))) andalso (ScreenH =:= (fun(Target_N68659) -> (erlang:get({Target_N68659, '$class'})):getHeight(Target_N68659) end)((fun(Target_N68666) -> (erlang:get({Target_N68666, '$class'})):getSource(Target_N68666) end)(erlang:get({Control, image}))))) of
            true ->
            (erlang:get({Graphics, '$class'})):drawImage(Graphics, (fun(Target_N68838) -> (erlang:get({Target_N68838, '$class'})):getSource(Target_N68838) end)(erlang:get({Control, image})), ScreenX, ScreenY, (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))));
            false ->
            (fun(Target_N68701) -> (erlang:get({Target_N68701, '$class'})):draw(Target_N68701, Graphics, ScreenX, ScreenY, 0, ScreenW, ScreenH, ((((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000) bor erlang:get(allbinary_java:static_key('GDGamepadTester', 'WHITE')))) end)(erlang:get({Control, image}))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, Layer, X, Y) when is_integer(X), is_integer(Y) ->
        try
        Alpha = trunc(allbinary_java:handout({erlang:get({Layer, gdObject}), opacity})),
        case (Alpha =< 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        AvailableWidth = (erlang:get({Graphics, '$class'})):getClipWidth(Graphics),
        AvailableHeight = (erlang:get({Graphics, '$class'})):getClipHeight(Graphics),
        Scale = case ((((erlang:get({This, 'sceneWidth_pGDGamepadTester'}) > 0) andalso (erlang:get({This, 'sceneHeight_pGDGamepadTester'}) > 0)) andalso (AvailableWidth > 0)) andalso (AvailableHeight > 0)) of true -> erlang:min(1.0, erlang:min((float(AvailableWidth) / float(erlang:get({This, 'sceneWidth_pGDGamepadTester'}))), (float(AvailableHeight) / float(erlang:get({This, 'sceneHeight_pGDGamepadTester'}))))); false -> 1 end,
        Left = trunc(erlang:round((float(X) * Scale))),
        Top = trunc(erlang:round((float(Y) * Scale))),
        OldColor = (erlang:get({Graphics, '$class'})):getColor(Graphics),
        OldFont = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        try
            Online = (erlang:get({This, '$class'})):connected(This),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, case Online of true -> 16#ff404040; false -> 16#ff292929 end),
            (erlang:get({Graphics, '$class'})):fillRect(Graphics, Left, Top, trunc(erlang:round((float(erlang:get({This, 'width_pGDGamepadTester'})) * Scale))), trunc(erlang:round((float(erlang:get({This, 'height_pGDGamepadTester'})) * Scale)))),
            Direction = (erlang:get({This, '$class'})):direction(This),
            lists:foreach(fun(Control) ->
                (erlang:get({This, '$class'})):draw(This, Graphics, Control, Left, Top, Scale, Alpha, Direction)
            end, allbinary_java:for_each_list(erlang:get({This, 'controls_pGDGamepadTester'}))),
            Center = (((Left + trunc(erlang:round((65.0 * Scale)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, case Online of true -> 16#ffe4e4e4; false -> 16#ff989898 end),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_BOLD')), erlang:max(12, allbinary_java:d2i(((46.0 * Scale)))))),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, allbinary_java:string_concat(["P", erlang:get({This, player})]), Center, (((Top + allbinary_java:d2i(((53.0 * Scale)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get(allbinary_java:static_key('Graphics', 'HCENTER')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP')))),
            (erlang:get({Graphics, '$class'})):setFont(Graphics, 'MidpFont':getFont(allbinary_java:handout(allbinary_java:static_key('MidpFont', 'FACE_SYSTEM')), allbinary_java:handout(allbinary_java:static_key('MidpFont', 'STYLE_PLAIN')), erlang:max(9, allbinary_java:d2i(((16.0 * Scale)))))),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, case Online of true -> "Connected"; false -> "Disconnected" end, Center, (((Top + allbinary_java:d2i(((123.0 * Scale)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get(allbinary_java:static_key('Graphics', 'HCENTER')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))))
        after
            (erlang:get({Graphics, '$class'})):setFont(Graphics, OldFont),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, OldColor)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

