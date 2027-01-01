% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.canvas.GDProjectEditor

-module('GDRenderView').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'EMPTY'}, 'GDRenderView':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,'layers_pGDRenderView'}, 'AllBinaryGameLayerManager':getNullInstance()),
    allbinary_java:init_field(This, left, 0),
    allbinary_java:init_field(This, top, 0),
    allbinary_java:init_field(This, 'width_pGDRenderView', 0),
    allbinary_java:init_field(This, 'height_pGDRenderView', 0),
    erlang:put({This,'excluded_pGDRenderView'}, ""),
    erlang:put({This,'projectPart_pGDRenderView'}, ""),
    ok.

'$fields'() -> ['layers_pGDRenderView', left, top, 'width_pGDRenderView', 'height_pGDRenderView', 'excluded_pGDRenderView', 'projectPart_pGDRenderView'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


showProject(This, Part, Width, Height) when (is_list(Part) orelse Part =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({This, 'width_pGDRenderView'}, Width),
        erlang:put({This, 'height_pGDRenderView'}, Height),
        allbinary_java:rput({This, 'projectPart_pGDRenderView'}, Part).

capture(This, Layers, Left, Top, Width, Height, Excluded) when is_integer(Left), is_integer(Top), is_integer(Width), is_integer(Height), (is_list(Excluded) orelse Excluded =:= undefined) ->
        allbinary_java:rput({This, 'layers_pGDRenderView'}, Layers),
        erlang:put({This, left}, Left),
        erlang:put({This, top}, Top),
        erlang:put({This, 'width_pGDRenderView'}, Width),
        erlang:put({This, 'height_pGDRenderView'}, Height),
        allbinary_java:rput({This, 'excluded_pGDRenderView'}, Excluded).

% throws Exception
paint(This, Graphics, X, Y, Width, Height) when is_integer(X), is_integer(Y), is_integer(Width), is_integer(Height) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66410'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66410'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66410', mapped}]] end,
        try
        try
        case (string:length(erlang:get({This, 'projectPart_pGDRenderView'})) > 0) of
            true ->
            Color = (erlang:get({Graphics, '$class'})):getColor(Graphics),
            (fun(Target_N66503) -> (erlang:get({Target_N66503, '$class'})):paintPart(Target_N66503, Graphics, erlang:get({This, 'projectPart_pGDRenderView'}), X, Y, erlang:get({This, 'width_pGDRenderView'}), erlang:get({This, 'height_pGDRenderView'})) end)('GDProjectEditor':getInstance()),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, Color),
            throw({'$return', true});
            false -> ok
        end,
        case ((((erlang:get({This, 'width_pGDRenderView'}) =< 0) orelse (erlang:get({This, 'height_pGDRenderView'}) =< 0)) orelse (Width =< 0)) orelse (Height =< 0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        ClipX = (erlang:get({Graphics, '$class'})):getClipX(Graphics),
        ClipY = (erlang:get({Graphics, '$class'})):getClipY(Graphics),
        ClipW = (erlang:get({Graphics, '$class'})):getClipWidth(Graphics),
        ClipH = (erlang:get({Graphics, '$class'})):getClipHeight(Graphics),
        case ((((X >= (((ClipX + ClipW) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) orelse (Y >= (((ClipY + ClipH) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) orelse ((((X + Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =< ClipX)) orelse ((((Y + Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000) =< ClipY)) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        Projection = 'GDCameraProjection':getInstance(),
        Saved = (erlang:get({Projection, '$class'})):clipViewport(Projection, Graphics, X, Y, Width, Height),
        erlang:put({local, ?MODULE, 'N66410', mapped}, false),
        try
            erlang:put({local, ?MODULE, 'N66410', mapped}, (erlang:get({Projection, '$class'})):viewport(Projection, Graphics, X, Y, (float(Width) / float(erlang:get({This, 'width_pGDRenderView'}))), (float(Height) / float(erlang:get({This, 'height_pGDRenderView'}))))),
            case (not erlang:get({local, ?MODULE, 'N66410', mapped})) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            lists:foreach(fun(I) ->
                try
                case (not allbinary_java:instance_of((fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):getLayerAt(Target_N67575, I) end)(erlang:get({This, 'layers_pGDRenderView'})), 'GDGameLayer')) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Item = (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):getLayerAt(Target_N67648, I) end)(erlang:get({This, 'layers_pGDRenderView'})),
                case ((((not (erlang:get({Item, '$class'})):isVisible(Item)) orelse (erlang:get({Item, '$class'})):isDestroyed(Item)) orelse (erlang:get({Item, renderView}) =/= erlang:get(allbinary_java:static_key('GDRenderView', 'EMPTY')))) orelse (erlang:get({This, 'excluded_pGDRenderView'}) =:= allbinary_java:handout({erlang:get({Item, gdObject}), name}))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                (erlang:get({Item, '$class'})):paintView(Item, Graphics, erlang:get({This, left}), erlang:get({This, top}), true)
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(((fun(Target_N67942) -> (erlang:get({Target_N67942, '$class'})):getSize(Target_N67942) end)(erlang:get({This, 'layers_pGDRenderView'})) - 1), 0, -1))
        after
            case erlang:get({local, ?MODULE, 'N66410', mapped}) of
                true ->
                (erlang:get({Projection, '$class'})):transform(Projection, Graphics, 1.0);
                false -> ok
            end,
            (erlang:get({Projection, '$class'})):restoreViewport(Projection, Graphics, Saved, ClipX, ClipY, ClipW, ClipH)
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66410'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

