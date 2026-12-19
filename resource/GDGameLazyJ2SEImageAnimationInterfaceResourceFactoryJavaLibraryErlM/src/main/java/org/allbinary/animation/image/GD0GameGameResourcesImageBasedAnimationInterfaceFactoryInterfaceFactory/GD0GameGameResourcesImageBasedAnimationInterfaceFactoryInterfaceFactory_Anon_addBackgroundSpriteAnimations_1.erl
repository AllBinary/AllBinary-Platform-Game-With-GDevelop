%instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
% Generated Code Do Not Modify
% package org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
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
% import org.allbinary.game.canvas.GD0LayoutUtil
% import org.allbinary.game.canvas.GD0SpecialAnimationResources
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
% import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

-module('GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_Anon_addBackgroundSpriteAnimations_1').
-allbinary_package('org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LazyImageRotationAnimationFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LazyImageRotationAnimationFactory', Function, Arguments).

init_fields(This) ->
    ok.


new(Jarg0, Jarg1, Jarg2) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0, Jarg1, Jarg2),
    This.

'$init'(This, Jarg0, Jarg1, Jarg2) ->
        'LazyImageRotationAnimationFactory':'$init'(This, Jarg0, Jarg1, Jarg2),
        init_fields(This).

setInitialScale(This, ScaleProperties) ->
        ScaleProperties1 = 'ScaleProperties':new(),
        erlang:put({ScaleProperties1, shouldScale}, erlang:get({ScaleProperties, shouldScale})),
        erlang:put({ScaleProperties1, scaleX}, allbinary_java:divide((erlang:get({ScaleProperties, scaleX}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleY}, allbinary_java:divide((erlang:get({ScaleProperties, scaleY}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleWidth}, allbinary_java:divide((erlang:get({ScaleProperties, scaleWidth}) * 116), 100)),
        erlang:put({ScaleProperties1, scaleHeight}, allbinary_java:divide((erlang:get({ScaleProperties, scaleHeight}) * 116), 100)),
        'LazyImageRotationAnimationFactory':setInitialScale(This, ScaleProperties1).
