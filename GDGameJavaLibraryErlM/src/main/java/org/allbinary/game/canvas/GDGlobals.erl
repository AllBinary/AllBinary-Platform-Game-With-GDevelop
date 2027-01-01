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
% package org.allbinary.game.canvas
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
% import org.allbinary.game.canvas.GDGlobals.Channel
% import org.allbinary.game.canvas.GDExtensionSound

-module('GDGlobals').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'extensionNodes_pGDGlobals'}, 'HashMap':new()),
    allbinary_java:rput({This,implicitStructureStrings}, 'HashMap':new()),
    allbinary_java:init_field(This, selectedLeaderboardIndex, 0),
    erlang:put({This,highScoresTitle}, ""),
    erlang:put({This,highScoresNameArray}, array:new(0, {default, undefined})),
    erlang:put({This,highScoresLongArray}, array:new(0, {default, 0})),
    erlang:put({This,'masterVolume_pGDGlobals'}, 100.0),
    allbinary_java:init_field(This, 'listenerX_pGDGlobals', 0.0),
    allbinary_java:init_field(This, 'listenerY_pGDGlobals', 0.0),
    allbinary_java:init_field(This, 'listenerZ_pGDGlobals', 0.0),
    allbinary_java:rput({This,'pendingSoundPositions_pGDGlobals'}, 'HashMap':new()),
    erlang:put({This,'songShare_pGDGlobals'}, 100),
    erlang:put({This,'soundShare_pGDGlobals'}, 100),
    allbinary_java:rput({This,'songVolumes_pGDGlobals'}, 'HashMap':new()),
    allbinary_java:rput({This,soundChannels}, 'HashMap':new()),
    allbinary_java:rput({This,musicChannels}, 'HashMap':new()),
    allbinary_java:rput({This,'loadedSounds_pGDGlobals'}, 'HashSet':new()),
    allbinary_java:rput({This,'extensionSounds_pGDGlobals'}, 'HashMap':new()),
    allbinary_java:rput({This,'extraChannels_pGDGlobals'}, 'HashMap':new()),
    allbinary_java:rput({This,nullUtil}, 'NullUtil':getInstance()),
    allbinary_java:rput({This,arrayUtil}, 'ArrayUtil':getInstance()),
    allbinary_java:rput({This,groupFactory}, 'GroupFactory':getInstance()),
    allbinary_java:rput({This,commonStrings}, 'CommonStrings':getInstance()),
    ok.

'$fields'() -> ['extensionNodes_pGDGlobals', implicitStructureStrings, selectedLeaderboardIndex, highScoresTitle, highScoresNameArray, highScoresLongArray, 'masterVolume_pGDGlobals', 'listenerX_pGDGlobals', 'listenerY_pGDGlobals', 'listenerZ_pGDGlobals', 'pendingSoundPositions_pGDGlobals', 'songShare_pGDGlobals', 'soundShare_pGDGlobals', 'songVolumes_pGDGlobals', soundChannels, musicChannels, 'loadedSounds_pGDGlobals', 'extensionSounds_pGDGlobals', 'extraChannels_pGDGlobals', nullUtil, arrayUtil, groupFactory, commonStrings].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


registerExtensionNode(This, Name, Node) when (is_list(Name) orelse Name =:= undefined) ->
        case (Node =/= undefined) of
            true ->
            (fun(Target_N66172) -> (erlang:get({Target_N66172, '$class'})):put(Target_N66172, Name, Node) end)(erlang:get({This, 'extensionNodes_pGDGlobals'}));
            false -> ok
        end.

% throws Exception
extensionNode(This, Name, Registry) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case (fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):containsKey(Target_N66293, Name) end)(erlang:get({This, 'extensionNodes_pGDGlobals'})) of
            true ->
            throw({'$return', (fun(Target_N66331) -> (erlang:get({Target_N66331, '$class'})):get(Target_N66331, Name) end)(erlang:get({This, 'extensionNodes_pGDGlobals'}))});
            false -> ok
        end,
        (fun(Target_N66371) -> (erlang:get({Target_N66371, '$class'})):get(Target_N66371, Registry) end)((fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):getField(Target_N66378, Name) end)(erlang:get({Registry, '$class'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

positionSound(This, Index, X, Y, Z) when is_integer(Index), is_number(X), is_number(Y), is_number(Z) ->
        try
        Sound = (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):get(Target_N66988, Index) end)(erlang:get({This, soundChannels})),
        case (Sound =:= undefined) of
            true ->
            (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):put(Target_N67061, Index, array:from_list([X, Y, Z])) end)(erlang:get({This, 'pendingSoundPositions_pGDGlobals'})),
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({Sound, spatial}, true),
        allbinary_java:rput({Sound, x}, X),
        allbinary_java:rput({Sound, y}, Y),
        allbinary_java:rput({Sound, z}, Z),
        (erlang:get({Sound, '$class'})):setVolume(Sound, erlang:get({Sound, volume}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

moveListener(This, X, Y, Z) when is_number(X), is_number(Y), is_number(Z) ->
        try
        case (((erlang:get({This, 'listenerX_pGDGlobals'}) == X) andalso (erlang:get({This, 'listenerY_pGDGlobals'}) == Y)) andalso (erlang:get({This, 'listenerZ_pGDGlobals'}) == Z)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'listenerX_pGDGlobals'}, X),
        erlang:put({This, 'listenerY_pGDGlobals'}, Y),
        erlang:put({This, 'listenerZ_pGDGlobals'}, Z),
        lists:foreach(fun(Sound) ->
            case erlang:get({Sound, spatial}) of
                true ->
                (erlang:get({Sound, '$class'})):setVolume(Sound, erlang:get({Sound, volume}));
                false -> ok
            end
        end, allbinary_java:for_each_list((fun(Target_N67674) -> (erlang:get({Target_N67674, '$class'})):values(Target_N67674) end)(erlang:get({This, soundChannels}))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

masterVolume(This) ->
        erlang:get({This, 'masterVolume_pGDGlobals'}).

setPlaybackVolume(This, Player, Requested) when is_integer(Requested) ->
        Share = case (fun(Target_N68026) -> (erlang:get({Target_N68026, '$class'})):containsKey(Target_N68026, Player) end)(erlang:get({This, 'songVolumes_pGDGlobals'})) of true -> erlang:get({This, 'songShare_pGDGlobals'}); false -> erlang:get({This, 'soundShare_pGDGlobals'}) end,
        Level = trunc(erlang:round(((((float(Requested) * erlang:get({This, 'masterVolume_pGDGlobals'})) / 100.0) * float(Share)) / 100.0))),
        (erlang:get({Player, '$class'})):setVolume(Player, Level, Level).

setSongVolume(This, Player, Requested) when is_integer(Requested) ->
        (fun(Target_N68317) -> (erlang:get({Target_N68317, '$class'})):put(Target_N68317, Player, Requested) end)(erlang:get({This, 'songVolumes_pGDGlobals'})),
        (erlang:get({This, '$class'})):setPlaybackVolume(This, Player, Requested).

songLevel(This, Requested) when is_integer(Requested) ->
        ((((Requested * erlang:get({This, 'songShare_pGDGlobals'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 100).

setVolumeShares(This, SongShare, SoundShare) when is_integer(SongShare), is_integer(SoundShare) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68544'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68544'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N68544', channel}, {local, ?MODULE, 'N68544', channel}]] end,
        try
        try
        case ((erlang:get({This, 'songShare_pGDGlobals'}) =:= SongShare) andalso (erlang:get({This, 'soundShare_pGDGlobals'}) =:= SoundShare)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'songShare_pGDGlobals'}, SongShare),
        erlang:put({This, 'soundShare_pGDGlobals'}, SoundShare),
        lists:foreach(fun(Player) ->
            (erlang:get({This, '$class'})):setPlaybackVolume(This, Player, (fun(Target_N68706) -> (erlang:get({Target_N68706, '$class'})):get(Target_N68706, Player) end)(erlang:get({This, 'songVolumes_pGDGlobals'})))
        end, allbinary_java:for_each_list((fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):keySet(Target_N68741) end)(erlang:get({This, 'songVolumes_pGDGlobals'})))),
        lists:foreach(fun(Item_N68791) -> erlang:put({local, ?MODULE, 'N68544', channel}, Item_N68791),
            (fun(Target_N68802) -> (erlang:get({Target_N68802, '$class'})):setVolume(Target_N68802, erlang:get({erlang:get({local, ?MODULE, 'N68544', channel}), volume})) end)(erlang:get({local, ?MODULE, 'N68544', channel}))
        end, allbinary_java:for_each_list((fun(Target_N68840) -> (erlang:get({Target_N68840, '$class'})):values(Target_N68840) end)(erlang:get({This, soundChannels})))),
        lists:foreach(fun(Item_N68890) -> erlang:put({local, ?MODULE, 'N68544', channel}, Item_N68890),
            (fun(Target_N68901) -> (erlang:get({Target_N68901, '$class'})):setVolume(Target_N68901, erlang:get({erlang:get({local, ?MODULE, 'N68544', channel}), volume})) end)(erlang:get({local, ?MODULE, 'N68544', channel}))
        end, allbinary_java:for_each_list((fun(Target_N68939) -> (erlang:get({Target_N68939, '$class'})):values(Target_N68939) end)(erlang:get({This, musicChannels}))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68544'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

setMasterVolume(This, Value) when is_number(Value) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69049'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69049'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69049', channel}, {local, ?MODULE, 'N69049', channel}]] end,
        try
        erlang:put({This, 'masterVolume_pGDGlobals'}, erlang:max(0, erlang:min(100, Value))),
        lists:foreach(fun(Item_N69131) -> erlang:put({local, ?MODULE, 'N69049', channel}, Item_N69131),
            (fun(Target_N69142) -> (erlang:get({Target_N69142, '$class'})):setVolume(Target_N69142, erlang:get({erlang:get({local, ?MODULE, 'N69049', channel}), volume})) end)(erlang:get({local, ?MODULE, 'N69049', channel}))
        end, allbinary_java:for_each_list((fun(Target_N69180) -> (erlang:get({Target_N69180, '$class'})):values(Target_N69180) end)(erlang:get({This, soundChannels})))),
        lists:foreach(fun(Item_N69230) -> erlang:put({local, ?MODULE, 'N69049', channel}, Item_N69230),
            (fun(Target_N69241) -> (erlang:get({Target_N69241, '$class'})):setVolume(Target_N69241, erlang:get({erlang:get({local, ?MODULE, 'N69049', channel}), volume})) end)(erlang:get({local, ?MODULE, 'N69049', channel}))
        end, allbinary_java:for_each_list((fun(Target_N69279) -> (erlang:get({Target_N69279, '$class'})):values(Target_N69279) end)(erlang:get({This, musicChannels}))))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69049'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
playExtensionSound(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (erlang:get({This, '$class'})):playExtensionSound(This, Name, 100).

% throws Exception
playExtensionSound(This, Name, Volume) when (is_list(Name) orelse Name =:= undefined), is_integer(Volume) ->
        case ((((not lists:suffix(".wav", Name)) orelse (string:find(Name, "/") =/= nomatch)) orelse (string:find(Name, "\\") =/= nomatch)) orelse (string:find(Name, "..") =/= nomatch)) of
            true ->
            erlang:error({'IllegalArgumentException', "Expected a packaged WAV resource"});
            false -> ok
        end,
        case (not (fun(Target_N69928) -> (erlang:get({Target_N69928, '$class'})):containsKey(Target_N69928, Name) end)(erlang:get({This, 'extensionSounds_pGDGlobals'}))) of
            true ->
            (fun(Target_N69967) -> (erlang:get({Target_N69967, '$class'})):put(Target_N69967, Name, 'GDExtensionSound':new(Name)) end)(erlang:get({This, 'extensionSounds_pGDGlobals'}));
            false -> ok
        end,
        Player = (erlang:get({This, '$class'})):prepareAudio(This, (fun(Target_N70054) -> (erlang:get({Target_N70054, '$class'})):get(Target_N70054, Name) end)(erlang:get({This, 'extensionSounds_pGDGlobals'}))),
        (erlang:get({This, '$class'})):setPlaybackVolume(This, Player, Volume),
        (erlang:get({Player, '$class'})):start(Player).

% throws Exception
prepareAudio(This, Sound) ->
        (fun(Target_N70242) -> (erlang:get({Target_N70242, '$class'})):add(Target_N70242, Sound) end)(erlang:get({This, 'loadedSounds_pGDGlobals'})),
        case ((erlang:get({Sound, '$class'})):getPlayerP(Sound) =:= erlang:get(allbinary_java:static_key('NoPlayer', 'NO_PLAYER'))) of
            true ->
            (erlang:get({Sound, '$class'})):init(Sound);
            false -> ok
        end,
        (erlang:get({Sound, '$class'})):getPlayerP(Sound).

% throws Exception
includeLoadedAudio(This, Sounds) ->
        lists:foreach(fun(I) ->
            (fun(Target_N70452) -> (erlang:get({Target_N70452, '$class'})):add(Target_N70452, (erlang:get({Sounds, '$class'})):get(Sounds, I)) end)(erlang:get({This, 'loadedSounds_pGDGlobals'}))
        end, allbinary_java:seq(0, (erlang:get({Sounds, '$class'})):size(Sounds) - 1)).

% throws Exception
unloadAllAudio(This, Channels) when (is_tuple(Channels) orelse Channels =:= undefined) ->
        lists:foreach(fun(Sound) ->
            (erlang:get({This, '$class'})):unloadAudio(This, Sound)
        end, allbinary_java:for_each_list('HashSet':new(erlang:get({This, 'loadedSounds_pGDGlobals'})))),
        (fun(Target_N70762) -> (erlang:get({Target_N70762, '$class'})):clear(Target_N70762) end)(erlang:get({This, musicChannels})),
        (fun(Target_N70785) -> (erlang:get({Target_N70785, '$class'})):clear(Target_N70785) end)(erlang:get({This, 'pendingSoundPositions_pGDGlobals'})),
        (fun(Target_N70808) -> (erlang:get({Target_N70808, '$class'})):clear(Target_N70808) end)(erlang:get({This, soundChannels})),
        (fun(Target_N70831) -> (erlang:get({Target_N70831, '$class'})):clear(Target_N70831) end)(erlang:get({This, 'extraChannels_pGDGlobals'})),
        lists:foreach(fun(List) ->
            case (List =/= undefined) of
                true ->
                (erlang:get({List, '$class'})):clear(List);
                false -> ok
            end
        end, allbinary_java:for_each_list(Channels)).

removeChannels(Channels, Player) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71007'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71007'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71007', index}, {local, ?MODULE, 'N71007', index}]] end,
        try
        Matching = 'HashSet':new(),
        lists:foreach(fun(Item_N71087) -> erlang:put({local, ?MODULE, 'N71007', index}, Item_N71087),
            case (erlang:get({(erlang:get({Channels, '$class'})):get(Channels, erlang:get({local, ?MODULE, 'N71007', index})), player}) =:= Player) of
                true ->
                (erlang:get({Matching, '$class'})):add(Matching, erlang:get({local, ?MODULE, 'N71007', index}));
                false -> ok
            end
        end, allbinary_java:for_each_list((erlang:get({Channels, '$class'})):keySet(Channels))),
        lists:foreach(fun(Item_N71234) -> erlang:put({local, ?MODULE, 'N71007', index}, Item_N71234),
            (erlang:get({Channels, '$class'})):remove(Channels, erlang:get({local, ?MODULE, 'N71007', index}))
        end, allbinary_java:for_each_list(Matching))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71007'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
unloadAudio(This, Sound) ->
        try
        (fun(Target_N71416) -> (erlang:get({Target_N71416, '$class'})):remove(Target_N71416, Sound) end)(erlang:get({This, 'loadedSounds_pGDGlobals'})),
        case ((erlang:get({Sound, '$class'})):getPlayerP(Sound) =:= erlang:get(allbinary_java:static_key('NoPlayer', 'NO_PLAYER'))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Player = (erlang:get({Sound, '$class'})):getPlayerP(Sound),
        'GDGlobals':removeChannels(erlang:get({This, soundChannels}), Player),
        'GDGlobals':removeChannels(erlang:get({This, musicChannels}), Player),
        (fun(Target_N71635) -> (erlang:get({Target_N71635, '$class'})):remove(Target_N71635, Player) end)(erlang:get({This, 'songVolumes_pGDGlobals'})),
        (erlang:get({Player, '$class'})):stop(Player),
        (erlang:get({Player, '$class'})):deallocate(Player),
        (erlang:get({Player, '$class'})):close(Player),
        (erlang:get({Sound, '$class'})):setPlayerP(Sound, allbinary_java:handout(allbinary_java:static_key('NoPlayer', 'NO_PLAYER')))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

musicPaused(This, Index) when is_integer(Index) ->
        Music = (fun(Target_N71846) -> (erlang:get({Target_N71846, '$class'})):get(Target_N71846, Index) end)(erlang:get({This, musicChannels})),
        ((Music =/= undefined) andalso erlang:get({Music, paused})).

musicPlaying(This, Index) when is_integer(Index) ->
        Music = (fun(Target_N72000) -> (erlang:get({Target_N72000, '$class'})):get(Target_N72000, Index) end)(erlang:get({This, musicChannels})),
        (((Music =/= undefined) andalso (not erlang:get({Music, paused}))) andalso ((fun(Target_N72099) -> (erlang:get({Target_N72099, '$class'})):getState(Target_N72099) end)(erlang:get({Music, player})) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED')))).

soundPaused(This, Index) when is_integer(Index) ->
        Channel = (fun(Target_N72209) -> (erlang:get({Target_N72209, '$class'})):get(Target_N72209, Index) end)(erlang:get({This, soundChannels})),
        ((Channel =/= undefined) andalso erlang:get({Channel, paused})).

soundStopped(This, Index) when is_integer(Index) ->
        try
        Channel = (fun(Target_N72363) -> (erlang:get({Target_N72363, '$class'})):get(Target_N72363, Index) end)(erlang:get({This, soundChannels})),
        case (Channel =:= undefined) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        case erlang:get({Channel, paused}) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        State = (fun(Target_N72497) -> (erlang:get({Target_N72497, '$class'})):getState(Target_N72497) end)(erlang:get({Channel, player})),
        ((State =:= erlang:get(allbinary_java:static_key('Player', 'PREFETCHED'))) orelse (State =:= erlang:get(allbinary_java:static_key('Player', 'CLOSED'))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

channelIndex(This, Expression, Argument) when (is_list(Argument) orelse Argument =:= undefined) ->
        erlang:put({local, ?MODULE, 'N72729', objects}, array:from_list(["", allbinary_java:rc_slot(Argument)])),
        begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N72798 = (erlang:get({Expression, '$class'})):processExtensionParams(Expression, allbinary_java:handout({local, ?MODULE, 'N72729', objects}), array:new(2, {default, 0}), array:new(2, {default, 0}), array:new(2, {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N72815 -> allbinary_java:out_array_back({local, ?MODULE, 'N72729', objects}, OutArray_N72815) end, OutArrayCall_N72798 end,
        (fun(Target_N72886) -> (erlang:get({Target_N72886, '$class'})):intValue(Target_N72886) end)(((erlang:get({Expression, '$class'})):getReturnValue(Expression))).

channelList(This, Channels, Index) when (is_tuple(Channels) orelse Channels =:= undefined), is_integer(Index) ->
        try
        case ((Index >= 0) andalso (Index < array:size(Channels))) of
            true ->
            throw({'$return', array:get(Index, Channels)});
            false -> ok
        end,
        case (Index < 0) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Negative channel ", Index])});
            false -> ok
        end,
        case (not (fun(Target_N73161) -> (erlang:get({Target_N73161, '$class'})):containsKey(Target_N73161, Index) end)(erlang:get({This, 'extraChannels_pGDGlobals'}))) of
            true ->
            (fun(Target_N73200) -> (erlang:get({Target_N73200, '$class'})):put(Target_N73200, Index, 'BasicArrayListD':new()) end)(erlang:get({This, 'extraChannels_pGDGlobals'}));
            false -> ok
        end,
        (fun(Target_N73249) -> (erlang:get({Target_N73249, '$class'})):get(Target_N73249, Index) end)(erlang:get({This, 'extraChannels_pGDGlobals'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
stopSoundChannel(This, Index) when is_integer(Index) ->
        Channel = (fun(Target_N73380) -> (erlang:get({Target_N73380, '$class'})):remove(Target_N73380, Index) end)(erlang:get({This, soundChannels})),
        case (Channel =/= undefined) of
            true ->
            (fun(Target_N73453) -> (erlang:get({Target_N73453, '$class'})):stop(Target_N73453) end)(erlang:get({Channel, player}));
            false -> ok
        end.

% throws Exception
stopMusicChannel(This, Index) when is_integer(Index) ->
        Channel = (fun(Target_N73558) -> (erlang:get({Target_N73558, '$class'})):remove(Target_N73558, Index) end)(erlang:get({This, musicChannels})),
        case (Channel =/= undefined) of
            true ->
            (fun(Target_N73631) -> (erlang:get({Target_N73631, '$class'})):stop(Target_N73631) end)(erlang:get({Channel, player}));
            false -> ok
        end.

pitch(Channel) ->
        try
        case (Channel =:= undefined) of
            true ->
            throw({'$return', 1.0});
            false -> ok
        end,
        Control = (fun(Target_N73771) -> (erlang:get({Target_N73771, '$class'})):getControl(Target_N73771, "RateControl") end)(erlang:get({Channel, player})),
        case allbinary_java:instance_of(Control, 'RateControl') of
            true ->
            throw({'$return', ((erlang:get({(Control), '$class'})):getRate((Control)) / 100000.0)});
            false -> ok
        end,
        1.0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

applyPitch(Player, Pitch) when is_number(Pitch) ->
        Control = (erlang:get({Player, '$class'})):getControl(Player, "RateControl"),
        case allbinary_java:instance_of(Control, 'RateControl') of
            true ->
            (erlang:get({(Control), '$class'})):setRate((Control), trunc(erlang:round((erlang:max(0.5, erlang:min(4, Pitch)) * 100000))));
            false -> ok
        end.

trackSound(This, Index, Player, Volume) when is_integer(Index), is_integer(Volume) ->
        (fun(Target_N74255) -> (erlang:get({Target_N74255, '$class'})):put(Target_N74255, Index, 'Channel':new(This, Player, Volume)) end)(erlang:get({This, soundChannels})),
        allbinary_java:took({local, ?MODULE, 'N74244', pending}, (fun(Target_N74337) -> (erlang:get({Target_N74337, '$class'})):remove(Target_N74337, Index) end)(erlang:get({This, 'pendingSoundPositions_pGDGlobals'}))),
        case (erlang:get({local, ?MODULE, 'N74244', pending}) =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):positionSound(This, Index, array:get(0, erlang:get({local, ?MODULE, 'N74244', pending})), array:get(1, erlang:get({local, ?MODULE, 'N74244', pending})), array:get(2, erlang:get({local, ?MODULE, 'N74244', pending})));
            false -> ok
        end.

trackMusic(This, Index, Player, Volume) when is_integer(Index), is_integer(Volume) ->
        (fun(Target_N74580) -> (erlang:get({Target_N74580, '$class'})):put(Target_N74580, Player, Volume) end)(erlang:get({This, 'songVolumes_pGDGlobals'})),
        (fun(Target_N74622) -> (erlang:get({Target_N74622, '$class'})):put(Target_N74622, Index, 'Channel':new(This, Player, Volume)) end)(erlang:get({This, musicChannels})).

