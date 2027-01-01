% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json.resource
% import org.allbinary.gdevelop.json.GDProjectStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.json.JSONObject

-module('GDResourceFactory').
-allbinary_package('org.allbinary.gdevelop.json.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, instance}, 'GDResourceFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    erlang:put({This,'KIND'}, "kind"),
    erlang:put({This,'IMAGE'}, "image"),
    erlang:put({This,'AUDIO'}, "audio"),
    erlang:put({This,'ATLAS'}, "atlas"),
    erlang:put({This,'SPINE'}, "spine"),
    erlang:put({This,'MODEL_3D'}, "model3D"),
    erlang:put({This,'FONT'}, "font"),
    erlang:put({This,'VIDEO'}, "video"),
    erlang:put({This,'JSON'}, "json"),
    erlang:put({This,'BITMAP_FONT'}, "bitmapFont"),
    erlang:put({This,'TILE_MAP'}, "tilemap"),
    erlang:put({This,'TILE_SET'}, "tileset"),
    ok.

'$fields'() -> [logUtil, 'KIND', 'IMAGE', 'AUDIO', 'ATLAS', 'SPINE', 'MODEL_3D', 'FONT', 'VIDEO', 'JSON', 'BITMAP_FONT', 'TILE_MAP', 'TILE_SET'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDResourceFactory', instance)).

get(This, Kind) when (is_list(Kind) orelse Kind =:= undefined) ->
        try
        case (erlang:get({This, 'ATLAS'}) =:= Kind) of
            true ->
            throw({'$return', erlang:get({This, 'ATLAS'})});
            false -> ok
        end,
        case (erlang:get({This, 'SPINE'}) =:= Kind) of
            true ->
            throw({'$return', erlang:get({This, 'SPINE'})});
            false -> ok
        end,
        case (erlang:get({This, 'MODEL_3D'}) =:= Kind) of
            true ->
            throw({'$return', erlang:get({This, 'MODEL_3D'})});
            false -> ok
        end,
        case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'IMAGE'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'IMAGE'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'AUDIO'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'AUDIO'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'FONT'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'FONT'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'VIDEO'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'VIDEO'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'JSON'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'JSON'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'TILE_MAP'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'TILE_MAP'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'TILE_SET'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'TILE_SET'})});
            false ->
            case ((erlang:get({Kind, '$class'})):compareTo(Kind, erlang:get({This, 'BITMAP_FONT'})) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'BITMAP_FONT'})});
            false ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):putF(Target_N66886, Kind, This, allbinary_java:handout({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            erlang:error({'RuntimeException', Kind})
        end
        end
        end
        end
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

create(This, JsonObject) ->
        try
        Kind = (erlang:get({This, '$class'})):get(This, (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({This, 'KIND'}))),
        case (((Kind =:= erlang:get({This, 'ATLAS'})) orelse (Kind =:= erlang:get({This, 'SPINE'}))) orelse (Kind =:= erlang:get({This, 'MODEL_3D'}))) of
            true ->
            throw({'$return', 'GDResource':new(Kind, JsonObject)});
            false -> ok
        end,
        case (Kind =:= erlang:get({This, 'IMAGE'})) of
            true ->
            throw({'$return', 'GDImageResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'AUDIO'})) of
            true ->
            throw({'$return', 'GDAudioResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'FONT'})) of
            true ->
            throw({'$return', 'GDFontResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'VIDEO'})) of
            true ->
            throw({'$return', 'GDVideoResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'JSON'})) of
            true ->
            throw({'$return', 'GDJsonResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'TILE_MAP'})) of
            true ->
            throw({'$return', 'GDJsonResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'TILE_SET'})) of
            true ->
            throw({'$return', 'GDJsonResource':new(Kind, JsonObject)});
            false ->
            case (Kind =:= erlang:get({This, 'BITMAP_FONT'})) of
            true ->
            throw({'$return', 'GDBitmapFontResource':new(Kind, JsonObject)});
            false ->
            erlang:error({'RuntimeException', Kind})
        end
        end
        end
        end
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

