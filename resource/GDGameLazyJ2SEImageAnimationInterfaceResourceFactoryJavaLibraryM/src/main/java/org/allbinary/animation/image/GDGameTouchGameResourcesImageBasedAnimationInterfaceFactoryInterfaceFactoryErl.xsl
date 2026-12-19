<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="scene" select="/game/layouts[position()=number($GD_CURRENT_INDEX)+1]"/>
<xsl:template match="/game">
<xsl:if test="number($GD_CURRENT_INDEX)=0">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:variable name="o6" select="$scene/objects[6]/name"/>
<xsl:variable name="o7" select="$scene/objects[7]/name"/>
<xsl:variable name="o8" select="$scene/objects[8]/name"/>
<xsl:variable name="o9" select="$scene/objects[9]/name"/>
<xsl:variable name="o10" select="$scene/objects[10]/name"/>
<xsl:variable name="o11" select="$scene/objects[11]/name"/>
<xsl:variable name="o12" select="$scene/objects[12]/name"/>
<xsl:variable name="o13" select="$scene/objects[13]/name"/>
<xsl:variable name="o14" select="$scene/objects[14]/name"/>
<xsl:variable name="o15" select="$scene/objects[15]/name"/>
<xsl:variable name="o16" select="$scene/objects[16]/name"/>
<xsl:text>%instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
% Generated Code Do Not Modify
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.IndexedAnimationBehaviorFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.image.LazyImageRotationAnimationFactory
% import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
% import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.image.opengles.OpenGLImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig

-module('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, erlang:get({'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, ((erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1.0),
    erlang:put({This, 'animationScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    ok.


new(Hashtable, RectangleHashtable, RectangleArrayHashtable) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, RectangleHashtable, RectangleArrayHashtable),
    This.

'$init'(This, Hashtable, RectangleHashtable, RectangleArrayHashtable) -&gt;
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, "Game Image Animations", Hashtable, RectangleHashtable, RectangleArrayHashtable),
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
            NaN = 0,
            AngleIncrement = 1
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67258) -&gt; (erlang:get({Target_N67258, '$class'})):put(Target_N67258, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
init(This, Argument1, Argument2) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1, Argument2).

isLoadingLevel(This, Level) when is_integer(Level) -&gt;
        try
        case (Level =:= 1) of
            true -&gt;
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
isLoadingLevel(This, Argument1) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Argument1).

isFeature(This) -&gt;
        try
        Features = 'Features':getInstance(),
        GraphicsFeatureFactory = 'GraphicsFeatureFactory':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_GRAPHICS'})) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'}))) andalso (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'}))) andalso (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))))) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
addRectangles(This) -&gt;
        ok.</xsl:text>
</xsl:if>
<xsl:if test="number($GD_CURRENT_INDEX)=1">
<xsl:variable name="o1" select="$scene/objects[1]/name"/>
<xsl:variable name="o2" select="$scene/objects[2]/name"/>
<xsl:variable name="o3" select="$scene/objects[3]/name"/>
<xsl:variable name="o4" select="$scene/objects[4]/name"/>
<xsl:variable name="o5" select="$scene/objects[5]/name"/>
<xsl:text>%instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
% Generated Code Do Not Modify
% package org.allbinary.animation.image
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.IndexedAnimationBehaviorFactory
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.image.LazyImageRotationAnimationFactory
% import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory
% import org.allbinary.animation.compound.SimultaneousCompoundIndexedAnimationInterfaceFactory
% import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.image.opengles.OpenGLImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig

-module('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, erlang:get({'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, ((erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, (fun(Target_N66789) -&gt; (erlang:get({Target_N66789, '$class'})):getGameScale(Target_N66789, 1.0, 1.0, 1.0) end)('GDConfig':getInstance())),
    erlang:put({This, 'animationScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    ok.


new(Hashtable, RectangleHashtable, RectangleArrayHashtable) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, RectangleHashtable, RectangleArrayHashtable),
    This.

'$init'(This, Hashtable, RectangleHashtable, RectangleArrayHashtable) -&gt;
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, "Game Image Animations", Hashtable, RectangleHashtable, RectangleArrayHashtable),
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
            NaN = 0,
            AngleIncrement = 1
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67289) -&gt; (erlang:get({Target_N67289, '$class'})):put(Target_N67289, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
init(This, Argument1, Argument2) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1, Argument2).

isLoadingLevel(This, Level) when is_integer(Level) -&gt;
        try
        case (Level =:= 1) of
            true -&gt;
            throw({'$return', true});
            false -&gt; ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
isLoadingLevel(This, Argument1) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':isLoadingLevel(This, Argument1).

isFeature(This) -&gt;
        try
        Features = 'Features':getInstance(),
        GraphicsFeatureFactory = 'GraphicsFeatureFactory':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_GRAPHICS'})) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({GraphicsFeatureFactory, 'IMAGE_TO_ARRAY_GRAPHICS'}))) andalso (erlang:get({Features, '$class'})):isDefault(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'}))) andalso (((erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_2D_AND_3D'})) orelse (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL_3D'}))))) of
            true -&gt;
            throw({'$return', true});
            false -&gt;
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
addRectangles(This) -&gt;
        ok.</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
