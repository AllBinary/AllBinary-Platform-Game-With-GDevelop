<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:text>%instancesAsString=,
% Generated Code Do Not Modify
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.IndexedAnimationBehaviorFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.image.LazyImageRotationAnimationFactory
% import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory
% import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
% import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig

-module('GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'pointFactory_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'GDGlobalSpecialAnimationResources':getInstance()),
    erlang:put({This, scale}, (fun(Target_N66819) -&gt; (erlang:get({Target_N66819, '$class'})):getGameScale(Target_N66819, 1.0, 1.0, 1.0) end)('GDConfig':getInstance())),
    erlang:put({This, 'NaN'}, 0),
    erlang:put({This, 'angleIncrement_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    erlang:put({This, 'sequenceArray_pGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, array:from_list([(-1)])),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, "Game Image Animations", (fun(Target_N66887) -&gt; (erlang:get({Target_N66887, '$class'})):createHashtable(Target_N66887) end)('StdUtil':getInstance()), (fun(Target_N66911) -&gt; (erlang:get({Target_N66911, '$class'})):createHashtable(Target_N66911) end)('StdUtil':getInstance()), (fun(Target_N66935) -&gt; (erlang:get({Target_N66935, '$class'})):createHashtable(Target_N66935) end)('StdUtil':getInstance())),
        init_fields(This).

% throws Exception
init(This, Level) when is_integer(Level) -&gt;
        (erlang:get({This, '$class'})):init(This, 'ImageCacheFactory':getInstance(), Level);
init(This, Argument1) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1).

% throws Exception
init(This, ImageCache, Level) when is_integer(Level) -&gt;
        try
        case (erlang:get({This, '$class'})):isInitialized(This) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        try
            ok
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67125) -&gt; (erlang:get({Target_N67125, '$class'})):put(Target_N67125, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
init(This, Argument1, Argument2) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1, Argument2).

isLoadingLevel(This, Level) when is_integer(Level) -&gt;
        try
        case (Level =:= (fun(Target_N67448) -&gt; (erlang:get({Target_N67448, '$class'})):getLevel(Target_N67448) end)(erlang:get({'ResourceLoadingLevelFactory':getInstance(), 'LOAD_GAME'}))) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', 'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Level)})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
isLoadingLevel(This, Argument1) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Argument1).

isFeature(This) -&gt;
        try
        Features = 'Features':getInstance(),
        case (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GraphicsFeatureFactory':getInstance(), 'IMAGE_GRAPHICS'})) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({'GraphicsFeatureFactory':getInstance(), 'IMAGE_TO_ARRAY_GRAPHICS'}))) andalso (not (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({'OpenGLFeatureFactory':getInstance(), 'OPENGL'})))) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
addRectangles(This) -&gt;
        ok.</xsl:text>
</xsl:template>
</xsl:stylesheet>
