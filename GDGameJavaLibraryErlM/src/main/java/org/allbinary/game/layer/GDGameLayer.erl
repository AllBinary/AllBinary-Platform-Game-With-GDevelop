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
% package org.allbinary.game.layer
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
% import org.allbinary.game.layer.ResetAnimationBehavior
% import org.allbinary.game.layer.GDTwodBehavior
% import org.allbinary.game.layer.GDBitmapText
% import org.allbinary.game.layer.GDRectanglePath
% import org.allbinary.game.layer.GDStrokeSurface
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.GDAbilityBar
% import org.allbinary.game.layer.GDViewControl
% import org.allbinary.game.layer.GDMarchingField
% import org.allbinary.game.layer.GDScrollView
% import org.allbinary.game.layer.GDButtonEffect
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.layer.GDParticleEmitter
% import org.allbinary.game.layer.GDSkeletalSprite
% import org.allbinary.game.layer.GDTiledScene
% import org.allbinary.game.layer.GDMutableGrid
% import org.allbinary.game.layer.GDRenderView
% import org.allbinary.game.layer.GDLightMap
% import org.allbinary.game.layer.GDLevelSelector
% import org.allbinary.game.layer.GDMinimap
% import org.allbinary.game.layer.GDChatBubble
% import org.allbinary.game.canvas.GDQuestUI.Panel
% import org.allbinary.game.layer.ScalableBaseProcessor
% import org.allbinary.game.layer.GDGameLayer.MoveProcessor
% import org.allbinary.game.layer.GDGameLayer.GDTextChangeListener
% import org.allbinary.game.layer.GDCameraProjection
% import org.allbinary.game.layer.GDThreedBehavior
% import org.allbinary.game.layer.GDAnimationBehaviorBase
% import org.allbinary.game.layer.GDGameLayer.MoveAndUpdateProcessor
% import org.allbinary.game.layer.ResetRotationAnimationBehavior
% import org.allbinary.game.layer.GDIndividualAnimationBehavior
% import org.allbinary.game.layer.ScalableProcessor

-module('GDGameLayer').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['MultiPlayerGameLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MultiPlayerGameLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'HACK_ANIMATION_NAME'}, "ttack"),
    erlang:put({?MODULE, 'NO_TILE_SURFACES'}, array:new(0, {default, 0})),
    erlang:put({?MODULE, 'NO_WORLD_IMAGE'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'SHARED_FRAME_FACTORY'}, array:from_list([allbinary_java:rc_slot('NullRotationAnimationFactory':getFactoryInstance())])),
    erlang:put({?MODULE, 'NO_EMITTERS'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'MAX_ANDROID_SPRITE_EDGE'}, 2048),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,stringUtil}, 'StringUtil':getInstance()),
    allbinary_java:rput({This,frameUtil}, 'FrameUtil':getInstance()),
    allbinary_java:rput({This,'scaleFactorFactory_pGDGameLayer'}, 'ScaleFactorFactory':getInstance()),
    allbinary_java:rput({This,'SCALE_FACTOR'}, allbinary_java:handout({erlang:get({This, 'scaleFactorFactory_pGDGameLayer'}), 'DEFAULT_SCALE_FACTOR'})),
    erlang:put({This,'SCALE_FACTOR2'}, (((erlang:get({This, 'SCALE_FACTOR'}) * 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
    erlang:put({This,quarterWidth}, ((((erlang:get({This, '$class'})):getHalfWidth(This) bsr 1)) - 1)),
    erlang:put({This,quarterHeight}, ((((erlang:get({This, '$class'})):getHalfHeight(This) bsr 1)) - 1)),
    allbinary_java:init_field(This, combatBaseBehaviorP, undefined),
    allbinary_java:init_field(This, initIndexedAnimationInterfaceArrayP, undefined),
    allbinary_java:took({This,indexedAnimationInterfaceArrayP}, allbinary_java:handout(allbinary_java:static_key('NullIndexedAnimationFactory', 'NULL_INDEXED_ANIMATION_ARRAY'))),
    allbinary_java:init_field(This, 'resetAnimationBehavior_pGDGameLayer', undefined),
    allbinary_java:init_field(This, velocityInterface, undefined),
    allbinary_java:init_field(This, realX, 0),
    allbinary_java:init_field(This, realY, 0),
    allbinary_java:init_field(This, 'dimensionalBehavior_pGDGameLayer', undefined),
    allbinary_java:init_field(This, gameLayerList, undefined),
    allbinary_java:init_field(This, gameLayerDestroyedList, undefined),
    allbinary_java:init_field(This, behaviorList, undefined),
    allbinary_java:init_field(This, rectangleArrayOfArrays, undefined),
    allbinary_java:rput({This,linkedGDGameLayerList}, 'BasicArrayListD':new()),
    allbinary_java:took({This,tileSurfaces}, allbinary_java:handout(allbinary_java:static_key('GDGameLayer', 'NO_TILE_SURFACES'))),
    allbinary_java:rput({This,'spriteMask_pGDGameLayer'}, This),
    allbinary_java:init_field(This, 'maskSource_pGDGameLayer', false),
    allbinary_java:init_field(This, 'assignment_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'maskAssignment_pGDGameLayer', 0),
    allbinary_java:rput({This,bitmapText}, allbinary_java:handout(allbinary_java:static_key('GDBitmapText', 'EMPTY'))),
    allbinary_java:rput({This,rectanglePath}, allbinary_java:handout(allbinary_java:static_key('GDRectanglePath', 'EMPTY'))),
    allbinary_java:rput({This,strokeSurface}, allbinary_java:handout(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))),
    allbinary_java:rput({This,abilities}, allbinary_java:handout(allbinary_java:static_key('GDAbilityBar', 'EMPTY'))),
    allbinary_java:init_field(This, 'score_pGDGameLayer', 0.0),
    allbinary_java:rput({This,viewControl}, allbinary_java:handout(allbinary_java:static_key('GDViewControl', 'EMPTY'))),
    allbinary_java:rput({This,field}, allbinary_java:handout(allbinary_java:static_key('GDMarchingField', 'EMPTY'))),
    allbinary_java:rput({This,fieldMask}, allbinary_java:handout(allbinary_java:static_key('GDMarchingField', 'EMPTY'))),
    allbinary_java:init_field(This, 'barMaximum_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'barValue_pGDGameLayer', 0.0),
    allbinary_java:rput({This,scrollView}, allbinary_java:handout(allbinary_java:static_key('GDScrollView', 'EMPTY'))),
    allbinary_java:rput({This,buttonEffect}, allbinary_java:handout(allbinary_java:static_key('GDButtonEffect', 'EMPTY'))),
    allbinary_java:rput({This,'styledText_pGDGameLayer'}, allbinary_java:handout(allbinary_java:static_key('GDRichText', 'NONE'))),
    allbinary_java:rput({This,pathOverlay}, allbinary_java:handout(allbinary_java:static_key('GDPathMotion', 'EMPTY'))),
    allbinary_java:took({This,emitters}, allbinary_java:handout(allbinary_java:static_key('GDGameLayer', 'NO_EMITTERS'))),
    allbinary_java:init_field(This, tiledImage, false),
    allbinary_java:init_field(This, 'mirrored_pGDGameLayer', false),
    allbinary_java:init_field(This, 'unitWidth_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'fullWidth_pGDGameLayer', 0),
    erlang:put({This,'panelMargins_pGDGameLayer'}, array:new(0, {default, 0})),
    allbinary_java:init_field(This, 'panelTiled_pGDGameLayer', false),
    allbinary_java:init_field(This, textureOffsetX, 0.0),
    allbinary_java:init_field(This, textureOffsetY, 0.0),
    allbinary_java:took({This,worldImage}, allbinary_java:handout(allbinary_java:static_key('GDGameLayer', 'NO_WORLD_IMAGE'))),
    allbinary_java:rput({This,recolorizer}, allbinary_java:handout(allbinary_java:static_key('GDRecolorizer', 'EMPTY'))),
    allbinary_java:rput({This,skeleton}, allbinary_java:handout(allbinary_java:static_key('GDSkeletalSprite', 'EMPTY'))),
    allbinary_java:rput({This,tiledScene}, allbinary_java:handout(allbinary_java:static_key('GDTiledScene', 'EMPTY'))),
    allbinary_java:rput({This,grid}, allbinary_java:handout(allbinary_java:static_key('GDMutableGrid', 'EMPTY'))),
    allbinary_java:init_field(This, 'pathFrame_pGDGameLayer', false),
    allbinary_java:init_field(This, 'pathOriginX_pGDGameLayer', 0.0),
    allbinary_java:init_field(This, 'pathOriginY_pGDGameLayer', 0.0),
    allbinary_java:init_field(This, 'hasPathBox_pGDGameLayer', false),
    allbinary_java:init_field(This, 'pathLeft_pGDGameLayer', 0.0),
    allbinary_java:init_field(This, 'pathTop_pGDGameLayer', 0.0),
    allbinary_java:init_field(This, 'pathRight_pGDGameLayer', 0.0),
    allbinary_java:init_field(This, 'pathBottom_pGDGameLayer', 0.0),
    allbinary_java:init_field(This, 'sliderAngle_pGDGameLayer', 0),
    allbinary_java:init_field(This, viewOriginX, 0),
    allbinary_java:rput({This,renderView}, allbinary_java:handout(allbinary_java:static_key('GDRenderView', 'EMPTY'))),
    allbinary_java:rput({This,lightMap}, allbinary_java:handout(allbinary_java:static_key('GDLightMap', 'NONE'))),
    allbinary_java:rput({This,selector}, allbinary_java:handout(allbinary_java:static_key('GDLevelSelector', 'NONE'))),
    allbinary_java:rput({This,minimap}, allbinary_java:handout(allbinary_java:static_key('GDMinimap', 'NONE'))),
    allbinary_java:rput({This,chatBubble}, allbinary_java:handout(allbinary_java:static_key('GDChatBubble', 'NONE'))),
    allbinary_java:init_field(This, viewOriginY, 0),
    erlang:put({This,viewZoom}, 1.0),
    allbinary_java:init_field(This, 'spriteRasterWidth_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'spriteRasterHeight_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'projectWidth_pGDGameLayer', false),
    allbinary_java:rput({This,titleMenu}, allbinary_java:handout(allbinary_java:static_key('GDTitleMenu', 'EMPTY'))),
    allbinary_java:rput({This,upgradePicker}, allbinary_java:handout(allbinary_java:static_key('GDUpgradePicker', 'EMPTY'))),
    allbinary_java:took({This,gamepadTester}, allbinary_java:handout(allbinary_java:static_key('GDGamepadTester', 'NONE'))),
    allbinary_java:rput({This,weaponHud}, allbinary_java:handout(allbinary_java:static_key('GDWeaponHud', 'EMPTY'))),
    allbinary_java:rput({This,characterSelector}, allbinary_java:handout(allbinary_java:static_key('GDCharacterSelector', 'EMPTY'))),
    allbinary_java:rput({This,questPanel}, allbinary_java:handout(allbinary_java:static_key('Panel', 'EMPTY'))),
    allbinary_java:rput({This,gameOverDialog}, allbinary_java:handout(allbinary_java:static_key('GDGameOverDialog', 'EMPTY'))),
    allbinary_java:rput({This,dialogueBox}, allbinary_java:handout(allbinary_java:static_key('GDDialogueBox', 'EMPTY'))),
    allbinary_java:took({This,transition}, allbinary_java:handout(allbinary_java:static_key('GDFlashTransition', 'NONE'))),
    allbinary_java:rput({This,dialog}, allbinary_java:handout(allbinary_java:static_key('GDSettingsDialog', 'EMPTY'))),
    allbinary_java:rput({This,shop}, allbinary_java:handout(allbinary_java:static_key('GDShopDialog', 'EMPTY'))),
    erlang:put({This,floatingLabel}, ""),
    erlang:put({This,sceneLayerVisible}, true),
    allbinary_java:init_field(This, gdObject, undefined),
    allbinary_java:init_field(This, primitiveDrawing, undefined),
    allbinary_java:rput({This,scalableProcessor}, 'ScalableBaseProcessor':getInstance()),
    allbinary_java:rput({This,moveProcessor}, 'MoveProcessor':new(This, This)),
    allbinary_java:rput({This,processor}, erlang:get({This, moveProcessor})),
    allbinary_java:rput({This,velocityBehavior}, allbinary_java:handout(allbinary_java:static_key('DragVelocityBehavior', instance))),
    allbinary_java:init_field(This, 'centeredTextBox_pGDGameLayer', false),
    allbinary_java:rput({This,'textChangeListener_pGDGameLayer'}, 'GDTextChangeListener':new(This, This)),
    allbinary_java:init_field(This, 'placementX_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'placementY_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'hasPlacement_pGDGameLayer', false),
    allbinary_java:rput({This,'timedAnimation_pGDGameLayer'}, (-1)),
    allbinary_java:init_field(This, animationPaused, false),
    allbinary_java:init_field(This, 'pausedFrame_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'singleFrameElapsed_pGDGameLayer', 0),
    allbinary_java:init_field(This, 'singleFrameDuration_pGDGameLayer', 0),
    allbinary_java:init_field(This, textEntryActive, false),
    erlang:put({This,textEntryValue}, ""),
    ok.

'$fields'() -> [stringUtil, frameUtil, 'scaleFactorFactory_pGDGameLayer', 'SCALE_FACTOR', 'SCALE_FACTOR2', quarterWidth, quarterHeight, combatBaseBehaviorP, initIndexedAnimationInterfaceArrayP, indexedAnimationInterfaceArrayP, 'resetAnimationBehavior_pGDGameLayer', velocityInterface, realX, realY, 'dimensionalBehavior_pGDGameLayer', gameLayerList, gameLayerDestroyedList, behaviorList, rectangleArrayOfArrays, linkedGDGameLayerList, tileSurfaces, 'spriteMask_pGDGameLayer', 'maskSource_pGDGameLayer', 'assignment_pGDGameLayer', 'maskAssignment_pGDGameLayer', bitmapText, rectanglePath, strokeSurface, abilities, 'score_pGDGameLayer', viewControl, field, fieldMask, 'barMaximum_pGDGameLayer', 'barValue_pGDGameLayer', scrollView, buttonEffect, 'styledText_pGDGameLayer', pathOverlay, emitters, tiledImage, 'mirrored_pGDGameLayer', 'unitWidth_pGDGameLayer', 'fullWidth_pGDGameLayer', 'panelMargins_pGDGameLayer', 'panelTiled_pGDGameLayer', textureOffsetX, textureOffsetY, worldImage, recolorizer, skeleton, tiledScene, grid, 'pathFrame_pGDGameLayer', 'pathOriginX_pGDGameLayer', 'pathOriginY_pGDGameLayer', 'hasPathBox_pGDGameLayer', 'pathLeft_pGDGameLayer', 'pathTop_pGDGameLayer', 'pathRight_pGDGameLayer', 'pathBottom_pGDGameLayer', 'sliderAngle_pGDGameLayer', viewOriginX, renderView, lightMap, selector, minimap, chatBubble, viewOriginY, viewZoom, 'spriteRasterWidth_pGDGameLayer', 'spriteRasterHeight_pGDGameLayer', 'projectWidth_pGDGameLayer', titleMenu, upgradePicker, gamepadTester, weaponHud, characterSelector, questPanel, gameOverDialog, dialogueBox, transition, dialog, shop, floatingLabel, sceneLayerVisible, gdObject, primitiveDrawing, scalableProcessor, moveProcessor, processor, velocityBehavior, 'centeredTextBox_pGDGameLayer', 'textChangeListener_pGDGameLayer', 'placementX_pGDGameLayer', 'placementY_pGDGameLayer', 'hasPlacement_pGDGameLayer', 'timedAnimation_pGDGameLayer', animationPaused, 'pausedFrame_pGDGameLayer', 'singleFrameElapsed_pGDGameLayer', 'singleFrameDuration_pGDGameLayer', textEntryActive, textEntryValue].


clipToSprite(This, Source, AnchorX, AnchorY) when is_number(AnchorX), is_number(AnchorY) ->
        try
        case (Source =:= This) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        allbinary_java:rput({This, 'spriteMask_pGDGameLayer'}, Source),
        erlang:put({This, 'maskAssignment_pGDGameLayer'}, erlang:get({Source, 'assignment_pGDGameLayer'})),
        erlang:put({Source, 'maskSource_pGDGameLayer'}, true),
        allbinary_java:rput({erlang:get({Source, gdObject}), maskAnchorX}, AnchorX),
        allbinary_java:rput({erlang:get({Source, gdObject}), maskAnchorY}, AnchorY)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
clipToSprite(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':clipToSprite(This, Argument1, Argument2, Argument3).

initPathDrawing(This, Absolute, Fill, Outline, Thickness) when is_boolean(Absolute), is_integer(Fill), is_integer(Outline), is_integer(Thickness) ->
        (erlang:get({This, '$class'})):initPathDrawing(This, Absolute, Fill, Outline, Thickness, true);
initPathDrawing(This, Argument1, Argument2, Argument3, Argument4) ->
    'MultiPlayerGameLayer':initPathDrawing(This, Argument1, Argument2, Argument3, Argument4).

initPathDrawing(This, Absolute, Fill, Outline, Thickness, ClearBetweenFrames) when is_boolean(Absolute), is_integer(Fill), is_integer(Outline), is_integer(Thickness), is_boolean(ClearBetweenFrames) ->
        Drawing = 'GDPrimitiveDrawing':new(),
        allbinary_java:rput({Drawing, clearBetweenFrames}, ClearBetweenFrames),
        allbinary_java:rput({Drawing, absolute}, Absolute),
        (erlang:get({Drawing, '$class'})):color(Drawing, true, Fill),
        (erlang:get({Drawing, '$class'})):color(Drawing, false, Outline),
        allbinary_java:rput({Drawing, outlineSize}, Thickness),
        allbinary_java:rput({This, primitiveDrawing}, Drawing);
initPathDrawing(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'MultiPlayerGameLayer':initPathDrawing(This, Argument1, Argument2, Argument3, Argument4, Argument5).

initRectanglePath(This, Width, Height, Horizontal, Vertical, Clockwise, Corner, Easing) when is_number(Width), is_number(Height), is_number(Horizontal), is_number(Vertical), is_boolean(Clockwise), (is_list(Corner) orelse Corner =:= undefined), (is_list(Easing) orelse Easing =:= undefined) ->
        allbinary_java:rput({This, rectanglePath}, 'GDRectanglePath':new(This, Width, Height, Horizontal, Vertical, Clockwise, Corner, Easing));
initRectanglePath(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'MultiPlayerGameLayer':initRectanglePath(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

% throws Exception
rectangleCoordinate(Owners, Property) when (is_list(Property) orelse Property =:= undefined) ->
        try
        case ((erlang:get({Owners, '$class'})):size(Owners) =:= 0) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        Owner = (erlang:get({Owners, '$class'})):get(Owners, 0),
        trunc(erlang:round((fun(Target_N70275) -> (erlang:get({Target_N70275, '$class'})):value(Target_N70275, Property) end)(erlang:get({Owner, rectanglePath}))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
rectangleCoordinate(Argument1, Argument2) ->
    'MultiPlayerGameLayer':rectangleCoordinate(Argument1, Argument2).

% throws Exception
initAbilityBar(This, Atlas, Names, Width, Height, X, Y, Size, Spacing, Vertical, Keys) when (is_list(Atlas) orelse Atlas =:= undefined), (is_list(Names) orelse Names =:= undefined), is_integer(Width), is_integer(Height), is_integer(X), is_integer(Y), is_integer(Size), is_integer(Spacing), is_boolean(Vertical), is_boolean(Keys) ->
        allbinary_java:rput({This, abilities}, 'GDAbilityBar':new(Atlas, Names, Width, Height, X, Y, Size, Spacing, Vertical, Keys)),
        (fun(Target_N70574) -> (erlang:get({Target_N70574, '$class'})):updateSize(Target_N70574, Width, Height) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):setWidth(This, Width),
        (erlang:get({This, '$class'})):setHeight(This, Height);
initAbilityBar(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9, Argument10) ->
    'MultiPlayerGameLayer':initAbilityBar(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9, Argument10).

control(This) ->
        case (erlang:get({This, viewControl}) =:= erlang:get(allbinary_java:static_key('GDViewControl', 'EMPTY'))) of
            true ->
            allbinary_java:rput({This, viewControl}, 'GDViewControl':new());
            false -> ok
        end,
        erlang:get({This, viewControl}).

initField(This, Width, Height, CellWidth, CellHeight) when is_integer(Width), is_integer(Height), is_integer(CellWidth), is_integer(CellHeight) ->
        allbinary_java:rput({This, field}, 'GDMarchingField':new(Width, Height, CellWidth, CellHeight));
initField(This, Argument1, Argument2, Argument3, Argument4) ->
    'MultiPlayerGameLayer':initField(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
initResourceBar(This, Maximum, Value) when is_integer(Maximum), is_number(Value) ->
        erlang:put({This, 'barMaximum_pGDGameLayer'}, Maximum),
        (erlang:get({This, '$class'})):setBarValue(This, Value);
initResourceBar(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':initResourceBar(This, Argument1, Argument2).

barValue(This) ->
        erlang:get({This, 'barValue_pGDGameLayer'}).

% throws Exception
setBarValue(This, Value) when is_number(Value) ->
        erlang:put({This, 'barValue_pGDGameLayer'}, erlang:max(0, erlang:min(Value, erlang:get({This, 'barMaximum_pGDGameLayer'})))),
        Frame = trunc(erlang:round(erlang:get({This, 'barValue_pGDGameLayer'}))),
        case (fun(Target_N71749) -> (erlang:get({Target_N71749, '$class'})):setAnimationByIndex(Target_N71749, Frame) end)(erlang:get({This, gdObject})) of
            true ->
            (erlang:get({This, '$class'})):resetAnimation(This);
            false -> ok
        end;
setBarValue(This, Argument1) ->
    'MultiPlayerGameLayer':setBarValue(This, Argument1).

score(This) ->
        erlang:get({This, 'score_pGDGameLayer'}).

setScore(This, Value) when is_number(Value) ->
        erlang:put({This, 'score_pGDGameLayer'}, Value),
        (fun(Target_N71933) -> (erlang:get({Target_N71933, '$class'})):setText(Target_N71933, allbinary_java:string_concat(["@", (case (Value == float(allbinary_java:d2l(Value))) of true -> allbinary_java:to_string(allbinary_java:d2l(Value)); false -> allbinary_java:to_string(Value) end)])) end)(erlang:get({This, bitmapText}));
setScore(This, Argument1) ->
    'MultiPlayerGameLayer':setScore(This, Argument1).

% throws Exception
initScore(This, Asset, Metrics, Width, Height, Rgb, Value) when (is_list(Asset) orelse Asset =:= undefined), (is_list(Metrics) orelse Metrics =:= undefined), is_integer(Width), is_integer(Height), is_integer(Rgb), is_number(Value) ->
        (erlang:get({This, '$class'})):initBitmapText(This, Asset, Metrics, 1.0, 0, 16#ffffff, ""),
        (fun(Target_N72165) -> (erlang:get({Target_N72165, '$class'})):colorGlyphs(Target_N72165, "0123456789-.", Rgb) end)(erlang:get({This, bitmapText})),
        (fun(Target_N72203) -> (erlang:get({Target_N72203, '$class'})):updateSize(Target_N72203, Width, Height) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):setWidth(This, Width),
        (erlang:get({This, '$class'})):setHeight(This, Height),
        (erlang:get({This, '$class'})):setScore(This, Value);
initScore(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'MultiPlayerGameLayer':initScore(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
initScrollView(This, Asset, Width, Height, Track, Thumb) when (is_list(Asset) orelse Asset =:= undefined), is_integer(Width), is_integer(Height), is_integer(Track), is_integer(Thumb) ->
        allbinary_java:rput({This, scrollView}, 'GDScrollView':new(Asset, Width, Height, Track, Thumb)),
        (fun(Target_N72657) -> (erlang:get({Target_N72657, '$class'})):updateSize(Target_N72657, Width, Height) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):setWidth(This, Width),
        (erlang:get({This, '$class'})):setHeight(This, Height);
initScrollView(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'MultiPlayerGameLayer':initScrollView(This, Argument1, Argument2, Argument3, Argument4, Argument5).

textStyle(This) ->
        case (erlang:get({This, 'styledText_pGDGameLayer'}) =:= erlang:get(allbinary_java:static_key('GDRichText', 'NONE'))) of
            true ->
            allbinary_java:rput({This, 'styledText_pGDGameLayer'}, 'GDRichText':new());
            false -> ok
        end,
        erlang:get({This, 'styledText_pGDGameLayer'}).

setTextGeometry(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        (fun(Target_N73060) -> (erlang:get({Target_N73060, '$class'})):updateSize(Target_N73060, Width, Height) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):setWidth(This, Width),
        (erlang:get({This, '$class'})):setHeight(This, Height);
setTextGeometry(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':setTextGeometry(This, Argument1, Argument2).

% throws Exception
initBitmapText(This, Image, Metrics, Scale, Wrap, Tint, Initial) when (is_list(Image) orelse Image =:= undefined), (is_list(Metrics) orelse Metrics =:= undefined), is_number(Scale), is_integer(Wrap), is_integer(Tint), (is_list(Initial) orelse Initial =:= undefined) ->
        case (erlang:get({This, bitmapText}) =:= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) of
            true ->
            allbinary_java:rput({This, bitmapText}, 'GDBitmapText':new(Image, Metrics, Scale, Wrap, Tint, Initial));
            false -> ok
        end;
initBitmapText(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'MultiPlayerGameLayer':initBitmapText(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
reflect(This, Source, X, Y, Opacity) when is_integer(X), is_integer(Y), is_integer(Opacity) ->
        erlang:put({This, 'mirrored_pGDGameLayer'}, true),
        Original = erlang:get({Source, gdObject}),
        allbinary_java:rput({erlang:get({This, gdObject}), zOrder}, (erlang:get({Original, zOrder}) - 1)),
        (erlang:get({This, '$class'})):setPosition(This, X, Y, allbinary_java:handout({erlang:get({This, gdObject}), zOrder})),
        allbinary_java:rput({erlang:get({This, gdObject}), opacity}, erlang:max(0, erlang:min(255, Opacity))),
        allbinary_java:took({erlang:get({This, gdObject}), scaleX}, allbinary_java:handout({Original, scaleX})),
        case (erlang:get({Original, animation}) < array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP}))) of
            true ->
            allbinary_java:rput({erlang:get({This, gdObject}), animation}, erlang:get({Original, animation})),
            (fun(Target_N74264) -> (erlang:get({Target_N74264, '$class'})):setFrame(Target_N74264, (fun(Target_N74304) -> (erlang:get({Target_N74304, '$class'})):getFrame(Target_N74304) end)(array:get(erlang:get({Original, animation}), erlang:get({Source, initIndexedAnimationInterfaceArrayP})))) end)(array:get(erlang:get({Original, animation}), erlang:get({This, initIndexedAnimationInterfaceArrayP})));
            false -> ok
        end,
        (fun(Target_N74357) -> (erlang:get({Target_N74357, '$class'})):setAngle(Target_N74357, trunc((-(erlang:get({Original, '$class'})):'Angle'(Original))), This) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):updateGDObject(This, 0);
reflect(This, Argument1, Argument2, Argument3, Argument4) ->
    'MultiPlayerGameLayer':reflect(This, Argument1, Argument2, Argument3, Argument4).

configureUnits(This, UnitWidth, Width, Height) when is_integer(UnitWidth), is_integer(Width), is_integer(Height) ->
        case (erlang:get({This, 'unitWidth_pGDGameLayer'}) =:= 0) of
            true ->
            erlang:put({This, 'unitWidth_pGDGameLayer'}, UnitWidth),
            erlang:put({This, 'fullWidth_pGDGameLayer'}, Width),
            (fun(Target_N74696) -> (erlang:get({Target_N74696, '$class'})):updateSize(Target_N74696, Width, Height) end)(erlang:get({This, gdObject}));
            false -> ok
        end;
configureUnits(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':configureUnits(This, Argument1, Argument2, Argument3).

setUnits(This, Value) when is_number(Value) ->
        case (erlang:get({This, 'unitWidth_pGDGameLayer'}) > 0) of
            true ->
            (fun(Target_N74857) -> (erlang:get({Target_N74857, '$class'})):updateSize(Target_N74857, trunc(erlang:max(0, erlang:min(erlang:get({This, 'fullWidth_pGDGameLayer'}), (Value * float(erlang:get({This, 'unitWidth_pGDGameLayer'})))))), erlang:get({erlang:get({This, gdObject}), height})) end)(erlang:get({This, gdObject}));
            false -> ok
        end;
setUnits(This, Argument1) ->
    'MultiPlayerGameLayer':setUnits(This, Argument1).

configurePanel(This, Left, Top, Right, Bottom, Tiled) when is_integer(Left), is_integer(Top), is_integer(Right), is_integer(Bottom), is_boolean(Tiled) ->
        case (array:size(erlang:get({This, 'panelMargins_pGDGameLayer'})) =:= 0) of
            true ->
            erlang:put({This, 'panelMargins_pGDGameLayer'}, array:from_list([Left, Top, Right, Bottom])),
            erlang:put({This, 'panelTiled_pGDGameLayer'}, Tiled);
            false -> ok
        end;
configurePanel(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'MultiPlayerGameLayer':configurePanel(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
initGrid(This, Image, Atlas, Columns, Rows, Size, Cells, Solid) when (is_list(Image) orelse Image =:= undefined), (is_list(Atlas) orelse Atlas =:= undefined), is_integer(Columns), is_integer(Rows), is_integer(Size), (is_list(Cells) orelse Cells =:= undefined), (is_list(Solid) orelse Solid =:= undefined) ->
        erlang:put({This, worldImage}, array:from_list([allbinary_java:rc_slot('GDWorldImage':new(Image))])),
        allbinary_java:rput({This, grid}, 'GDMutableGrid':new(This, Atlas, Columns, Rows, Size, Cells, Solid));
initGrid(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'MultiPlayerGameLayer':initGrid(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

% throws Exception
initTiledScene(This, Image, Map, Mode, Index, Fps, Speed) when (is_list(Image) orelse Image =:= undefined), (is_list(Map) orelse Map =:= undefined), (is_list(Mode) orelse Mode =:= undefined), is_integer(Index), is_number(Fps), is_number(Speed) ->
        erlang:put({This, worldImage}, array:from_list([allbinary_java:rc_slot('GDWorldImage':new(Image))])),
        allbinary_java:rput({This, tiledScene}, 'GDTiledScene':new(Map, Mode, Index, Fps, Speed));
initTiledScene(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'MultiPlayerGameLayer':initTiledScene(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

pathBox(This, X1, Y1, X2, Y2) when is_integer(X1), is_integer(Y1), is_integer(X2), is_integer(Y2) ->
        Sx = erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleX})),
        Sy = erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleY})),
        erlang:put({This, 'pathLeft_pGDGameLayer'}, (((erlang:min(X1, X2) - erlang:get({This, 'pathOriginX_pGDGameLayer'}))) * Sx)),
        erlang:put({This, 'pathTop_pGDGameLayer'}, (((erlang:min(Y1, Y2) - erlang:get({This, 'pathOriginY_pGDGameLayer'}))) * Sy)),
        erlang:put({This, 'pathRight_pGDGameLayer'}, (((erlang:max(X1, X2) - erlang:get({This, 'pathOriginX_pGDGameLayer'}))) * Sx)),
        erlang:put({This, 'pathBottom_pGDGameLayer'}, (((erlang:max(Y1, Y2) - erlang:get({This, 'pathOriginY_pGDGameLayer'}))) * Sy)),
        erlang:put({This, 'hasPathBox_pGDGameLayer'}, true);
pathBox(This, Argument1, Argument2, Argument3, Argument4) ->
    'MultiPlayerGameLayer':pathBox(This, Argument1, Argument2, Argument3, Argument4).

hasPathBox(This) ->
        (erlang:get({This, 'hasPathBox_pGDGameLayer'}) andalso ((fun(Target_N77183) -> (erlang:get({Target_N77183, '$class'})):'Angle'(Target_N77183) end)(erlang:get({This, gdObject})) =:= 0)).

pathContact(This, Other) ->
        ((((((erlang:get({This, '$class'})):getXP(This) + erlang:get({This, 'pathRight_pGDGameLayer'})) >= ((erlang:get({Other, '$class'})):getXP(Other) + erlang:get({Other, 'pathLeft_pGDGameLayer'}))) andalso (((erlang:get({Other, '$class'})):getXP(Other) + erlang:get({Other, 'pathRight_pGDGameLayer'})) >= ((erlang:get({This, '$class'})):getXP(This) + erlang:get({This, 'pathLeft_pGDGameLayer'})))) andalso (((erlang:get({This, '$class'})):getYP(This) + erlang:get({This, 'pathBottom_pGDGameLayer'})) >= ((erlang:get({Other, '$class'})):getYP(Other) + erlang:get({Other, 'pathTop_pGDGameLayer'})))) andalso (((erlang:get({Other, '$class'})):getYP(Other) + erlang:get({Other, 'pathBottom_pGDGameLayer'})) >= ((erlang:get({This, '$class'})):getYP(This) + erlang:get({This, 'pathTop_pGDGameLayer'})))).

hasPathOrigin(This) ->
        (erlang:get({This, 'pathFrame_pGDGameLayer'}) andalso (((erlang:get({This, 'pathOriginX_pGDGameLayer'}) /= 0.0) orelse (erlang:get({This, 'pathOriginY_pGDGameLayer'}) /= 0.0)))).

spriteOriginX(This) ->
        trunc(erlang:round((erlang:get({This, 'pathOriginX_pGDGameLayer'}) * erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleX}))))).

spriteOriginY(This) ->
        trunc(erlang:round((erlang:get({This, 'pathOriginY_pGDGameLayer'}) * erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleY}))))).

pathContains(This, X, Y) when is_integer(X), is_integer(Y) ->
        Sx = erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleX})),
        Sy = erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleY})),
        Dx = ((X - (erlang:get({This, '$class'})):getXP(This)) + (erlang:get({This, 'pathOriginX_pGDGameLayer'}) * Sx)),
        Dy = ((Y - (erlang:get({This, '$class'})):getYP(This)) + (erlang:get({This, 'pathOriginY_pGDGameLayer'}) * Sy)),
        ((((Dx >= 0.0) andalso (Dx < (erlang:get({erlang:get({This, gdObject}), width}) * Sx))) andalso (Dy >= 0.0)) andalso (Dy < (erlang:get({erlang:get({This, gdObject}), height}) * Sy)));
pathContains(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':pathContains(This, Argument1, Argument2).

pathFrame(This, Frame, OriginX, OriginY) when (is_tuple(Frame) orelse Frame =:= undefined), is_number(OriginX), is_number(OriginY) ->
        erlang:put({This, 'hasPathBox_pGDGameLayer'}, false),
        allbinary_java:took({This, worldImage}, Frame),
        erlang:put({This, 'pathFrame_pGDGameLayer'}, true),
        erlang:put({This, 'pathOriginX_pGDGameLayer'}, OriginX),
        erlang:put({This, 'pathOriginY_pGDGameLayer'}, OriginY);
pathFrame(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':pathFrame(This, Argument1, Argument2, Argument3).

setSliderAngle(This, Angle) when is_integer(Angle) ->
        erlang:put({This, 'sliderAngle_pGDGameLayer'}, case (fun(Target_N78690) -> (erlang:get({Target_N78690, '$class'})):supportsSliderRotation(Target_N78690) end)('GDCameraProjection':getInstance()) of true -> Angle; false -> 0 end);
setSliderAngle(This, Argument1) ->
    'MultiPlayerGameLayer':setSliderAngle(This, Argument1).

sliderCoordinate(This, X, Y, Horizontal) when is_integer(X), is_integer(Y), is_boolean(Horizontal) ->
        try
        case (erlang:get({This, 'sliderAngle_pGDGameLayer'}) =:= 0) of
            true ->
            throw({'$return', case Horizontal of true -> X; false -> Y end});
            false -> ok
        end,
        CenterX = ((((erlang:get({This, '$class'})):getXP(This) + (erlang:get({This, '$class'})):getX2(This))) * 0.5),
        CenterY = ((((erlang:get({This, '$class'})):getYP(This) + (erlang:get({This, '$class'})):getY2(This))) * 0.5),
        Angle = ((erlang:get({This, 'sliderAngle_pGDGameLayer'})) * math:pi() / 180),
        Dx = (float(X) - CenterX),
        Dy = (float(Y) - CenterY),
        trunc(erlang:round(case Horizontal of true -> ((CenterX + (Dx * math:cos(Angle))) + (Dy * math:sin(Angle))); false -> ((CenterY - (Dx * math:sin(Angle))) + (Dy * math:cos(Angle))) end))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
sliderCoordinate(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':sliderCoordinate(This, Argument1, Argument2, Argument3).

% throws Exception
initSelector(This, Resource, Total, Unlocked, ShowStars, Positions) when (is_list(Resource) orelse Resource =:= undefined), is_integer(Total), is_integer(Unlocked), is_boolean(ShowStars), (is_tuple(Positions) orelse Positions =:= undefined) ->
        case (erlang:get({This, selector}) =:= erlang:get(allbinary_java:static_key('GDLevelSelector', 'NONE'))) of
            true ->
            allbinary_java:rput({This, selector}, 'GDLevelSelector':new(Resource, Total, Unlocked, ShowStars, Positions));
            false -> ok
        end;
initSelector(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'MultiPlayerGameLayer':initSelector(This, Argument1, Argument2, Argument3, Argument4, Argument5).

beginMap(This, Follow, Round, Rotate, Padding, Range, Speed, Left, Top, AreaWidth, AreaHeight, ShiftX, ShiftY, Elapsed) when is_boolean(Follow), is_boolean(Round), is_boolean(Rotate), is_number(Padding), is_number(Range), is_number(Speed), is_number(Left), is_number(Top), is_number(AreaWidth), is_number(AreaHeight), is_integer(ShiftX), is_integer(ShiftY), is_integer(Elapsed) ->
        case (erlang:get({This, minimap}) =:= erlang:get(allbinary_java:static_key('GDMinimap', 'NONE'))) of
            true ->
            allbinary_java:rput({This, minimap}, 'GDMinimap':new());
            false -> ok
        end,
        (fun(Target_N80070) -> (erlang:get({Target_N80070, '$class'})):'begin'(Target_N80070, This, Follow, Round, Rotate, Padding, Range, Speed, Left, Top, AreaWidth, AreaHeight, ShiftX, ShiftY, Elapsed) end)(erlang:get({This, minimap}));
beginMap(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9, Argument10, Argument11, Argument12, Argument13) ->
    'MultiPlayerGameLayer':beginMap(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9, Argument10, Argument11, Argument12, Argument13).

configureCharacterSelector(This, Labels, Bounds, Animations) when (is_tuple(Labels) orelse Labels =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined), (is_tuple(Animations) orelse Animations =:= undefined) ->
        (fun(Target_N80969) -> (erlang:get({Target_N80969, '$class'})):updateSize(Target_N80969, array:get(0, Bounds), array:get(1, Bounds)) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):updateSize(This),
        allbinary_java:rput({This, characterSelector}, 'GDCharacterSelector':new(Labels, Bounds, Animations));
configureCharacterSelector(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':configureCharacterSelector(This, Argument1, Argument2, Argument3).

configureWeaponHud(This, Width, Height, Hotkeys) when is_integer(Width), is_integer(Height), is_boolean(Hotkeys) ->
        allbinary_java:rput({erlang:get({This, gdObject}), width}, Width),
        allbinary_java:rput({erlang:get({This, gdObject}), height}, Height),
        allbinary_java:rput({This, weaponHud}, 'GDWeaponHud':new(Width, Height, Hotkeys));
configureWeaponHud(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':configureWeaponHud(This, Argument1, Argument2, Argument3).

configureUpgradePicker(This, Title, Subtitle, RerollText, Rerolls, Spacing, Pause, Darken, Escape) when (is_list(Title) orelse Title =:= undefined), (is_list(Subtitle) orelse Subtitle =:= undefined), (is_list(RerollText) orelse RerollText =:= undefined), is_integer(Rerolls), is_integer(Spacing), is_boolean(Pause), is_boolean(Darken), is_boolean(Escape) ->
        allbinary_java:rput({This, upgradePicker}, 'GDUpgradePicker':new(Title, Subtitle, RerollText, Rerolls, Spacing, Pause, Darken, Escape));
configureUpgradePicker(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'MultiPlayerGameLayer':configureUpgradePicker(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

configureCenteredText(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({This, 'centeredTextBox_pGDGameLayer'}, true),
        allbinary_java:rput({erlang:get({This, gdObject}), width}, Width),
        allbinary_java:rput({erlang:get({This, gdObject}), height}, Height),
        (erlang:get({This, '$class'})):updateSize(This);
configureCenteredText(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':configureCenteredText(This, Argument1, Argument2).

hitTop(This) ->
        ((erlang:get({This, '$class'})):getYP(This) - (case erlang:get({This, 'centeredTextBox_pGDGameLayer'}) of true -> allbinary_java:divide(erlang:get({erlang:get({This, gdObject}), height}), 2); false -> 0 end)).

hitBottom(This) ->
        ((erlang:get({This, '$class'})):getY2(This) - (case erlang:get({This, 'centeredTextBox_pGDGameLayer'}) of true -> allbinary_java:divide(erlang:get({erlang:get({This, gdObject}), height}), 2); false -> 0 end)).

% throws Exception
configureTextBackdrop(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        (fun(Target_N82684) -> (erlang:get({Target_N82684, '$class'})):textBackdrop(Target_N82684, This, Resource) end)('GDCameraProjection':getInstance());
configureTextBackdrop(This, Argument1) ->
    'MultiPlayerGameLayer':configureTextBackdrop(This, Argument1).

new(PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, VelocityInterface, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, ViewPosition, GdObject, AnimationBehavior, RotationAdjustment) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(GdName) orelse GdName =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(RotationAdjustment) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, VelocityInterface, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, ViewPosition, GdObject, AnimationBehavior, RotationAdjustment),
    This.

'$init'(This, PrimitiveDrawing, GameLayerList, GameLayerDestroyedList, BehaviorList, VelocityInterface, RemoteInfo, GroupInterface, GdName, AnimationInterfaceFactoryInterfaceArray, ProceduralAnimationInterfaceFactoryInterfaceArray, LayerInfo, RectangleArrayOfArrays, ViewPosition, GdObject, AnimationBehavior, RotationAdjustment) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(GdName) orelse GdName =:= undefined), (is_tuple(AnimationInterfaceFactoryInterfaceArray) orelse AnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(ProceduralAnimationInterfaceFactoryInterfaceArray) orelse ProceduralAnimationInterfaceFactoryInterfaceArray =:= undefined), (is_tuple(RectangleArrayOfArrays) orelse RectangleArrayOfArrays =:= undefined), is_boolean(RotationAdjustment) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N82829'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N82829'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N82829', factories}, {local, ?MODULE, 'N82829', dimensionalBehavior}]] end,
        try
        'MultiPlayerGameLayer':'$init'(This, RemoteInfo, GroupInterface, GdName, LayerInfo, ViewPosition),
        init_fields(This),
        allbinary_java:rput({This, primitiveDrawing}, PrimitiveDrawing),
        allbinary_java:rput({This, gameLayerList}, GameLayerList),
        allbinary_java:rput({This, gameLayerDestroyedList}, GameLayerDestroyedList),
        allbinary_java:rput({This, behaviorList}, BehaviorList),
        allbinary_java:rput({This, gdObject}, GdObject),
        erlang:put({This, animationPaused}, false),
        erlang:put({This, 'projectWidth_pGDGameLayer'}, false),
        allbinary_java:rput({This, velocityInterface}, VelocityInterface),
        (erlang:get({This, '$class'})):initPositionXYZ(This, allbinary_java:handout({erlang:get({This, gdObject}), xP}), allbinary_java:handout({erlang:get({This, gdObject}), yP}), allbinary_java:handout({erlang:get({This, gdObject}), zOrder})),
        (erlang:get({This, '$class'})):initPosition(This),
        allbinary_java:took({This, worldImage}, allbinary_java:handout({GdObject, sharedFrame})),
        allbinary_java:took({local, ?MODULE, 'N82829', factories}, case (array:size(erlang:get({This, worldImage})) =:= 0) of true -> AnimationInterfaceFactoryInterfaceArray; false -> allbinary_java:handout(allbinary_java:static_key('GDGameLayer', 'SHARED_FRAME_FACTORY')) end),
        Size = array:size(erlang:get({local, ?MODULE, 'N82829', factories})),
        SpriteProjection = 'GDCameraProjection':getInstance(),
        RasterLimit = case 'AndroidUtil':isAndroid() of true -> erlang:get(allbinary_java:static_key('GDGameLayer', 'MAX_ANDROID_SPRITE_EDGE')); false -> 'Integer':'MAX_VALUE'() end,
        TargetWidth = (fun(Target_N83534) -> (erlang:get({Target_N83534, '$class'})):'Width'(Target_N83534, allbinary_java:handout(allbinary_java:static_key('NullGraphics', 'NULL_GRAPHICS'))) end)(erlang:get({This, gdObject})),
        TargetHeight = (fun(Target_N83602) -> (erlang:get({Target_N83602, '$class'})):'Height'(Target_N83602, allbinary_java:handout(allbinary_java:static_key('NullGraphics', 'NULL_GRAPHICS'))) end)(erlang:get({This, gdObject})),
        LongestSide = erlang:max(TargetWidth, TargetHeight),
        case (((LongestSide > RasterLimit) andalso (TargetWidth > 0)) andalso (TargetHeight > 0)) of
            true ->
            erlang:put({This, 'spriteRasterWidth_pGDGameLayer'}, erlang:max(1, (((((((((TargetWidth * RasterLimit) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) div LongestSide) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            erlang:put({This, 'spriteRasterHeight_pGDGameLayer'}, erlang:max(1, (((((((((TargetHeight * RasterLimit) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000) div LongestSide) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
            false ->
            erlang:put({This, 'spriteRasterWidth_pGDGameLayer'}, 0),
            erlang:put({This, 'spriteRasterHeight_pGDGameLayer'}, 0)
        end,
        lists:foreach(fun(Index) ->
            AnimationName = (fun(Target_N84072) -> (erlang:get({Target_N84072, '$class'})):getAnimationFromIndex(Target_N84072, Index) end)(erlang:get({This, gdObject})),
            ScaleProperties = 'ScaleProperties':new(),
            allbinary_java:rput({ScaleProperties, scaleX}, (erlang:get({erlang:get({This, gdObject}), initScaleX}) * erlang:get({erlang:get({This, gdObject}), customScale}))),
            allbinary_java:rput({ScaleProperties, scaleY}, (erlang:get({erlang:get({This, gdObject}), initScaleY}) * erlang:get({erlang:get({This, gdObject}), customScale}))),
            allbinary_java:rput({ScaleProperties, scaleWidth}, case (erlang:get({This, 'spriteRasterWidth_pGDGameLayer'}) > 0) of true -> erlang:get({This, 'spriteRasterWidth_pGDGameLayer'}); false -> TargetWidth end),
            allbinary_java:rput({ScaleProperties, scaleHeight}, case (erlang:get({This, 'spriteRasterHeight_pGDGameLayer'}) > 0) of true -> erlang:get({This, 'spriteRasterHeight_pGDGameLayer'}); false -> TargetHeight end),
            case (((erlang:get({This, 'spriteRasterWidth_pGDGameLayer'}) =:= 0) andalso (AnimationName =/= erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))) andalso (allbinary_java:index_of(AnimationName, erlang:get(allbinary_java:static_key('GDGameLayer', 'HACK_ANIMATION_NAME'))) >= 0)) of
                true ->
                erlang:put({ScaleProperties, shouldScale}, true);
                false -> ok
            end,
            case (not allbinary_java:instance_of(array:get(Index, erlang:get({local, ?MODULE, 'N82829', factories})), 'CustomTextBoxIndexedAnimationFactory')) of
                true ->
                (fun(Target_N84639) -> (erlang:get({Target_N84639, '$class'})):setInitialScale(Target_N84639, ScaleProperties) end)(array:get(Index, erlang:get({local, ?MODULE, 'N82829', factories})));
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        allbinary_java:took({This, initIndexedAnimationInterfaceArrayP}, begin erlang:erase({'$out_array', 'init', 2, 2}), erlang:put({'$out_array_taking', 'init', 2, 2}, true), OutArrayCall_N84770 = (erlang:get({AnimationBehavior, '$class'})):init(AnimationBehavior, erlang:get({This, gdObject}), allbinary_java:handout({local, ?MODULE, 'N82829', factories})), erlang:erase({'$out_array_taking', 'init', 2, 2}), case erlang:erase({'$out_array', 'init', 2, 2}) of undefined -> ok; OutArray_N84798 -> allbinary_java:out_array_back({local, ?MODULE, 'N82829', factories}, OutArray_N84798) end, OutArrayCall_N84770 end),
        lists:foreach(fun(Animation) ->
            (erlang:get({SpriteProjection, '$class'})):prepareSprite(SpriteProjection, Animation)
        end, allbinary_java:for_each_list(erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        (erlang:get({This, '$class'})):setIndexedAnimationInterfaceArray(This, allbinary_java:handout({This, initIndexedAnimationInterfaceArrayP})),
        case (((fun(Target_N84933) -> (erlang:get({Target_N84933, '$class'})):getSize(Target_N84933) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))) >= 90) andalso RotationAdjustment) of
            true ->
            allbinary_java:rput({This, 'resetAnimationBehavior_pGDGameLayer'}, 'ResetRotationAnimationBehavior':getInstance());
            false ->
            allbinary_java:rput({This, 'resetAnimationBehavior_pGDGameLayer'}, 'ResetAnimationBehavior':getInstance())
        end,
        (erlang:get({AnimationBehavior, '$class'})):add(AnimationBehavior, This),
        erlang:put({local, ?MODULE, 'N82829', dimensionalBehavior}, undefined),
        case ((array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})) > 0) andalso (fun(Target_N85153) -> (erlang:get({Target_N85153, '$class'})):isThreed(Target_N85153) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP})))) of
            true ->
            erlang:put({local, ?MODULE, 'N82829', dimensionalBehavior}, 'GDThreedBehavior':new(AnimationBehavior, allbinary_java:handout({This, initIndexedAnimationInterfaceArrayP})));
            false ->
            erlang:put({local, ?MODULE, 'N82829', dimensionalBehavior}, 'GDTwodBehavior':new(AnimationBehavior))
        end,
        allbinary_java:rput({This, 'dimensionalBehavior_pGDGameLayer'}, erlang:get({local, ?MODULE, 'N82829', dimensionalBehavior})),
        allbinary_java:rput({This, combatBaseBehaviorP}, 'CombatBaseBehavior':new('DamageableBaseBehavior':getInstance(), 'GDDestroyableSimpleBehavior':new(This))),
        (fun(Target_N85408) -> (erlang:get({Target_N85408, '$class'})):reset(Target_N85408, This, GdObject) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})),
        allbinary_java:took({This, rectangleArrayOfArrays}, RectangleArrayOfArrays)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N82829'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

hasCollisionMask(This) ->
        try
        case (((erlang:get({This, rectangleArrayOfArrays}) =/= undefined) andalso (array:size(erlang:get({This, rectangleArrayOfArrays})) > 0)) andalso (array:size(array:get(0, erlang:get({This, rectangleArrayOfArrays}))) > 0)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
setGDObject(This, GdObject) ->
        erlang:put({This, 'assignment_pGDGameLayer'}, ((erlang:get({This, 'assignment_pGDGameLayer'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        allbinary_java:took({This, gamepadTester}, allbinary_java:handout(allbinary_java:static_key('GDGamepadTester', 'NONE'))),
        allbinary_java:rput({This, strokeSurface}, allbinary_java:handout(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))),
        case (erlang:get({This, skeleton}) =/= erlang:get(allbinary_java:static_key('GDSkeletalSprite', 'EMPTY'))) of
            true ->
            allbinary_java:rput({This, skeleton}, allbinary_java:handout(allbinary_java:static_key('GDSkeletalSprite', 'EMPTY'))),
            allbinary_java:took({This, worldImage}, allbinary_java:handout(allbinary_java:static_key('GDGameLayer', 'NO_WORLD_IMAGE')));
            false -> ok
        end,
        allbinary_java:rput({This, 'spriteMask_pGDGameLayer'}, This),
        erlang:put({This, 'maskSource_pGDGameLayer'}, false),
        Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):resetFrameTime(This, array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
            (fun(Target_N86426) -> (erlang:get({Target_N86426, '$class'})):setFrame(Target_N86426, (fun(Target_N86458) -> (erlang:get({Target_N86458, '$class'})):getFrameForAngle(Target_N86458, ((0 + 16#8000) band 16#FFFF - 16#8000), 1) end)(erlang:get({This, frameUtil}))) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP})))
        end, allbinary_java:seq(0, Size - 1)),
        allbinary_java:took({GdObject, angleP}, allbinary_java:handout({erlang:get({This, gdObject}), angleP})),
        begin erlang:erase({'$out_array', 'setAnimationArray', 1, 1}), erlang:put({'$out_array_taking', 'setAnimationArray', 1, 1}, true), OutArrayCall_N86616 = (fun(Target_N86616) -> (erlang:get({Target_N86616, '$class'})):setAnimationArray(Target_N86616, allbinary_java:handout({This, initIndexedAnimationInterfaceArrayP})) end)((fun(Target_N86623) -> (erlang:get({Target_N86623, '$class'})):getAnimationBehavior(Target_N86623) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}))), erlang:erase({'$out_array_taking', 'setAnimationArray', 1, 1}), case erlang:erase({'$out_array', 'setAnimationArray', 1, 1}) of undefined -> ok; OutArray_N86644 -> allbinary_java:out_array_back({This, initIndexedAnimationInterfaceArrayP}, OutArray_N86644) end, OutArrayCall_N86616 end,
        (erlang:get({This, '$class'})):setIndexedAnimationInterfaceArray(This, allbinary_java:handout({This, initIndexedAnimationInterfaceArrayP})),
        (fun(Target_N86690) -> (erlang:get({Target_N86690, '$class'})):reset(Target_N86690, This, GdObject) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})),
        allbinary_java:rput({This, gdObject}, GdObject),
        erlang:put({This, animationPaused}, false),
        erlang:put({This, 'projectWidth_pGDGameLayer'}, false),
        allbinary_java:rput({This, recolorizer}, allbinary_java:handout(allbinary_java:static_key('GDRecolorizer', 'EMPTY'))),
        erlang:put({This, 'mirrored_pGDGameLayer'}, false),
        allbinary_java:took({This, emitters}, allbinary_java:handout(allbinary_java:static_key('GDGameLayer', 'NO_EMITTERS'))),
        (erlang:get({This, '$class'})):initPositionXYZ(This, allbinary_java:handout({erlang:get({This, gdObject}), xP}), allbinary_java:handout({erlang:get({This, gdObject}), yP}), allbinary_java:handout({erlang:get({This, gdObject}), zOrder})),
        (erlang:get({This, '$class'})):initPosition(This),
        (erlang:get({This, '$class'})):setDestroyed(This, false).

% throws Exception
set(This, Gl) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N87063'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N87063'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N87063', openGLSurfaceChangedInterface}]] end,
        try
        Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        erlang:put({local, ?MODULE, 'N87063', openGLSurfaceChangedInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N87063', openGLSurfaceChangedInterface}, array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
            (fun(Target_N87210) -> (erlang:get({Target_N87210, '$class'})):set(Target_N87210, Gl) end)(erlang:get({local, ?MODULE, 'N87063', openGLSurfaceChangedInterface}))
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N87063'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

getVelocityProperties(This) ->
        erlang:get({This, velocityInterface}).

setRotation(This, AngleAdjustment) when is_integer(AngleAdjustment) ->
        (fun(Target_N87430) -> (erlang:get({Target_N87430, '$class'})):setRotation(Target_N87430, This, AngleAdjustment) end)((fun(Target_N87437) -> (erlang:get({Target_N87437, '$class'})):getAnimationBehavior(Target_N87437) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})));
setRotation(This, Argument1) ->
    'MultiPlayerGameLayer':setRotation(This, Argument1).

getInitIndexedAnimationInterfaceArray(This) ->
        allbinary_java:handout({This, initIndexedAnimationInterfaceArrayP}).

setIndexedAnimationInterfaceArray(This, AnimationInterface) when (is_tuple(AnimationInterface) orelse AnimationInterface =:= undefined) ->
        allbinary_java:took({This, indexedAnimationInterfaceArrayP}, AnimationInterface);
setIndexedAnimationInterfaceArray(This, Argument1) ->
    'MultiPlayerGameLayer':setIndexedAnimationInterfaceArray(This, Argument1).

getIndexedAnimationInterfaceArray(This) ->
        allbinary_java:handout({This, indexedAnimationInterfaceArrayP}).

getIndexedAnimationInterface(This) ->
        array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP})).

getCombatBaseBehavior(This) ->
        erlang:get({This, combatBaseBehaviorP}).

% throws Exception
damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        (fun(Target_N87825) -> (erlang:get({Target_N87825, '$class'})):damage(Target_N87825, Damage, DamageType) end)((fun(Target_N87832) -> (erlang:get({Target_N87832, '$class'})):getDamageableBaseBehavior(Target_N87832) end)(erlang:get({This, combatBaseBehaviorP})));
damage(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':damage(This, Argument1, Argument2).

% throws Exception
getDamage(This, DamageType) when is_integer(DamageType) ->
        (fun(Target_N87965) -> (erlang:get({Target_N87965, '$class'})):getDamage(Target_N87965, DamageType) end)((fun(Target_N87972) -> (erlang:get({Target_N87972, '$class'})):getDamageableBaseBehavior(Target_N87972) end)(erlang:get({This, combatBaseBehaviorP})));
getDamage(This, Argument1) ->
    'MultiPlayerGameLayer':getDamage(This, Argument1).

% throws Exception
isDestroyed(This) ->
        (fun(Target_N88078) -> (erlang:get({Target_N88078, '$class'})):isDestroyed(Target_N88078) end)((fun(Target_N88085) -> (erlang:get({Target_N88085, '$class'})):getDestroyableBaseBehavior(Target_N88085) end)(erlang:get({This, combatBaseBehaviorP}))).

% throws Exception
setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        (fun(Target_N88157) -> (erlang:get({Target_N88157, '$class'})):remove(Target_N88157, This) end)(erlang:get({This, gameLayerList})),
        (fun(Target_N88190) -> (erlang:get({Target_N88190, '$class'})):add(Target_N88190, This) end)(erlang:get({This, gameLayerDestroyedList})),
        (fun(Target_N88219) -> (erlang:get({Target_N88219, '$class'})):setDestroyed(Target_N88219, Destroyed) end)((fun(Target_N88226) -> (erlang:get({Target_N88226, '$class'})):getDestroyableBaseBehavior(Target_N88226) end)(erlang:get({This, combatBaseBehaviorP})));
setDestroyed(This, Argument1) ->
    'MultiPlayerGameLayer':setDestroyed(This, Argument1).

move(This) ->
        VelocityX = (fun(Target_N88339) -> (erlang:get({Target_N88339, '$class'})):getUnscaled(Target_N88339) end)((fun(Target_N88346) -> (erlang:get({Target_N88346, '$class'})):getVelocityXBasicDecimalP(Target_N88346) end)(erlang:get({This, velocityInterface}))),
        VelocityY = (fun(Target_N88400) -> (erlang:get({Target_N88400, '$class'})):getUnscaled(Target_N88400) end)((fun(Target_N88407) -> (erlang:get({Target_N88407, '$class'})):getVelocityYBasicDecimalP(Target_N88407) end)(erlang:get({This, velocityInterface}))),
        erlang:put({This, realX}, (((erlang:get({This, realX}) + VelocityX) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        erlang:put({This, realY}, (((erlang:get({This, realY}) + VelocityY) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)),
        ScaleFactorValue = allbinary_java:handout({erlang:get({This, 'scaleFactorFactory_pGDGameLayer'}), 'DEFAULT_SCALE_VALUE'}),
        X = ((((((erlang:get({This, realX}) div ScaleFactorValue) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Y = ((((((erlang:get({This, realY}) div ScaleFactorValue) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        'MultiPlayerGameLayer':setPosition(This, X, Y, erlang:get({This, z})).

isMovingX(This) ->
        trunc((allbinary_java:divide((fun(Target_N88814) -> (erlang:get({Target_N88814, '$class'})):getScaled(Target_N88814) end)((fun(Target_N88821) -> (erlang:get({Target_N88821, '$class'})):getVelocityXBasicDecimalP(Target_N88821) end)(erlang:get({This, velocityInterface}))), erlang:get({This, 'SCALE_FACTOR'})))).

isMovingY(This) ->
        trunc((allbinary_java:divide((fun(Target_N88899) -> (erlang:get({Target_N88899, '$class'})):getScaled(Target_N88899) end)((fun(Target_N88906) -> (erlang:get({Target_N88906, '$class'})):getVelocityYBasicDecimalP(Target_N88906) end)(erlang:get({This, velocityInterface}))), erlang:get({This, 'SCALE_FACTOR'})))).

setPosition(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        'MultiPlayerGameLayer':setPosition(This, X, Y, Z),
        ScaleFactorValue = allbinary_java:handout({'ScaleFactorFactory':getInstance(), 'DEFAULT_SCALE_VALUE'}),
        erlang:put({This, realX}, (((X * ScaleFactorValue) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        erlang:put({This, realY}, (((Y * ScaleFactorValue) + 16#80000000) band 16#FFFFFFFF - 16#80000000));
setPosition(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':setPosition(This, Argument1, Argument2, Argument3).

'AddForceUsingPolarCoordinates'(This, Angle, Length, Clearing) when is_number(Angle), is_number(Length), is_number(Clearing) ->
        (erlang:get({This, '$class'})):'AddForceUsingPolarCoordinates'(This, Angle, Length, Clearing)
% unreachable Java overload AddForceUsingPolarCoordinates(FLOAT angle, FLOAT length, FLOAT clearing) has the same guards as an earlier clause
;
'AddForceUsingPolarCoordinates'(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':'AddForceUsingPolarCoordinates'(This, Argument1, Argument2, Argument3).

'AddForceUsingPolarCoordinates__DDD'(This, Angle, Length, Clearing) when is_number(Angle), is_number(Length), is_number(Clearing) ->
        (erlang:get({This, '$class'})):'AddForceUsingPolarCoordinates'(This, Angle, Length, Clearing).

'AddForceUsingPolarCoordinates__FFF'(This, Angle, Length, Clearing) when is_number(Angle), is_number(Length), is_number(Clearing) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N89398'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N89398'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N89398', adjustedAngle}]] end,
        try
        erlang:put({local, ?MODULE, 'N89398', adjustedAngle}, ((allbinary_java:d2i(Angle) + 16#8000) band 16#FFFF - 16#8000)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N89398', adjustedAngle}) > 359) of true ->
            erlang:put({local, ?MODULE, 'N89398', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N89398', adjustedAngle}) - 360) + 16#8000) band 16#FFFF - 16#8000)),
            Loop();
        false -> ok end end)(),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N89398', adjustedAngle}) < 0) of true ->
            erlang:put({local, ?MODULE, 'N89398', adjustedAngle}, (((erlang:get({local, ?MODULE, 'N89398', adjustedAngle}) + 360) + 16#8000) band 16#FFFF - 16#8000)),
            Loop();
        false -> ok end end)(),
        allbinary_java:rput({erlang:get({This, gdObject}), forceAngle}, erlang:get({local, ?MODULE, 'N89398', adjustedAngle})),
        (fun(Target_N89598) -> (erlang:get({Target_N89598, '$class'})):setVelocityi(Target_N89598, (((allbinary_java:d2l(Length) * erlang:get({This, 'SCALE_FACTOR2'})) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000), erlang:get({local, ?MODULE, 'N89398', adjustedAngle}), 0) end)(erlang:get({This, velocityInterface})),
        case (Clearing == 1.0) of
            true ->
            case (erlang:get({This, processor}) =:= erlang:get({This, moveProcessor})) of
                true ->
                allbinary_java:rput({This, processor}, 'MoveAndUpdateProcessor':new(This, This));
                false -> ok
            end;
            false -> ok
        end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N89398'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.


linearVelocityAngle(This) ->
        Vx = (fun(Target_N89889) -> (erlang:get({Target_N89889, '$class'})):getUnscaled(Target_N89889) end)((fun(Target_N89896) -> (erlang:get({Target_N89896, '$class'})):getVelocityXBasicDecimalP(Target_N89896) end)((erlang:get({This, '$class'})):getVelocityProperties(This))),
        Vy = (fun(Target_N89946) -> (erlang:get({Target_N89946, '$class'})):getUnscaled(Target_N89946) end)((fun(Target_N89953) -> (erlang:get({Target_N89953, '$class'})):getVelocityYBasicDecimalP(Target_N89953) end)((erlang:get({This, '$class'})):getVelocityProperties(This))),
        trunc(erlang:round(((math:atan2(Vy, Vx)) * 180 / math:pi()))).

'StopForce'(This) ->
        (fun(Target_N90099) -> (erlang:get({Target_N90099, '$class'})):setVelocityi(Target_N90099, 0, 0, 0) end)(erlang:get({This, velocityInterface})).

'AddForce'(This, X, Y) when is_number(X), is_number(Y) ->
        (erlang:get({This, '$class'})):'AddForce'(This, trunc(erlang:round(X)), trunc(erlang:round(Y)));
'AddForce'(This, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N90318) -> (erlang:get({Target_N90318, '$class'})):setint(Target_N90318, (((X * erlang:get({This, 'SCALE_FACTOR2'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)((fun(Target_N90325) -> (erlang:get({Target_N90325, '$class'})):getVelocityXBasicDecimalP(Target_N90325) end)(erlang:get({This, velocityInterface}))),
        (fun(Target_N90376) -> (erlang:get({Target_N90376, '$class'})):setint(Target_N90376, (((Y * erlang:get({This, 'SCALE_FACTOR2'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)((fun(Target_N90383) -> (erlang:get({Target_N90383, '$class'})):getVelocityYBasicDecimalP(Target_N90383) end)(erlang:get({This, velocityInterface})));
'AddForce'(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':'AddForce'(This, Argument1, Argument2).


rememberPlacement(This) ->
        erlang:put({This, 'placementX_pGDGameLayer'}, allbinary_java:handout({erlang:get({This, gdObject}), xP})),
        erlang:put({This, 'placementY_pGDGameLayer'}, allbinary_java:handout({erlang:get({This, gdObject}), yP})),
        erlang:put({This, 'hasPlacement_pGDGameLayer'}, true).

restorePlacement(This) ->
        case (erlang:get({This, titleMenu}) =/= erlang:get(allbinary_java:static_key('GDTitleMenu', 'EMPTY'))) of
            true ->
            (fun(Target_N90751) -> (erlang:get({Target_N90751, '$class'})):reset(Target_N90751, This) end)(erlang:get({This, titleMenu}));
            false -> ok
        end,
        case (erlang:get({This, upgradePicker}) =/= erlang:get(allbinary_java:static_key('GDUpgradePicker', 'EMPTY'))) of
            true ->
            (fun(Target_N90823) -> (erlang:get({Target_N90823, '$class'})):reset(Target_N90823) end)(erlang:get({This, upgradePicker}));
            false -> ok
        end,
        case (erlang:get({This, characterSelector}) =/= erlang:get(allbinary_java:static_key('GDCharacterSelector', 'EMPTY'))) of
            true ->
            (fun(Target_N90889) -> (erlang:get({Target_N90889, '$class'})):reset(Target_N90889) end)(erlang:get({This, characterSelector}));
            false -> ok
        end,
        case (erlang:get({This, gameOverDialog}) =/= erlang:get(allbinary_java:static_key('GDGameOverDialog', 'EMPTY'))) of
            true ->
            (fun(Target_N90955) -> (erlang:get({Target_N90955, '$class'})):reset(Target_N90955) end)(erlang:get({This, gameOverDialog}));
            false -> ok
        end,
        case (erlang:get({This, dialogueBox}) =/= erlang:get(allbinary_java:static_key('GDDialogueBox', 'EMPTY'))) of
            true ->
            (fun(Target_N91021) -> (erlang:get({Target_N91021, '$class'})):reset(Target_N91021) end)(erlang:get({This, dialogueBox}));
            false -> ok
        end,
        allbinary_java:took({This, transition}, allbinary_java:handout(allbinary_java:static_key('GDFlashTransition', 'NONE'))),
        erlang:put({This, textEntryActive}, false),
        erlang:put({This, textEntryValue}, ""),
        case (erlang:get({This, dialog}) =/= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'EMPTY'))) of
            true ->
            (fun(Target_N91171) -> (erlang:get({Target_N91171, '$class'})):reset(Target_N91171, This) end)(erlang:get({This, dialog}));
            false -> ok
        end,
        case (erlang:get({This, shop}) =/= erlang:get(allbinary_java:static_key('GDShopDialog', 'EMPTY'))) of
            true ->
            (fun(Target_N91243) -> (erlang:get({Target_N91243, '$class'})):reset(Target_N91243, This) end)(erlang:get({This, shop}));
            false -> ok
        end,
        erlang:put({This, floatingLabel}, ""),
        case erlang:get({This, 'hasPlacement_pGDGameLayer'}) of
            true ->
            (fun(Target_N91318) -> (erlang:get({Target_N91318, '$class'})):setX(Target_N91318, erlang:get({This, 'placementX_pGDGameLayer'})) end)(erlang:get({This, gdObject})),
            (fun(Target_N91355) -> (erlang:get({Target_N91355, '$class'})):setY(Target_N91355, erlang:get({This, 'placementY_pGDGameLayer'})) end)(erlang:get({This, gdObject})),
            (erlang:get({This, '$class'})):updatePosition(This);
            false -> ok
        end.

updatePosition(This) ->
        (erlang:get({This, '$class'})):setPosition(This, allbinary_java:handout({erlang:get({This, gdObject}), xP}), allbinary_java:handout({erlang:get({This, gdObject}), yP}), allbinary_java:handout({erlang:get({This, gdObject}), zOrder})).

updateSize(This) ->
        (erlang:get({This, '$class'})):setWidth(This, erlang:get({erlang:get({This, gdObject}), width})),
        (erlang:get({This, '$class'})):setHeight(This, erlang:get({erlang:get({This, gdObject}), height})).

% throws Exception
process(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N91634) -> (erlang:get({Target_N91634, '$class'})):processt(Target_N91634, TimeDelta) end)(erlang:get({This, processor}));
process(This, Argument1) ->
    'MultiPlayerGameLayer':process(This, Argument1).

updateGDObject(This, TimeDelta) when is_integer(TimeDelta) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N91716'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N91716'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N91716', opacity}]] end,
        try
        (fun(Target_N91727) -> (erlang:get({Target_N91727, '$class'})):setX(Target_N91727, erlang:get({This, x})) end)(erlang:get({This, gdObject})),
        (fun(Target_N91768) -> (erlang:get({Target_N91768, '$class'})):setY(Target_N91768, erlang:get({This, y})) end)(erlang:get({This, gdObject})),
        (erlang:get({This, '$class'})):updateRotation(This, TimeDelta),
        erlang:put({local, ?MODULE, 'N91716', opacity}, trunc(erlang:get({erlang:get({This, gdObject}), opacity}))),
        case (erlang:get({local, ?MODULE, 'N91716', opacity}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N91716', opacity}, 0);
            false -> ok
        end,
        Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        lists:foreach(fun(Index) ->
            (fun(Target_N91987) -> (erlang:get({Target_N91987, '$class'})):setAlpha(Target_N91987, erlang:get({local, ?MODULE, 'N91716', opacity})) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
            (fun(Target_N92037) -> (erlang:get({Target_N92037, '$class'})):process(Target_N92037, This, array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP}))) end)(erlang:get({This, scalableProcessor})),
            case (erlang:get({erlang:get({This, gdObject}), basicColor}) =/= erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})) of
                true ->
                (fun(Target_N92145) -> (erlang:get({Target_N92145, '$class'})):changeBasicColor(Target_N92145, erlang:get({erlang:get({This, gdObject}), basicColor})) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP})));
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N91716'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
updateGDObject(This, Argument1) ->
    'MultiPlayerGameLayer':updateGDObject(This, Argument1).

% throws Exception
hasAnimationEnded(This) ->
        Current = array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, initIndexedAnimationInterfaceArrayP})),
        'GDIndividualAnimationBehavior':hasAnimationEnded(Current).

resetFrameTime(This, Animation) ->
        case allbinary_java:instance_of((erlang:get({Animation, '$class'})):getAnimationBehavior(Animation), 'IndexedAnimationBehavior') of
            true ->
            Behavior = (erlang:get({Animation, '$class'})):getAnimationBehavior(Animation),
            erlang:put({Behavior, elapsedTime}, 0);
            false -> ok
        end.

pauseAnimation(This) ->
        erlang:put({This, 'pausedFrame_pGDGameLayer'}, (fun(Target_N92743) -> (erlang:get({Target_N92743, '$class'})):getFrame(Target_N92743) end)((erlang:get({This, '$class'})):getIndexedAnimationInterface(This))),
        erlang:put({This, animationPaused}, true).

changeFrame(This, Frame) when is_integer(Frame) ->
        (fun(Target_N92816) -> (erlang:get({Target_N92816, '$class'})):setFrame(Target_N92816, Frame) end)((erlang:get({This, '$class'})):getIndexedAnimationInterface(This)),
        erlang:put({This, 'pausedFrame_pGDGameLayer'}, Frame);
changeFrame(This, Argument1) ->
    'MultiPlayerGameLayer':changeFrame(This, Argument1).

advanceSingleFrame(This, Delta, Duration) when is_integer(Delta), is_integer(Duration) ->
        case (erlang:get({This, 'timedAnimation_pGDGameLayer'}) =/= erlang:get({erlang:get({This, gdObject}), animation})) of
            true ->
            erlang:put({This, 'timedAnimation_pGDGameLayer'}, erlang:get({erlang:get({This, gdObject}), animation})),
            erlang:put({This, 'singleFrameElapsed_pGDGameLayer'}, 0);
            false -> ok
        end,
        erlang:put({This, 'singleFrameDuration_pGDGameLayer'}, Duration),
        case (((not erlang:get({This, animationPaused})) andalso (Duration >= 0)) andalso (erlang:get({This, 'singleFrameElapsed_pGDGameLayer'}) < Duration)) of
            true ->
            erlang:put({This, 'singleFrameElapsed_pGDGameLayer'}, (((erlang:get({This, 'singleFrameElapsed_pGDGameLayer'}) + erlang:round((Delta * erlang:abs(float(allbinary_java:handout({erlang:get({This, gdObject}), timeScale})))))) + 16#8000000000000000) band 16#FFFFFFFFFFFFFFFF - 16#8000000000000000));
            false -> ok
        end;
advanceSingleFrame(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':advanceSingleFrame(This, Argument1, Argument2).

% throws Exception
singleFrameEnded(This) ->
        try
        case (erlang:get({This, 'timedAnimation_pGDGameLayer'}) =/= erlang:get({erlang:get({This, gdObject}), animation})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        ((erlang:get({This, 'singleFrameDuration_pGDGameLayer'}) >= 0) andalso (erlang:get({This, 'singleFrameElapsed_pGDGameLayer'}) >= erlang:get({This, 'singleFrameDuration_pGDGameLayer'})))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

resetAnimation(This) ->
        erlang:put({This, 'pausedFrame_pGDGameLayer'}, 0),
        erlang:put({This, 'timedAnimation_pGDGameLayer'}, (-1)),
        (erlang:get({This, '$class'})):resetFrameTime(This, array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        begin erlang:erase({'$out_array', 'resetAnimation', 2, 1}), erlang:put({'$out_array_taking', 'resetAnimation', 2, 1}, true), OutArrayCall_N93611 = (fun(Target_N93611) -> (erlang:get({Target_N93611, '$class'})):resetAnimation(Target_N93611, allbinary_java:handout({This, indexedAnimationInterfaceArrayP}), erlang:get({erlang:get({This, gdObject}), animation})) end)(erlang:get({This, 'resetAnimationBehavior_pGDGameLayer'})), erlang:erase({'$out_array_taking', 'resetAnimation', 2, 1}), case erlang:erase({'$out_array', 'resetAnimation', 2, 1}) of undefined -> ok; OutArray_N93631 -> allbinary_java:out_array_back({This, indexedAnimationInterfaceArrayP}, OutArray_N93631) end, OutArrayCall_N93611 end.

% throws Exception
animate(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N93692) -> (erlang:get({Target_N93692, '$class'})):reduce(Target_N93692, erlang:get({This, velocityInterface}), 30, 100) end)(erlang:get({This, velocityBehavior})),
        case (erlang:get({erlang:get({This, gdObject}), video}) =/= erlang:get(allbinary_java:static_key('GDVideoTimeline', 'EMPTY'))) of
            true ->
            Clip = allbinary_java:handout({erlang:get({This, gdObject}), video}),
            (erlang:get({Clip, '$class'})):advance(Clip, TimeDelta),
            allbinary_java:rput({erlang:get({This, gdObject}), animation}, (erlang:get({Clip, '$class'})):strip(Clip)),
            (erlang:get({This, '$class'})):changeFrame(This, (erlang:get({Clip, '$class'})):offset(Clip));
            false ->
            case erlang:get({This, animationPaused}) of
            true ->
            Current = (erlang:get({This, '$class'})):getIndexedAnimationInterface(This),
            case ((((erlang:get({Current, '$class'})):getFrame(Current) =/= erlang:get({This, 'pausedFrame_pGDGameLayer'})) andalso (erlang:get({This, 'pausedFrame_pGDGameLayer'}) >= 0)) andalso (erlang:get({This, 'pausedFrame_pGDGameLayer'}) < (erlang:get({Current, '$class'})):getSize(Current))) of
                true ->
                (erlang:get({Current, '$class'})):setFrame(Current, erlang:get({This, 'pausedFrame_pGDGameLayer'}));
                false -> ok
            end;
            false ->
            begin erlang:erase({'$out_array', 'animate', 3, 2}), erlang:put({'$out_array_taking', 'animate', 3, 2}, true), OutArrayCall_N93799 = (fun(Target_N93799) -> (erlang:get({Target_N93799, '$class'})):animate(Target_N93799, erlang:get({This, gdObject}), allbinary_java:handout({This, initIndexedAnimationInterfaceArrayP}), TimeDelta) end)((fun(Target_N93806) -> (erlang:get({Target_N93806, '$class'})):getAnimationBehavior(Target_N93806) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}))), erlang:erase({'$out_array_taking', 'animate', 3, 2}), case erlang:erase({'$out_array', 'animate', 3, 2}) of undefined -> ok; OutArray_N93838 -> allbinary_java:out_array_back({This, initIndexedAnimationInterfaceArrayP}, OutArray_N93838) end, OutArrayCall_N93799 end
        end
        end,
        (fun(Target_N94231) -> (erlang:get({Target_N94231, '$class'})):nextFrame(Target_N94231) end)(erlang:get({This, primitiveDrawing}));
animate(This, Argument1) ->
    'MultiPlayerGameLayer':animate(This, Argument1).

updateRotation(This, TimeDelta) when is_integer(TimeDelta) ->
        (fun(Target_N94313) -> (erlang:get({Target_N94313, '$class'})):updateRotation(Target_N94313, This, TimeDelta) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}));
updateRotation(This, Argument1) ->
    'MultiPlayerGameLayer':updateRotation(This, Argument1).

setScaleWidth(This, Value) when is_number(Value) ->
        allbinary_java:rput({erlang:get({This, gdObject}), scaleX}, Value),
        erlang:put({This, 'projectWidth_pGDGameLayer'}, ((fun(Target_N94453) -> (erlang:get({Target_N94453, '$class'})):supportsWidthScale(Target_N94453) end)('GDCameraProjection':getInstance()) andalso (erlang:get({This, scalableProcessor}) =:= 'ScalableBaseProcessor':getInstance()))),
        case (not erlang:get({This, 'projectWidth_pGDGameLayer'})) of
            true ->
            (erlang:get({This, '$class'})):setScalable(This),
            (erlang:get({This, '$class'})):updateGDObject(This, 0);
            false -> ok
        end,
        (erlang:get({This, '$class'})):updateSize(This);
setScaleWidth(This, Argument1) ->
    'MultiPlayerGameLayer':setScaleWidth(This, Argument1).

setScalable(This) ->
        erlang:put({This, 'projectWidth_pGDGameLayer'}, false),
        case (erlang:get({This, scalableProcessor}) =:= 'ScalableBaseProcessor':getInstance()) of
            true ->
            Size = array:size(erlang:get({This, initIndexedAnimationInterfaceArrayP})),
            lists:foreach(fun(Index) ->
                (fun(Target_N94771) -> (erlang:get({Target_N94771, '$class'})):setMaxScale(Target_N94771, 5.0, 5.0) end)(array:get(Index, erlang:get({This, initIndexedAnimationInterfaceArrayP})))
            end, allbinary_java:seq(0, Size - 1));
            false -> ok
        end,
        allbinary_java:rput({This, scalableProcessor}, 'ScalableProcessor':getInstance()).

% throws Exception
isDestination(This, GdGameLayer) ->
        erlang:error({'RuntimeException'}).

% throws Exception
'AnimationFrameCount'(This) ->
        (fun(Target_N95031) -> (erlang:get({Target_N95031, '$class'})):getSize(Target_N95031) end)((erlang:get({This, '$class'})):getIndexedAnimationInterface(This)).

paint(This, Graphics) ->
        (erlang:get({This, '$class'})):paintView(This, Graphics, erlang:get({This, viewOriginX}), erlang:get({This, viewOriginY}), false).

paintView(This, Graphics, OriginX, OriginY, Captured) when is_integer(OriginX), is_integer(OriginY), is_boolean(Captured) ->
        try
        case erlang:get({This, 'maskSource_pGDGameLayer'}) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Source = erlang:get({This, 'spriteMask_pGDGameLayer'}),
        case (((Source =:= This) orelse (not erlang:get({Source, 'maskSource_pGDGameLayer'}))) orelse (erlang:get({Source, 'assignment_pGDGameLayer'}) =/= erlang:get({This, 'maskAssignment_pGDGameLayer'}))) of
            true ->
            (erlang:get({This, '$class'})):paintContents(This, Graphics, OriginX, OriginY, Captured),
            throw({'$return', ok});
            false -> ok
        end,
        Mask = erlang:get({Source, gdObject}),
        Width = erlang:round((erlang:get({Mask, width}) * erlang:abs(allbinary_java:handout({Mask, scaleX})))),
        Height = erlang:round((erlang:get({Mask, height}) * erlang:abs(allbinary_java:handout({Mask, scaleY})))),
        case ((Width =< 0) orelse (Height =< 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        X = (((erlang:get({Source, '$class'})):getXP(Source) - (case Captured of true -> OriginX; false -> erlang:get({Source, viewOriginX}) end)) - trunc(erlang:round((Width * erlang:get({Mask, maskAnchorX}))))),
        Y = (((erlang:get({Source, '$class'})):getYP(Source) - (case Captured of true -> OriginY; false -> erlang:get({Source, viewOriginY}) end)) - trunc(erlang:round((Height * erlang:get({Mask, maskAnchorY}))))),
        ClipX = (erlang:get({Graphics, '$class'})):getClipX(Graphics),
        ClipY = (erlang:get({Graphics, '$class'})):getClipY(Graphics),
        ClipWidth = (erlang:get({Graphics, '$class'})):getClipWidth(Graphics),
        ClipHeight = (erlang:get({Graphics, '$class'})):getClipHeight(Graphics),
        Projection = 'GDCameraProjection':getInstance(),
        Saved = (erlang:get({Projection, '$class'})):clipViewport(Projection, Graphics, X, Y, Width, Height),
        try
            (erlang:get({This, '$class'})):paintContents(This, Graphics, OriginX, OriginY, Captured)
        after
            (erlang:get({Projection, '$class'})):restoreViewport(Projection, Graphics, Saved, ClipX, ClipY, ClipWidth, ClipHeight)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
paintView(This, Argument1, Argument2, Argument3, Argument4) ->
    'MultiPlayerGameLayer':paintView(This, Argument1, Argument2, Argument3, Argument4).

paintContents(This, Graphics, OriginX, OriginY, Captured) when is_integer(OriginX), is_integer(OriginY), is_boolean(Captured) ->
        try
        case (not erlang:get({This, sceneLayerVisible})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (array:size(erlang:get({This, transition})) =/= 0) of
            true ->
            (fun(Target_N96673) -> (erlang:get({Target_N96673, '$class'})):paint(Target_N96673, Graphics) end)(array:get(0, erlang:get({This, transition}))),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, lightMap}) =/= erlang:get(allbinary_java:static_key('GDLightMap', 'NONE'))) of
            true ->
            (fun(Target_N96761) -> (erlang:get({Target_N96761, '$class'})):paint(Target_N96761, Graphics) end)(erlang:get({This, lightMap})),
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({This, chatBubble}) =/= erlang:get(allbinary_java:static_key('GDChatBubble', 'NONE'))) of
            true ->
            (fun(Target_N96841) -> (erlang:get({Target_N96841, '$class'})):paint(Target_N96841, Graphics, This) end)(erlang:get({This, chatBubble})),
            throw({'$return', ok});
            false -> ok
        end,
        try
            'MultiPlayerGameLayer':paintFirst(This, Graphics),
            ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
            X = ((erlang:get({ViewPosition, '$class'})):getX(ViewPosition) - OriginX),
            Y = ((erlang:get({ViewPosition, '$class'})):getY(ViewPosition) - OriginY),
            case (erlang:get({This, strokeSurface}) =/= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))) of
                true ->
                (fun(Target_N97125) -> (erlang:get({Target_N97125, '$class'})):paint(Target_N97125, Graphics, X, Y) end)(erlang:get({This, strokeSurface})),
                throw({'$return', ok});
                false -> ok
            end,
            case (((not Captured) andalso (erlang:get({This, renderView}) =/= erlang:get(allbinary_java:static_key('GDRenderView', 'EMPTY')))) andalso (fun(Target_N97235) -> (erlang:get({Target_N97235, '$class'})):paint(Target_N97235, Graphics, X, Y, erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height})) end)(erlang:get({This, renderView}))) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            Zoom = case Captured of true -> 1.0; false -> erlang:get({This, viewZoom}) end,
            Projection = 'GDCameraProjection':getInstance(),
            WidthScale = case erlang:get({This, 'projectWidth_pGDGameLayer'}) of true -> erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleX})); false -> 1.0 end,
            case (WidthScale == 0.0) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            SpriteGraphics = case (WidthScale == 1.0) of true -> Graphics; false -> (erlang:get({Projection, '$class'})):scaleWidth(Projection, Graphics, WidthScale, X) end,
            case erlang:get({This, 'mirrored_pGDGameLayer'}) of
                true ->
                (erlang:get({Projection, '$class'})):reflect(Projection, Graphics, Zoom, Y, erlang:get({erlang:get({This, gdObject}), height}));
                false ->
                case (Zoom /= 1.0) of
                true ->
                (erlang:get({Projection, '$class'})):transform(Projection, Graphics, Zoom);
                false -> ok
            end
            end,
            case (erlang:get({This, 'sliderAngle_pGDGameLayer'}) =/= 0) of
                true ->
                (erlang:get({Projection, '$class'})):rotateSlider(Projection, Graphics, Zoom, erlang:get({This, 'sliderAngle_pGDGameLayer'}), (X + allbinary_java:divide((((erlang:get({This, '$class'})):getX2(This) - (erlang:get({This, '$class'})):getXP(This))), 2)), (Y + allbinary_java:divide((((erlang:get({This, '$class'})):getY2(This) - (erlang:get({This, '$class'})):getYP(This))), 2)));
                false -> ok
            end,
            Palette = erlang:get({This, recolorizer}),
            Fade = ((erlang:get({erlang:get({This, gdObject}), opacity}) < 255) andalso (case (Palette =:= erlang:get(allbinary_java:static_key('GDRecolorizer', 'EMPTY'))) of true -> (array:size(erlang:get({This, worldImage})) =:= 0); false -> (erlang:get({This, tiledImage}) orelse (array:size(erlang:get({This, 'panelMargins_pGDGameLayer'})) > 0)) end)),
            PreviousAlpha = case Fade of true -> (erlang:get({Projection, '$class'})):beginOpacity(Projection, Graphics, erlang:max(0.0, (erlang:get({erlang:get({This, gdObject}), opacity}) / 255.0))); false -> 1.0 end,
            try
                case (erlang:get({This, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
                    true ->
                    (fun(Target_N98573) -> (erlang:get({Target_N98573, '$class'})):paintFill(Target_N98573, Graphics) end)(erlang:get({This, field}));
                    false -> ok
                end,
                case ((erlang:get({This, fieldMask}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) andalso (array:size(erlang:get({This, worldImage})) > 0)) of
                    true ->
                    (fun(Target_N98683) -> (erlang:get({Target_N98683, '$class'})):paint(Target_N98683, SpriteGraphics, array:get(0, erlang:get({This, worldImage})), X, Y) end)(erlang:get({This, fieldMask})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (array:size(erlang:get({This, emitters})) =/= 0) of
                    true ->
                    (fun(Target_N98794) -> (erlang:get({Target_N98794, '$class'})):paint(Target_N98794, Graphics, X, Y) end)(array:get(0, erlang:get({This, emitters}))),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, pathOverlay}) =/= erlang:get(allbinary_java:static_key('GDPathMotion', 'EMPTY'))) of
                    true ->
                    (fun(Target_N98898) -> (erlang:get({Target_N98898, '$class'})):paint(Target_N98898, This, Graphics, X, Y) end)(erlang:get({This, pathOverlay}));
                    false -> ok
                end,
                case (erlang:get({This, viewControl}) =/= erlang:get(allbinary_java:static_key('GDViewControl', 'EMPTY'))) of
                    true ->
                    (fun(Target_N98994) -> (erlang:get({Target_N98994, '$class'})):paint(Target_N98994, Graphics, X, Y) end)(erlang:get({This, viewControl})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, dialogueBox}) =/= erlang:get(allbinary_java:static_key('GDDialogueBox', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99090) -> (erlang:get({Target_N99090, '$class'})):paint(Target_N99090, Graphics, X, Y, erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height})) end)(erlang:get({This, dialogueBox})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, gameOverDialog}) =/= erlang:get(allbinary_java:static_key('GDGameOverDialog', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99224) -> (erlang:get({Target_N99224, '$class'})):paint(Target_N99224, Graphics, X, Y, erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height})) end)(erlang:get({This, gameOverDialog})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, questPanel}) =/= erlang:get(allbinary_java:static_key('Panel', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99359) -> (erlang:get({Target_N99359, '$class'})):paint(Target_N99359, Graphics, X, Y) end)(erlang:get({This, questPanel})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, characterSelector}) =/= erlang:get(allbinary_java:static_key('GDCharacterSelector', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99455) -> (erlang:get({Target_N99455, '$class'})):paint(Target_N99455, Graphics, X, Y) end)(erlang:get({This, characterSelector})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, weaponHud}) =/= erlang:get(allbinary_java:static_key('GDWeaponHud', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99551) -> (erlang:get({Target_N99551, '$class'})):paint(Target_N99551, Graphics, X, Y, erlang:system_time(millisecond)) end)(erlang:get({This, weaponHud})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (array:size(erlang:get({This, gamepadTester})) > 0) of
                    true ->
                    (fun(Target_N99659) -> (erlang:get({Target_N99659, '$class'})):paint(Target_N99659, Graphics, This, X, Y) end)(array:get(0, erlang:get({This, gamepadTester}))),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, upgradePicker}) =/= erlang:get(allbinary_java:static_key('GDUpgradePicker', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99766) -> (erlang:get({Target_N99766, '$class'})):paint(Target_N99766, Graphics, X, Y, erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height})) end)(erlang:get({This, upgradePicker})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, abilities}) =/= erlang:get(allbinary_java:static_key('GDAbilityBar', 'EMPTY'))) of
                    true ->
                    (fun(Target_N99900) -> (erlang:get({Target_N99900, '$class'})):paint(Target_N99900, Graphics, X, Y) end)(erlang:get({This, abilities})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case ((erlang:get({This, buttonEffect}) =/= erlang:get(allbinary_java:static_key('GDButtonEffect', 'EMPTY'))) andalso (fun(Target_N99992) -> (erlang:get({Target_N99992, '$class'})):paint(Target_N99992, Graphics, X, Y) end)(erlang:get({This, buttonEffect}))) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end,
                case (erlang:get({This, scrollView}) =/= erlang:get(allbinary_java:static_key('GDScrollView', 'EMPTY'))) of
                    true ->
                    (fun(Target_N100093) -> (erlang:get({Target_N100093, '$class'})):paint(Target_N100093, Graphics, X, Y) end)(erlang:get({This, scrollView})),
                    throw({'$return', ok});
                    false -> ok
                end,
                case ((erlang:get({This, 'styledText_pGDGameLayer'}) =/= erlang:get(allbinary_java:static_key('GDRichText', 'NONE'))) andalso (fun(Target_N100185) -> (erlang:get({Target_N100185, '$class'})):paint(Target_N100185, Graphics, This, X, Y) end)(erlang:get({This, 'styledText_pGDGameLayer'}))) of
                    true ->
                    (fun(Target_N103429) -> (erlang:get({Target_N103429, '$class'})):paintXY(Target_N103429, Graphics, X, Y) end)(erlang:get({This, primitiveDrawing}));
                    false ->
                    case ((array:size(erlang:get({This, worldImage})) > 0) orelse (Palette =/= erlang:get(allbinary_java:static_key('GDRecolorizer', 'EMPTY')))) of
                    true ->
                    Image = case (Palette =:= erlang:get(allbinary_java:static_key('GDRecolorizer', 'EMPTY'))) of true -> array:get(0, erlang:get({This, worldImage})); false -> (erlang:get({Palette, '$class'})):frame(Palette, erlang:get({erlang:get({This, gdObject}), animation}), (fun(Target_N101710) -> (erlang:get({Target_N101710, '$class'})):getFrame(Target_N101710) end)((erlang:get({This, '$class'})):getIndexedAnimationInterface(This))) end,
                    case erlang:get({This, 'pathFrame_pGDGameLayer'}) of
                        true ->
                        Sx = erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleX})),
                        Sy = erlang:abs(allbinary_java:handout({erlang:get({This, gdObject}), scaleY})),
                        (erlang:get({Image, '$class'})):draw(Image, Graphics, (((X - trunc(erlang:round((erlang:get({This, 'pathOriginX_pGDGameLayer'}) * Sx)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((Y - trunc(erlang:round((erlang:get({This, 'pathOriginY_pGDGameLayer'}) * Sy)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (fun(Target_N103291) -> (erlang:get({Target_N103291, '$class'})):'Angle'(Target_N103291) end)(erlang:get({This, gdObject})), erlang:round((erlang:get({erlang:get({This, gdObject}), width}) * Sx)), erlang:round((erlang:get({erlang:get({This, gdObject}), height}) * Sy)));
                        false ->
                        case (array:size(erlang:get({This, 'panelMargins_pGDGameLayer'})) > 0) of
                        true ->
                        begin erlang:erase({'$out_array', 'panel', 7, 6}), erlang:put({'$out_array_taking', 'panel', 7, 6}, true), OutArrayCall_N102887 = (erlang:get({Image, '$class'})):panel(Image, Graphics, X, Y, erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height}), allbinary_java:handout({This, 'panelMargins_pGDGameLayer'}), erlang:get({This, 'panelTiled_pGDGameLayer'})), erlang:erase({'$out_array_taking', 'panel', 7, 6}), case erlang:erase({'$out_array', 'panel', 7, 6}) of undefined -> ok; OutArray_N102966 -> allbinary_java:out_array_back({This, 'panelMargins_pGDGameLayer'}, OutArray_N102966) end, OutArrayCall_N102887 end;
                        false ->
                        case erlang:get({This, tiledImage}) of
                        true ->
                        (erlang:get({Image, '$class'})):tile(Image, Graphics, X, Y, erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height}), trunc(erlang:floor(erlang:get({This, textureOffsetX}))), trunc(erlang:floor(erlang:get({This, textureOffsetY}))), trunc(erlang:get({erlang:get({This, gdObject}), opacity})));
                        false ->
                        Rgb = case (erlang:get({erlang:get({This, gdObject}), basicColor}) =:= erlang:get({'BasicColorFactory':getInstance(), 'NULL_COLOR'})) of true -> 16#ffffff; false -> ((fun(Target_N101904) -> (erlang:get({Target_N101904, '$class'})):intValue(Target_N101904) end)(erlang:get({erlang:get({This, gdObject}), basicColor})) band 16#ffffff) end,
                        Opacity = erlang:max(0, erlang:min(255, trunc(erlang:get({erlang:get({This, gdObject}), opacity})))),
                        case ((((((((erlang:get({This, worldImage}) =:= erlang:get({erlang:get({This, gdObject}), sharedFrame})) andalso (array:size(erlang:get({This, worldImage})) > 0)) andalso (Palette =:= erlang:get(allbinary_java:static_key('GDRecolorizer', 'EMPTY')))) andalso (Rgb =:= 16#ffffff)) andalso (Opacity =:= 255)) andalso ((fun(Target_N102221) -> (erlang:get({Target_N102221, '$class'})):'Angle'(Target_N102221) end)(erlang:get({This, gdObject})) =:= 0)) andalso (erlang:get({erlang:get({This, gdObject}), width}) =:= (fun(Target_N102269) -> (erlang:get({Target_N102269, '$class'})):getWidth(Target_N102269) end)((erlang:get({Image, '$class'})):getSource(Image)))) andalso (erlang:get({erlang:get({This, gdObject}), height}) =:= (fun(Target_N102318) -> (erlang:get({Target_N102318, '$class'})):getHeight(Target_N102318) end)((erlang:get({Image, '$class'})):getSource(Image)))) of
                            true ->
                            (erlang:get({Graphics, '$class'})):drawImage(Graphics, (erlang:get({Image, '$class'})):getSource(Image), X, Y, (erlang:get(allbinary_java:static_key('Graphics', 'LEFT')) bor erlang:get(allbinary_java:static_key('Graphics', 'TOP'))));
                            false ->
                            (erlang:get({Image, '$class'})):draw(Image, Graphics, (X - (fun(Target_N102389) -> (erlang:get({Target_N102389, '$class'})):offsetX(Target_N102389, erlang:get({erlang:get({This, gdObject}), width})) end)(erlang:get({This, skeleton}))), (Y - (fun(Target_N102443) -> (erlang:get({Target_N102443, '$class'})):offsetY(Target_N102443, erlang:get({erlang:get({This, gdObject}), height})) end)(erlang:get({This, skeleton}))), (fun(Target_N102485) -> (erlang:get({Target_N102485, '$class'})):'Angle'(Target_N102485) end)(erlang:get({This, gdObject})), erlang:get({erlang:get({This, gdObject}), width}), erlang:get({erlang:get({This, gdObject}), height}), ((((Opacity bsl 24) + 16#80000000) band 16#FFFFFFFF - 16#80000000) bor Rgb))
                        end
                    end
                    end
                    end;
                    false ->
                    case (erlang:get({This, bitmapText}) =:= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY'))) of
                    true ->
                    case erlang:get({This, 'centeredTextBox_pGDGameLayer'}) of
                        true ->
                        Text = array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP})),
                        TextX = (X + allbinary_java:divide(((erlang:get({erlang:get({This, gdObject}), width}) - (erlang:get({Text, '$class'})):getWidth(Text))), 2)),
                        TextY = (Y - allbinary_java:divide((erlang:get({Text, '$class'})):getFontHeight(Text), 2)),
                        (fun(Target_N101493) -> (erlang:get({Target_N101493, '$class'})):paintXY(Target_N101493, SpriteGraphics, TextX, TextY) end)(array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP})));
                        false ->
                        case (erlang:get({This, 'spriteRasterWidth_pGDGameLayer'}) > 0) of
                        true ->
                        Width = erlang:get({erlang:get({This, gdObject}), width}),
                        Height = erlang:get({erlang:get({This, gdObject}), height}),
                        Left = (erlang:get({SpriteGraphics, '$class'})):getClipX(SpriteGraphics),
                        Top = (erlang:get({SpriteGraphics, '$class'})):getClipY(SpriteGraphics),
                        ClipWidth = (erlang:get({SpriteGraphics, '$class'})):getClipWidth(SpriteGraphics),
                        ClipHeight = (erlang:get({SpriteGraphics, '$class'})):getClipHeight(SpriteGraphics),
                        Saved = (erlang:get({Projection, '$class'})):clipViewport(Projection, SpriteGraphics, X, Y, Width, Height),
                        try
                            Transformed = (erlang:get({Projection, '$class'})):viewport(Projection, SpriteGraphics, X, Y, (float(Width) / float(erlang:get({This, 'spriteRasterWidth_pGDGameLayer'}))), (float(Height) / float(erlang:get({This, 'spriteRasterHeight_pGDGameLayer'})))),
                            (fun(Target_N101148) -> (erlang:get({Target_N101148, '$class'})):paintXY(Target_N101148, SpriteGraphics, case Transformed of true -> 0; false -> X end, case Transformed of true -> 0; false -> Y end) end)(array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP})))
                        after
                            (erlang:get({Projection, '$class'})):restoreViewport(Projection, SpriteGraphics, Saved, Left, Top, ClipWidth, ClipHeight)
                        end;
                        false ->
                        (fun(Target_N100474) -> (erlang:get({Target_N100474, '$class'})):paintXY(Target_N100474, SpriteGraphics, X, Y) end)(array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP})))
                    end
                    end,
                    (fun(Target_N101569) -> (erlang:get({Target_N101569, '$class'})):paintXY(Target_N101569, Graphics, X, Y) end)(erlang:get({This, primitiveDrawing}));
                    false ->
                    case (erlang:get({erlang:get({This, gdObject}), opacity}) > 0) of
                    true ->
                    (fun(Target_N100374) -> (erlang:get({Target_N100374, '$class'})):paint(Target_N100374, Graphics, X, Y) end)(erlang:get({This, bitmapText}));
                    false -> ok
                end
                end
                end
                end
            after
                case Fade of
                    true ->
                    (erlang:get({Projection, '$class'})):endOpacity(Projection, Graphics, PreviousAlpha);
                    false -> ok
                end,
                case (((erlang:get({This, 'sliderAngle_pGDGameLayer'}) =/= 0) orelse erlang:get({This, 'mirrored_pGDGameLayer'})) orelse (Zoom /= 1.0)) of
                    true ->
                    (erlang:get({Projection, '$class'})):transform(Projection, Graphics, 1.0);
                    false -> ok
                end
            end,
            case (erlang:get({This, titleMenu}) =/= erlang:get(allbinary_java:static_key('GDTitleMenu', 'EMPTY'))) of
                true ->
                (fun(Target_N103525) -> (erlang:get({Target_N103525, '$class'})):paint(Target_N103525, Graphics, X, Y) end)(erlang:get({This, titleMenu}));
                false -> ok
            end,
            case (erlang:get({This, dialog}) =/= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'EMPTY'))) of
                true ->
                (fun(Target_N103618) -> (erlang:get({Target_N103618, '$class'})):paint(Target_N103618, Graphics, X, Y) end)(erlang:get({This, dialog}));
                false -> ok
            end,
            case (erlang:get({This, shop}) =/= erlang:get(allbinary_java:static_key('GDShopDialog', 'EMPTY'))) of
                true ->
                (fun(Target_N103711) -> (erlang:get({Target_N103711, '$class'})):paint(Target_N103711, Graphics, X, Y) end)(erlang:get({This, shop}));
                false -> ok
            end,
            case (not (erlang:get({This, floatingLabel}) =:= "")) of
                true ->
                'GDShopDialog':paintNotice(Graphics, X, Y, erlang:get({This, floatingLabel}));
                false -> ok
            end,
            case (erlang:get({This, selector}) =/= erlang:get(allbinary_java:static_key('GDLevelSelector', 'NONE'))) of
                true ->
                (fun(Target_N103897) -> (erlang:get({Target_N103897, '$class'})):paint(Target_N103897, Graphics, X, Y) end)(erlang:get({This, selector}));
                false -> ok
            end,
            case (erlang:get({This, minimap}) =/= erlang:get(allbinary_java:static_key('GDMinimap', 'NONE'))) of
                true ->
                (fun(Target_N103990) -> (erlang:get({Target_N103990, '$class'})):paint(Target_N103990, Graphics, X, Y) end)(erlang:get({This, minimap}));
                false -> ok
            end,
            case ((((not Captured) andalso (not 'AndroidUtil':isAndroid())) andalso (erlang:get({This, bitmapText}) =:= erlang:get(allbinary_java:static_key('GDBitmapText', 'EMPTY')))) andalso (array:size(erlang:get({This, worldImage})) =:= 0)) of
                true ->
                (erlang:get({This, '$class'})):paintDebug(This, Graphics);
                false -> ok
            end
        catch Class_N96881:Exception_N96881:Stack_N96881 when Exception_N96881 =/= '$break', Exception_N96881 =/= '$continue', (not is_tuple(Exception_N96881) orelse (element(1, Exception_N96881) =/= '$return' andalso element(1, Exception_N96881) =/= '$break' andalso element(1, Exception_N96881) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N96881, [['Exception']]) of
            1 -> E = Exception_N96881,
            (fun(Target_N104205) -> (erlang:get({Target_N104205, '$class'})):put(Target_N104205, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "paint", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N96881, Exception_N96881, Stack_N96881) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
paintContents(This, Argument1, Argument2, Argument3, Argument4) ->
    'MultiPlayerGameLayer':paintContents(This, Argument1, Argument2, Argument3, Argument4).

paintThreed(This, Graphics) ->
        try
        case (not erlang:get({This, sceneLayerVisible})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        try
            ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
            X = ((erlang:get({ViewPosition, '$class'})):getX(ViewPosition) - erlang:get({This, viewOriginX})),
            Y = ((erlang:get({ViewPosition, '$class'})):getY(ViewPosition) - erlang:get({This, viewOriginY})),
            Z = (erlang:get({ViewPosition, '$class'})):getZ(ViewPosition),
            (fun(Target_N104656) -> (erlang:get({Target_N104656, '$class'})):paintThreedXYZ(Target_N104656, Graphics, X, Y, Z) end)(array:get(erlang:get({erlang:get({This, gdObject}), animation}), erlang:get({This, indexedAnimationInterfaceArrayP}))),
            (fun(Target_N104737) -> (erlang:get({Target_N104737, '$class'})):paintThreedXYZ(Target_N104737, Graphics, X, Y, Z) end)(erlang:get({This, primitiveDrawing}))
        catch Class_N104430:Exception_N104430:Stack_N104430 when Exception_N104430 =/= '$break', Exception_N104430 =/= '$continue', (not is_tuple(Exception_N104430) orelse (element(1, Exception_N104430) =/= '$return' andalso element(1, Exception_N104430) =/= '$break' andalso element(1, Exception_N104430) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N104430, [['Exception']]) of
            1 -> E = Exception_N104430,
            (fun(Target_N104807) -> (erlang:get({Target_N104807, '$class'})):put(Target_N104807, allbinary_java:handout({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "paintThreed", E) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N104430, Exception_N104430, Stack_N104430) end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paintPoints(This, Graphics) ->
        ok.

paintAngle(This, Angle, Graphics) when is_integer(Angle) ->
        AdjustedAngle = Angle;
paintAngle(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':paintAngle(This, Argument1, Argument2).

paintDebug(This, Graphics) ->
        try
        case (not erlang:get({This, sceneLayerVisible})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        'MultiPlayerGameLayer':paintDebug(This, Graphics),
        (fun(Target_N105171) -> (erlang:get({Target_N105171, '$class'})):paint(Target_N105171, This, Graphics) end)((erlang:get({This, '$class'})):getCollidableInferface(This))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setBasicColor(This, BasicColor) ->
        (fun(Target_N105275) -> (erlang:get({Target_N105275, '$class'})):setBasicColorP(Target_N105275, BasicColor) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))).

setBackgroundBasicColor(This, BasicColor) ->
        (fun(Target_N105373) -> (erlang:get({Target_N105373, '$class'})):setBackgroundBasicColorP(Target_N105373, BasicColor) end)(array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))).

setText(This, Value) when is_integer(Value) ->
        (erlang:get({This, '$class'})):setText(This, allbinary_java:to_string(Value));
setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        TextInterface = (array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        case (Text =:= undefined) of
            true ->
            (erlang:get({TextInterface, '$class'})):setTextWithOnMeasure(TextInterface, allbinary_java:handout({erlang:get({This, stringUtil}), 'EMPTY_STRING'}), erlang:get({This, 'textChangeListener_pGDGameLayer'}));
            false ->
            (erlang:get({TextInterface, '$class'})):setTextWithOnMeasure(TextInterface, Text, erlang:get({This, 'textChangeListener_pGDGameLayer'}))
        end;
setText(This, Argument1) ->
    'MultiPlayerGameLayer':setText(This, Argument1).


onMeasure(This) ->
        erlang:error({'RuntimeException'}).

'Text'(This) ->
        try
        case erlang:get({This, textEntryActive}) of
            true ->
            throw({'$return', erlang:get({This, textEntryValue})});
            false -> ok
        end,
        TextInterface = (array:get(0, erlang:get({This, initIndexedAnimationInterfaceArrayP}))),
        (erlang:get({TextInterface, '$class'})):getText(TextInterface)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getDimensionalBehavior(This) ->
        erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}).

setValue(This, Value) when is_integer(Value) ->
        erlang:error({'RuntimeException'});
setValue(This, Argument1) ->
    'MultiPlayerGameLayer':setValue(This, Argument1).

'Value'(This) ->
        erlang:error({'RuntimeException'}).

toStringAppend(This, StringBuffer) ->
        'MultiPlayerGameLayer':toStringAppend(This, StringBuffer),
        case (erlang:get({This, 'dimensionalBehavior_pGDGameLayer'}) =/= undefined) of
            true ->
            (fun(Target_N106271) -> (erlang:get({Target_N106271, '$class'})):toString(Target_N106271, erlang:get({This, gdObject}), StringBuffer) end)((fun(Target_N106278) -> (erlang:get({Target_N106278, '$class'})):getAnimationBehavior(Target_N106278) end)(erlang:get({This, 'dimensionalBehavior_pGDGameLayer'})));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N106344) -> (erlang:get({Target_N106344, '$class'})):toString(Target_N106344) end)(erlang:get({This, gdObject}))).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({This, '$class'})):toStringAppend(This, StringBuffer),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

