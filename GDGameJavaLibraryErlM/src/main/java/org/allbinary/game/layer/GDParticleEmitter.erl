% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import java.util.Arrays
% import java.util.Random
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDParticleEmitter.Particle
% import org.allbinary.game.layer.GDWorldImage

-module('GDParticleEmitter').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'particles_pGDParticleEmitter', undefined),
    allbinary_java:rput({This,'random_pGDParticleEmitter'}, 'JavaRandom':new()),
    allbinary_java:init_field(This, 'count_pGDParticleEmitter', 0),
    allbinary_java:init_field(This, 'remaining_pGDParticleEmitter', 0),
    allbinary_java:init_field(This, 'credit_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'flow_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'autoDestroy_pGDParticleEmitter', false),
    allbinary_java:init_field(This, 'radius_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'angle_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'arc_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'force_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'forceRange_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'lifetime_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'lifeRange_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'gravityX_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'gravityY_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'start_pGDParticleEmitter', undefined),
    allbinary_java:init_field(This, 'end_pGDParticleEmitter', undefined),
    allbinary_java:init_field(This, 'additive_pGDParticleEmitter', false),
    allbinary_java:init_field(This, 'line_pGDParticleEmitter', false),
    allbinary_java:init_field(This, 'width_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'height_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'initialSize_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'sizeChange_pGDParticleEmitter', 0.0),
    erlang:put({This,'texture_pGDParticleEmitter'}, array:from_list([(-1)])),
    erlang:put({This,'textureWidth_pGDParticleEmitter'}, 1),
    erlang:put({This,'textureHeight_pGDParticleEmitter'}, 1),
    erlang:put({This,'pixels_pGDParticleEmitter'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'disk_pGDParticleEmitter', false),
    allbinary_java:init_field(This, 'minSpin_pGDParticleEmitter', 0.0),
    allbinary_java:init_field(This, 'spinRange_pGDParticleEmitter', 0.0),
    ok.

'$fields'() -> ['particles_pGDParticleEmitter', 'random_pGDParticleEmitter', 'count_pGDParticleEmitter', 'remaining_pGDParticleEmitter', 'credit_pGDParticleEmitter', 'flow_pGDParticleEmitter', 'autoDestroy_pGDParticleEmitter', 'radius_pGDParticleEmitter', 'angle_pGDParticleEmitter', 'arc_pGDParticleEmitter', 'force_pGDParticleEmitter', 'forceRange_pGDParticleEmitter', 'lifetime_pGDParticleEmitter', 'lifeRange_pGDParticleEmitter', 'gravityX_pGDParticleEmitter', 'gravityY_pGDParticleEmitter', 'start_pGDParticleEmitter', 'end_pGDParticleEmitter', 'additive_pGDParticleEmitter', 'line_pGDParticleEmitter', 'width_pGDParticleEmitter', 'height_pGDParticleEmitter', 'initialSize_pGDParticleEmitter', 'sizeChange_pGDParticleEmitter', 'texture_pGDParticleEmitter', 'textureWidth_pGDParticleEmitter', 'textureHeight_pGDParticleEmitter', 'pixels_pGDParticleEmitter', 'disk_pGDParticleEmitter', 'minSpin_pGDParticleEmitter', 'spinRange_pGDParticleEmitter'].


new(Capacity, Tank, Flow, AutoDestroy, Radius, FromAngle, ToAngle, MinForce, MaxForce, MinLife, MaxLife, GravityX, GravityY, Start, End, Additive, Line, Width, Height, InitialSize, FinalSize, Resource) when is_integer(Capacity), is_integer(Tank), is_number(Flow), is_boolean(AutoDestroy), is_number(Radius), is_number(FromAngle), is_number(ToAngle), is_number(MinForce), is_number(MaxForce), is_number(MinLife), is_number(MaxLife), is_number(GravityX), is_number(GravityY), (is_tuple(Start) orelse Start =:= undefined), (is_tuple(End) orelse End =:= undefined), is_boolean(Additive), is_boolean(Line), is_number(Width), is_number(Height), is_number(InitialSize), is_number(FinalSize), (is_list(Resource) orelse Resource =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Capacity, Tank, Flow, AutoDestroy, Radius, FromAngle, ToAngle, MinForce, MaxForce, MinLife, MaxLife, GravityX, GravityY, Start, End, Additive, Line, Width, Height, InitialSize, FinalSize, Resource),
    This.

'$init'(This, Capacity, Tank, Flow, AutoDestroy, Radius, FromAngle, ToAngle, MinForce, MaxForce, MinLife, MaxLife, GravityX, GravityY, Start, End, Additive, Line, Width, Height, InitialSize, FinalSize, Resource) when is_integer(Capacity), is_integer(Tank), is_number(Flow), is_boolean(AutoDestroy), is_number(Radius), is_number(FromAngle), is_number(ToAngle), is_number(MinForce), is_number(MaxForce), is_number(MinLife), is_number(MaxLife), is_number(GravityX), is_number(GravityY), (is_tuple(Start) orelse Start =:= undefined), (is_tuple(End) orelse End =:= undefined), is_boolean(Additive), is_boolean(Line), is_number(Width), is_number(Height), is_number(InitialSize), is_number(FinalSize), (is_list(Resource) orelse Resource =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'particles_pGDParticleEmitter'}, array:new(erlang:max(1, Capacity), {default, undefined})),
        erlang:put({This, 'flow_pGDParticleEmitter'}, Flow),
        erlang:put({This, 'autoDestroy_pGDParticleEmitter'}, AutoDestroy),
        erlang:put({This, 'radius_pGDParticleEmitter'}, Radius),
        erlang:put({This, 'angle_pGDParticleEmitter'}, FromAngle),
        erlang:put({This, 'arc_pGDParticleEmitter'}, (ToAngle - FromAngle)),
        erlang:put({This, 'force_pGDParticleEmitter'}, MinForce),
        erlang:put({This, 'forceRange_pGDParticleEmitter'}, (MaxForce - MinForce)),
        erlang:put({This, 'lifetime_pGDParticleEmitter'}, MinLife),
        erlang:put({This, 'lifeRange_pGDParticleEmitter'}, (MaxLife - MinLife)),
        erlang:put({This, 'gravityX_pGDParticleEmitter'}, GravityX),
        erlang:put({This, 'gravityY_pGDParticleEmitter'}, GravityY),
        allbinary_java:took({This, 'start_pGDParticleEmitter'}, Start),
        allbinary_java:took({This, 'end_pGDParticleEmitter'}, End),
        erlang:put({This, 'additive_pGDParticleEmitter'}, Additive),
        erlang:put({This, 'line_pGDParticleEmitter'}, Line),
        erlang:put({This, 'width_pGDParticleEmitter'}, Width),
        erlang:put({This, 'height_pGDParticleEmitter'}, Height),
        erlang:put({This, 'initialSize_pGDParticleEmitter'}, (InitialSize * 0.01)),
        erlang:put({This, 'sizeChange_pGDParticleEmitter'}, (((FinalSize - InitialSize)) * 0.01)),
        case ((not Line) andalso (not (Resource =:= ""))) of
            true ->
            Image = 'GDWorldImage':load(Resource),
            erlang:put({This, 'textureWidth_pGDParticleEmitter'}, (erlang:get({Image, '$class'})):getWidth(Image)),
            erlang:put({This, 'textureHeight_pGDParticleEmitter'}, (erlang:get({Image, '$class'})):getHeight(Image)),
            erlang:put({This, 'texture_pGDParticleEmitter'}, array:new((((erlang:get({This, 'textureWidth_pGDParticleEmitter'}) * erlang:get({This, 'textureHeight_pGDParticleEmitter'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N67559 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({This, 'texture_pGDParticleEmitter'}), 0, erlang:get({This, 'textureWidth_pGDParticleEmitter'}), 0, 0, erlang:get({This, 'textureWidth_pGDParticleEmitter'}), erlang:get({This, 'textureHeight_pGDParticleEmitter'})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N67576 -> allbinary_java:out_array_back({This, 'texture_pGDParticleEmitter'}, OutArray_N67576) end, OutArrayCall_N67559 end;
            false -> ok
        end,
        erlang:put({This, 'remaining_pGDParticleEmitter'}, Tank).

configureRendering(This, Disk, MinSpin, MaxSpin) when is_boolean(Disk), is_number(MinSpin), is_number(MaxSpin) ->
        erlang:put({This, 'disk_pGDParticleEmitter'}, Disk),
        erlang:put({This, 'minSpin_pGDParticleEmitter'}, ((MinSpin) * math:pi() / 180)),
        erlang:put({This, 'spinRange_pGDParticleEmitter'}, (((MaxSpin - MinSpin)) * math:pi() / 180)).

size(This) ->
        erlang:get({This, 'count_pGDParticleEmitter'}).

emit(This) ->
        case (array:get(erlang:get({This, 'count_pGDParticleEmitter'}), erlang:get({This, 'particles_pGDParticleEmitter'})) =:= undefined) of
            true ->
            OutWriterOld_N68543 = erlang:get({This, 'particles_pGDParticleEmitter'}),
            erlang:put({This, 'particles_pGDParticleEmitter'}, allbinary_java:rc_set(erlang:get({This, 'count_pGDParticleEmitter'}), 'Particle':new(), erlang:get({This, 'particles_pGDParticleEmitter'}))), allbinary_java:publish_array_update(OutWriterOld_N68543, erlang:get({This, 'particles_pGDParticleEmitter'}), {This, 'particles_pGDParticleEmitter'});
            false -> ok
        end,
        Particle = array:get(allbinary_java:first(erlang:get({This, 'count_pGDParticleEmitter'}), erlang:put({This, 'count_pGDParticleEmitter'}, ((erlang:get({This, 'count_pGDParticleEmitter'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({This, 'particles_pGDParticleEmitter'})),
        Direction = (((erlang:get({This, 'angle_pGDParticleEmitter'}) + (erlang:get({This, 'arc_pGDParticleEmitter'}) * (fun(Target_N68720) -> (erlang:get({Target_N68720, '$class'})):nextDouble(Target_N68720) end)(erlang:get({This, 'random_pGDParticleEmitter'}))))) * math:pi() / 180),
        Speed = (erlang:get({This, 'force_pGDParticleEmitter'}) + (erlang:get({This, 'forceRange_pGDParticleEmitter'}) * (fun(Target_N68803) -> (erlang:get({Target_N68803, '$class'})):nextDouble(Target_N68803) end)(erlang:get({This, 'random_pGDParticleEmitter'})))),
        Distance = (erlang:get({This, 'radius_pGDParticleEmitter'}) * math:sqrt((fun(Target_N68886) -> (erlang:get({Target_N68886, '$class'})):nextDouble(Target_N68886) end)(erlang:get({This, 'random_pGDParticleEmitter'})))),
        Bearing = (((fun(Target_N68946) -> (erlang:get({Target_N68946, '$class'})):nextDouble(Target_N68946) end)(erlang:get({This, 'random_pGDParticleEmitter'})) * 2) * erlang:get(allbinary_java:static_key('Math', 'PI'))),
        allbinary_java:rput({Particle, x}, (Distance * math:cos(Bearing))),
        allbinary_java:rput({Particle, y}, (Distance * math:sin(Bearing))),
        allbinary_java:rput({Particle, vx}, (Speed * math:cos(Direction))),
        allbinary_java:rput({Particle, vy}, (Speed * math:sin(Direction))),
        erlang:put({Particle, age}, 0),
        allbinary_java:rput({Particle, spin}, (erlang:get({This, 'minSpin_pGDParticleEmitter'}) + (erlang:get({This, 'spinRange_pGDParticleEmitter'}) * (fun(Target_N69341) -> (erlang:get({Target_N69341, '$class'})):nextDouble(Target_N69341) end)(erlang:get({This, 'random_pGDParticleEmitter'}))))),
        allbinary_java:rput({Particle, bearing}, Direction),
        allbinary_java:took({Particle, life}, erlang:max(0.001, (erlang:get({This, 'lifetime_pGDParticleEmitter'}) + (erlang:get({This, 'lifeRange_pGDParticleEmitter'}) * (fun(Target_N69471) -> (erlang:get({Target_N69471, '$class'})):nextDouble(Target_N69471) end)(erlang:get({This, 'random_pGDParticleEmitter'})))))),
        case (erlang:get({This, 'remaining_pGDParticleEmitter'}) > 0) of
            true ->
            erlang:put({This, 'remaining_pGDParticleEmitter'}, ((erlang:get({This, 'remaining_pGDParticleEmitter'}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
            false -> ok
        end.

step(This, Elapsed) when is_integer(Elapsed) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69564'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69564'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69564', i}]] end,
        try
        Seconds = (float(Elapsed) * 0.001),
        lists:foreach(fun(I) ->
            try
            Particle = array:get(I, erlang:get({This, 'particles_pGDParticleEmitter'})),
            allbinary_java:rput({Particle, age}, (erlang:get({Particle, age}) + Seconds)),
            case (erlang:get({Particle, age}) >= erlang:get({Particle, life})) of
                true ->
                OutWriterOld_N69765 = erlang:get({This, 'particles_pGDParticleEmitter'}),
            erlang:put({This, 'particles_pGDParticleEmitter'}, allbinary_java:rc_set(I, array:get(begin erlang:put({This, 'count_pGDParticleEmitter'}, ((erlang:get({This, 'count_pGDParticleEmitter'}) - 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:get({This, 'count_pGDParticleEmitter'}) end, erlang:get({This, 'particles_pGDParticleEmitter'})), erlang:get({This, 'particles_pGDParticleEmitter'}))), allbinary_java:publish_array_update(OutWriterOld_N69765, erlang:get({This, 'particles_pGDParticleEmitter'}), {This, 'particles_pGDParticleEmitter'}),
                OutWriterOld_N69828 = erlang:get({This, 'particles_pGDParticleEmitter'}),
            erlang:put({This, 'particles_pGDParticleEmitter'}, allbinary_java:rc_set(erlang:get({This, 'count_pGDParticleEmitter'}), Particle, erlang:get({This, 'particles_pGDParticleEmitter'}))), allbinary_java:publish_array_update(OutWriterOld_N69828, erlang:get({This, 'particles_pGDParticleEmitter'}), {This, 'particles_pGDParticleEmitter'}),
                throw('$continue');
                false -> ok
            end,
            allbinary_java:rput({Particle, x}, (erlang:get({Particle, x}) + (((erlang:get({Particle, vx}) + ((erlang:get({This, 'gravityX_pGDParticleEmitter'}) * Seconds) * 0.5))) * Seconds))),
            allbinary_java:rput({Particle, y}, (erlang:get({Particle, y}) + (((erlang:get({Particle, vy}) + ((erlang:get({This, 'gravityY_pGDParticleEmitter'}) * Seconds) * 0.5))) * Seconds))),
            allbinary_java:rput({Particle, vx}, (erlang:get({Particle, vx}) + (erlang:get({This, 'gravityX_pGDParticleEmitter'}) * Seconds))),
            allbinary_java:rput({Particle, vy}, (erlang:get({Particle, vy}) + (erlang:get({This, 'gravityY_pGDParticleEmitter'}) * Seconds)))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq((((erlang:get({This, 'count_pGDParticleEmitter'}) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        erlang:put({This, 'credit_pGDParticleEmitter'}, (erlang:get({This, 'credit_pGDParticleEmitter'}) + case (erlang:get({This, 'flow_pGDParticleEmitter'}) < 0.0) of true -> array:size(erlang:get({This, 'particles_pGDParticleEmitter'})); false -> (erlang:get({This, 'flow_pGDParticleEmitter'}) * Seconds) end)),
        Requested = allbinary_java:d2i(erlang:get({This, 'credit_pGDParticleEmitter'})),
        erlang:put({This, 'credit_pGDParticleEmitter'}, (erlang:get({This, 'credit_pGDParticleEmitter'}) - float(Requested))),
        erlang:put({local, ?MODULE, 'N69564', i}, 0),
        (fun Loop() -> case (((erlang:get({local, ?MODULE, 'N69564', i}) < Requested) andalso (erlang:get({This, 'remaining_pGDParticleEmitter'}) =/= 0)) andalso (erlang:get({This, 'count_pGDParticleEmitter'}) < array:size(erlang:get({This, 'particles_pGDParticleEmitter'})))) of true ->
            (erlang:get({This, '$class'})):emit(This),
            erlang:put({local, ?MODULE, 'N69564', i}, ((erlang:get({local, ?MODULE, 'N69564', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        ((erlang:get({This, 'autoDestroy_pGDParticleEmitter'}) andalso (erlang:get({This, 'remaining_pGDParticleEmitter'}) =:= 0)) andalso (erlang:get({This, 'count_pGDParticleEmitter'}) =:= 0))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69564'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

channel(This, Index, T) when is_integer(Index), is_number(T) ->
        erlang:max(0, erlang:min(255, allbinary_java:d2i(((float(array:get(Index, erlang:get({This, 'start_pGDParticleEmitter'}))) + (float(((((array:get(Index, erlang:get({This, 'end_pGDParticleEmitter'})) - array:get(Index, erlang:get({This, 'start_pGDParticleEmitter'}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) * T)))))).

blend(This, Index, Alpha, Red, Green, Blue) when is_integer(Index), is_integer(Alpha), is_integer(Red), is_integer(Green), is_integer(Blue) ->
        try
        case (Alpha =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Previous = array:get(Index, erlang:get({This, 'pixels_pGDParticleEmitter'})),
        Weight = case erlang:get({This, 'additive_pGDParticleEmitter'}) of true -> 255; false -> (((255 - Alpha) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        A = erlang:min(255, (((Alpha + ((((((((Previous) band 16#FFFFFFFF) bsr (24))) * Weight) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        R = erlang:min(255, ((((((Red * Alpha) + (((((((Previous) band 16#FFFFFFFF) bsr (16))) band 255)) * Weight)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 255)),
        G = erlang:min(255, ((((((Green * Alpha) + (((((((Previous) band 16#FFFFFFFF) bsr (8))) band 255)) * Weight)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 255)),
        B = erlang:min(255, ((((((Blue * Alpha) + (((Previous band 255)) * Weight)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 255)),
        OutWriterOld_N71567 = erlang:get({This, 'pixels_pGDParticleEmitter'}),
            erlang:put({This, 'pixels_pGDParticleEmitter'}, array:set(Index, (((((((A bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor ((((R bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor ((((G bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor B), erlang:get({This, 'pixels_pGDParticleEmitter'}))), allbinary_java:publish_array_update(OutWriterOld_N71567, erlang:get({This, 'pixels_pGDParticleEmitter'}), {This, 'pixels_pGDParticleEmitter'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paint(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N71802'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N71802'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N71802', left}, {local, ?MODULE, 'N71802', top}, {local, ?MODULE, 'N71802', right}, {local, ?MODULE, 'N71802', bottom}, {local, ?MODULE, 'N71802', p}, {local, ?MODULE, 'N71802', p}, {local, ?MODULE, 'N71802', alpha}, {local, ?MODULE, 'N71802', sy}, {local, ?MODULE, 'N71802', sample}, {local, ?MODULE, 'N71802', cos}, {local, ?MODULE, 'N71802', sin}, {local, ?MODULE, 'N71802', dx}, {local, ?MODULE, 'N71802', dy}, {local, ?MODULE, 'N71802', sy}, {local, ?MODULE, 'N71802', sample}, {local, ?MODULE, 'N71802', cos}, {local, ?MODULE, 'N71802', sin}, {local, ?MODULE, 'N71802', px}, {local, ?MODULE, 'N71802', py}, {local, ?MODULE, 'N71802', alpha}]] end,
        try
        try
        case (erlang:get({This, 'count_pGDParticleEmitter'}) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N71802', left}, 'Integer':'MAX_VALUE'()),
        erlang:put({local, ?MODULE, 'N71802', top}, 'Integer':'MAX_VALUE'()),
        erlang:put({local, ?MODULE, 'N71802', right}, 'Integer':'MIN_VALUE'()),
        erlang:put({local, ?MODULE, 'N71802', bottom}, 'Integer':'MIN_VALUE'()),
        Pad = (((2 + trunc(erlang:ceil((((erlang:get({This, 'width_pGDParticleEmitter'}) + erlang:get({This, 'height_pGDParticleEmitter'}))) * erlang:max(erlang:get({This, 'initialSize_pGDParticleEmitter'}), (erlang:get({This, 'initialSize_pGDParticleEmitter'}) + erlang:get({This, 'sizeChange_pGDParticleEmitter'}))))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N71802', p}, array:get(I, erlang:get({This, 'particles_pGDParticleEmitter'}))),
            erlang:put({local, ?MODULE, 'N71802', left}, erlang:min(erlang:get({local, ?MODULE, 'N71802', left}), (((trunc(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), x})) - Pad) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            erlang:put({local, ?MODULE, 'N71802', right}, erlang:max(erlang:get({local, ?MODULE, 'N71802', right}), (((trunc(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), x})) + Pad) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            erlang:put({local, ?MODULE, 'N71802', top}, erlang:min(erlang:get({local, ?MODULE, 'N71802', top}), (((trunc(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), y})) - Pad) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            erlang:put({local, ?MODULE, 'N71802', bottom}, erlang:max(erlang:get({local, ?MODULE, 'N71802', bottom}), (((trunc(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), y})) + Pad) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
        end, allbinary_java:seq(0, erlang:get({This, 'count_pGDParticleEmitter'}) - 1)),
        erlang:put({local, ?MODULE, 'N71802', left}, erlang:max(erlang:get({local, ?MODULE, 'N71802', left}), ((erlang:get({Graphics, '$class'})):getClipX(Graphics) - X))),
        erlang:put({local, ?MODULE, 'N71802', top}, erlang:max(erlang:get({local, ?MODULE, 'N71802', top}), ((erlang:get({Graphics, '$class'})):getClipY(Graphics) - Y))),
        erlang:put({local, ?MODULE, 'N71802', right}, erlang:min(erlang:get({local, ?MODULE, 'N71802', right}), (((erlang:get({Graphics, '$class'})):getClipX(Graphics) + (erlang:get({Graphics, '$class'})):getClipWidth(Graphics)) - X))),
        erlang:put({local, ?MODULE, 'N71802', bottom}, erlang:min(erlang:get({local, ?MODULE, 'N71802', bottom}), (((erlang:get({Graphics, '$class'})):getClipY(Graphics) + (erlang:get({Graphics, '$class'})):getClipHeight(Graphics)) - Y))),
        Stride = (((erlang:get({local, ?MODULE, 'N71802', right}) - erlang:get({local, ?MODULE, 'N71802', left})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Rows = (((erlang:get({local, ?MODULE, 'N71802', bottom}) - erlang:get({local, ?MODULE, 'N71802', top})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((Stride =< 0) orelse (Rows =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Length = (((Stride * Rows) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case (array:size(erlang:get({This, 'pixels_pGDParticleEmitter'})) < Length) of
            true ->
            erlang:put({This, 'pixels_pGDParticleEmitter'}, array:new((((Length + (Length div 4)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0}));
            false -> ok
        end,
        allbinary_java:array_changed({This, 'pixels_pGDParticleEmitter'}, 'Arrays':fill(erlang:get({This, 'pixels_pGDParticleEmitter'}), 0, Length, 0)),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N71802', p}, array:get(I, erlang:get({This, 'particles_pGDParticleEmitter'}))),
            T = allbinary_java:divide(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), age}), erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), life})),
            erlang:put({local, ?MODULE, 'N71802', alpha}, (erlang:get({This, '$class'})):channel(This, 3, T)),
            Red = (erlang:get({This, '$class'})):channel(This, 0, T),
            Green = (erlang:get({This, '$class'})):channel(This, 1, T),
            Blue = (erlang:get({This, '$class'})):channel(This, 2, T),
            Scale = (erlang:get({This, 'initialSize_pGDParticleEmitter'}) + (T * erlang:get({This, 'sizeChange_pGDParticleEmitter'}))),
            W = erlang:max(1, trunc(erlang:round((erlang:get({This, 'width_pGDParticleEmitter'}) * Scale)))),
            H = erlang:max(1, trunc(erlang:round((erlang:get({This, 'height_pGDParticleEmitter'}) * Scale)))),
            Cx = (((trunc(erlang:round(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), x}))) - erlang:get({local, ?MODULE, 'N71802', left})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            Cy = (((trunc(erlang:round(erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), y}))) - erlang:get({local, ?MODULE, 'N71802', top})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case erlang:get({This, 'disk_pGDParticleEmitter'}) of
                true ->
                lists:foreach(fun(Dy) ->
                    Extent = trunc(math:sqrt(((float(W) * float(W)) - (Dy * Dy)))),
                    lists:foreach(fun(Dx) ->
                        (erlang:get({This, '$class'})):blend(This, (((((float(Cy) + Dy)) * float(Stride)) + float(Cx)) + Dx), erlang:get({local, ?MODULE, 'N71802', alpha}), Red, Green, Blue)
                    end, allbinary_java:seq(erlang:max((((-Extent) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((-Cx) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min(Extent, ((((Stride - 1) - Cx) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))
                end, allbinary_java:seq(erlang:max((((-W) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((-Cy) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min(W, ((((Rows - 1) - Cy) + 16#80000000) band 16#FFFFFFFF - 16#80000000))));
                false ->
                case erlang:get({This, 'line_pGDParticleEmitter'}) of
                true ->
                Direction = case ((erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), spin}) =:= 0) andalso (((erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), vx}) =/= 0) orelse (erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), vy}) =/= 0)))) of true -> math:atan2(allbinary_java:handout({erlang:get({local, ?MODULE, 'N71802', p}), vy}), allbinary_java:handout({erlang:get({local, ?MODULE, 'N71802', p}), vx})); false -> (erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), bearing}) + (erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), age}) * erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), spin}))) end,
                erlang:put({local, ?MODULE, 'N71802', cos}, math:cos(Direction)),
                erlang:put({local, ?MODULE, 'N71802', sin}, math:sin(Direction)),
                lists:foreach(fun(J) ->
                    lists:foreach(fun(K) ->
                        erlang:put({local, ?MODULE, 'N71802', px}, (((Cx + trunc(erlang:round(((erlang:get({local, ?MODULE, 'N71802', cos}) * float(J)) - (erlang:get({local, ?MODULE, 'N71802', sin}) * float(K)))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        erlang:put({local, ?MODULE, 'N71802', py}, (((Cy + trunc(erlang:round(((erlang:get({local, ?MODULE, 'N71802', sin}) * float(J)) + (erlang:get({local, ?MODULE, 'N71802', cos}) * float(K)))))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        case ((((erlang:get({local, ?MODULE, 'N71802', px}) >= 0) andalso (erlang:get({local, ?MODULE, 'N71802', py}) >= 0)) andalso (erlang:get({local, ?MODULE, 'N71802', px}) < Stride)) andalso (erlang:get({local, ?MODULE, 'N71802', py}) < Rows)) of
                            true ->
                            (erlang:get({This, '$class'})):blend(This, ((((erlang:get({local, ?MODULE, 'N71802', py}) * Stride) + erlang:get({local, ?MODULE, 'N71802', px})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N71802', alpha}), Red, Green, Blue);
                            false -> ok
                        end
                    end, allbinary_java:seq(((((-H) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 2), (((H - (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1))
                end, allbinary_java:seq(((((-W) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 2), (((W - (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - 1));
                false ->
                case (erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), spin}) =/= 0) of
                true ->
                erlang:put({local, ?MODULE, 'N71802', cos}, math:cos((erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), age}) * erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), spin})))),
                erlang:put({local, ?MODULE, 'N71802', sin}, math:sin((erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), age}) * erlang:get({erlang:get({local, ?MODULE, 'N71802', p}), spin})))),
                Radius = trunc(erlang:ceil(allbinary_java:divide(allbinary_java:math_hypot(W, H), 2))),
                lists:foreach(fun(Py) ->
                    lists:foreach(fun(Px) ->
                        try
                        erlang:put({local, ?MODULE, 'N71802', dx}, (float((((Px - Cx) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 0.5)),
                        erlang:put({local, ?MODULE, 'N71802', dy}, (float((((Py - Cy) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 0.5)),
                        Sx = trunc(erlang:floor((((0.5 + ((((erlang:get({local, ?MODULE, 'N71802', dx}) * erlang:get({local, ?MODULE, 'N71802', cos})) + (erlang:get({local, ?MODULE, 'N71802', dy}) * erlang:get({local, ?MODULE, 'N71802', sin})))) / float(W)))) * float(erlang:get({This, 'textureWidth_pGDParticleEmitter'}))))),
                        erlang:put({local, ?MODULE, 'N71802', sy}, trunc(erlang:floor((((0.5 + ((((erlang:get({local, ?MODULE, 'N71802', dy}) * erlang:get({local, ?MODULE, 'N71802', cos})) - (erlang:get({local, ?MODULE, 'N71802', dx}) * erlang:get({local, ?MODULE, 'N71802', sin})))) / float(H)))) * float(erlang:get({This, 'textureHeight_pGDParticleEmitter'})))))),
                        case ((((Sx < 0) orelse (erlang:get({local, ?MODULE, 'N71802', sy}) < 0)) orelse (Sx >= erlang:get({This, 'textureWidth_pGDParticleEmitter'}))) orelse (erlang:get({local, ?MODULE, 'N71802', sy}) >= erlang:get({This, 'textureHeight_pGDParticleEmitter'}))) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N71802', sample}, array:get(((((erlang:get({local, ?MODULE, 'N71802', sy}) * erlang:get({This, 'textureWidth_pGDParticleEmitter'})) + Sx) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'texture_pGDParticleEmitter'}))),
                        (erlang:get({This, '$class'})):blend(This, ((((Py * Stride) + Px) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((erlang:get({local, ?MODULE, 'N71802', alpha}) * ((((erlang:get({local, ?MODULE, 'N71802', sample})) band 16#FFFFFFFF) bsr (24)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255), ((((Red * ((((((erlang:get({local, ?MODULE, 'N71802', sample})) band 16#FFFFFFFF) bsr (16))) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255), ((((Green * ((((((erlang:get({local, ?MODULE, 'N71802', sample})) band 16#FFFFFFFF) bsr (8))) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255), ((((Blue * ((erlang:get({local, ?MODULE, 'N71802', sample}) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255))
                        catch throw:'$continue' -> ok end
                    end, allbinary_java:seq(erlang:max(0, (((Cx - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min(Stride, (((Cx + Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1))
                end, allbinary_java:seq(erlang:max(0, (((Cy - Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:min(Rows, (((Cy + Radius) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1));
                false ->
                Ox = (((Cx - (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                Oy = (((Cy - (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                lists:foreach(fun(Py) ->
                    erlang:put({local, ?MODULE, 'N71802', sy}, ((((((((Py - Oy)) * erlang:get({This, 'textureHeight_pGDParticleEmitter'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div H) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    lists:foreach(fun(Px) ->
                        erlang:put({local, ?MODULE, 'N71802', sample}, array:get(((((erlang:get({local, ?MODULE, 'N71802', sy}) * erlang:get({This, 'textureWidth_pGDParticleEmitter'})) + ((((((Px - Ox)) * erlang:get({This, 'textureWidth_pGDParticleEmitter'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div W)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({This, 'texture_pGDParticleEmitter'}))),
                        (erlang:get({This, '$class'})):blend(This, ((((Py * Stride) + Px) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((erlang:get({local, ?MODULE, 'N71802', alpha}) * ((((erlang:get({local, ?MODULE, 'N71802', sample})) band 16#FFFFFFFF) bsr (24)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255), ((((Red * ((((((erlang:get({local, ?MODULE, 'N71802', sample})) band 16#FFFFFFFF) bsr (16))) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255), ((((Green * ((((((erlang:get({local, ?MODULE, 'N71802', sample})) band 16#FFFFFFFF) bsr (8))) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255), ((((Blue * ((erlang:get({local, ?MODULE, 'N71802', sample}) band 255))) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div 255))
                    end, allbinary_java:seq(erlang:max(0, Ox), erlang:min(Stride, (((Ox + W) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1))
                end, allbinary_java:seq(erlang:max(0, Oy), erlang:min(Rows, (((Oy + H) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - 1))
            end
            end
            end
        end, allbinary_java:seq(0, erlang:get({This, 'count_pGDParticleEmitter'}) - 1)),
        lists:foreach(fun(I) ->
            Pixel = array:get(I, erlang:get({This, 'pixels_pGDParticleEmitter'})),
            erlang:put({local, ?MODULE, 'N71802', alpha}, (((Pixel) band 16#FFFFFFFF) bsr (24))),
            case ((erlang:get({local, ?MODULE, 'N71802', alpha}) > 0) andalso (erlang:get({local, ?MODULE, 'N71802', alpha}) < 255)) of
                true ->
                OutWriterOld_N78299 = erlang:get({This, 'pixels_pGDParticleEmitter'}),
            erlang:put({This, 'pixels_pGDParticleEmitter'}, array:set(I, (((((((erlang:get({local, ?MODULE, 'N71802', alpha}) bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bor (((((((((((((((((Pixel) band 16#FFFFFFFF) bsr (16))) band 255)) * 255) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div erlang:get({local, ?MODULE, 'N71802', alpha})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bsl 16) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor (((((((((((((((((Pixel) band 16#FFFFFFFF) bsr (8))) band 255)) * 255) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div erlang:get({local, ?MODULE, 'N71802', alpha})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) bsl 8) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) bor (((((((((Pixel band 255)) * 255) + 16#80000000) band 16#FFFFFFFF - 16#80000000) div erlang:get({local, ?MODULE, 'N71802', alpha})) + 16#80000000) band 16#FFFFFFFF - 16#80000000))), erlang:get({This, 'pixels_pGDParticleEmitter'}))), allbinary_java:publish_array_update(OutWriterOld_N78299, erlang:get({This, 'pixels_pGDParticleEmitter'}), {This, 'pixels_pGDParticleEmitter'});
                false -> ok
            end
        end, allbinary_java:seq(0, Length - 1)),
        begin erlang:erase({'$out_array', 'drawRGB', 8, 1}), erlang:put({'$out_array_taking', 'drawRGB', 8, 1}, true), OutArrayCall_N78629 = (erlang:get({Graphics, '$class'})):drawRGB(Graphics, allbinary_java:handout({This, 'pixels_pGDParticleEmitter'}), 0, Stride, (((X + erlang:get({local, ?MODULE, 'N71802', left})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y + erlang:get({local, ?MODULE, 'N71802', top})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Stride, Rows, true), erlang:erase({'$out_array_taking', 'drawRGB', 8, 1}), case erlang:erase({'$out_array', 'drawRGB', 8, 1}) of undefined -> ok; OutArray_N78646 -> allbinary_java:out_array_back({This, 'pixels_pGDParticleEmitter'}, OutArray_N78646) end, OutArrayCall_N78629 end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N71802'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

