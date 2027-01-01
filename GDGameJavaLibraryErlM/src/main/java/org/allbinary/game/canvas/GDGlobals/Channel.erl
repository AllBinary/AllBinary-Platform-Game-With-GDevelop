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
% package org.allbinary.game.canvas.GDGlobals
% import java.util.HashMap
% import java.util.HashSet
% import javax.microedition.media.Control
% import javax.microedition.media.control.RateControl
% import org.allbinary.game.layout.GDNode
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.microedition.media.Player
% import org.allbinary.media.audio.CompositeSound
% import org.allbinary.media.audio.NoPlayer
% import org.allbinary.media.audio.Sound
% import org.allbinary.media.audio.PlayerComposite
% import org.allbinary.game.identification.GroupFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ArrayUtil
% import org.allbinary.game.canvas.GDGlobals

-module('Channel').
-allbinary_package('org.allbinary.game.canvas.GDGlobals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, player, undefined),
    allbinary_java:init_field(This, volume, 0),
    allbinary_java:init_field(This, volumeFraction, 0.0),
    allbinary_java:init_field(This, paused, false),
    allbinary_java:init_field(This, spatial, false),
    allbinary_java:init_field(This, x, 0.0),
    allbinary_java:init_field(This, y, 0.0),
    allbinary_java:init_field(This, z, 0.0),
    ok.

'$fields'() -> [jouter, player, volume, volumeFraction, paused, spatial, x, y, z].


setVolume(This, Volume) when is_integer(Volume) ->
        try
        erlang:put({This, volume}, Volume),
        case (not erlang:get({This, spatial})) of
            true ->
            (fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):setPlaybackVolume(Target_N66266, erlang:get({This, player}), Volume) end)(erlang:get({This, jouter})),
            throw({'$return', ok});
            false -> ok
        end,
        Dx = (erlang:get({This, x}) - erlang:get({erlang:get({This, jouter}), 'listenerX_pGDGlobals'})),
        Dy = (erlang:get({This, y}) - erlang:get({erlang:get({This, jouter}), 'listenerY_pGDGlobals'})),
        Dz = (erlang:get({This, z}) - erlang:get({erlang:get({This, jouter}), 'listenerZ_pGDGlobals'})),
        Distance = math:sqrt((((Dx * Dx) + (Dy * Dy)) + (Dz * Dz))),
        Horizontal = allbinary_java:math_hypot(Dx, Dz),
        Pan = case (Horizontal == 0.0) of true -> 0; false -> (Dx / Horizontal) end,
        Level = allbinary_java:divide(((Volume * erlang:get({erlang:get({This, jouter}), 'masterVolume_pGDGlobals'})) * erlang:get({erlang:get({This, jouter}), 'soundShare_pGDGlobals'})), ((10000 * erlang:max(1, Distance)))),
        Angle = allbinary_java:divide((((Pan + 1.0)) * erlang:get(allbinary_java:static_key('Math', 'PI'))), 4),
        (fun(Target_N66973) -> (erlang:get({Target_N66973, '$class'})):setVolume(Target_N66973, trunc(erlang:round((Level * math:cos(Angle)))), trunc(erlang:round((Level * math:sin(Angle))))) end)(erlang:get({This, player}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

new(Jouter, Player, Volume) when is_integer(Volume) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, Player, Volume),
    This.

'$init'(This, Jouter, Player, Volume) when is_integer(Volume) ->
    init_fields(This),
        allbinary_java:rput({This, jouter}, Jouter),
        allbinary_java:rput({This, player}, Player),
        erlang:put({This, volume}, Volume).

