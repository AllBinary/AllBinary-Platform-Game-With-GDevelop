% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.json
% import org.allbinary.gdevelop.extensions.builtin.sprite.GDParticleSystemParticleEmitterObject
% import org.allbinary.gdevelop.extensions.builtin.sprite.GDSpriteObject
% import org.allbinary.gdevelop.extensions.builtin.sprite.GDTileMapObject
% import org.json.JSONObject

-module('GDObjectFactory').
-allbinary_package('org.allbinary.gdevelop.json').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDObjectFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SPRITE_pGDObjectFactory'}, "Sprite"),
    erlang:put({This, 'TILE_MAP_pGDObjectFactory'}, "TileMap::TileMap"),
    erlang:put({This, 'PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory'}, "ParticleSystem::ParticleEmitter"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GDObjectFactory', instance)).

create(This, JsonObject) ->
        try
        GdProjectStrings = 'GDProjectStrings':getInstance(),
        Type = (erlang:get({JsonObject, '$class'})):getString(JsonObject, erlang:get({GdProjectStrings, 'TYPE'})),
        case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'SPRITE_pGDObjectFactory'})) =:= 0) of
            true ->
            throw({'$return', 'GDSpriteObject':new(erlang:get({This, 'SPRITE_pGDObjectFactory'}), JsonObject)});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory'})) =:= 0) of
            true ->
            throw({'$return', 'GDParticleSystemParticleEmitterObject':new(erlang:get({This, 'PARTICLE_SYSTEM_PARTICLE_EMITTER_pGDObjectFactory'}), JsonObject)});
            false ->
            case ((erlang:get({Type, '$class'})):compareTo(Type, erlang:get({This, 'TILE_MAP_pGDObjectFactory'})) =:= 0) of
            true ->
            throw({'$return', 'GDTileMapObject':new(erlang:get({This, 'TILE_MAP_pGDObjectFactory'}), JsonObject)});
            false ->
            throw({'$return', 'GDObject':new(Type, JsonObject)})
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

