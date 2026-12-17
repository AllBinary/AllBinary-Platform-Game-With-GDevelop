% 
% AllBinary Open License Version 1 
% Copyright (c) 2026 AllBinary 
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
% package org.allbinary.game.layout
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory

-module('GDConfig').
-allbinary_package('org.allbinary.game.layout').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GDConfig':new()),
    ok.

init_fields(This) ->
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
        erlang:get(allbinary_java:static_key('GDConfig', instance)).

getScale(This) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', 0.75});
            false ->
            throw({'$return', 1.0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getScale2(This) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', 0.75});
            false ->
            throw({'$return', 2.0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInverseScale(This) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', 1.0});
            false ->
            throw({'$return', 0.75})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getScaleHack(This) ->
        try
        case (erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) orelse 'AndroidUtil':isAndroid()) of
            true ->
            throw({'$return', 2});
            false ->
            throw({'$return', 3})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getFontScale(This, FontSize) when is_number(FontSize) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', FontSize});
            false ->
            throw({'$return', (FontSize / 2.0)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getGameScale(This, AndroidScale, HtmlScale, J2seScale) when is_number(AndroidScale), is_number(HtmlScale), is_number(J2seScale) ->
        try
        case 'AndroidUtil':isAndroid() of
            true ->
            throw({'$return', AndroidScale});
            false ->
            case 'J2MEUtil':isHTML() of
                true ->
                throw({'$return', HtmlScale});
                false ->
                throw({'$return', J2seScale})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getScaleThreed(This, LayoutScale) when is_number(LayoutScale) ->
        try
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66436', isThreed}, false),
        case ((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))) of
            true ->
            erlang:put({local, ?MODULE, 'N66436', isThreed}, true);
            false -> ok
        end,
        case ('AndroidUtil':isAndroid() andalso erlang:get({local, ?MODULE, 'N66436', isThreed})) of
            true ->
            throw({'$return', LayoutScale});
            false ->
            throw({'$return', 1.0})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

