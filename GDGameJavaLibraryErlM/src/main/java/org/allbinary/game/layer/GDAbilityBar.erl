% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.ArrayList
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDAbilityBar.GDAbilityBar_Slot
% import org.allbinary.game.layer.GDWorldImage

-module('GDAbilityBar').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDAbilityBar':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'slots_pGDAbilityBar'}, 'ArrayList':new()),
    allbinary_java:rput({This,'icons_pGDAbilityBar'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'startX_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'startY_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'stepX_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'stepY_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'size_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'width_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'height_pGDAbilityBar', 0),
    allbinary_java:init_field(This, 'stride_pGDAbilityBar', 0),
    erlang:put({This,'pixels_pGDAbilityBar'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'useKeys_pGDAbilityBar', false),
    allbinary_java:init_field(This, 'time_pGDAbilityBar', 0),
    ok.

'$fields'() -> ['slots_pGDAbilityBar', 'icons_pGDAbilityBar', 'startX_pGDAbilityBar', 'startY_pGDAbilityBar', 'stepX_pGDAbilityBar', 'stepY_pGDAbilityBar', 'size_pGDAbilityBar', 'width_pGDAbilityBar', 'height_pGDAbilityBar', 'stride_pGDAbilityBar', 'pixels_pGDAbilityBar', 'useKeys_pGDAbilityBar', 'time_pGDAbilityBar'].


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

new(Atlas, Names, Width, Height, X, Y, Size, Spacing, Vertical, Keys) when (is_list(Atlas) orelse Atlas =:= undefined), (is_list(Names) orelse Names =:= undefined), is_integer(Width), is_integer(Height), is_integer(X), is_integer(Y), is_integer(Size), is_integer(Spacing), is_boolean(Vertical), is_boolean(Keys) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Atlas, Names, Width, Height, X, Y, Size, Spacing, Vertical, Keys),
    This.

'$init'(This, Atlas, Names, Width, Height, X, Y, Size, Spacing, Vertical, Keys) when (is_list(Atlas) orelse Atlas =:= undefined), (is_list(Names) orelse Names =:= undefined), is_integer(Width), is_integer(Height), is_integer(X), is_integer(Y), is_integer(Size), is_integer(Spacing), is_boolean(Vertical), is_boolean(Keys) ->
    init_fields(This),
        erlang:put({This, 'width_pGDAbilityBar'}, Width),
        erlang:put({This, 'height_pGDAbilityBar'}, Height),
        erlang:put({This, 'startX_pGDAbilityBar'}, X),
        erlang:put({This, 'startY_pGDAbilityBar'}, Y),
        erlang:put({This, 'size_pGDAbilityBar'}, Size),
        erlang:put({This, 'stepX_pGDAbilityBar'}, case Vertical of true -> 0; false -> (((Size + Spacing) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end),
        erlang:put({This, 'stepY_pGDAbilityBar'}, case Vertical of true -> (((Size + Spacing) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> 0 end),
        erlang:put({This, 'useKeys_pGDAbilityBar'}, Keys),
        lists:foreach(fun(Icon) ->
            (fun(Target_N66494) -> (erlang:get({Target_N66494, '$class'})):add(Target_N66494, Icon) end)(erlang:get({This, 'icons_pGDAbilityBar'}))
        end, allbinary_java:for_each_list((erlang:get({Names, '$class'})):split(Names, ","))),
        Image = 'GDWorldImage':load(Atlas),
        erlang:put({This, 'stride_pGDAbilityBar'}, (erlang:get({Image, '$class'})):getWidth(Image)),
        erlang:put({This, 'pixels_pGDAbilityBar'}, array:new((erlang:get({This, 'stride_pGDAbilityBar'}) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N66749 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({This, 'pixels_pGDAbilityBar'}), 0, erlang:get({This, 'stride_pGDAbilityBar'}), 0, 0, erlang:get({This, 'stride_pGDAbilityBar'}), (erlang:get({Image, '$class'})):getHeight(Image)), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N66766 -> allbinary_java:out_array_back({This, 'pixels_pGDAbilityBar'}, OutArray_N66766) end, OutArrayCall_N66749 end.

slot(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        try
        lists:foreach(fun(Slot) ->
            case (fun(Target_N67085) -> (erlang:get({Target_N67085, '$class'})):equals(Target_N67085, Id) end)(erlang:get({Slot, id})) of
                true ->
                throw({'$return', Slot});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'slots_pGDAbilityBar'}))),
        erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Unknown ability ", Id])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

add(This, Id, Name, Icon, Key, Seconds, Maximum) when (is_list(Id) orelse Id =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Key) orelse Key =:= undefined), is_number(Seconds), is_integer(Maximum) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67271'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67271'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67271', found}]] end,
        try
        case (This =:= erlang:get(allbinary_java:static_key('GDAbilityBar', 'EMPTY'))) of
            true ->
            erlang:error({'IllegalStateException', "Uninitialized ability bar"});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67271', found}, false),
        try lists:foreach(fun(Existing) ->
            case (fun(Target_N67375) -> (erlang:get({Target_N67375, '$class'})):equals(Target_N67375, Id) end)(erlang:get({Existing, id})) of
                true ->
                erlang:put({local, ?MODULE, 'N67271', found}, true),
                throw('$break');
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'slots_pGDAbilityBar'}))) catch throw:'$break' -> ok end,
        Slot = case erlang:get({local, ?MODULE, 'N67271', found}) of true -> (erlang:get({This, '$class'})):slot(This, Id); false -> 'GDAbilityBar_Slot':new() end,
        allbinary_java:rput({Slot, id}, Id),
        allbinary_java:rput({Slot, name}, Name),
        allbinary_java:rput({Slot, key}, Key),
        allbinary_java:rput({Slot, icon}, (fun(Target_N67691) -> (erlang:get({Target_N67691, '$class'})):indexOf(Target_N67691, Icon) end)(erlang:get({This, 'icons_pGDAbilityBar'}))),
        case (erlang:get({Slot, icon}) < 0) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Missing ability icon ", Icon])});
            false -> ok
        end,
        allbinary_java:took({Slot, interval}, erlang:max(0, erlang:round((Seconds * 1000.0)))),
        allbinary_java:rput({Slot, maximum}, erlang:max(0, Maximum)),
        (erlang:get({Slot, '$class'})):reset(Slot),
        case (not erlang:get({local, ?MODULE, 'N67271', found})) of
            true ->
            (fun(Target_N67979) -> (erlang:get({Target_N67979, '$class'})):add(Target_N67979, Slot) end)(erlang:get({This, 'slots_pGDAbilityBar'}));
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67271'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

reset(This) ->
        lists:foreach(fun(Item) ->
            (erlang:get({Item, '$class'})):reset(Item)
        end, allbinary_java:for_each_list(erlang:get({This, 'slots_pGDAbilityBar'}))).

lock(This, Id, Locked) when (is_list(Id) orelse Id =:= undefined), is_boolean(Locked) ->
        allbinary_java:rput({(erlang:get({This, '$class'})):slot(This, Id), locked}, Locked).

highlight(This, Id, Active) when (is_list(Id) orelse Id =:= undefined), is_boolean(Active) ->
        allbinary_java:rput({(erlang:get({This, '$class'})):slot(This, Id), highlighted}, Active).

triggered(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):slot(This, Id), triggered}).

locked(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        erlang:get({(erlang:get({This, '$class'})):slot(This, Id), locked}).

charges(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        allbinary_java:handout({(erlang:get({This, '$class'})):slot(This, Id), charges}).

count(This) ->
        (fun(Target_N68777) -> (erlang:get({Target_N68777, '$class'})):size(Target_N68777) end)(erlang:get({This, 'slots_pGDAbilityBar'})).

key(This, Index) when is_integer(Index) ->
        erlang:get({(fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):get(Target_N68833, Index) end)(erlang:get({This, 'slots_pGDAbilityBar'})), key}).

keys(This) ->
        erlang:get({This, 'useKeys_pGDAbilityBar'}).

remaining(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        erlang:max(0, (erlang:get({(erlang:get({This, '$class'})):slot(This, Id), deadline}) - erlang:get({This, 'time_pGDAbilityBar'}))).

'begin'(This, Now) when is_integer(Now) ->
        erlang:put({This, 'time_pGDAbilityBar'}, Now),
        lists:foreach(fun(Item) ->
            (erlang:get({Item, '$class'})):advance(Item, Now)
        end, allbinary_java:for_each_list(erlang:get({This, 'slots_pGDAbilityBar'}))).

input(This, Index, Held, Pressed) when is_integer(Index), is_boolean(Held), is_boolean(Pressed) ->
        Slot = (fun(Target_N69263) -> (erlang:get({Target_N69263, '$class'})):get(Target_N69263, Index) end)(erlang:get({This, 'slots_pGDAbilityBar'})),
        case (Pressed orelse ((Held andalso (not erlang:get({Slot, held}))))) of
            true ->
            (erlang:get({Slot, '$class'})):trigger(Slot, erlang:get({This, 'time_pGDAbilityBar'}));
            false -> ok
        end,
        allbinary_java:rput({Slot, held}, Held).

at(This, X, Y) when is_integer(X), is_integer(Y) ->
        try
        lists:foreach(fun(Index) ->
            Dx = ((((X - erlang:get({This, 'startX_pGDAbilityBar'})) - (Index * erlang:get({This, 'stepX_pGDAbilityBar'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Dy = ((((Y - erlang:get({This, 'startY_pGDAbilityBar'})) - (Index * erlang:get({This, 'stepY_pGDAbilityBar'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case ((((Dx >= 0) andalso (Dx < erlang:get({This, 'size_pGDAbilityBar'}))) andalso (Dy >= 0)) andalso (Dy < erlang:get({This, 'size_pGDAbilityBar'}))) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N69835) -> (erlang:get({Target_N69835, '$class'})):size(Target_N69835) end)(erlang:get({This, 'slots_pGDAbilityBar'})) - 1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

click(This, X1, Y1, X2, Y2) when is_integer(X1), is_integer(Y1), is_integer(X2), is_integer(Y2) ->
        Index = (erlang:get({This, '$class'})):at(This, X1, Y1),
        case ((Index >= 0) andalso (Index =:= (erlang:get({This, '$class'})):at(This, X2, Y2))) of
            true ->
            (fun(Target_N70116) -> (erlang:get({Target_N70116, '$class'})):trigger(Target_N70116, erlang:get({This, 'time_pGDAbilityBar'})) end)((fun(Target_N70123) -> (erlang:get({Target_N70123, '$class'})):get(Target_N70123, Index) end)(erlang:get({This, 'slots_pGDAbilityBar'})));
            false -> ok
        end.

draw(This, Graphics, Index, X, Y, Rows) when is_integer(Index), is_integer(X), is_integer(Y), is_integer(Rows) ->
        Start = (((erlang:get({This, 'size_pGDAbilityBar'}) - Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (Rows > 0) of
            true ->
            Offset = (((((((erlang:get({This, 'height_pGDAbilityBar'}) + ((Index div 4) * erlang:get({This, 'size_pGDAbilityBar'}))) + Start)) * erlang:get({This, 'stride_pGDAbilityBar'})) + ((Index rem 4) * erlang:get({This, 'size_pGDAbilityBar'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N70512 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDAbilityBar'}), Offset, erlang:get({This, 'stride_pGDAbilityBar'}), X, (((Y + Start) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'size_pGDAbilityBar'}), Rows, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N70529 -> allbinary_java:out_array_back({This, 'pixels_pGDAbilityBar'}, OutArray_N70529) end, OutArrayCall_N70512 end;
            false -> ok
        end.

label(This, Graphics, Value, Kind, X, Y) when (is_list(Value) orelse Value =:= undefined), is_integer(Kind), is_integer(X), is_integer(Y) ->
        First = (((erlang:get({This, 'height_pGDAbilityBar'}) + (erlang:get({This, 'size_pGDAbilityBar'}) * (((((((fun(Target_N70811) -> (erlang:get({Target_N70811, '$class'})):size(Target_N70811) end)(erlang:get({This, 'icons_pGDAbilityBar'})) + 6) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 4)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(I) ->
            try
            Glyph = allbinary_java:index_of("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", 'Character':toUpperCase(lists:nth((I) + 1, Value))),
            case (Glyph < 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Offset = ((((((First + (((Kind + (Glyph div 10))) * 30))) * erlang:get({This, 'stride_pGDAbilityBar'})) + ((Glyph rem 10) * 28)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N71126 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDAbilityBar'}), Offset, erlang:get({This, 'stride_pGDAbilityBar'}), (((X + (I * 16)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Y, 28, 30, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N71143 -> allbinary_java:out_array_back({This, 'pixels_pGDAbilityBar'}, OutArray_N71143) end, OutArrayCall_N71126 end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, string:length(Value) - 1)).

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N71439 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDAbilityBar'}), 0, erlang:get({This, 'stride_pGDAbilityBar'}), X, Y, erlang:get({This, 'width_pGDAbilityBar'}), erlang:get({This, 'height_pGDAbilityBar'}), true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N71456 -> allbinary_java:out_array_back({This, 'pixels_pGDAbilityBar'}, OutArray_N71456) end, OutArrayCall_N71439 end,
        lists:foreach(fun(Index) ->
            Slot = (fun(Target_N71553) -> (erlang:get({Target_N71553, '$class'})):get(Target_N71553, Index) end)(erlang:get({This, 'slots_pGDAbilityBar'})),
            Left = ((((X + erlang:get({This, 'startX_pGDAbilityBar'})) + (Index * erlang:get({This, 'stepX_pGDAbilityBar'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Top = ((((Y + erlang:get({This, 'startY_pGDAbilityBar'})) + (Index * erlang:get({This, 'stepY_pGDAbilityBar'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            (erlang:get({This, '$class'})):draw(This, Graphics, erlang:get({Slot, icon}), Left, Top, erlang:get({This, 'size_pGDAbilityBar'})),
            case erlang:get({Slot, highlighted}) of
                true ->
                (erlang:get({This, '$class'})):draw(This, Graphics, ((((fun(Target_N71886) -> (erlang:get({Target_N71886, '$class'})):size(Target_N71886) end)(erlang:get({This, 'icons_pGDAbilityBar'})) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Left, Top, erlang:get({This, 'size_pGDAbilityBar'}));
                false -> ok
            end,
            case erlang:get({Slot, locked}) of
                true ->
                (erlang:get({This, '$class'})):draw(This, Graphics, (fun(Target_N71990) -> (erlang:get({Target_N71990, '$class'})):size(Target_N71990) end)(erlang:get({This, 'icons_pGDAbilityBar'})), Left, Top, erlang:get({This, 'size_pGDAbilityBar'}));
                false -> ok
            end,
            Remaining = erlang:max(0, (erlang:get({Slot, deadline}) - erlang:get({This, 'time_pGDAbilityBar'}))),
            case ((Remaining > 0) andalso (erlang:get({Slot, interval}) > 0)) of
                true ->
                (erlang:get({This, '$class'})):draw(This, Graphics, ((((fun(Target_N72209) -> (erlang:get({Target_N72209, '$class'})):size(Target_N72209) end)(erlang:get({This, 'icons_pGDAbilityBar'})) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Left, Top, trunc(erlang:min(erlang:get({This, 'size_pGDAbilityBar'}), allbinary_java:divide((((Remaining * erlang:get({This, 'size_pGDAbilityBar'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000), erlang:get({Slot, interval}))))),
                (erlang:get({This, '$class'})):label(This, Graphics, allbinary_java:to_string((((((Remaining + 999) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) div 1000)), 5, ((((Left + (erlang:get({This, 'size_pGDAbilityBar'}) div 2)) - 14) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + (erlang:get({This, 'size_pGDAbilityBar'}) div 2)) - 12) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            case erlang:get({This, 'useKeys_pGDAbilityBar'}) of
                true ->
                (erlang:get({This, '$class'})):label(This, Graphics, erlang:get({Slot, key}), 0, Left, (((Top - 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end,
            case (erlang:get({Slot, maximum}) > 0) of
                true ->
                (erlang:get({This, '$class'})):label(This, Graphics, allbinary_java:to_string(allbinary_java:handout({Slot, charges})), 4, ((((Left + erlang:get({This, 'size_pGDAbilityBar'})) - 29) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((Top + erlang:get({This, 'size_pGDAbilityBar'})) - 31) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N72775) -> (erlang:get({Target_N72775, '$class'})):size(Target_N72775) end)(erlang:get({This, 'slots_pGDAbilityBar'})) - 1)).

