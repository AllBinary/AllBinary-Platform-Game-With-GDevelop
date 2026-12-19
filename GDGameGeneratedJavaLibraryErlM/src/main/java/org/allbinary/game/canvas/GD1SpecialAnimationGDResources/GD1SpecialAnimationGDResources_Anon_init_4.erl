%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD1SpecialAnimationGDResources
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.animation.RotationAnimationFactory
% import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.text.CustomTextAnimationFactory
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDCustomGameLayerFactory
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
% import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
% import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
% import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
% import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
% import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
% import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.media.ScaleProperties
% import org.allbinary.game.layer.GDRotationBehaviorFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.game.layer.NullGDGameLayerFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.game.canvas.GD1SpecialAnimationGDResources

-module('GD1SpecialAnimationGDResources_Anon_init_4').
-allbinary_package('org.allbinary.game.canvas.GD1SpecialAnimationGDResources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDCustomGameLayerFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDCustomGameLayerFactory', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'Instruction1bCustomTextAnimationFactory', undefined),
    allbinary_java:init_field(This, scale, 0.0),
    allbinary_java:init_field(This, 'pointFactory_pGD1SpecialAnimationGDResources_Anon_init_4', undefined),
    ok.


new(Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, Instruction1bCustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, Instruction1bCustomTextAnimationFactory, Scale),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9, Instruction1bCustomTextAnimationFactory, Scale) when (is_tuple(Jarg3) orelse Jarg3 =:= undefined), (is_tuple(Jarg5) orelse Jarg5 =:= undefined), (is_tuple(Jarg6) orelse Jarg6 =:= undefined), (is_tuple(Jarg8) orelse Jarg8 =:= undefined), is_number(Scale) ->
        'GDCustomGameLayerFactory':'$init'(This, Jarg0, Jarg1, Jarg2, Jarg3, Jarg4, Jarg5, Jarg6, Jarg7, Jarg8, Jarg9),
        init_fields(This),
        erlang:put({This, 'Instruction1bCustomTextAnimationFactory'}, Instruction1bCustomTextAnimationFactory),
        erlang:put({This, scale}, Scale),
        erlang:put({This, 'pointFactory_pGD1SpecialAnimationGDResources_Anon_init_4'}, 'PointFactory':getInstance()).

init(This, GdObject, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        CustomTextAnimationFactory = array:get(0, erlang:get({This, animationInterfaceFactoryInterfaceArray})),
        erlang:put({GdObject, width}, trunc((((fun(Target_N67707) -> (erlang:get({Target_N67707, '$class'})):getWidth(Target_N67707) end)(erlang:get({This, 'Instruction1bCustomTextAnimationFactory'})) / erlang:get({This, scale}))))),
        erlang:put({GdObject, height}, trunc(((erlang:get({CustomTextAnimationFactory, '$class'})):getHeight(CustomTextAnimationFactory)))),
        Rectangle = 'GameRectangle':new(erlang:get({erlang:get({This, 'pointFactory_pGD1SpecialAnimationGDResources_Anon_init_4'}), 'ZERO_ZERO'}), trunc(((fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):getWidth(Target_N67850) end)(erlang:get({This, layerInfo})))), trunc(((fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):getHeight(Target_N67881) end)(erlang:get({This, layerInfo}))))),
        Rectangle;
init(This, Argument1, Argument2, Argument3) ->
    'GDCustomGameLayerFactory':init(This, Argument1, Argument2, Argument3).


