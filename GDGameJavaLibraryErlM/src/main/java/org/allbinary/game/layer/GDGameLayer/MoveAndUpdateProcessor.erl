%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.game.layer.GDGameLayer
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.game.canvas.GDPathMotion
% import org.allbinary.game.canvas.GDTitleMenu
% import org.allbinary.game.canvas.GDUpgradePicker
% import org.allbinary.game.canvas.GDGamepadTester
% import org.allbinary.game.canvas.GDWeaponHud
% import org.allbinary.game.canvas.GDCharacterSelector
% import org.allbinary.game.canvas.GDQuestUI
% import org.allbinary.game.canvas.GDGameOverDialog
% import org.allbinary.game.canvas.GDDialogueBox
% import org.allbinary.game.canvas.GDFlashTransition
% import org.allbinary.game.canvas.GDRecolorizer
% import org.allbinary.game.canvas.GDSettingsDialog
% import org.allbinary.game.canvas.GDShopDialog
% import javax.microedition.lcdui.NullGraphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.IndexedAnimationBehavior
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.animation.NullRotationAnimationFactory
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.animation.text.CustomTextBoxIndexedAnimationFactory
% import org.allbinary.animation.text.AnimationTextChangeListener
% import org.allbinary.canvas.Processor
% import org.allbinary.game.combat.CombatBaseBehavior
% import org.allbinary.game.combat.damage.DamageableBaseBehavior
% import org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDVideoTimeline
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.game.physics.velocity.VelocityProperties
% import org.allbinary.game.physics.velocity.DragVelocityBehavior
% import org.allbinary.game.physics.velocity.VelocityBehaviorBase
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.math.ScaleFactorFactory
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.FrameUtil
% import org.allbinary.media.ScaleProperties
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.animation.text.TextInterface
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.game.layer.GDGameLayer

-module('MoveAndUpdateProcessor').
-allbinary_package('org.allbinary.game.layer.GDGameLayer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, 'gameLayer_pMoveAndUpdateProcessor', undefined),
    ok.

'$fields'() -> [jouter, 'gameLayer_pMoveAndUpdateProcessor'].


new(Jouter, GameLayer) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, GameLayer),
    This.

'$init'(This, Jouter, GameLayer) ->
    'Processor':'$init'(This),
    init_fields(This),
        allbinary_java:rput({This, jouter}, Jouter),
        allbinary_java:rput({This, 'gameLayer_pMoveAndUpdateProcessor'}, GameLayer).

% throws Exception
processt(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N67293) -> (erlang:get({Target_N67293, '$class'})):move(Target_N67293) end)(erlang:get({This, 'gameLayer_pMoveAndUpdateProcessor'})),
        (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):updateGDObject(Target_N67316, TimeDelta) end)(erlang:get({This, 'gameLayer_pMoveAndUpdateProcessor'}));
processt(This, Argument1) ->
    'Processor':processt(This, Argument1).

