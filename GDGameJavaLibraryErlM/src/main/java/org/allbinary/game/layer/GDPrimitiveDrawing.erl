% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.ArrayList
% import java.util.Arrays
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.vector.ARectangleFilledAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.CircularIndexUtil
% import org.allbinary.game.layer.GDPrimitiveDrawing.Stroke
% import org.allbinary.game.layer.GDPrimitiveDrawing.Band

-module('GDPrimitiveDrawing').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    erlang:put({This,animationListArray}, array:from_list([allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new()), allbinary_java:rc_slot('BasicArrayListD':new())])),
    allbinary_java:rput({This,'circularIndexUtil_pGDPrimitiveDrawing'}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, animationListArray})))),
    allbinary_java:rput({This,colorAnimationInUseList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,colorAnimationCacheList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,aRetangleFilledAnimationInUseList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,aRetangleFilledAnimationCacheList}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,animationList}, array:get((((array:size(erlang:get({This, animationListArray})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, animationListArray}))),
    erlang:put({This,'composite_pGDPrimitiveDrawing'}, array:new(0, {default, 0})),
    erlang:put({This,'fill_pGDPrimitiveDrawing'}, 16#ffffff),
    allbinary_java:init_field(This, 'outline_pGDPrimitiveDrawing', 0),
    erlang:put({This,clearBetweenFrames}, true),
    allbinary_java:rput({This,'strokes_pGDPrimitiveDrawing'}, 'ArrayList':new()),
    allbinary_java:init_field(This, 'strokeIndex_pGDPrimitiveDrawing', 0),
    allbinary_java:init_field(This, 'nextStroke_pGDPrimitiveDrawing', 0),
    allbinary_java:init_field(This, absolute, false),
    erlang:put({This,filled}, true),
    erlang:put({This,fillOpacity}, 255),
    erlang:put({This,outlineSize}, 1),
    erlang:put({This,outlineOpacity}, 255),
    ok.

'$fields'() -> [logUtil, animationListArray, 'circularIndexUtil_pGDPrimitiveDrawing', colorAnimationInUseList, colorAnimationCacheList, aRetangleFilledAnimationInUseList, aRetangleFilledAnimationCacheList, animationList, 'composite_pGDPrimitiveDrawing', 'fill_pGDPrimitiveDrawing', 'outline_pGDPrimitiveDrawing', clearBetweenFrames, 'strokes_pGDPrimitiveDrawing', 'strokeIndex_pGDPrimitiveDrawing', 'nextStroke_pGDPrimitiveDrawing', absolute, filled, fillOpacity, outlineSize, outlineOpacity].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Animation':'$init'(This),
    init_fields(This).


over(Foreground, Background) when is_integer(Foreground), is_integer(Background) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66515'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66515'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66515', result}]] end,
        try
        try
        Front = (((Foreground) band 16#FFFFFFFF) bsr (24)),
        Back = ((((((((Background) band 16#FFFFFFFF) bsr (24))) * ((255 - Front))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255),
        case (Back =:= 0) of
            true ->
            throw({'$return', Foreground});
            false -> ok
        end,
        Alpha = (((Front + Back) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        erlang:put({local, ?MODULE, 'N66515', result}, (((Alpha bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        lists:foreach(fun(Shift) ->
            Channel = (((((((((((Foreground bsr Shift) band 255)) * Front) + ((((Background bsr Shift) band 255)) * Back)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div Alpha) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            erlang:put({local, ?MODULE, 'N66515', result}, (erlang:get({local, ?MODULE, 'N66515', result}) bor (((Channel bsl Shift) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
        end, allbinary_java:seq(0, 16, 8)),
        erlang:get({local, ?MODULE, 'N66515', result})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66515'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
over(Argument1, Argument2) ->
    'Animation':over(Argument1, Argument2).

paintStrokes(This, Graphics, List, Start, X, Y) when is_integer(Start), is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67122'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67122'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67122', 'end'}, {local, ?MODULE, 'N67122', left}, {local, ?MODULE, 'N67122', top}, {local, ?MODULE, 'N67122', right}, {local, ?MODULE, 'N67122', bottom}, {local, ?MODULE, 'N67122', stroke}, {local, ?MODULE, 'N67122', stroke}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N67122', 'end'}, Start),
        erlang:put({local, ?MODULE, 'N67122', left}, 'Integer':'MAX_VALUE'()),
        erlang:put({local, ?MODULE, 'N67122', top}, 'Integer':'MAX_VALUE'()),
        erlang:put({local, ?MODULE, 'N67122', right}, 'Integer':'MIN_VALUE'()),
        erlang:put({local, ?MODULE, 'N67122', bottom}, 'Integer':'MIN_VALUE'()),
        try (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N67122', 'end'}) < (erlang:get({List, '$class'})):size(List)) andalso allbinary_java:instance_of((erlang:get({List, '$class'})):get(List, erlang:get({local, ?MODULE, 'N67122', 'end'})), 'Stroke')) of true ->
            erlang:put({local, ?MODULE, 'N67122', stroke}, (erlang:get({List, '$class'})):get(List, erlang:get({local, ?MODULE, 'N67122', 'end'}))),
            case ((((erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), rectangle}) orelse (erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), outlineAlpha}) < 255)) orelse (((erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), opacity}) =:= 255) andalso erlang:get({This, clearBetweenFrames})))) orelse (erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), thickness}) > 0)) orelse (erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), fill}) < 0)) of
                true ->
                throw('$break');
                false -> ok
            end,
            Radius = case erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), circle}) of true -> erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), size}); false -> allbinary_java:divide(((erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), size}) + 1)), 2) end,
            Bx = case erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), circle}) of true -> allbinary_java:handout({erlang:get({local, ?MODULE, 'N67122', stroke}), x1}); false -> erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), x2}) end,
            By = case erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), circle}) of true -> allbinary_java:handout({erlang:get({local, ?MODULE, 'N67122', stroke}), y1}); false -> erlang:get({erlang:get({local, ?MODULE, 'N67122', stroke}), y2}) end,
            erlang:put({local, ?MODULE, 'N67122', left}, erlang:min(erlang:get({local, ?MODULE, 'N67122', left}), ((X + erlang:min(allbinary_java:handout({erlang:get({local, ?MODULE, 'N67122', stroke}), x1}), Bx)) - Radius))),
            erlang:put({local, ?MODULE, 'N67122', right}, erlang:max(erlang:get({local, ?MODULE, 'N67122', right}), (((X + erlang:max(allbinary_java:handout({erlang:get({local, ?MODULE, 'N67122', stroke}), x1}), Bx)) + Radius) + 1))),
            erlang:put({local, ?MODULE, 'N67122', top}, erlang:min(erlang:get({local, ?MODULE, 'N67122', top}), ((Y + erlang:min(allbinary_java:handout({erlang:get({local, ?MODULE, 'N67122', stroke}), y1}), By)) - Radius))),
            erlang:put({local, ?MODULE, 'N67122', bottom}, erlang:max(erlang:get({local, ?MODULE, 'N67122', bottom}), (((Y + erlang:max(allbinary_java:handout({erlang:get({local, ?MODULE, 'N67122', stroke}), y1}), By)) + Radius) + 1))),
            erlang:put({local, ?MODULE, 'N67122', 'end'}, ((erlang:get({local, ?MODULE, 'N67122', 'end'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        case (erlang:get({local, ?MODULE, 'N67122', 'end'}) =< (((Start + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            throw({'$return', Start});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67122', left}, erlang:max(erlang:get({local, ?MODULE, 'N67122', left}), (erlang:get({Graphics, '$class'})):getClipX(Graphics))),
        erlang:put({local, ?MODULE, 'N67122', top}, erlang:max(erlang:get({local, ?MODULE, 'N67122', top}), (erlang:get({Graphics, '$class'})):getClipY(Graphics))),
        erlang:put({local, ?MODULE, 'N67122', right}, erlang:min(erlang:get({local, ?MODULE, 'N67122', right}), ((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics)))),
        erlang:put({local, ?MODULE, 'N67122', bottom}, erlang:min(erlang:get({local, ?MODULE, 'N67122', bottom}), ((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics)))),
        Width = (((erlang:get({local, ?MODULE, 'N67122', right}) - erlang:get({local, ?MODULE, 'N67122', left})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Height = (((erlang:get({local, ?MODULE, 'N67122', bottom}) - erlang:get({local, ?MODULE, 'N67122', top})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((Width =< 0) orelse (Height =< 0)) of
            true ->
            throw({'$return', erlang:get({local, ?MODULE, 'N67122', 'end'})});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'composite_pGDPrimitiveDrawing'})) < (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
            true ->
            erlang:put({This, 'composite_pGDPrimitiveDrawing'}, array:new((((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        allbinary_java:array_changed({This, 'composite_pGDPrimitiveDrawing'}, 'Arrays':fill(erlang:get({This, 'composite_pGDPrimitiveDrawing'}), 0, (((Width * Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0)),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N67122', stroke}, (erlang:get({List, '$class'})):get(List, I)),
            begin erlang:erase({'$out_array', 'raster', 7, 1}), erlang:put({'$out_array_taking', 'raster', 7, 1}, true), OutArrayCall_N69157 = (fun(Target_N69157) -> (erlang:get({Target_N69157, '$class'})):raster(Target_N69157, allbinary_java:handout({This, 'composite_pGDPrimitiveDrawing'}), erlang:get({local, ?MODULE, 'N67122', left}), erlang:get({local, ?MODULE, 'N67122', top}), Width, Height, X, Y) end)(erlang:get({local, ?MODULE, 'N67122', stroke})), erlang:erase({'$out_array_taking', 'raster', 7, 1}), case erlang:erase({'$out_array', 'raster', 7, 1}) of undefined -> ok; OutArray_N69174 -> allbinary_java:out_array_back({This, 'composite_pGDPrimitiveDrawing'}, OutArray_N69174) end, OutArrayCall_N69157 end
        end, allbinary_java:seq(Start, erlang:get({local, ?MODULE, 'N67122', 'end'}) - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N69309 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'composite_pGDPrimitiveDrawing'}), 0, Width, erlang:get({local, ?MODULE, 'N67122', left}), erlang:get({local, ?MODULE, 'N67122', top}), Width, Height, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N69326 -> allbinary_java:out_array_back({This, 'composite_pGDPrimitiveDrawing'}, OutArray_N69326) end, OutArrayCall_N69309 end,
        erlang:get({local, ?MODULE, 'N67122', 'end'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67122'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paintStrokes(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'Animation':paintStrokes(This, Argument1, Argument2, Argument3, Argument4, Argument5).

drawBand(This, X, Upper, Lower) when (is_tuple(X) orelse X =:= undefined), (is_tuple(Upper) orelse Upper =:= undefined), (is_tuple(Lower) orelse Lower =:= undefined) ->
        try
        case (((array:size(X) < 2) orelse (array:size(X) =/= array:size(Upper))) orelse (array:size(X) =/= array:size(Lower))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        (fun(Target_N69999) -> (erlang:get({Target_N69999, '$class'})):add(Target_N69999, 'Band':new(X, Upper, Lower, This)) end)(array:get((fun(Target_N70009) -> (erlang:get({Target_N70009, '$class'})):getIndex(Target_N70009) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
drawBand(This, Argument1, Argument2, Argument3) ->
    'Animation':drawBand(This, Argument1, Argument2, Argument3).

clearShapes(This) ->
        (fun(Target_N70193) -> (erlang:get({Target_N70193, '$class'})):clear(Target_N70193) end)(array:get((fun(Target_N70203) -> (erlang:get({Target_N70203, '$class'})):getIndex(Target_N70203) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
        erlang:put({This, 'strokeIndex_pGDPrimitiveDrawing'}, erlang:get({This, 'nextStroke_pGDPrimitiveDrawing'})).

rectangle(This, X, Y, X2, Y2) when is_integer(X), is_integer(Y), is_integer(X2), is_integer(Y2) ->
        (erlang:get({This, '$class'})):draw(This, false, X, Y, X2, Y2, 1),
        erlang:put({(fun(Target_N70364) -> (erlang:get({Target_N70364, '$class'})):get(Target_N70364, (((erlang:get({This, 'strokeIndex_pGDPrimitiveDrawing'}) - 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, 'strokes_pGDPrimitiveDrawing'})), rectangle}, true);
rectangle(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':rectangle(This, Argument1, Argument2, Argument3, Argument4).

color(This, ChangeFill, Value) when is_boolean(ChangeFill), is_integer(Value) ->
        case ChangeFill of
            true ->
            erlang:put({This, 'fill_pGDPrimitiveDrawing'}, Value);
            false ->
            erlang:put({This, 'outline_pGDPrimitiveDrawing'}, Value)
        end;
color(This, Argument1, Argument2) ->
    'Animation':color(This, Argument1, Argument2).

draw(This, Circle, X, Y, EndX, EndY, Size) when is_boolean(Circle), is_integer(X), is_integer(Y), is_integer(EndX), is_integer(EndY), is_integer(Size) ->
        (fun Loop() -> case ((fun(Target_N70723) -> (erlang:get({Target_N70723, '$class'})):size(Target_N70723) end)(erlang:get({This, 'strokes_pGDPrimitiveDrawing'})) =< erlang:get({This, 'strokeIndex_pGDPrimitiveDrawing'})) of true ->
            (fun(Target_N70682) -> (erlang:get({Target_N70682, '$class'})):add(Target_N70682, 'Stroke':new()) end)(erlang:get({This, 'strokes_pGDPrimitiveDrawing'})),
            Loop();
        false -> ok end end)(),
        Stroke = (fun(Target_N70777) -> (erlang:get({Target_N70777, '$class'})):get(Target_N70777, erlang:get({This, 'strokeIndex_pGDPrimitiveDrawing'})) end)(erlang:get({This, 'strokes_pGDPrimitiveDrawing'})),
        erlang:put({This, 'strokeIndex_pGDPrimitiveDrawing'}, (((erlang:get({This, 'strokeIndex_pGDPrimitiveDrawing'}) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        allbinary_java:rput({Stroke, circle}, Circle),
        erlang:put({Stroke, rectangle}, false),
        allbinary_java:rput({Stroke, outlineAlpha}, erlang:get({This, outlineOpacity})),
        allbinary_java:rput({Stroke, x1}, X),
        allbinary_java:rput({Stroke, y1}, Y),
        allbinary_java:rput({Stroke, x2}, EndX),
        allbinary_java:rput({Stroke, y2}, EndY),
        allbinary_java:rput({Stroke, size}, erlang:max(1, Size)),
        allbinary_java:rput({Stroke, fill}, case erlang:get({This, filled}) of true -> erlang:get({This, 'fill_pGDPrimitiveDrawing'}); false -> (-1) end),
        allbinary_java:rput({Stroke, opacity}, erlang:get({This, fillOpacity})),
        allbinary_java:rput({Stroke, outline}, erlang:get({This, 'outline_pGDPrimitiveDrawing'})),
        allbinary_java:rput({Stroke, thickness}, erlang:get({This, outlineSize})),
        (fun(Target_N71307) -> (erlang:get({Target_N71307, '$class'})):add(Target_N71307, Stroke) end)(array:get((fun(Target_N71317) -> (erlang:get({Target_N71317, '$class'})):getIndex(Target_N71317) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray})));
draw(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'Animation':draw(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

nextFrame(This) ->
        try
        case (not erlang:get({This, clearBetweenFrames})) of
            true ->
            allbinary_java:rput({This, animationList}, array:get((fun(Target_N71554) -> (erlang:get({Target_N71554, '$class'})):getIndex(Target_N71554) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'nextStroke_pGDPrimitiveDrawing'}, (erlang:get({This, 'nextStroke_pGDPrimitiveDrawing'}) bxor 1)),
        erlang:put({This, 'strokeIndex_pGDPrimitiveDrawing'}, erlang:get({This, 'nextStroke_pGDPrimitiveDrawing'})),
        allbinary_java:rput({This, animationList}, array:get((fun(Target_N71669) -> (erlang:get({Target_N71669, '$class'})):getIndex(Target_N71669) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
        (fun(Target_N71705) -> (erlang:get({Target_N71705, '$class'})):next(Target_N71705) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})),
        (fun(Target_N71728) -> (erlang:get({Target_N71728, '$class'})):clear(Target_N71728) end)(array:get((fun(Target_N71738) -> (erlang:get({Target_N71738, '$class'})):getIndex(Target_N71738) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
        (fun(Target_N71778) -> (erlang:get({Target_N71778, '$class'})):addAllList(Target_N71778, erlang:get({This, colorAnimationInUseList})) end)(erlang:get({This, colorAnimationCacheList})),
        (fun(Target_N71815) -> (erlang:get({Target_N71815, '$class'})):clear(Target_N71815) end)(erlang:get({This, colorAnimationInUseList})),
        (fun(Target_N71838) -> (erlang:get({Target_N71838, '$class'})):addAllList(Target_N71838, erlang:get({This, aRetangleFilledAnimationInUseList})) end)(erlang:get({This, aRetangleFilledAnimationCacheList})),
        (fun(Target_N71875) -> (erlang:get({Target_N71875, '$class'})):clear(Target_N71875) end)(erlang:get({This, aRetangleFilledAnimationInUseList}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addFillColor(This, BasicColor) ->
        case ((fun(Target_N71938) -> (erlang:get({Target_N71938, '$class'})):size(Target_N71938) end)(erlang:get({This, colorAnimationCacheList})) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N71923', colorAnimation}, 'Animation':new()),
            (fun(Target_N72241) -> (erlang:get({Target_N72241, '$class'})):setBasicColorP(Target_N72241, BasicColor) end)(erlang:get({local, ?MODULE, 'N71923', colorAnimation})),
            (fun(Target_N72272) -> (erlang:get({Target_N72272, '$class'})):add(Target_N72272, erlang:get({local, ?MODULE, 'N71923', colorAnimation})) end)(array:get((fun(Target_N72282) -> (erlang:get({Target_N72282, '$class'})):getIndex(Target_N72282) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N72329) -> (erlang:get({Target_N72329, '$class'})):add(Target_N72329, erlang:get({local, ?MODULE, 'N71923', colorAnimation})) end)(erlang:get({This, colorAnimationInUseList}));
            false ->
            erlang:put({local, ?MODULE, 'N71923', colorAnimation}, (fun(Target_N71988) -> (erlang:get({Target_N71988, '$class'})):removeAt(Target_N71988, ((((fun(Target_N72012) -> (erlang:get({Target_N72012, '$class'})):size(Target_N72012) end)(erlang:get({This, colorAnimationCacheList})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, colorAnimationCacheList}))),
            (fun(Target_N72066) -> (erlang:get({Target_N72066, '$class'})):setBasicColorP(Target_N72066, BasicColor) end)(erlang:get({local, ?MODULE, 'N71923', colorAnimation})),
            (fun(Target_N72097) -> (erlang:get({Target_N72097, '$class'})):add(Target_N72097, erlang:get({local, ?MODULE, 'N71923', colorAnimation})) end)(array:get((fun(Target_N72107) -> (erlang:get({Target_N72107, '$class'})):getIndex(Target_N72107) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N72154) -> (erlang:get({Target_N72154, '$class'})):add(Target_N72154, erlang:get({local, ?MODULE, 'N71923', colorAnimation})) end)(erlang:get({This, colorAnimationInUseList}))
        end.

addFillRectangle(This, X, Y, X2, Y2) when is_integer(X), is_integer(Y), is_integer(X2), is_integer(Y2) ->
        case ((fun(Target_N72422) -> (erlang:get({Target_N72422, '$class'})):size(Target_N72422) end)(erlang:get({This, aRetangleFilledAnimationCacheList})) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N72407', rectangleFilledAnimation}, 'ARectangleFilledAnimation':new()),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation}), x}, X),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation}), y}, Y),
            (fun(Target_N72914) -> (erlang:get({Target_N72914, '$class'})):setWidth(Target_N72914, (((X2 - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})),
            (fun(Target_N72958) -> (erlang:get({Target_N72958, '$class'})):setHeight(Target_N72958, (((Y2 - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})),
            (fun(Target_N73002) -> (erlang:get({Target_N73002, '$class'})):add(Target_N73002, erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})) end)(array:get((fun(Target_N73012) -> (erlang:get({Target_N73012, '$class'})):getIndex(Target_N73012) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N73059) -> (erlang:get({Target_N73059, '$class'})):add(Target_N73059, erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})) end)(erlang:get({This, aRetangleFilledAnimationInUseList}));
            false ->
            erlang:put({local, ?MODULE, 'N72407', rectangleFilledAnimation}, (fun(Target_N72472) -> (erlang:get({Target_N72472, '$class'})):removeAt(Target_N72472, ((((fun(Target_N72496) -> (erlang:get({Target_N72496, '$class'})):size(Target_N72496) end)(erlang:get({This, aRetangleFilledAnimationCacheList})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, aRetangleFilledAnimationCacheList}))),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation}), x}, X),
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation}), y}, Y),
            (fun(Target_N72616) -> (erlang:get({Target_N72616, '$class'})):setWidth(Target_N72616, (((X2 - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})),
            (fun(Target_N72660) -> (erlang:get({Target_N72660, '$class'})):setHeight(Target_N72660, (((Y2 - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})),
            (fun(Target_N72704) -> (erlang:get({Target_N72704, '$class'})):add(Target_N72704, erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})) end)(array:get((fun(Target_N72714) -> (erlang:get({Target_N72714, '$class'})):getIndex(Target_N72714) end)(erlang:get({This, 'circularIndexUtil_pGDPrimitiveDrawing'})), erlang:get({This, animationListArray}))),
            (fun(Target_N72761) -> (erlang:get({Target_N72761, '$class'})):add(Target_N72761, erlang:get({local, ?MODULE, 'N72407', rectangleFilledAnimation})) end)(erlang:get({This, aRetangleFilledAnimationInUseList}))
        end;
addFillRectangle(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':addFillRectangle(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73193'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73193'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73193', index}]] end,
        try
        AnimationList = erlang:get({This, animationList}),
        Size = (erlang:get({AnimationList, '$class'})):size(AnimationList),
        erlang:put({local, ?MODULE, 'N73193', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N73193', index}) < Size) of true ->
            try
            case allbinary_java:instance_of((erlang:get({AnimationList, '$class'})):get(AnimationList, erlang:get({local, ?MODULE, 'N73193', index})), 'Stroke') of
                true ->
                End = (erlang:get({This, '$class'})):paintStrokes(This, Graphics, AnimationList, erlang:get({local, ?MODULE, 'N73193', index}), X, Y),
                case (End > erlang:get({local, ?MODULE, 'N73193', index})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N73193', index}, (((End - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    throw('$continue');
                    false -> ok
                end;
                false -> ok
            end,
            (fun(Target_N73506) -> (erlang:get({Target_N73506, '$class'})):paintXY(Target_N73506, Graphics, X, Y) end)(((erlang:get({AnimationList, '$class'})):get(AnimationList, erlang:get({local, ?MODULE, 'N73193', index}))))
            catch throw:'$continue' -> ok end,
            erlang:put({local, ?MODULE, 'N73193', index}, ((erlang:get({local, ?MODULE, 'N73193', index}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73193'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N73754'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N73754'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N73754', animation}]] end,
        try
        AnimationList = erlang:get({This, animationList}),
        Size = (erlang:get({AnimationList, '$class'})):size(AnimationList),
        erlang:put({local, ?MODULE, 'N73754', animation}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N73754', animation}, (erlang:get({AnimationList, '$class'})):get(AnimationList, Index)),
            (fun(Target_N73947) -> (erlang:get({Target_N73947, '$class'})):paintThreedXYZ(Target_N73947, Graphics, X, Y, Z) end)(erlang:get({local, ?MODULE, 'N73754', animation}))
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N73754'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

