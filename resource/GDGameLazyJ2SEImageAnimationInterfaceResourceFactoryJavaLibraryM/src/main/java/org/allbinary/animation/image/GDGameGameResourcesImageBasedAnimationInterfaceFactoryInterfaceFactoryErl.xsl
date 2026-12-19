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
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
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
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations_1

-module('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'StringUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, erlang:get({'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, ((erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1.0),
    erlang:put({This, 'animationScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    erlang:put({This, 'NaN'}, 0),
    erlang:put({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    erlang:put({This, 'sequenceArray_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, array:from_list([(-1)])),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, "Game Image Animations", (fun(Target_N67182) -&gt; (erlang:get({Target_N67182, '$class'})):createHashtable(Target_N67182) end)('StdUtil':getInstance()), (fun(Target_N67206) -&gt; (erlang:get({Target_N67206, '$class'})):createHashtable(Target_N67206) end)('StdUtil':getInstance()), (fun(Target_N67230) -&gt; (erlang:get({Target_N67230, '$class'})):createHashtable(Target_N67230) end)('StdUtil':getInstance())),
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
            GameTickDisplayInfoSingleton = 'GameTickDisplayInfoSingleton':getInstance(),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(This, ImageCache),
            (fun(Target_N67938) -&gt; (erlang:get({Target_N67938, '$class'})):init(Target_N67938, (-1)) end)('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':new((erlang:get({This, '$class'})):getHashtable(This), (erlang:get({This, '$class'})):getRectangleHashtable(This), (erlang:get({This, '$class'})):getRectangleArrayOfArraysHashtable(This)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68030) -&gt; (erlang:get({Target_N68030, '$class'})):put(Target_N68030, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
init(This, Argument1, Argument2) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1, Argument2).

% throws Exception
add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray = (fun(Target_N68359) -&gt; (erlang:get({Target_N68359, '$class'})):get(Target_N68359, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N68473) -&gt; (erlang:get({Target_N68473, '$class'})):putF(Target_N68473, "</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 0, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray), (fun(Target_N68643) -&gt; (erlang:get({Target_N68643, '$class'})):getWidth(Target_N68643) end)(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray)), (fun(Target_N68667) -&gt; (erlang:get({Target_N68667, '$class'})):getHeight(Target_N68667) end)(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N68979) -&gt; (erlang:get({Target_N68979, '$class'})):createXY(Target_N68979, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N69009) -&gt; (erlang:get({Target_N69009, '$class'})):getHeight(Target_N69009) end)(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray)), (fun(Target_N69037) -&gt; (erlang:get({Target_N69037, '$class'})):getHeight(Target_N69037) end)(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o2"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69184'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69184'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N69184', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray = (fun(Target_N69213) -&gt; (erlang:get({Target_N69213, '$class'})):get(Target_N69213, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N69327) -&gt; (erlang:get({Target_N69327, '$class'})):putF(Target_N69327, "</xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 1, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray), (fun(Target_N69497) -&gt; (erlang:get({Target_N69497, '$class'})):getWidth(Target_N69497) end)(array:get(0, </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray)), (fun(Target_N69521) -&gt; (erlang:get({Target_N69521, '$class'})):getHeight(Target_N69521) end)(array:get(0, </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[2]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[2]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N69828) -&gt; (erlang:get({Target_N69828, '$class'})):createXY(Target_N69828, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N69858) -&gt; (erlang:get({Target_N69858, '$class'})):getHeight(Target_N69858) end)(array:get(0, </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray)), (fun(Target_N69886) -&gt; (erlang:get({Target_N69886, '$class'})):getHeight(Target_N69886) end)(array:get(0, </xsl:text><xsl:value-of select="$o2"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N69184', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Invader21CollisionMask = 'GameRectangle':new((fun(Target_N70132) -&gt; (erlang:get({Target_N70132, '$class'})):createXY(Target_N70132, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((48 - 0))) * HackScale))), trunc(((float(((48 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N69184', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Invader21CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N69184', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N69184', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N70511 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N69184', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N70542 -&gt; erlang:put({local, ?MODULE, 'N69184', rectangleArrayOfArrays}, OutArray_N70542) end, OutArrayCall_N70511 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69184'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o3"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70612'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70612'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70612', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray = (fun(Target_N70641) -&gt; (erlang:get({Target_N70641, '$class'})):get(Target_N70641, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N70755) -&gt; (erlang:get({Target_N70755, '$class'})):putF(Target_N70755, "</xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 2, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray), (fun(Target_N70925) -&gt; (erlang:get({Target_N70925, '$class'})):getWidth(Target_N70925) end)(array:get(0, </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray)), (fun(Target_N70949) -&gt; (erlang:get({Target_N70949, '$class'})):getHeight(Target_N70949) end)(array:get(0, </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[3]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[3]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N71256) -&gt; (erlang:get({Target_N71256, '$class'})):createXY(Target_N71256, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N71286) -&gt; (erlang:get({Target_N71286, '$class'})):getHeight(Target_N71286) end)(array:get(0, </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray)), (fun(Target_N71314) -&gt; (erlang:get({Target_N71314, '$class'})):getHeight(Target_N71314) end)(array:get(0, </xsl:text><xsl:value-of select="$o3"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N70612', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Invader31CollisionMask = 'GameRectangle':new((fun(Target_N71560) -&gt; (erlang:get({Target_N71560, '$class'})):createXY(Target_N71560, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((48 - 0))) * HackScale))), trunc(((float(((48 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N70612', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Invader31CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N70612', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N70612', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N71939 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N70612', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N71970 -&gt; erlang:put({local, ?MODULE, 'N70612', rectangleArrayOfArrays}, OutArray_N71970) end, OutArrayCall_N71939 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70612'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o4"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray = (fun(Target_N72069) -&gt; (erlang:get({Target_N72069, '$class'})):get(Target_N72069, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N72183) -&gt; (erlang:get({Target_N72183, '$class'})):putF(Target_N72183, "</xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 3, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray), (fun(Target_N72353) -&gt; (erlang:get({Target_N72353, '$class'})):getWidth(Target_N72353) end)(array:get(0, </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray)), (fun(Target_N72377) -&gt; (erlang:get({Target_N72377, '$class'})):getHeight(Target_N72377) end)(array:get(0, </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[4]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[4]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N72684) -&gt; (erlang:get({Target_N72684, '$class'})):createXY(Target_N72684, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N72714) -&gt; (erlang:get({Target_N72714, '$class'})):getWidth(Target_N72714) end)(array:get(0, </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray)), (fun(Target_N72742) -&gt; (erlang:get({Target_N72742, '$class'})):getHeight(Target_N72742) end)(array:get(0, </xsl:text><xsl:value-of select="$o4"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72889'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72889'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N72889', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray = (fun(Target_N72918) -&gt; (erlang:get({Target_N72918, '$class'})):get(Target_N72918, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N73032) -&gt; (erlang:get({Target_N73032, '$class'})):putF(Target_N73032, "</xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations_1':new(1, 4, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray), (fun(Target_N73202) -&gt; (erlang:get({Target_N73202, '$class'})):getWidth(Target_N73202) end)(array:get(0, </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray)), (fun(Target_N73226) -&gt; (erlang:get({Target_N73226, '$class'})):getHeight(Target_N73226) end)(array:get(0, </xsl:text><xsl:value-of select="$o5"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[5]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[5]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N73533) -&gt; (erlang:get({Target_N73533, '$class'})):createXY(Target_N73533, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), 1000, 600),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N72889', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        AutoScale = 1.0,
        NewX = allbinary_java:divide(((((erlang:get({</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo) * 1.44) - (erlang:get({</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo))), 2),
        NewY = allbinary_java:divide(((((erlang:get({</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo) * 1.44) - (erlang:get({</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo))), 2),
        BackgroundRotationCollisionMask = 'GameRectangle':new((fun(Target_N73973) -&gt; (erlang:get({Target_N73973, '$class'})):createXY(Target_N73973, trunc((((NewX * 3.0) * AutoScale))), trunc((((NewY * 3.0) * AutoScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((((erlang:get({</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo) * 3) * AutoScale))), trunc(((((erlang:get({</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo) * 3) * AutoScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N72889', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, BackgroundRotationCollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N72889', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N72889', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N74390 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N72889', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N74421 -&gt; erlang:put({local, ?MODULE, 'N72889', rectangleArrayOfArrays}, OutArray_N74421) end, OutArrayCall_N74390 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72889'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o6"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N74491'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N74491'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N74491', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray = (fun(Target_N74520) -&gt; (erlang:get({Target_N74520, '$class'})):get(Target_N74520, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N74634) -&gt; (erlang:get({Target_N74634, '$class'})):putF(Target_N74634, "</xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 5, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray), (fun(Target_N74804) -&gt; (erlang:get({Target_N74804, '$class'})):getWidth(Target_N74804) end)(array:get(0, </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray)), (fun(Target_N74828) -&gt; (erlang:get({Target_N74828, '$class'})):getHeight(Target_N74828) end)(array:get(0, </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[6]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[6]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o6"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N75135) -&gt; (erlang:get({Target_N75135, '$class'})):createXY(Target_N75135, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N75165) -&gt; (erlang:get({Target_N75165, '$class'})):getHeight(Target_N75165) end)(array:get(0, </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray)), (fun(Target_N75193) -&gt; (erlang:get({Target_N75193, '$class'})):getHeight(Target_N75193) end)(array:get(0, </xsl:text><xsl:value-of select="$o6"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o6"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N74491', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Bullet1CollisionMask = 'GameRectangle':new((fun(Target_N75439) -&gt; (erlang:get({Target_N75439, '$class'})):createXY(Target_N75439, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((8 - 0))) * HackScale))), trunc(((float(((8 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N74491', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Bullet1CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N74491', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N74491', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N75818 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o6,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N74491', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N75849 -&gt; erlang:put({local, ?MODULE, 'N74491', rectangleArrayOfArrays}, OutArray_N75849) end, OutArrayCall_N75818 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N74491'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o7"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N75919'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N75919'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N75919', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray = (fun(Target_N75948) -&gt; (erlang:get({Target_N75948, '$class'})):get(Target_N75948, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N76062) -&gt; (erlang:get({Target_N76062, '$class'})):putF(Target_N76062, "</xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 6, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray), (fun(Target_N76232) -&gt; (erlang:get({Target_N76232, '$class'})):getWidth(Target_N76232) end)(array:get(0, </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray)), (fun(Target_N76256) -&gt; (erlang:get({Target_N76256, '$class'})):getHeight(Target_N76256) end)(array:get(0, </xsl:text><xsl:value-of select="$o7"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[7]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[7]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o7"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N76563) -&gt; (erlang:get({Target_N76563, '$class'})):createXY(Target_N76563, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), 128, 128),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N75919', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        AutoScale = 1.0,
        NewX = allbinary_java:divide(((((erlang:get({</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo) * 1.44) - (erlang:get({</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo))), 2),
        NewY = allbinary_java:divide(((((erlang:get({</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo) * 1.44) - (erlang:get({</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo))), 2),
        LeftRotationCollisionMask = 'GameRectangle':new((fun(Target_N77003) -&gt; (erlang:get({Target_N77003, '$class'})):createXY(Target_N77003, trunc((((NewX * 3.0) * AutoScale))), trunc((((NewY * 3.0) * AutoScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((((erlang:get({</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo) * 3) * AutoScale))), trunc(((((erlang:get({</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o7"/><xsl:text>LayerInfo) * 3) * AutoScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N75919', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, LeftRotationCollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N75919', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N75919', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N77420 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o7,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N75919', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N77451 -&gt; erlang:put({local, ?MODULE, 'N75919', rectangleArrayOfArrays}, OutArray_N77451) end, OutArrayCall_N77420 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N75919'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o8"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N77521'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N77521'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N77521', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray = (fun(Target_N77550) -&gt; (erlang:get({Target_N77550, '$class'})):get(Target_N77550, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N77664) -&gt; (erlang:get({Target_N77664, '$class'})):putF(Target_N77664, "</xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 7, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray), (fun(Target_N77834) -&gt; (erlang:get({Target_N77834, '$class'})):getWidth(Target_N77834) end)(array:get(0, </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray)), (fun(Target_N77858) -&gt; (erlang:get({Target_N77858, '$class'})):getHeight(Target_N77858) end)(array:get(0, </xsl:text><xsl:value-of select="$o8"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[8]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[8]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o8"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N78165) -&gt; (erlang:get({Target_N78165, '$class'})):createXY(Target_N78165, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), 128, 128),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o8"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N77521', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Right1CollisionMask = 'GameRectangle':new((fun(Target_N78430) -&gt; (erlang:get({Target_N78430, '$class'})):createXY(Target_N78430, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((512 - 0))) * HackScale))), trunc(((float(((512 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N77521', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Right1CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N77521', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N77521', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N78809 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o8,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N77521', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N78840 -&gt; erlang:put({local, ?MODULE, 'N77521', rectangleArrayOfArrays}, OutArray_N78840) end, OutArrayCall_N78809 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N77521'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o9"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N78910'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N78910'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N78910', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray = (fun(Target_N78939) -&gt; (erlang:get({Target_N78939, '$class'})):get(Target_N78939, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N79053) -&gt; (erlang:get({Target_N79053, '$class'})):putF(Target_N79053, "</xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 8, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray), (fun(Target_N79223) -&gt; (erlang:get({Target_N79223, '$class'})):getWidth(Target_N79223) end)(array:get(0, </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray)), (fun(Target_N79247) -&gt; (erlang:get({Target_N79247, '$class'})):getHeight(Target_N79247) end)(array:get(0, </xsl:text><xsl:value-of select="$o9"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[9]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[9]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o9"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N79554) -&gt; (erlang:get({Target_N79554, '$class'})):createXY(Target_N79554, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), 128, 128),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N78910', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        AutoScale = 1.0,
        NewX = allbinary_java:divide(((((erlang:get({</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo) * 1.44) - (erlang:get({</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo))), 2),
        NewY = allbinary_java:divide(((((erlang:get({</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo) * 1.44) - (erlang:get({</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo))), 2),
        FireRotationCollisionMask = 'GameRectangle':new((fun(Target_N79994) -&gt; (erlang:get({Target_N79994, '$class'})):createXY(Target_N79994, trunc((((NewX * 3.0) * AutoScale))), trunc((((NewY * 3.0) * AutoScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((((erlang:get({</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo, '$class'})):getWidth(</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo) * 3) * AutoScale))), trunc(((((erlang:get({</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo, '$class'})):getHeight(</xsl:text><xsl:value-of select="$o9"/><xsl:text>LayerInfo) * 3) * AutoScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N78910', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, FireRotationCollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N78910', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N78910', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N80411 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o9,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N78910', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N80442 -&gt; erlang:put({local, ?MODULE, 'N78910', rectangleArrayOfArrays}, OutArray_N80442) end, OutArrayCall_N80411 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N78910'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize = (((20 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("SCORE:", </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o10"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o10"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N80897) -&gt; (erlang:get({Target_N80897, '$class'})):createXY(Target_N80897, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o10"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o10,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o10"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize = (((20 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("00000", </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o11"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o11"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N81473) -&gt; (erlang:get({Target_N81473, '$class'})):createXY(Target_N81473, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o11"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o11,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o11"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o12"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N81664'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N81664'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N81664', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray = (fun(Target_N81693) -&gt; (erlang:get({Target_N81693, '$class'})):get(Target_N81693, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N81807) -&gt; (erlang:get({Target_N81807, '$class'})):putF(Target_N81807, "</xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 11, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray), (fun(Target_N81977) -&gt; (erlang:get({Target_N81977, '$class'})):getWidth(Target_N81977) end)(array:get(0, </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray)), (fun(Target_N82001) -&gt; (erlang:get({Target_N82001, '$class'})):getHeight(Target_N82001) end)(array:get(0, </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[12]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[12]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o12"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N82308) -&gt; (erlang:get({Target_N82308, '$class'})):createXY(Target_N82308, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N82338) -&gt; (erlang:get({Target_N82338, '$class'})):getHeight(Target_N82338) end)(array:get(0, </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray)), (fun(Target_N82366) -&gt; (erlang:get({Target_N82366, '$class'})):getHeight(Target_N82366) end)(array:get(0, </xsl:text><xsl:value-of select="$o12"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o12"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N81664', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        UFO1CollisionMask = 'GameRectangle':new((fun(Target_N82612) -&gt; (erlang:get({Target_N82612, '$class'})):createXY(Target_N82612, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((64 - 0))) * HackScale))), trunc(((float(((64 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N81664', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, UFO1CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N81664', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N81664', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N82991 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o12,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N81664', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N83022 -&gt; erlang:put({local, ?MODULE, 'N81664', rectangleArrayOfArrays}, OutArray_N83022) end, OutArrayCall_N82991 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N81664'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o13"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N83092'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N83092'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N83092', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray = (fun(Target_N83121) -&gt; (erlang:get({Target_N83121, '$class'})):get(Target_N83121, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N83235) -&gt; (erlang:get({Target_N83235, '$class'})):putF(Target_N83235, "</xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 12, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray), (fun(Target_N83405) -&gt; (erlang:get({Target_N83405, '$class'})):getWidth(Target_N83405) end)(array:get(0, </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray)), (fun(Target_N83429) -&gt; (erlang:get({Target_N83429, '$class'})):getHeight(Target_N83429) end)(array:get(0, </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[13]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[13]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o13"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N83736) -&gt; (erlang:get({Target_N83736, '$class'})):createXY(Target_N83736, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N83766) -&gt; (erlang:get({Target_N83766, '$class'})):getHeight(Target_N83766) end)(array:get(0, </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray)), (fun(Target_N83794) -&gt; (erlang:get({Target_N83794, '$class'})):getHeight(Target_N83794) end)(array:get(0, </xsl:text><xsl:value-of select="$o13"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o13"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N83092', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Bomb1CollisionMask = 'GameRectangle':new((fun(Target_N84040) -&gt; (erlang:get({Target_N84040, '$class'})):createXY(Target_N84040, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((16 - 0))) * HackScale))), trunc(((float(((16 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N83092', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Bomb1CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N83092', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N83092', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N84419 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o13,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N83092', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N84450 -&gt; erlang:put({local, ?MODULE, 'N83092', rectangleArrayOfArrays}, OutArray_N84450) end, OutArrayCall_N84419 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N83092'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize = (((20 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("24", </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o14"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o14"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N84905) -&gt; (erlang:get({Target_N84905, '$class'})):createXY(Target_N84905, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o14"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o14,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o14"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize = (((20 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("Text", </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o15"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o15"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N85481) -&gt; (erlang:get({Target_N85481, '$class'})):createXY(Target_N85481, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o15"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o15,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o15"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o16"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N85672'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N85672'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N85672', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray = (fun(Target_N85701) -&gt; (erlang:get({Target_N85701, '$class'})):get(Target_N85701, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N85815) -&gt; (erlang:get({Target_N85815, '$class'})):putF(Target_N85815, "</xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['LazyImageRotationAnimationFactory':new(1, 15, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray), (fun(Target_N85985) -&gt; (erlang:get({Target_N85985, '$class'})):getWidth(Target_N85985) end)(array:get(0, </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray)), (fun(Target_N86009) -&gt; (erlang:get({Target_N86009, '$class'})):getHeight(Target_N86009) end)(array:get(0, </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[16]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[16]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), '</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o16"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N86316) -&gt; (erlang:get({Target_N86316, '$class'})):createXY(Target_N86316, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (fun(Target_N86346) -&gt; (erlang:get({Target_N86346, '$class'})):getHeight(Target_N86346) end)(array:get(0, </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray)), (fun(Target_N86374) -&gt; (erlang:get({Target_N86374, '$class'})):getHeight(Target_N86374) end)(array:get(0, </xsl:text><xsl:value-of select="$o16"/><xsl:text>ImageArray))),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o16"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N85672', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Base1CollisionMask = 'GameRectangle':new((fun(Target_N86620) -&gt; (erlang:get({Target_N86620, '$class'})):createXY(Target_N86620, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((5 - 0))) * HackScale))), trunc(((float(((8 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N85672', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Base1CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N85672', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N85672', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N86999 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o16,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N85672', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N87030 -&gt; erlang:put({local, ?MODULE, 'N85672', rectangleArrayOfArrays}, OutArray_N87030) end, OutArrayCall_N86999 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N85672'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

isLoadingLevel(This, Level) when is_integer(Level) -&gt;
        try
        case (Level =:= (fun(Target_N87123) -&gt; (erlang:get({Target_N87123, '$class'})):getLevel(Target_N87123) end)(erlang:get({'ResourceLoadingLevelFactory':getInstance(), 'LOAD_GAME'}))) of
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
        ok.
% GD_MODULE GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations_1
%instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
% Generated Code Do Not Modify
% package org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import javax.microedition.lcdui.MidpImage
% import javax.microedition.lcdui.MidpFont
% import org.allbinary.animation.AnimationBehaviorFactory
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.</xsl:text><xsl:value-of select="$o16"/><xsl:text>AnimationInterfaceFactoryInterfaceComposite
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
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

-module('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o5"/><xsl:text>SpriteAnimations_1').
-allbinary_package('org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LazyImageRotationAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('LazyImageRotationAnimationFactory', Function, Arguments).

init_fields(This) -&gt;
    ok.


new(Jarg0, Jarg1, Jarg2) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2) -&gt;
        'LazyImageRotationAnimationFactory':'$init'(This, Jarg0, Jarg1, Jarg2),
        init_fields(This).

setInitialScale(This, ScaleProperties) -&gt;
        ScaleProperties1 = 'ScaleProperties':new(),
        erlang:put({ScaleProperties1, shouldScale}, erlang:get({ScaleProperties, shouldScale})),
        erlang:put({ScaleProperties1, scaleX}, allbinary_java:divide((erlang:get({ScaleProperties, scaleX}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleY}, allbinary_java:divide((erlang:get({ScaleProperties, scaleY}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleWidth}, allbinary_java:divide((erlang:get({ScaleProperties, scaleWidth}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleHeight}, allbinary_java:divide((erlang:get({ScaleProperties, scaleHeight}) * 116), 100)),
        'LazyImageRotationAnimationFactory':setInitialScale(This, ScaleProperties1).</xsl:text>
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
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations_1

-module('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseResourceAnimationInterfaceFactoryInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('BaseResourceAnimationInterfaceFactoryInterfaceFactory', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'StringUtil':getInstance()),
    erlang:put({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'PointFactory':getInstance()),
    erlang:put({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources':getInstance()),
    erlang:put({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, erlang:get({'GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil':getInstance(), scale})),
    erlang:put({This, 'halfScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, ((erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})) / 2.0)),
    erlang:put({This, 'scaleTouchButtons_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, (fun(Target_N67111) -&gt; (erlang:get({Target_N67111, '$class'})):getGameScale(Target_N67111, 1.0, 1.0, 1.0) end)('GDConfig':getInstance())),
    erlang:put({This, 'animationScale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    erlang:put({This, 'NaN'}, 0),
    erlang:put({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, 1),
    erlang:put({This, 'sequenceArray_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}, array:from_list([(-1)])),
    ok.


new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':'$init'(This, "Game Image Animations", (fun(Target_N67213) -&gt; (erlang:get({Target_N67213, '$class'})):createHashtable(Target_N67213) end)('StdUtil':getInstance()), (fun(Target_N67237) -&gt; (erlang:get({Target_N67237, '$class'})):createHashtable(Target_N67237) end)('StdUtil':getInstance()), (fun(Target_N67261) -&gt; (erlang:get({Target_N67261, '$class'})):createHashtable(Target_N67261) end)('StdUtil':getInstance())),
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
            GameTickDisplayInfoSingleton = 'GameTickDisplayInfoSingleton':getInstance(),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (erlang:get({This, '$class'})):add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(This, ImageCache),
            (fun(Target_N67639) -&gt; (erlang:get({Target_N67639, '$class'})):init(Target_N67639, (-1)) end)('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory':new((erlang:get({This, '$class'})):getHashtable(This), (erlang:get({This, '$class'})):getRectangleHashtable(This), (erlang:get({This, '$class'})):getRectangleArrayOfArraysHashtable(This)))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N67731) -&gt; (erlang:get({Target_N67731, '$class'})):put(Target_N67731, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Level)
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end;
init(This, Argument1, Argument2) -&gt;
    'BaseResourceAnimationInterfaceFactoryInterfaceFactory':init(This, Argument1, Argument2).

% throws Exception
add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations(This, ImageCache) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68031'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68031'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68031', rectangleArrayOfArrays}]] end,
        try
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray = (fun(Target_N68060) -&gt; (erlang:get({Target_N68060, '$class'})):get(Target_N68060, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_IMAGE_ARRAY_NAME'})) end)((erlang:get({ImageCache, '$class'})):getHashtableP(ImageCache)),
        case (</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray =:= undefined) of
            true -&gt;
            erlang:error({'Exception', "</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray was null (This happens 1 time during the initial loading)"});
            false -&gt;
            (fun(Target_N68174) -&gt; (erlang:get({Target_N68174, '$class'})):putF(Target_N68174, "</xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray found", This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end,
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations_1':new(2, 0, 'AllBinaryJ2SEImageRotationAnimationFactory':new(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray), (fun(Target_N68344) -&gt; (erlang:get({Target_N68344, '$class'})):getWidth(Target_N68344) end)(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray)), (fun(Target_N68368) -&gt; (erlang:get({Target_N68368, '$class'})):getHeight(Target_N68368) end)(array:get(0, </xsl:text><xsl:value-of select="$o1"/><xsl:text>ImageArray)), erlang:get({This, 'angleIncrement_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), 'IndexedAnimationBehaviorFactory':new(</xsl:text><xsl:choose><xsl:when test="$scene/objects[1]/animations[1]/directions[1]/looping='true'">(-1)</xsl:when><xsl:otherwise>1</xsl:otherwise></xsl:choose><xsl:text>, </xsl:text><xsl:value-of select="round($scene/objects[1]/animations[1]/directions[1]/timeBetweenFrames * 1000)"/><xsl:text>), true))]),
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), 'BaseAnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o1"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N68675) -&gt; (erlang:get({Target_N68675, '$class'})):createXY(Target_N68675, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), 1077, 557),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o1"/><xsl:text>LayerInfo),
        erlang:put({local, ?MODULE, 'N68031', rectangleArrayOfArrays}, array:new(1, {default, array:new(360, {default, undefined})})),
        HackScale = erlang:get({This, 'scale_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}),
        Background1CollisionMask = 'GameRectangle':new((fun(Target_N68940) -&gt; (erlang:get({Target_N68940, '$class'})):createXY(Target_N68940, trunc(((0.0 * HackScale))), trunc(((0.0 * HackScale)))) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), trunc(((float(((2250 - 0))) * HackScale))), trunc(((float(((1500 - 0))) * HackScale)))),
        lists:foreach(fun(Index2) -&gt;
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N68031', rectangleArrayOfArrays}, array:set(Index2, array:set(Index, Background1CollisionMask, array:get(Index2, erlang:get({local, ?MODULE, 'N68031', rectangleArrayOfArrays}))), erlang:get({local, ?MODULE, 'N68031', rectangleArrayOfArrays})))
            end, allbinary_java:seq(0, 360 - 1))
        end, allbinary_java:seq(0, 1 - 1)),
        begin erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}), erlang:put({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}, true), OutArrayCall_N69319 = (erlang:get({This, '$class'})):addRectangleArrayOfArrays(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o1,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), erlang:get({local, ?MODULE, 'N68031', rectangleArrayOfArrays})), erlang:erase({'$out_array_taking', 'addRectangleArrayOfArrays', 2, 2}), case erlang:erase({'$out_array', 'addRectangleArrayOfArrays', 2, 2}) of undefined -&gt; ok; OutArray_N69350 -&gt; erlang:put({local, ?MODULE, 'N68031', rectangleArrayOfArrays}, OutArray_N69350) end, OutArrayCall_N69319 end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68031'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
add</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize = (((34 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("Mini Space Invaders", </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), 'BaseAnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o2"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N69805) -&gt; (erlang:get({Target_N69805, '$class'})):createXY(Target_N69805, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o2"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o2,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o2"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize = (((20 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("Desktop - Left, Right to move base, Ctrl or Space to Fire. ", </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), 'BaseAnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o3"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N70381) -&gt; (erlang:get({Target_N70381, '$class'})):createXY(Target_N70381, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o3"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o3,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o3"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize = (((28 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("Touch or press any key to start.", </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), 'BaseAnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o4"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N70957) -&gt; (erlang:get({Target_N70957, '$class'})):createXY(Target_N70957, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o4"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o4,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o4"/><xsl:text>LayerInfo).

% throws Exception
add</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextObjectAnimations(This, ImageCache) -&gt;
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize = (((20 * 3) div 2)),
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray = array:from_list(['CustomTextAnimationFactory':new("Mobile - Use touch controls", </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize, 'AnimationBehaviorFactory':getInstance())]),
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray = array:new(0, {default, undefined}),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_ANIMATION_NAME'}), 'AnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>AnimationInterfaceFactoryInterfaceArray)),
        (erlang:get({This, '$class'})):add(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_PROCEDURAL_ANIMATION_NAME'}), 'BaseAnimationInterfaceFactoryInterfaceComposite':new(</xsl:text><xsl:value-of select="$o5"/><xsl:text>ProceduralAnimationInterfaceFactoryInterfaceArray)),
        </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo = 'GameRectangle':new((fun(Target_N71533) -&gt; (erlang:get({Target_N71533, '$class'})):createXY(Target_N71533, 0, 0) end)(erlang:get({This, 'pointFactory_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'})), (</xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize * ((12 - 1))), </xsl:text><xsl:value-of select="$o5"/><xsl:text>TextAnimationSize),
        (erlang:get({This, '$class'})):addRectangle(This, erlang:get({erlang:get({This, 'specialAnimationResources_pGD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory'}), '</xsl:text><xsl:value-of select="translate($o5,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_RECTANGLE_NAME'}), </xsl:text><xsl:value-of select="$o5"/><xsl:text>LayerInfo).

isLoadingLevel(This, Level) when is_integer(Level) -&gt;
        try
        case (Level =:= (fun(Target_N71747) -&gt; (erlang:get({Target_N71747, '$class'})):getLevel(Target_N71747) end)(erlang:get({'ResourceLoadingLevelFactory':getInstance(), 'LOAD_GAME'}))) of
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
        ok.
% GD_MODULE GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations_1
%instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
% Generated Code Do Not Modify
% package org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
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
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>LayoutUtil
% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>SpecialAnimationResources
% import org.allbinary.game.resource.ResourceLoadingLevelFactory
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GraphicsFeatureFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.LogFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

-module('GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_add</xsl:text><xsl:value-of select="$o1"/><xsl:text>SpriteAnimations_1').
-allbinary_package('org.allbinary.animation.image.GD</xsl:text><xsl:value-of select="$GD_CURRENT_INDEX"/><xsl:text>GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LazyImageRotationAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('LazyImageRotationAnimationFactory', Function, Arguments).

init_fields(This) -&gt;
    ok.


new(Jarg0, Jarg1, Jarg2) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2) -&gt;
        'LazyImageRotationAnimationFactory':'$init'(This, Jarg0, Jarg1, Jarg2),
        init_fields(This).

setInitialScale(This, ScaleProperties) -&gt;
        ScaleProperties1 = 'ScaleProperties':new(),
        erlang:put({ScaleProperties1, shouldScale}, erlang:get({ScaleProperties, shouldScale})),
        erlang:put({ScaleProperties1, scaleX}, allbinary_java:divide((erlang:get({ScaleProperties, scaleX}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleY}, allbinary_java:divide((erlang:get({ScaleProperties, scaleY}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleWidth}, allbinary_java:divide((erlang:get({ScaleProperties, scaleWidth}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleHeight}, allbinary_java:divide((erlang:get({ScaleProperties, scaleHeight}) * 116), 100)),
        'LazyImageRotationAnimationFactory':setInitialScale(This, ScaleProperties1).</xsl:text>
</xsl:if>
</xsl:template>
</xsl:stylesheet>
