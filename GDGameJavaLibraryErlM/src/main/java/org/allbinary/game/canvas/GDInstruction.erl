% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.lang.reflect.Array
% import java.lang.reflect.Field
% import java.lang.reflect.Modifier
% import org.allbinary.game.configuration.persistance.GDStructure
% import java.util.HashMap
% import java.util.IdentityHashMap
% import java.util.Map
% import java.util.ArrayList
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDMarchingField
% import org.allbinary.game.layer.GDRectanglePath
% import org.allbinary.game.layer.GDStrokeSurface
% import org.allbinary.game.layer.GDWorldImage
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDRenderView
% import org.allbinary.game.layer.GDChatBubble
% import org.allbinary.game.layer.GDRichText
% import org.allbinary.game.layer.GDPrimitiveDrawing
% import org.allbinary.game.layer.SoftJoystickInterface
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDScreenshot
% import org.allbinary.game.layout.GDPointer
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDObject
% import org.allbinary.input.motion.button.TouchScreenFactory
% import org.allbinary.input.motion.button.TouchScreenTypesFactory
% import org.allbinary.graphics.color.BasicColorUtil
% import org.allbinary.graphics.color.SmallBasicColorCacheFactory
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.util.BasicArrayList
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.game.canvas.GDInstructionOperands
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDGlobals
% import org.allbinary.game.canvas.GDExtensionObjectList
% import org.allbinary.game.canvas.GDInstructionState.Orbit
% import org.allbinary.game.canvas.GDInstructionState
% import org.allbinary.game.canvas.GDRecolorizer
% import org.allbinary.game.canvas.GDRecolorizer.Rule
% import org.allbinary.game.canvas.GDSceneSave.Definition
% import org.allbinary.game.canvas.GDSceneSave
% import org.allbinary.game.canvas.GDGlobals.Channel
% import org.allbinary.game.canvas.GDFlashTransition
% import org.allbinary.game.canvas.GDDialogueBox
% import org.allbinary.game.canvas.GDWeaponHud
% import org.allbinary.game.canvas.GDUpgradePicker
% import org.allbinary.game.canvas.GDShopDialog
% import org.allbinary.game.canvas.GDShopDialog.GDShopDialog_Item
% import org.allbinary.game.canvas.GDSettingsDialog
% import org.allbinary.game.canvas.GDGameOverDialog
% import org.allbinary.game.canvas.GDTitleMenu
% import org.allbinary.game.canvas.GDInstructionState.Swipe
% import org.allbinary.game.canvas.GDInstanceSelection
% import org.allbinary.game.canvas.GDExtensionExpression
% import org.allbinary.game.canvas.GDFieldPath
% import org.allbinary.game.canvas.GDFlash
% import org.allbinary.game.canvas.GDGamepadTester
% import org.allbinary.game.canvas.GDObjectSpawner
% import org.allbinary.game.canvas.GDInstruction.GDInstruction_Anon_change_1
% import org.allbinary.game.canvas.GDPhysicsWorld
% import org.allbinary.game.canvas.GDInstruction.RayMask
% import org.allbinary.game.canvas.GDGameInputProcessor
% import org.allbinary.game.canvas.GDTextInputFocus
% import org.allbinary.game.canvas.GDDirectories
% import org.allbinary.game.canvas.GDAbsorbus
% import org.allbinary.game.canvas.GDJointConnector
% import org.allbinary.game.canvas.GDDungeonGenerator
% import org.allbinary.game.canvas.GDCharacterSelector
% import org.allbinary.game.canvas.GDLinkedGrid

-module('GDInstruction').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).
-allbinary_super(['GDInstructionOperands']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDInstructionOperands', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NO_PICK'}, array:new(0, {default, undefined})),
    allbinary_java:rput({?MODULE, 'NO_ORBIT'}, 'Orbit':new()),
    erlang:put({?MODULE, 'NO_RECOLOR_IMAGES'}, array:new(0, {default, array:new(0, {default, undefined})})),
    erlang:put({?MODULE, 'NO_RECOLOR_NAMES'}, array:new(0, {default, array:new(0, {default, undefined})})),
    allbinary_java:rput({?MODULE, 'NO_SAVE_BINDINGS'}, 'Definition':new()),
    erlang:put({?MODULE, 'NO_TESTER_CONTROLS'}, array:new(0, {default, array:new(0, {default, undefined})})),
    erlang:put({?MODULE, 'NO_DEFAULTS'}, array:new(0, {default, undefined})),
    erlang:put({?MODULE, 'NO_HEALTH_DEFAULTS'}, array:new(0, {default, array:new(0, {default, undefined})})),
    erlang:put({?MODULE, 'NO_CONTACT'}, array:new(0, {default, 0.0})),
    erlang:put({?MODULE, 'BOMB_CELL'}, 48),
    erlang:put({?MODULE, 'BOMB_CLEARANCE'}, 59),
    erlang:put({?MODULE, 'BOMB_DEPTH'}, 10),
    erlang:put({?MODULE, 'NO_MASKS'}, array:new(0, {default, undefined})),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'type_pGDInstruction', undefined),
    allbinary_java:init_field(This, 'parameters_pGDInstruction', undefined),
    allbinary_java:init_field(This, 'inverted_pGDInstruction', false),
    allbinary_java:init_field(This, 'channels_pGDInstruction', undefined),
    allbinary_java:init_field(This, 'seenSubmissions_pGDInstruction', 0),
    allbinary_java:rput({This,'creationBindings_pGDInstruction'}, 'ArrayList':new()),
    allbinary_java:rput({This,'orbitDefaults_pGDInstruction'}, erlang:get(allbinary_java:static_key('GDInstruction', 'NO_ORBIT'))),
    allbinary_java:rput({This,'namedObjects_pGDInstruction'}, 'HashMap':new()),
    allbinary_java:rput({This,'dungeonImages_pGDInstruction'}, 'HashMap':new()),
    allbinary_java:rput({This,'sliceImages_pGDInstruction'}, 'HashMap':new()),
    allbinary_java:took({This,'recolorImages_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_RECOLOR_IMAGES'))),
    allbinary_java:took({This,'recolorNames_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_RECOLOR_NAMES'))),
    allbinary_java:rput({This,'targetCollision_pGDInstruction'}, (-1)),
    allbinary_java:init_field(This, 'maskAnchorX_pGDInstruction', 0.0),
    allbinary_java:init_field(This, 'maskAnchorY_pGDInstruction', 0.0),
    allbinary_java:took({This,'collisionContext_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK'))),
    allbinary_java:took({This,'createSource_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK'))),
    allbinary_java:rput({This,'collisionActionOffset_pGDInstruction'}, (-1)),
    erlang:put({This,'choiceBounds_pGDInstruction'}, array:new(0, {default, 0})),
    erlang:put({This,'choiceName_pGDInstruction'}, ""),
    erlang:put({This,'selectionBoxes_pGDInstruction'}, array:new(0, {default, undefined})),
    allbinary_java:init_field(This, 'boxColor_pGDInstruction', 0),
    allbinary_java:init_field(This, 'drawingStyle_pGDInstruction', false),
    allbinary_java:init_field(This, 'roomView_pGDInstruction', false),
    allbinary_java:init_field(This, 'initialMotionSetting_pGDInstruction', 0.0),
    erlang:put({This,'floodTiles_pGDInstruction'}, array:new(0, {default, undefined})),
    allbinary_java:rput({This,'bubble_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDChatBubble', 'NONE'))),
    erlang:put({This,'bubbleText_pGDInstruction'}, array:new(0, {default, undefined})),
    erlang:put({This,'bubbleInitial_pGDInstruction'}, array:new(0, {default, undefined})),
    allbinary_java:rput({This,'resultNode_pGDInstruction'}, (-1)),
    allbinary_java:rput({This,'saveBindings_pGDInstruction'}, erlang:get(allbinary_java:static_key('GDInstruction', 'NO_SAVE_BINDINGS'))),
    allbinary_java:rput({This,'sceneConditionArguments_pGDInstruction'}, (-1)),
    allbinary_java:init_field(This, 'noticeDistance_pGDInstruction', 0.0),
    allbinary_java:init_field(This, 'noticeSeconds_pGDInstruction', 0.0),
    erlang:put({This,'directoryResult_pGDInstruction'}, ""),
    allbinary_java:took({This,'testerControls_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_TESTER_CONTROLS'))),
    allbinary_java:init_field(This, 'testerWidth_pGDInstruction', 0),
    allbinary_java:init_field(This, 'testerHeight_pGDInstruction', 0),
    allbinary_java:init_field(This, 'testerSceneWidth_pGDInstruction', 0),
    allbinary_java:init_field(This, 'testerSceneHeight_pGDInstruction', 0),
    allbinary_java:rput({This,'absorptionSource_pGDInstruction'}, (-1)),
    allbinary_java:rput({This,'absorptionTarget_pGDInstruction'}, (-1)),
    allbinary_java:rput({This,'numberFilters_pGDInstruction'}, 'ArrayList':new()),
    allbinary_java:rput({This,'stringFilters_pGDInstruction'}, 'ArrayList':new()),
    allbinary_java:rput({This,'captionFilters_pGDInstruction'}, 'ArrayList':new()),
    allbinary_java:rput({This,'behaviorExpressions_pGDInstruction'}, 'HashMap':new()),
    allbinary_java:init_field(This, 'behaviorAction_pGDInstruction', false),
    allbinary_java:took({This,'behaviorDefaults_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_DEFAULTS'))),
    allbinary_java:init_field(This, 'accumulatedForce_pGDInstruction', false),
    allbinary_java:took({This,'healthDefaults_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_HEALTH_DEFAULTS'))),
    allbinary_java:init_field(This, 'swipeSeconds_pGDInstruction', 0.0),
    allbinary_java:init_field(This, 'swipeDistance_pGDInstruction', 0.0),
    allbinary_java:init_field(This, 'pointerFilter_pGDInstruction', false),
    erlang:put({This,'buttonFilter_pGDInstruction'}, ""),
    allbinary_java:init_field(This, 'buttonInverted_pGDInstruction', false),
    allbinary_java:init_field(This, 'originX_pGDInstruction', 0.0),
    allbinary_java:init_field(This, 'originY_pGDInstruction', 0.0),
    allbinary_java:rput({This,'objectSlot_pGDInstruction'}, (-1)),
    allbinary_java:init_field(This, 'createdOrbitTarget_pGDInstruction', false),
    allbinary_java:init_field(This, 'fieldCellWidth_pGDInstruction', 0),
    allbinary_java:init_field(This, 'fieldCellHeight_pGDInstruction', 0),
    allbinary_java:init_field(This, 'newestStackMember_pGDInstruction', false),
    allbinary_java:init_field(This, 'platformCollisionSelection_pGDInstruction', false),
    allbinary_java:rput({This,'collisionSlot_pGDInstruction'}, (-1)),
    allbinary_java:init_field(This, 'iteratedCollisionTarget_pGDInstruction', false),
    allbinary_java:init_field(This, 'pairSelection_pGDInstruction', false),
    allbinary_java:init_field(This, 'movingPair_pGDInstruction', false),
    allbinary_java:rput({This,'pairFrame_pGDInstruction'}, (-1)),
    allbinary_java:init_field(This, 'previousPairX_pGDInstruction', 0),
    allbinary_java:init_field(This, 'previousPairY_pGDInstruction', 0),
    allbinary_java:init_field(This, 'unlinkOnDelete_pGDInstruction', false),
    allbinary_java:rput({This,'cameraPointer_pGDInstruction'}, (-1)),
    allbinary_java:init_field(This, 'previousPointerX_pGDInstruction', 0),
    allbinary_java:init_field(This, 'previousPointerY_pGDInstruction', 0),
    allbinary_java:init_field(This, 'distanceTargets_pGDInstruction', false),
    erlang:put({This,'spawnTarget_pGDInstruction'}, array:new(1, {default, undefined})),
    allbinary_java:took({This,'rayMasks_pGDInstruction'}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_MASKS'))),
    ok.

'$fields'() -> ['type_pGDInstruction', 'parameters_pGDInstruction', 'inverted_pGDInstruction', 'channels_pGDInstruction', 'seenSubmissions_pGDInstruction', 'creationBindings_pGDInstruction', 'orbitDefaults_pGDInstruction', 'namedObjects_pGDInstruction', 'dungeonImages_pGDInstruction', 'sliceImages_pGDInstruction', 'recolorImages_pGDInstruction', 'recolorNames_pGDInstruction', 'targetCollision_pGDInstruction', 'maskAnchorX_pGDInstruction', 'maskAnchorY_pGDInstruction', 'collisionContext_pGDInstruction', 'createSource_pGDInstruction', 'collisionActionOffset_pGDInstruction', 'choiceBounds_pGDInstruction', 'choiceName_pGDInstruction', 'selectionBoxes_pGDInstruction', 'boxColor_pGDInstruction', 'drawingStyle_pGDInstruction', 'roomView_pGDInstruction', 'initialMotionSetting_pGDInstruction', 'floodTiles_pGDInstruction', 'bubble_pGDInstruction', 'bubbleText_pGDInstruction', 'bubbleInitial_pGDInstruction', 'resultNode_pGDInstruction', 'saveBindings_pGDInstruction', 'sceneConditionArguments_pGDInstruction', 'noticeDistance_pGDInstruction', 'noticeSeconds_pGDInstruction', 'directoryResult_pGDInstruction', 'testerControls_pGDInstruction', 'testerWidth_pGDInstruction', 'testerHeight_pGDInstruction', 'testerSceneWidth_pGDInstruction', 'testerSceneHeight_pGDInstruction', 'absorptionSource_pGDInstruction', 'absorptionTarget_pGDInstruction', 'numberFilters_pGDInstruction', 'stringFilters_pGDInstruction', 'captionFilters_pGDInstruction', 'behaviorExpressions_pGDInstruction', 'behaviorAction_pGDInstruction', 'behaviorDefaults_pGDInstruction', 'accumulatedForce_pGDInstruction', 'healthDefaults_pGDInstruction', 'swipeSeconds_pGDInstruction', 'swipeDistance_pGDInstruction', 'pointerFilter_pGDInstruction', 'buttonFilter_pGDInstruction', 'buttonInverted_pGDInstruction', 'originX_pGDInstruction', 'originY_pGDInstruction', 'objectSlot_pGDInstruction', 'createdOrbitTarget_pGDInstruction', 'fieldCellWidth_pGDInstruction', 'fieldCellHeight_pGDInstruction', 'newestStackMember_pGDInstruction', 'platformCollisionSelection_pGDInstruction', 'collisionSlot_pGDInstruction', 'iteratedCollisionTarget_pGDInstruction', 'pairSelection_pGDInstruction', 'movingPair_pGDInstruction', 'pairFrame_pGDInstruction', 'previousPairX_pGDInstruction', 'previousPairY_pGDInstruction', 'unlinkOnDelete_pGDInstruction', 'cameraPointer_pGDInstruction', 'previousPointerX_pGDInstruction', 'previousPointerY_pGDInstruction', 'distanceTargets_pGDInstruction', 'spawnTarget_pGDInstruction', 'rayMasks_pGDInstruction'].


new(Scene, Game, Channels, Type, Inverted, Parameters) when (is_tuple(Channels) orelse Channels =:= undefined), (is_list(Type) orelse Type =:= undefined), is_boolean(Inverted), (is_tuple(Parameters) orelse Parameters =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Scene, Game, Channels, Type, Inverted, Parameters),
    This.

'$init'(This, Scene, Game, Channels, Type, Inverted, Parameters) when (is_tuple(Channels) orelse Channels =:= undefined), (is_list(Type) orelse Type =:= undefined), is_boolean(Inverted), (is_tuple(Parameters) orelse Parameters =:= undefined) ->
        'GDInstructionOperands':'$init'(This, Scene, Game),
        init_fields(This),
        allbinary_java:rput({This, 'type_pGDInstruction'}, Type),
        case (((((("DialogueTree::KeyPressed" =:= Type) orelse ("DialogueTree::KeyReleased" =:= Type)) orelse ("KeyFromTextPressed" =:= Type)) orelse ("KeyFromTextReleased" =:= Type)) orelse ("AnyKeyPressed" =:= Type)) orelse ("AnyKeyReleased" =:= Type)) of
            true ->
            'GDGameInputProcessor':registerLetterInput(Scene);
            false -> ok
        end,
        erlang:put({This, 'inverted_pGDInstruction'}, Inverted),
        allbinary_java:took({This, 'channels_pGDInstruction'}, Channels),
        allbinary_java:took({This, 'parameters_pGDInstruction'}, Parameters).

isSubmitted(This, Layer) ->
        Submissions = (fun(Target_N68058) -> (erlang:get({Target_N68058, '$class'})):submissions(Target_N68058, Layer) end)('GDTextInputFocus':getInstance()),
        Submitted = (Submissions > erlang:get({This, 'seenSubmissions_pGDInstruction'})),
        erlang:put({This, 'seenSubmissions_pGDInstruction'}, Submissions),
        Submitted.

withDungeonObject(This, Name, Image, Binding) when (is_list(Name) orelse Name =:= undefined), (is_list(Image) orelse Image =:= undefined) ->
        (fun(Target_N68572) -> (erlang:get({Target_N68572, '$class'})):put(Target_N68572, Name, Image) end)(erlang:get({This, 'dungeonImages_pGDInstruction'})),
        (erlang:get({This, '$class'})):withNamedObject(This, Name, Binding);
withDungeonObject(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':withDungeonObject(This, Argument1, Argument2, Argument3).

withRecolorFrames(This, Names) when (is_tuple(Names) orelse Names =:= undefined) ->
        allbinary_java:took({This, 'recolorNames_pGDInstruction'}, Names),
        This;
withRecolorFrames(This, Argument1) ->
    'GDInstructionOperands':withRecolorFrames(This, Argument1).

% throws Exception
recolor(This, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69181'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69181'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69181', images}, {local, ?MODULE, 'N69181', names}]] end,
        try
        case (array:size(erlang:get({This, 'recolorImages_pGDInstruction'})) =:= 0) of
            true ->
            case (array:size(erlang:get({This, 'recolorNames_pGDInstruction'})) =:= 0) of
                true ->
                erlang:error({'IllegalStateException', allbinary_java:string_concat(["Missing Recolorizer frames ", erlang:get({erlang:get({Layer, gdObject}), name})])});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N69181', images}, array:new(array:size(erlang:get({This, 'recolorNames_pGDInstruction'})), {default, undefined})),
            lists:foreach(fun(I) ->
                allbinary_java:took({local, ?MODULE, 'N69181', names}, allbinary_java:handout_element({This, 'recolorNames_pGDInstruction'}, I)),
                case (array:size(erlang:get({local, ?MODULE, 'N69181', names})) =:= 0) of
                    true ->
                    erlang:error({'IllegalStateException', allbinary_java:string_concat(["Empty Recolorizer animation ", I])});
                    false -> ok
                end,
                OutWriterOld_N69546 = erlang:get({local, ?MODULE, 'N69181', images}),
            erlang:put({local, ?MODULE, 'N69181', images}, array:set(I, array:new(array:size(erlang:get({local, ?MODULE, 'N69181', names})), {default, undefined}), erlang:get({local, ?MODULE, 'N69181', images}))), allbinary_java:publish_array_update(OutWriterOld_N69546, erlang:get({local, ?MODULE, 'N69181', images}), {local, ?MODULE, 'N69181', images}),
                lists:foreach(fun(J) ->
                    OutWriterOld_N69618 = erlang:get({local, ?MODULE, 'N69181', images}),
            erlang:put({local, ?MODULE, 'N69181', images}, array:set(I, allbinary_java:rc_set(J, array:get(0, (fun(Target_N69661) -> (erlang:get({Target_N69661, '$class'})):worldImage(Target_N69661, allbinary_java:handout_element({local, ?MODULE, 'N69181', names}, J)) end)(erlang:get({This, state}))), array:get(I, erlang:get({local, ?MODULE, 'N69181', images}))), erlang:get({local, ?MODULE, 'N69181', images}))), allbinary_java:publish_array_update(OutWriterOld_N69618, erlang:get({local, ?MODULE, 'N69181', images}), {local, ?MODULE, 'N69181', images}), allbinary_java:publish_array_update(array:get(I, OutWriterOld_N69618), array:get(I, erlang:get({local, ?MODULE, 'N69181', images})), {'$element', {local, ?MODULE, 'N69181', images}, I})
                end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N69181', names})) - 1))
            end, allbinary_java:seq(0, array:size(erlang:get({This, 'recolorNames_pGDInstruction'})) - 1)),
            allbinary_java:took({This, 'recolorImages_pGDInstruction'}, allbinary_java:handout({local, ?MODULE, 'N69181', images}));
            false -> ok
        end,
        From = 'GDInstruction':tintColor((erlang:get({This, '$class'})):s(This, 2)),
        To = case (fun(Target_N69976) -> (erlang:get({Target_N69976, '$class'})):contains(Target_N69976, "RandomColor::") end)((erlang:get({This, '$class'})):p(This, 3)) of true -> (fun(Target_N70046) -> (erlang:get({Target_N70046, '$class'})):'Random'(Target_N70046, 16#ffffff) end)(erlang:get({This, util})); false -> 'GDInstruction':tintColor((erlang:get({This, '$class'})):s(This, 3)) end,
        allbinary_java:rput({Layer, recolorizer}, 'GDRecolorizer':new(allbinary_java:handout({Layer, recolorizer}), allbinary_java:handout({This, 'recolorImages_pGDInstruction'}), 'Rule':new(From, To, (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6))))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69181'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

withSliceSource(This, Name, Resource) when (is_list(Name) orelse Name =:= undefined), (is_list(Resource) orelse Resource =:= undefined) ->
        (fun(Target_N70311) -> (erlang:get({Target_N70311, '$class'})):put(Target_N70311, Name, Resource) end)(erlang:get({This, 'sliceImages_pGDInstruction'})),
        This;
withSliceSource(This, Argument1, Argument2) ->
    'GDInstructionOperands':withSliceSource(This, Argument1, Argument2).

% throws Exception
sliceObjects(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70430'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70430'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70430', pixels}, {local, ?MODULE, 'N70430', created}, {local, ?MODULE, 'N70430', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N70430', picked}, Picked),
        try
        Factory = (fun(Target_N70456) -> (erlang:get({Target_N70456, '$class'})):get(Target_N70456, (erlang:get({This, '$class'})):p(This, 2)) end)(erlang:get({This, 'namedObjects_pGDInstruction'})),
        case (Factory =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        case (fun(Target_N70597) -> (erlang:get({Target_N70597, '$class'})):isEmpty(Target_N70597) end)(erlang:get({This, selection})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Source = (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})),
        case ((Source =:= undefined) orelse (not (erlang:get({Source, '$class'})):isVisible(Source))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Path = (fun(Target_N70770) -> (erlang:get({Target_N70770, '$class'})):get(Target_N70770, erlang:get({erlang:get({Source, gdObject}), name})) end)(erlang:get({This, 'sliceImages_pGDInstruction'})),
        case ((Path =:= undefined) orelse (Path =:= "")) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Image = 'GDWorldImage':load(Path),
        Width = erlang:get({erlang:get({Source, gdObject}), width}),
        Height = erlang:get({erlang:get({Source, gdObject}), height}),
        Columns = erlang:max(1, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3))),
        Rows = erlang:max(1, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, case (fun(Target_N71194) -> (erlang:get({Target_N71194, '$class'})):isEmpty(Target_N71194) end)((erlang:get({This, '$class'})):p(This, 6)) of true -> 4; false -> 6 end))),
        Dx = erlang:max(1, erlang:round((float(Width) / float(Columns)))),
        Dy = erlang:max(1, erlang:round((float(Height) / float(Rows)))),
        erlang:put({local, ?MODULE, 'N70430', pixels}, array:new(((erlang:get({Image, '$class'})):getWidth(Image) * (erlang:get({Image, '$class'})):getHeight(Image)), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N71542 = (erlang:get({Image, '$class'})):getRGB(Image, allbinary_java:handout({local, ?MODULE, 'N70430', pixels}), 0, (erlang:get({Image, '$class'})):getWidth(Image), 0, 0, (erlang:get({Image, '$class'})):getWidth(Image), (erlang:get({Image, '$class'})):getHeight(Image)), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N71559 -> allbinary_java:out_array_back({local, ?MODULE, 'N70430', pixels}, OutArray_N71559) end, OutArrayCall_N71542 end,
        Surface = array:from_list([allbinary_java:rc_slot('GDWorldImage':new('MidpImage':createRGBImage(array:from_list([16#ffffffff]), 1, 1, true)))]),
        erlang:put({local, ?MODULE, 'N70430', created}, false),
        lists:foreach(fun(Y) ->
            H = erlang:min((((Height - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Dy),
            Scan = (allbinary_java:divide((((((Y + (H div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * (erlang:get({Image, '$class'})):getHeight(Image)), Height) * (erlang:get({Image, '$class'})):getWidth(Image)),
            lists:foreach(fun(X) ->
                try
                W = erlang:min((((Width - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Dx),
                Pixel = array:get((Scan + allbinary_java:divide((((((X + (W div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) * (erlang:get({Image, '$class'})):getWidth(Image)), Width)), erlang:get({local, ?MODULE, 'N70430', pixels})),
                case (((((Pixel) band 16#FFFFFFFF) bsr (24))) =:= 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                Part = (erlang:get({Factory, '$class'})):create(Factory, erlang:get({This, state}), ((fun(Target_N72287) -> (erlang:get({Target_N72287, '$class'})):'X'(Target_N72287) end)(erlang:get({Source, gdObject})) + X), ((fun(Target_N72324) -> (erlang:get({Target_N72324, '$class'})):'Y'(Target_N72324) end)(erlang:get({Source, gdObject})) + Y), allbinary_java:handout({erlang:get({Source, gdObject}), gdLayerName})),
                (fun(Target_N72402) -> (erlang:get({Target_N72402, '$class'})):updateSize(Target_N72402, W, H) end)(erlang:get({Part, gdObject})),
                (erlang:get({Part, '$class'})):updateSize(Part),
                allbinary_java:took({Part, worldImage}, Surface),
                allbinary_java:took({erlang:get({Part, gdObject}), basicColor}, (fun(Target_N72530) -> (erlang:get({Target_N72530, '$class'})):createTint(Target_N72530, Pixel) end)(erlang:get({This, util}))),
                (erlang:get({Part, '$class'})):setBasicColor(Part, allbinary_java:handout({erlang:get({Part, gdObject}), basicColor})),
                (fun(Target_N72612) -> (erlang:get({Target_N72612, '$class'})):add(Target_N72612, Source) end)(erlang:get({Part, linkedGDGameLayerList})),
                (fun(Target_N72651) -> (erlang:get({Target_N72651, '$class'})):add(Target_N72651, Part) end)(erlang:get({Source, linkedGDGameLayerList})),
                begin OutArrayCall_N72690 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N70430', picked}), Part), allbinary_java:out_array_back({local, ?MODULE, 'N70430', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N72690 end,
                erlang:put({local, ?MODULE, 'N70430', created}, true)
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, Width - 1, Dx))
        end, allbinary_java:seq(0, Height - 1, Dy)),
        erlang:get({local, ?MODULE, 'N70430', created})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70430'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
sliceObjects(This, Argument1) ->
    'GDInstructionOperands':sliceObjects(This, Argument1).

withNamedObject(This, Name, Binding) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N72974) -> (erlang:get({Target_N72974, '$class'})):put(Target_N72974, Name, Binding) end)(erlang:get({This, 'namedObjects_pGDInstruction'})),
        This;
withNamedObject(This, Argument1, Argument2) ->
    'GDInstructionOperands':withNamedObject(This, Argument1, Argument2).

withMaskAnchor(This, X, Y) when is_number(X), is_number(Y) ->
        erlang:put({This, 'maskAnchorX_pGDInstruction'}, X),
        erlang:put({This, 'maskAnchorY_pGDInstruction'}, Y),
        This;
withMaskAnchor(This, Argument1, Argument2) ->
    'GDInstructionOperands':withMaskAnchor(This, Argument1, Argument2).

withCreateSource(This, Context) when (is_tuple(Context) orelse Context =:= undefined) ->
        allbinary_java:took({This, 'createSource_pGDInstruction'}, Context),
        This;
withCreateSource(This, Argument1) ->
    'GDInstructionOperands':withCreateSource(This, Argument1).

withCollisionActionContext(This, Context, SecondOffset) when (is_tuple(Context) orelse Context =:= undefined), is_integer(SecondOffset) ->
        allbinary_java:took({This, 'collisionContext_pGDInstruction'}, Context),
        erlang:put({This, 'collisionActionOffset_pGDInstruction'}, SecondOffset),
        This;
withCollisionActionContext(This, Argument1, Argument2) ->
    'GDInstructionOperands':withCollisionActionContext(This, Argument1, Argument2).

withCollisionTargets(This, Node, Context) when is_integer(Node), (is_tuple(Context) orelse Context =:= undefined) ->
        erlang:put({This, 'targetCollision_pGDInstruction'}, Node),
        allbinary_java:took({This, 'collisionContext_pGDInstruction'}, Context),
        This;
withCollisionTargets(This, Argument1, Argument2) ->
    'GDInstructionOperands':withCollisionTargets(This, Argument1, Argument2).

withChoices(This, Name, Bounds) when (is_list(Name) orelse Name =:= undefined), (is_tuple(Bounds) orelse Bounds =:= undefined) ->
        allbinary_java:rput({This, 'choiceName_pGDInstruction'}, Name),
        allbinary_java:took({This, 'choiceBounds_pGDInstruction'}, Bounds),
        This;
withChoices(This, Argument1, Argument2) ->
    'GDInstructionOperands':withChoices(This, Argument1, Argument2).

withDrawingStyle(This) ->
        erlang:put({This, 'drawingStyle_pGDInstruction'}, true),
        This.

withSelectionBox(This, Binding, Color) when is_integer(Color) ->
        erlang:put({This, 'selectionBoxes_pGDInstruction'}, array:from_list([allbinary_java:rc_slot(Binding)])),
        erlang:put({This, 'boxColor_pGDInstruction'}, Color),
        This;
withSelectionBox(This, Argument1, Argument2) ->
    'GDInstructionOperands':withSelectionBox(This, Argument1, Argument2).

% throws Exception
gridCell(This) ->
        try
        Snap = (erlang:get({This, 'type_pGDInstruction'}) =:= "TileMapTools::SnapOnTile"),
        Remove = (erlang:get({This, 'type_pGDInstruction'}) =:= "TileMapTools::RemoveTileAtObject"),
        CursorIndex = case (Snap orelse Remove) of true -> 1; false -> 3 end,
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, CursorIndex), erlang:get({This, selection})),
        Maps = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, (((CursorIndex + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), Maps),
        case ((erlang:get({Maps, '$class'})):isEmpty(Maps) orelse (fun(Target_N74778) -> (erlang:get({Target_N74778, '$class'})):isEmpty(Target_N74778) end)(erlang:get({This, selection}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Map = (erlang:get({Maps, '$class'})):get(Maps, 0),
        Cursor = (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})),
        Cell = (fun(Target_N74948) -> (erlang:get({Target_N74948, '$class'})):at(Target_N74948, Map, Cursor) end)(erlang:get({Map, grid})),
        case Snap of
            true ->
            (fun(Target_N75348) -> (erlang:get({Target_N75348, '$class'})):snap(Target_N75348, Map, Cursor, Cell) end)(erlang:get({Map, grid}));
            false ->
            case Remove of
            true ->
            (fun(Target_N75284) -> (erlang:get({Target_N75284, '$class'})):set(Target_N75284, Map, Cell, (-1)) end)(erlang:get({Map, grid}));
            false ->
            case (erlang:get({This, 'type_pGDInstruction'}) =:= "TileMapTools::TileIdAtObject") of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((Cell >= 0) andalso (erlang:get({This, '$class'})):matches(This, (fun(Target_N75228) -> (erlang:get({Target_N75228, '$class'})):id(Target_N75228, Cell) end)(erlang:get({Map, grid})), 1))))});
            false ->
            (fun(Target_N75062) -> (erlang:get({Target_N75062, '$class'})):set(Target_N75062, Map, Cell, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, (fun(Target_N75118) -> (erlang:get({Target_N75118, '$class'})):id(Target_N75118, Cell) end)(erlang:get({Map, grid})), 1))) end)(erlang:get({Map, grid}))
        end
        end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

withMotionSetting(This, Initial) when is_number(Initial) ->
        erlang:put({This, 'initialMotionSetting_pGDInstruction'}, Initial),
        This;
withMotionSetting(This, Argument1) ->
    'GDInstructionOperands':withMotionSetting(This, Argument1).

withRoomView(This) ->
        erlang:put({This, 'roomView_pGDInstruction'}, true),
        This.

withFloodTiles(This, Tiles) ->
        erlang:put({This, 'floodTiles_pGDInstruction'}, array:from_list([allbinary_java:rc_slot(Tiles)])),
        This.

withBubbleText(This, Binding, Initial) when (is_list(Initial) orelse Initial =:= undefined) ->
        Count = array:size(erlang:get({This, 'bubbleText_pGDInstruction'})),
        erlang:put({local, ?MODULE, 'N75978', labels}, array:new((((Count + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        erlang:put({local, ?MODULE, 'N75978', initialValues}, array:new((((Count + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        allbinary_java:array_copy_into({local, ?MODULE, 'N75978', labels}, erlang:get({This, 'bubbleText_pGDInstruction'}), 0, erlang:get({local, ?MODULE, 'N75978', labels}), 0, Count),
        allbinary_java:array_copy_into({local, ?MODULE, 'N75978', initialValues}, erlang:get({This, 'bubbleInitial_pGDInstruction'}), 0, erlang:get({local, ?MODULE, 'N75978', initialValues}), 0, Count),
        OutWriterOld_N76304 = erlang:get({local, ?MODULE, 'N75978', labels}),
            erlang:put({local, ?MODULE, 'N75978', labels}, allbinary_java:rc_set(Count, Binding, erlang:get({local, ?MODULE, 'N75978', labels}))), allbinary_java:publish_array_update(OutWriterOld_N76304, erlang:get({local, ?MODULE, 'N75978', labels}), {local, ?MODULE, 'N75978', labels}),
        OutWriterOld_N76341 = erlang:get({local, ?MODULE, 'N75978', initialValues}),
            erlang:put({local, ?MODULE, 'N75978', initialValues}, allbinary_java:rc_set(Count, Initial, erlang:get({local, ?MODULE, 'N75978', initialValues}))), allbinary_java:publish_array_update(OutWriterOld_N76341, erlang:get({local, ?MODULE, 'N75978', initialValues}), {local, ?MODULE, 'N75978', initialValues}),
        allbinary_java:took({This, 'bubbleText_pGDInstruction'}, allbinary_java:handout({local, ?MODULE, 'N75978', labels})),
        allbinary_java:took({This, 'bubbleInitial_pGDInstruction'}, allbinary_java:handout({local, ?MODULE, 'N75978', initialValues})),
        This;
withBubbleText(This, Argument1, Argument2) ->
    'GDInstructionOperands':withBubbleText(This, Argument1, Argument2).

withBubbleColor(This, Background, Tag) when (is_list(Background) orelse Background =:= undefined), (is_list(Tag) orelse Tag =:= undefined) ->
        allbinary_java:rput({This, 'bubble_pGDInstruction'}, 'GDChatBubble':new(Background, Tag)),
        This;
withBubbleColor(This, Argument1, Argument2) ->
    'GDInstructionOperands':withBubbleColor(This, Argument1, Argument2).

% throws Exception
bubbleString(This, Index) when is_integer(Index) ->
        try
        case (Index >= array:size(erlang:get({This, 'bubbleText_pGDInstruction'}))) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        Label = array:get(Index, erlang:get({This, 'bubbleText_pGDInstruction'})),
        case ((fun(Target_N76773) -> (erlang:get({Target_N76773, '$class'})):size(Target_N76773) end)(erlang:get({Label, instances})) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N76650', layer}, (erlang:get({Label, '$class'})):create(Label, erlang:get({This, state}), 0, 0, (erlang:get({This, '$class'})):s(This, 5))),
            (fun(Target_N76900) -> (erlang:get({Target_N76900, '$class'})):setText(Target_N76900, array:get(Index, erlang:get({This, 'bubbleInitial_pGDInstruction'}))) end)(erlang:get({local, ?MODULE, 'N76650', layer}));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N76650', layer}, (fun(Target_N76967) -> (erlang:get({Target_N76967, '$class'})):get(Target_N76967, 0) end)(erlang:get({Label, instances}))),
        case (Index =:= 0) of
            true ->
            allbinary_java:rput({erlang:get({local, ?MODULE, 'N76650', layer}), chatBubble}, erlang:get({This, 'bubble_pGDInstruction'}));
            false ->
            (fun(Target_N77055) -> (erlang:get({Target_N77055, '$class'})):nameLayer(Target_N77055, erlang:get({local, ?MODULE, 'N76650', layer})) end)(erlang:get({This, 'bubble_pGDInstruction'})),
            (fun(Target_N77089) -> (erlang:get({Target_N77089, '$class'})):setX(Target_N77089, ((-erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N76650', layer}), gdObject}), width})) - 32)) end)(erlang:get({erlang:get({local, ?MODULE, 'N76650', layer}), gdObject})),
            (fun(Target_N77158) -> (erlang:get({Target_N77158, '$class'})):updatePosition(Target_N77158) end)(erlang:get({local, ?MODULE, 'N76650', layer}))
        end,
        (fun(Target_N77224) -> (erlang:get({Target_N77224, '$class'})):'Text'(Target_N77224) end)(erlang:get({local, ?MODULE, 'N76650', layer}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
bubbleString(This, Argument1) ->
    'GDInstructionOperands':bubbleString(This, Argument1).

withSatellite(This, Binding) ->
        (fun(Target_N77308) -> (erlang:get({Target_N77308, '$class'})):add(Target_N77308, Binding) end)(erlang:get({This, 'creationBindings_pGDInstruction'})),
        This.

withOrbit(This, Quantity, Speed, RadiusX, RadiusY, Spin, Offset, Depth, FillGap) when is_number(Quantity), is_number(Speed), is_number(RadiusX), is_number(RadiusY), is_number(Spin), is_number(Offset), is_number(Depth), is_boolean(FillGap) ->
        Defaults = 'Orbit':new(),
        allbinary_java:rput({Defaults, quantity}, Quantity),
        allbinary_java:rput({Defaults, speed}, Speed),
        allbinary_java:rput({Defaults, radiusX}, RadiusX),
        allbinary_java:rput({Defaults, radiusY}, RadiusY),
        allbinary_java:rput({Defaults, spin}, Spin),
        allbinary_java:rput({Defaults, angle}, Offset),
        allbinary_java:rput({Defaults, depth}, allbinary_java:d2i(Depth)),
        allbinary_java:rput({Defaults, fillGap}, FillGap),
        allbinary_java:rput({This, 'orbitDefaults_pGDInstruction'}, Defaults),
        This;
withOrbit(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'GDInstructionOperands':withOrbit(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

% throws Exception
orbit(This, Layer) ->
        case (not (fun(Target_N77972) -> (erlang:get({Target_N77972, '$class'})):containsKey(Target_N77972, Layer) end)(erlang:get({erlang:get({This, state}), orbits}))) of
            true ->
            (fun(Target_N78019) -> (erlang:get({Target_N78019, '$class'})):put(Target_N78019, Layer, 'HashMap':new()) end)(erlang:get({erlang:get({This, state}), orbits}));
            false -> ok
        end,
        Behaviors = (fun(Target_N78118) -> (erlang:get({Target_N78118, '$class'})):get(Target_N78118, Layer) end)(erlang:get({erlang:get({This, state}), orbits})),
        Name = (erlang:get({This, '$class'})):p(This, 1),
        case (not (erlang:get({Behaviors, '$class'})):containsKey(Behaviors, Name)) of
            true ->
            Defaults = erlang:get({This, 'orbitDefaults_pGDInstruction'}),
            Initial = 'Orbit':new(),
            allbinary_java:rput({Initial, quantity}, erlang:get({Defaults, quantity})),
            allbinary_java:rput({Initial, speed}, erlang:get({Defaults, speed})),
            allbinary_java:rput({Initial, radiusX}, erlang:get({Defaults, radiusX})),
            allbinary_java:rput({Initial, radiusY}, erlang:get({Defaults, radiusY})),
            allbinary_java:rput({Initial, spin}, erlang:get({Defaults, spin})),
            allbinary_java:rput({Initial, angle}, erlang:get({Defaults, angle})),
            allbinary_java:rput({Initial, depth}, erlang:get({Defaults, depth})),
            allbinary_java:rput({Initial, fillGap}, erlang:get({Defaults, fillGap})),
            (erlang:get({Behaviors, '$class'})):put(Behaviors, Name, Initial);
            false -> ok
        end,
        Orbit = (erlang:get({Behaviors, '$class'})):get(Behaviors, Name),
        begin
            Switch_N78845 = string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)),
            case lists:member(Switch_N78845, ["SetRadiusX"]) of true ->
                allbinary_java:rput({Orbit, radiusX}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({Orbit, radiusX}), 2)),
                ok; false ->
            case lists:member(Switch_N78845, ["SetRadiusY"]) of true ->
                allbinary_java:rput({Orbit, radiusY}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({Orbit, radiusY}), 2)),
                ok; false ->
            case lists:member(Switch_N78845, ["SetQuantity"]) of true ->
                allbinary_java:rput({Orbit, quantity}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({Orbit, quantity}), 2)),
                ok; false ->
            case lists:member(Switch_N78845, ["SetOrbitAngularSpeed"]) of true ->
                allbinary_java:rput({Orbit, speed}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({Orbit, speed}), 2)),
                ok; false ->
            case lists:member(Switch_N78845, ["SetSpiningSpeed"]) of true ->
                allbinary_java:rput({Orbit, spin}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({Orbit, spin}), 2)),
                ok; false ->
            case lists:member(Switch_N78845, ["AnimateOrbitingObjects"]) of true ->
                case (not (fun(Target_N79318) -> (erlang:get({Target_N79318, '$class'})):isEmpty(Target_N79318) end)(erlang:get({This, 'creationBindings_pGDInstruction'}))) of
                    true ->
                    (erlang:get({Orbit, '$class'})):animate(Orbit, erlang:get({This, state}), Layer, (fun(Target_N79382) -> (erlang:get({Target_N79382, '$class'})):get(Target_N79382, 0) end)(erlang:get({This, 'creationBindings_pGDInstruction'})), (fun(Target_N79408) -> (erlang:get({Target_N79408, '$class'})):'TimeDelta'(Target_N79408) end)(erlang:get({This, util})));
                    false -> ok
                end,
                ok; false ->
            begin
                erlang:error({'IllegalArgumentException', erlang:get({This, 'type_pGDInstruction'})}) end end end end end end end
        end.

withJoystick(This, Binding) ->
        (fun(Target_N79545) -> (erlang:get({Target_N79545, '$class'})):add(Target_N79545, Binding) end)(erlang:get({This, 'creationBindings_pGDInstruction'})),
        This.

withPoint(This, X, Y) when is_integer(X), is_integer(Y) ->
        allbinary_java:rput({This, pointOffsetX}, X),
        allbinary_java:rput({This, pointOffsetY}, Y),
        This;
withPoint(This, Argument1, Argument2) ->
    'GDInstructionOperands':withPoint(This, Argument1, Argument2).

withInstanceFilters(This, OutputNode, Inputs) when is_integer(OutputNode), (is_tuple(Inputs) orelse Inputs =:= undefined) ->
        case (OutputNode >= 0) of
            true ->
            erlang:put({This, 'resultNode_pGDInstruction'}, OutputNode);
            false -> ok
        end,
        case (array:size(erlang:get({This, instanceFilters})) =:= 0) of
            true ->
            allbinary_java:took({This, instanceFilters}, Inputs);
            false ->
            case (array:size(Inputs) > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N79803', combined}, array:new((((array:size(erlang:get({This, instanceFilters})) + array:size(Inputs)) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
            allbinary_java:array_copy_into({local, ?MODULE, 'N79803', combined}, erlang:get({This, instanceFilters}), 0, erlang:get({local, ?MODULE, 'N79803', combined}), 0, array:size(erlang:get({This, instanceFilters}))),
            allbinary_java:array_copy_into({local, ?MODULE, 'N79803', combined}, Inputs, 0, erlang:get({local, ?MODULE, 'N79803', combined}), array:size(erlang:get({This, instanceFilters})), array:size(Inputs)),
            allbinary_java:took({This, instanceFilters}, allbinary_java:handout({local, ?MODULE, 'N79803', combined}));
            false -> ok
        end
        end,
        This;
withInstanceFilters(This, Argument1, Argument2) ->
    'GDInstructionOperands':withInstanceFilters(This, Argument1, Argument2).

withPositionFilter(This, Target, Horizontal, Op, Threshold, Inverted) when (is_list(Target) orelse Target =:= undefined), is_boolean(Horizontal), (is_list(Op) orelse Op =:= undefined), (is_list(Threshold) orelse Threshold =:= undefined), is_boolean(Inverted) ->
        (erlang:get({This, '$class'})):addPositionFilter(This, Target, Horizontal, Op, Threshold, Inverted),
        This;
withPositionFilter(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDInstructionOperands':withPositionFilter(This, Argument1, Argument2, Argument3, Argument4, Argument5).

parameterCount(This) ->
        array:size(erlang:get({This, 'parameters_pGDInstruction'})).

p(This, Index) when is_integer(Index) ->
        try
        Value = case (Index < array:size(erlang:get({This, 'parameters_pGDInstruction'}))) of true -> array:get(Index, erlang:get({This, 'parameters_pGDInstruction'})); false -> "" end,
        case ((Value =:= "") andalso (Index < array:size(erlang:get({This, 'behaviorDefaults_pGDInstruction'})))) of
            true ->
            throw({'$return', array:get(Index, erlang:get({This, 'behaviorDefaults_pGDInstruction'}))});
            false -> ok
        end,
        Value
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
p(This, Argument1) ->
    'GDInstructionOperands':p(This, Argument1).

% throws Exception
n(This, Index) when is_integer(Index) ->
        (erlang:get({This, '$class'})):number(This, (erlang:get({This, '$class'})):p(This, Index));
n(This, Argument1) ->
    'GDInstructionOperands':n(This, Argument1).

% throws Exception
s(This, Index) when is_integer(Index) ->
        try
        Expression = (erlang:get({This, '$class'})):p(This, Index),
        case (((lists:prefix("ObjectVarToJSON(", Expression) orelse lists:prefix("this.gdUtil.ObjectVarToJSON(", Expression))) andalso lists:suffix(")", Expression)) of
            true ->
            Comma = allbinary_java:index_of(Expression, $,),
            case (Comma > 0) of
                true ->
                Source = (erlang:get({This, '$class'})):structurePath(This, string:slice(Expression, (allbinary_java:index_of(Expression, $() + 1), (Comma) - ((allbinary_java:index_of(Expression, $() + 1)))),
                erlang:put({local, ?MODULE, 'N80907', path}, (erlang:get({This, '$class'})):structurePath(This, string:slice(Expression, (((Comma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((((Comma + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                Layers = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, Source, Layers),
                case (erlang:get({Layers, '$class'})):isEmpty(Layers) of
                    true ->
                    throw({'$return', ""});
                    false -> ok
                end,
                AnyType = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, Layers), gdObject}),
                case (not (fun(Target_N81555) -> (erlang:get({Target_N81555, '$class'})):has(Target_N81555, AnyType, erlang:get({local, ?MODULE, 'N80907', path})) end)(erlang:get({This, variables}))) of
                    true ->
                    throw({'$return', ""});
                    false -> ok
                end,
                Wrapper = 'JSONArray':new(),
                (erlang:get({Wrapper, '$class'})):put(Wrapper, (erlang:get({This, '$class'})):storageJson(This, (fun(Target_N81688) -> (erlang:get({Target_N81688, '$class'})):get(Target_N81688, AnyType, erlang:get({local, ?MODULE, 'N80907', path})) end)(erlang:get({This, variables})))),
                Encoded = (erlang:get({Wrapper, '$class'})):toString(Wrapper),
                throw({'$return', string:slice(Encoded, 1, ((((string:length(Encoded) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (1))});
                false -> ok
            end;
            false -> ok
        end,
        case (((lists:prefix("GlobalVarToJSON(", Expression) orelse lists:prefix("this.gdUtil.GlobalVarToJSON(", Expression))) andalso lists:suffix(")", Expression)) of
            true ->
            erlang:put({local, ?MODULE, 'N80907', path}, (erlang:get({This, '$class'})):structurePath(This, string:slice(Expression, (allbinary_java:index_of(Expression, $() + 1), ((((string:length(Expression) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((allbinary_java:index_of(Expression, $() + 1))))),
            throw({'$return', case (fun(Target_N82060) -> (erlang:get({Target_N82060, '$class'})):has(Target_N82060, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N80907', path})) end)(erlang:get({This, variables})) of true -> 'GDInstructionOperands':stringValue((erlang:get({This, '$class'})):storageJson(This, (fun(Target_N82134) -> (erlang:get({Target_N82134, '$class'})):get(Target_N82134, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N80907', path})) end)(erlang:get({This, variables})))); false -> "" end});
            false -> ok
        end,
        (erlang:get({This, '$class'})):text(This, Expression)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
s(This, Argument1) ->
    'GDInstructionOperands':s(This, Argument1).

% throws Exception
executeAwaited(This, Continuation) when (is_tuple(Continuation) orelse Continuation =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N82270', continuation}, Continuation),
        begin erlang:erase({'$out_array', 'request', 7, 7}), erlang:put({'$out_array_taking', 'request', 7, 7}, true), OutArrayCall_N82281 = (fun(Target_N82281) -> (erlang:get({Target_N82281, '$class'})):request(Target_N82281, (erlang:get({This, '$class'})):s(This, 0), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), (erlang:get({This, '$class'})):p(This, 4), (erlang:get({This, '$class'})):p(This, 5), allbinary_java:handout({local, ?MODULE, 'N82270', continuation})) end)(erlang:get({This, state})), erlang:erase({'$out_array_taking', 'request', 7, 7}), case erlang:erase({'$out_array', 'request', 7, 7}) of undefined -> ok; OutArray_N82409 -> allbinary_java:out_array_back({local, ?MODULE, 'N82270', continuation}, OutArray_N82409), erlang:put({'$out_array', 'executeAwaited', 1, 1}, OutArray_N82409) end, OutArrayCall_N82281 end,
        true;
executeAwaited(This, Argument1) ->
    'GDInstructionOperands':executeAwaited(This, Argument1).

% throws Exception
execute(This) ->
        (erlang:get({This, '$class'})):execute(This, (-1), allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK'))).

% throws Exception
executeIndex(This, Index) when is_integer(Index) ->
        (erlang:get({This, '$class'})):execute(This, Index, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK')));
executeIndex(This, Argument1) ->
    'GDInstructionOperands':executeIndex(This, Argument1).

% throws Exception
executePicked(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        (erlang:get({This, '$class'})):execute(This, (-1), Picked);
executePicked(This, Argument1) ->
    'GDInstructionOperands':executePicked(This, Argument1).

% throws Exception
executeLinkSource(This, Picked, Slot) when (is_tuple(Picked) orelse Picked =:= undefined), is_integer(Slot) ->
        try
        case ((((Slot < 0) orelse (Slot >= array:size(Picked))) orelse (array:get(Slot, Picked) =:= undefined)) orelse (fun(Target_N82874) -> (erlang:get({Target_N82874, '$class'})):isDestroyed(Target_N82874) end)(array:get(Slot, Picked))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):execute(This, (-1), array:from_list([allbinary_java:rc_slot(array:get(Slot, Picked))]))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
executeLinkSource(This, Argument1, Argument2) ->
    'GDInstructionOperands':executeLinkSource(This, Argument1, Argument2).

% throws Exception
linkCreated(This, Created, Source) ->
        try
        case ((((Created =:= undefined) orelse (Source =:= undefined)) orelse (erlang:get({Created, '$class'})):isDestroyed(Created)) orelse (erlang:get({Source, '$class'})):isDestroyed(Source)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        'GDInstruction':link(Created, Source),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
scaleCreatedText(This, Created) when (is_tuple(Created) orelse Created =:= undefined) ->
        allbinary_java:took({This, context}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK'))),
        (fun(Target_N83360) -> (erlang:get({Target_N83360, '$class'})):clear(Target_N83360) end)(erlang:get({This, selection})),
        lists:foreach(fun(Layer) ->
            case ((Layer =/= undefined) andalso (not (erlang:get({Layer, '$class'})):isDestroyed(Layer))) of
                true ->
                (fun(Target_N83441) -> (erlang:get({Target_N83441, '$class'})):add(Target_N83441, Layer) end)(erlang:get({This, selection}));
                false -> ok
            end
        end, allbinary_java:for_each_list(Created)),
        erlang:put({This, selected}, 0),
        (fun Loop() -> case (erlang:get({This, selected}) < (fun(Target_N83592) -> (erlang:get({Target_N83592, '$class'})):size(Target_N83592) end)(erlang:get({This, selection}))) of true ->
            (erlang:get({This, '$class'})):change(This, (fun(Target_N83539) -> (erlang:get({Target_N83539, '$class'})):get(Target_N83539, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection}))),
            allbinary_java:rput({This, selected}, erlang:get({This, selected}) + 1),
            Loop();
        false -> ok end end)(),
        (not (fun(Target_N83662) -> (erlang:get({Target_N83662, '$class'})):isEmpty(Target_N83662) end)(erlang:get({This, selection})));
scaleCreatedText(This, Argument1) ->
    'GDInstructionOperands':scaleCreatedText(This, Argument1).

% throws Exception
executeExtension(This, Names, Objects, Ints, Longs, Floats) when (is_tuple(Names) orelse Names =:= undefined), (is_tuple(Objects) orelse Objects =:= undefined), (is_tuple(Ints) orelse Ints =:= undefined), (is_tuple(Longs) orelse Longs =:= undefined), (is_tuple(Floats) orelse Floats =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N83744'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N83744'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N83744', copy}]] end,
        try
        try
        (fun(Target_N83755) -> (erlang:get({Target_N83755, '$class'})):clear(Target_N83755) end)(erlang:get({This, arguments})),
        First = case ((array:size(Names) > 0) andalso (fun(Target_N83825) -> (erlang:get({Target_N83825, '$class'})):isEmpty(Target_N83825) end)(array:get(0, Names))) of true -> 1; false -> 0 end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "BuiltinAsync::ResolveAsyncEventsFunction") of
            true ->
            case ((((First =:= 1) andalso (Objects =/= undefined)) andalso (array:size(Objects) > 0)) andalso allbinary_java:instance_of(array:get(0, Objects), 'Runnable')) of
                true ->
                (fun(Target_N84021) -> (erlang:get({Target_N84021, '$class'})):run(Target_N84021) end)((array:get(0, Objects)));
                false -> ok
            end,
            throw({'$return', true});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            case (((Objects =/= undefined) andalso (I < array:size(Objects))) andalso (array:get(I, Objects) =/= undefined)) of
                true ->
                Argument = array:get(I, Objects),
                case ((erlang:get({This, 'type_pGDInstruction'}) =:= "CopyArgumentToVariable2") andalso (fun(Target_N84643) -> (erlang:get({Target_N84643, '$class'})):isArray(Target_N84643) end)(erlang:get({Argument, '$class'}))) of
                    true ->
                    Length = 'JavaArray':getLength(Argument),
                    allbinary_java:took({local, ?MODULE, 'N83744', copy}, 'JavaArray':newInstance((fun(Target_N84826) -> (erlang:get({Target_N84826, '$class'})):getComponentType(Target_N84826) end)(erlang:get({Argument, '$class'})), Length)),
                    allbinary_java:array_copy_into({local, ?MODULE, 'N83744', copy}, Argument, 0, erlang:get({local, ?MODULE, 'N83744', copy}), 0, Length),
                    (fun(Target_N84934) -> (erlang:get({Target_N84934, '$class'})):put(Target_N84934, array:get(I, Names), allbinary_java:handout({local, ?MODULE, 'N83744', copy})) end)(erlang:get({This, arguments}));
                    false ->
                    (fun(Target_N84676) -> (erlang:get({Target_N84676, '$class'})):put(Target_N84676, array:get(I, Names), Argument) end)(erlang:get({This, arguments}))
                end;
                false ->
                case ((Ints =/= undefined) andalso (I < array:size(Ints))) of
                true ->
                (fun(Target_N84485) -> (erlang:get({Target_N84485, '$class'})):put(Target_N84485, array:get(I, Names), array:get(I, Ints)) end)(erlang:get({This, arguments}));
                false ->
                case ((Floats =/= undefined) andalso (I < array:size(Floats))) of
                true ->
                (fun(Target_N84411) -> (erlang:get({Target_N84411, '$class'})):put(Target_N84411, array:get(I, Names), array:get(I, Floats)) end)(erlang:get({This, arguments}));
                false ->
                case ((Longs =/= undefined) andalso (I < array:size(Longs))) of
                true ->
                (fun(Target_N84337) -> (erlang:get({Target_N84337, '$class'})):put(Target_N84337, array:get(I, Names), array:get(I, Longs)) end)(erlang:get({This, arguments}));
                false -> ok
            end
            end
            end
            end
        end, allbinary_java:seq(First, array:size(Names) - 1)),
        (erlang:get({This, '$class'})):execute(This)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N83744'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
executeExtension(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDInstructionOperands':executeExtension(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
storagePicked(This, Client, Layers) when (is_tuple(Layers) orelse Layers =:= undefined) ->
        try
        allbinary_java:took({This, context}, Layers),
        try
            throw({'$return', (erlang:get({This, '$class'})):storage(This, Client)})
        after
            allbinary_java:took({This, context}, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK')))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
storagePicked(This, Argument1, Argument2) ->
    'GDInstructionOperands':storagePicked(This, Argument1, Argument2).

% throws Exception
storageExists(This, Client) ->
        (erlang:get({This, '$class'})):storagePicked(This, Client, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_PICK'))).

withSavedVariable(This, Name, Global) when (is_list(Name) orelse Name =:= undefined), is_boolean(Global) ->
        case (erlang:get({This, 'saveBindings_pGDInstruction'}) =:= erlang:get(allbinary_java:static_key('GDInstruction', 'NO_SAVE_BINDINGS'))) of
            true ->
            allbinary_java:rput({This, 'saveBindings_pGDInstruction'}, 'Definition':new());
            false -> ok
        end,
        (fun(Target_N85782) -> (erlang:get({Target_N85782, '$class'})):variable(Target_N85782, Name, Global) end)(erlang:get({This, 'saveBindings_pGDInstruction'})),
        This;
withSavedVariable(This, Argument1, Argument2) ->
    'GDInstructionOperands':withSavedVariable(This, Argument1, Argument2).

withSavedSprite(This, Name, Factory, Standard, Profiles) when (is_list(Name) orelse Name =:= undefined), is_boolean(Standard), (is_list(Profiles) orelse Profiles =:= undefined) ->
        case (erlang:get({This, 'saveBindings_pGDInstruction'}) =:= erlang:get(allbinary_java:static_key('GDInstruction', 'NO_SAVE_BINDINGS'))) of
            true ->
            allbinary_java:rput({This, 'saveBindings_pGDInstruction'}, 'Definition':new());
            false -> ok
        end,
        (fun(Target_N85991) -> (erlang:get({Target_N85991, '$class'})):anyType(Target_N85991, Name, Factory, Standard, Profiles) end)(erlang:get({This, 'saveBindings_pGDInstruction'})),
        This;
withSavedSprite(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDInstructionOperands':withSavedSprite(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
storage(This, Client) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N86170'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N86170'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N86170', current}, {local, ?MODULE, 'N86170', key}, {local, ?MODULE, 'N86170', serialized}]] end,
        try
        try
        case (("SaveState::CreateGameSaveStateInStorage" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("SaveState::RestoreGameSaveStateFromStorage" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            (fun(Target_N86246) -> (erlang:get({Target_N86246, '$class'})):run(Target_N86246, erlang:get({This, state}), erlang:get({This, scene}), erlang:get({This, game}), erlang:get({This, 'saveBindings_pGDInstruction'}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), ("SaveState::CreateGameSaveStateInStorage" =:= erlang:get({This, 'type_pGDInstruction'})), Client) end)(erlang:get({erlang:get({This, state}), saves})),
            throw({'$return', true});
            false -> ok
        end,
        case ("DeleteFichier" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            (fun(Target_N86439) -> (erlang:get({Target_N86439, '$class'})):deleteStorage(Target_N86439, (erlang:get({This, '$class'})):s(This, 0), Client) end)(erlang:get({This, state})),
            throw({'$return', true});
            false -> ok
        end,
        Cache = (erlang:get({This, 'type_pGDInstruction'}) =:= "LoadFile"),
        Record = (fun(Target_N86573) -> (erlang:get({Target_N86573, '$class'})):load(Target_N86573, (erlang:get({This, '$class'})):s(This, 0), Client, Cache) end)(erlang:get({This, state})),
        case ("GroupExists" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            erlang:put({local, ?MODULE, 'N86170', current}, Record),
            erlang:put({local, ?MODULE, 'N86170', key}, (erlang:get({This, '$class'})):s(This, 1)),
            (fun Loop() -> case (not (fun(Target_N87128) -> (erlang:get({Target_N87128, '$class'})):has(Target_N87128, allbinary_java:handout({local, ?MODULE, 'N86170', key})) end)(erlang:get({local, ?MODULE, 'N86170', current}))) of true ->
                Split = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N86170', key}), $/),
                case (Split < 0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                Group = string:slice(erlang:get({local, ?MODULE, 'N86170', key}), 0, (Split) - (0)),
                case ((not (fun(Target_N86932) -> (erlang:get({Target_N86932, '$class'})):has(Target_N86932, Group) end)(erlang:get({local, ?MODULE, 'N86170', current}))) orelse (not allbinary_java:instance_of((fun(Target_N86970) -> (erlang:get({Target_N86970, '$class'})):get(Target_N86970, Group) end)(erlang:get({local, ?MODULE, 'N86170', current})), 'JSONObject'))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N86170', current}, (fun(Target_N87040) -> (erlang:get({Target_N87040, '$class'})):getJSONObject(Target_N87040, Group) end)(erlang:get({local, ?MODULE, 'N86170', current}))),
                allbinary_java:took({local, ?MODULE, 'N86170', key}, string:slice(erlang:get({local, ?MODULE, 'N86170', key}), (((Split + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                Loop();
            false -> ok end end)(),
            throw({'$return', true});
            false -> ok
        end,
        case ("EcrireFichierExp" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            (fun(Target_N87205) -> (erlang:get({Target_N87205, '$class'})):storeValue(Target_N87205, (erlang:get({This, '$class'})):s(This, 0), Record, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):n(This, 2), Client) end)(erlang:get({This, state})),
            throw({'$return', true});
            false -> ok
        end,
        case ("EcrireFichierTxt" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            Text = (erlang:get({This, '$class'})):p(This, 2),
            erlang:put({local, ?MODULE, 'N86170', serialized}, undefined),
            case (((lists:prefix("ToJSON(", Text) orelse lists:prefix("this.gdUtil.ToJSON(", Text))) andalso lists:suffix(")", Text)) of
                true ->
                Path = (erlang:get({This, '$class'})):structurePath(This, string:slice(Text, (allbinary_java:index_of(Text, $() + 1), ((((string:length(Text) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - ((allbinary_java:index_of(Text, $() + 1)))),
                erlang:put({local, ?MODULE, 'N86170', serialized}, (fun(Target_N87701) -> (erlang:get({Target_N87701, '$class'})):toString(Target_N87701) end)((erlang:get({This, '$class'})):storageJson(This, (fun(Target_N87720) -> (erlang:get({Target_N87720, '$class'})):get(Target_N87720, (erlang:get({This, '$class'})):owner(This, Path), Path) end)(erlang:get({This, variables})))));
                false ->
                erlang:put({local, ?MODULE, 'N86170', serialized}, (erlang:get({This, '$class'})):s(This, 2))
            end,
            (fun(Target_N87783) -> (erlang:get({Target_N87783, '$class'})):storeValue(Target_N87783, (erlang:get({This, '$class'})):s(This, 0), Record, (erlang:get({This, '$class'})):s(This, 1), erlang:get({local, ?MODULE, 'N86170', serialized}), Client) end)(erlang:get({This, state})),
            throw({'$return', true});
            false -> ok
        end,
        (Cache orelse (erlang:get({This, '$class'})):readNumber(This, Record, (erlang:get({This, '$class'})):s(This, 1)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N86170'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
storageJson(This, Value) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N87990'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N87990'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N87990', fields}, {local, ?MODULE, 'N87990', fields}]] end,
        try
        try
        case (Value =:= undefined) of
            true ->
            throw({'$return', 0});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'Map') of
            true ->
            erlang:put({local, ?MODULE, 'N87990', fields}, 'JSONObject':new()),
            lists:foreach(fun(Entry) ->
                (fun(Target_N88118) -> (erlang:get({Target_N88118, '$class'})):put(Target_N88118, (fun(Target_N88135) -> (erlang:get({Target_N88135, '$class'})):toString(Target_N88135) end)((erlang:get({Entry, '$class'})):getKey(Entry)), (erlang:get({This, '$class'})):storageJson(This, (erlang:get({Entry, '$class'})):getValue(Entry))) end)(erlang:get({local, ?MODULE, 'N87990', fields}))
            end, allbinary_java:for_each_list((erlang:get({(Value), '$class'})):entrySet((Value)))),
            throw({'$return', erlang:get({local, ?MODULE, 'N87990', fields})});
            false -> ok
        end,
        case (fun(Target_N88301) -> (erlang:get({Target_N88301, '$class'})):isArray(Target_N88301) end)(erlang:get({Value, '$class'})) of
            true ->
            Items = 'JSONArray':new(),
            lists:foreach(fun(Index) ->
                (erlang:get({Items, '$class'})):put(Items, (erlang:get({This, '$class'})):storageJson(This, 'JavaArray':get(Value, Index)))
            end, allbinary_java:seq(0, 'JavaArray':getLength(Value) - 1)),
            throw({'$return', Items});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'GDStructure') of
            true ->
            erlang:put({local, ?MODULE, 'N87990', fields}, 'JSONObject':new()),
            lists:foreach(fun(Field) ->
                try
                Key = (erlang:get({Field, '$class'})):getName(Field),
                case ((((not 'Modifier':isPublic((erlang:get({Field, '$class'})):getModifiers(Field))) orelse 'Modifier':isStatic((erlang:get({Field, '$class'})):getModifiers(Field))) orelse (erlang:get({Field, '$class'})):isSynthetic(Field)) orelse ((lists:suffix("Index", Key) andalso (fun(Target_N88826) -> (erlang:get({Target_N88826, '$class'})):has(Target_N88826, Value, string:slice(Key, 0, ((((string:length(Key) - 5) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0))) end)(erlang:get({This, variables}))))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case ((not lists:suffix("JSONObject", Key)) andalso (not lists:suffix("JSONArray", Key))) of
                    true ->
                    (fun(Target_N88990) -> (erlang:get({Target_N88990, '$class'})):put(Target_N88990, Key, (erlang:get({This, '$class'})):storageJson(This, (erlang:get({Field, '$class'})):get(Field, Value))) end)(erlang:get({local, ?MODULE, 'N87990', fields}));
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list((fun(Target_N89064) -> (erlang:get({Target_N89064, '$class'})):getDeclaredFields(Target_N89064) end)(erlang:get({Value, '$class'})))),
            lists:foreach(fun(Member) ->
                case (not (fun(Target_N89134) -> (erlang:get({Target_N89134, '$class'})):has(Target_N89134, Member) end)(erlang:get({local, ?MODULE, 'N87990', fields}))) of
                    true ->
                    (fun(Target_N89170) -> (erlang:get({Target_N89170, '$class'})):put(Target_N89170, Member, (erlang:get({This, '$class'})):storageJson(This, (fun(Target_N89207) -> (erlang:get({Target_N89207, '$class'})):get(Target_N89207, Value, Member) end)(erlang:get({This, variables})))) end)(erlang:get({local, ?MODULE, 'N87990', fields}));
                    false -> ok
                end
            end, allbinary_java:for_each_list((fun(Target_N89255) -> (erlang:get({Target_N89255, '$class'})):structureKeys(Target_N89255, Value, array:new(0, {default, undefined})) end)(erlang:get({This, variables})))),
            throw({'$return', erlang:get({local, ?MODULE, 'N87990', fields})});
            false -> ok
        end,
        Value
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N87990'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
readNumber(This, Record, Path) when (is_list(Path) orelse Path =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N89426'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N89426'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N89426', current}, {local, ?MODULE, 'N89426', key}, {local, ?MODULE, 'N89426', number}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N89426', current}, Record),
        erlang:put({local, ?MODULE, 'N89426', key}, Path),
        (fun Loop() -> case (not (fun(Target_N89873) -> (erlang:get({Target_N89873, '$class'})):has(Target_N89873, allbinary_java:handout({local, ?MODULE, 'N89426', key})) end)(erlang:get({local, ?MODULE, 'N89426', current}))) of true ->
            Slash = allbinary_java:index_of(erlang:get({local, ?MODULE, 'N89426', key}), $/),
            case (Slash < 0) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Segment = string:slice(erlang:get({local, ?MODULE, 'N89426', key}), 0, (Slash) - (0)),
            case ((not (fun(Target_N89677) -> (erlang:get({Target_N89677, '$class'})):has(Target_N89677, Segment) end)(erlang:get({local, ?MODULE, 'N89426', current}))) orelse (not allbinary_java:instance_of((fun(Target_N89715) -> (erlang:get({Target_N89715, '$class'})):get(Target_N89715, Segment) end)(erlang:get({local, ?MODULE, 'N89426', current})), 'JSONObject'))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N89426', current}, (fun(Target_N89785) -> (erlang:get({Target_N89785, '$class'})):getJSONObject(Target_N89785, Segment) end)(erlang:get({local, ?MODULE, 'N89426', current}))),
            allbinary_java:took({local, ?MODULE, 'N89426', key}, string:slice(erlang:get({local, ?MODULE, 'N89426', key}), (((Slash + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            Loop();
        false -> ok end end)(),
        case allbinary_java:instance_of((fun(Target_N89912) -> (erlang:get({Target_N89912, '$class'})):get(Target_N89912, allbinary_java:handout({local, ?MODULE, 'N89426', key})) end)(erlang:get({local, ?MODULE, 'N89426', current})), 'JSONObject') of
            true ->
            erlang:put({local, ?MODULE, 'N89426', current}, (fun(Target_N89968) -> (erlang:get({Target_N89968, '$class'})):getJSONObject(Target_N89968, allbinary_java:handout({local, ?MODULE, 'N89426', key})) end)(erlang:get({local, ?MODULE, 'N89426', current}))),
            erlang:put({local, ?MODULE, 'N89426', key}, "value"),
            case (not (fun(Target_N90025) -> (erlang:get({Target_N90025, '$class'})):has(Target_N90025, allbinary_java:handout({local, ?MODULE, 'N89426', key})) end)(erlang:get({local, ?MODULE, 'N89426', current}))) of
                true ->
                throw({'$return', false});
                false -> ok
            end;
            false -> ok
        end,
        Value = (fun(Target_N90090) -> (erlang:get({Target_N90090, '$class'})):get(Target_N90090, allbinary_java:handout({local, ?MODULE, 'N89426', key})) end)(erlang:get({local, ?MODULE, 'N89426', current})),
        case (("ReadStringFromStorage" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("LireFichierTxt" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            (fun(Target_N90201) -> (erlang:get({Target_N90201, '$class'})):set(Target_N90201, (erlang:get({This, '$class'})):owner(This, (erlang:get({This, '$class'})):p(This, 3)), (erlang:get({This, '$class'})):p(This, 3), Value) end)(erlang:get({This, variables})),
            throw({'$return', true});
            false -> ok
        end,
        case ((not allbinary_java:instance_of(Value, 'Number')) andalso (not allbinary_java:instance_of(Value, 'String'))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N89426', number}, 0.0),
        try
            erlang:put({local, ?MODULE, 'N89426', number}, 'Double':parseDouble(Value))
        catch Class_N90413:Exception_N90413:Stack_N90413 when Exception_N90413 =/= '$break', Exception_N90413 =/= '$continue', (not is_tuple(Exception_N90413) orelse (element(1, Exception_N90413) =/= '$return' andalso element(1, Exception_N90413) =/= '$break' andalso element(1, Exception_N90413) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N90413, [['NumberFormatException']]) of
            1 -> Invalid = Exception_N90413,
            throw({'$return', false});
            _ -> erlang:raise(Class_N90413, Exception_N90413, Stack_N90413) end
        end,
        case ('Double':isNaN(erlang:get({local, ?MODULE, 'N89426', number})) orelse 'Double':isInfinite(erlang:get({local, ?MODULE, 'N89426', number}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N90603) -> (erlang:get({Target_N90603, '$class'})):set(Target_N90603, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 3), erlang:get({local, ?MODULE, 'N89426', number})) end)(erlang:get({This, variables})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N89426'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
readNumber(This, Argument1, Argument2) ->
    'GDInstructionOperands':readNumber(This, Argument1, Argument2).

copyValue(Source) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N90744'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N90744'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N90744', copy}, {local, ?MODULE, 'N90744', child}, {local, ?MODULE, 'N90744', copy}, {local, ?MODULE, 'N90744', child}]] end,
        try
        try
        case allbinary_java:instance_of(Source, 'Map') of
            true ->
            Result = 'HashMap':new(),
            Values = Source,
            lists:foreach(fun(Key) ->
                (erlang:get({Result, '$class'})):put(Result, Key, 'GDInstruction':copyValue((erlang:get({Values, '$class'})):get(Values, Key)))
            end, allbinary_java:for_each_list((erlang:get({Values, '$class'})):keySet(Values))),
            throw({'$return', Result});
            false -> ok
        end,
        case allbinary_java:instance_of(Source, 'ArrayList') of
            true ->
            erlang:put({local, ?MODULE, 'N90744', copy}, 'ArrayList':new()),
            lists:foreach(fun(Item_N91163) -> erlang:put({local, ?MODULE, 'N90744', child}, Item_N91163),
                (fun(Target_N91174) -> (erlang:get({Target_N91174, '$class'})):add(Target_N91174, 'GDInstruction':copyValue(allbinary_java:handout({local, ?MODULE, 'N90744', child}))) end)(erlang:get({local, ?MODULE, 'N90744', copy}))
            end, allbinary_java:for_each_list(Source)),
            throw({'$return', allbinary_java:handout({local, ?MODULE, 'N90744', copy})});
            false -> ok
        end,
        case (fun(Target_N91298) -> (erlang:get({Target_N91298, '$class'})):isArray(Target_N91298) end)(erlang:get({Source, '$class'})) of
            true ->
            Length = 'JavaArray':getLength(Source),
            Component = (fun(Target_N91402) -> (erlang:get({Target_N91402, '$class'})):getComponentType(Target_N91402) end)(erlang:get({Source, '$class'})),
            allbinary_java:took({local, ?MODULE, 'N90744', copy}, 'JavaArray':newInstance(Component, Length)),
            case 'Class':isPrimitive(Component) of
                true ->
                allbinary_java:array_copy_into({local, ?MODULE, 'N90744', copy}, Source, 0, erlang:get({local, ?MODULE, 'N90744', copy}), 0, Length);
                false ->
                lists:foreach(fun(I) ->
                    allbinary_java:took({local, ?MODULE, 'N90744', child}, 'JavaArray':get(Source, I)),
                    case (erlang:get({local, ?MODULE, 'N90744', child}) =/= undefined) of
                        true ->
                        allbinary_java:array_changed({local, ?MODULE, 'N90744', copy}, 'JavaArray':set(erlang:get({local, ?MODULE, 'N90744', copy}), I, 'GDInstruction':copyValue(allbinary_java:handout({local, ?MODULE, 'N90744', child}))));
                        false -> ok
                    end
                end, allbinary_java:seq(0, Length - 1))
            end,
            throw({'$return', allbinary_java:handout({local, ?MODULE, 'N90744', copy})});
            false -> ok
        end,
        Source
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N90744'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
copyToArgument(This, Argument, Source) when (is_list(Argument) orelse Argument =:= undefined), (is_list(Source) orelse Source =:= undefined) ->
        try
        allbinary_java:took({local, ?MODULE, 'N91922', target}, (fun(Target_N91948) -> (erlang:get({Target_N91948, '$class'})):get(Target_N91948, 'GDInstructionOperands':unquote(Argument)) end)(erlang:get({This, arguments}))),
        case (erlang:get({local, ?MODULE, 'N91922', target}) =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Owner = case (erlang:get({This, 'type_pGDInstruction'}) =:= "CopyVariableToArgument") of true -> erlang:get({This, scene}); false -> (erlang:get({This, '$class'})):owner(This, Source) end,
        case (not (fun(Target_N92152) -> (erlang:get({Target_N92152, '$class'})):has(Target_N92152, Owner, Source) end)(erlang:get({This, variables}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Copy = 'GDInstruction':copyValue((fun(Target_N92242) -> (erlang:get({Target_N92242, '$class'})):get(Target_N92242, Owner, Source) end)(erlang:get({This, variables}))),
        case allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N91922', target}), 'String') of
            true ->
            Path = allbinary_java:handout({local, ?MODULE, 'N91922', target}),
            (fun(Target_N92383) -> (erlang:get({Target_N92383, '$class'})):set(Target_N92383, (erlang:get({This, '$class'})):owner(This, Path), Path, Copy) end)(erlang:get({This, variables})),
            throw({'$return', true});
            false -> ok
        end,
        case (allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N91922', target}), 'Map') andalso allbinary_java:instance_of(Copy, 'Map')) of
            true ->
            erlang:put({local, ?MODULE, 'N91922', destination}, allbinary_java:handout({local, ?MODULE, 'N91922', target})),
            (fun(Target_N92607) -> (erlang:get({Target_N92607, '$class'})):clear(Target_N92607) end)(erlang:get({local, ?MODULE, 'N91922', destination})),
            (fun(Target_N92627) -> (erlang:get({Target_N92627, '$class'})):putAll(Target_N92627, Copy) end)(erlang:get({local, ?MODULE, 'N91922', destination})),
            throw({'$return', true});
            false -> ok
        end,
        case (allbinary_java:instance_of(erlang:get({local, ?MODULE, 'N91922', target}), 'ArrayList') andalso allbinary_java:instance_of(Copy, 'ArrayList')) of
            true ->
            erlang:put({local, ?MODULE, 'N91922', destination}, allbinary_java:handout({local, ?MODULE, 'N91922', target})),
            (fun(Target_N92819) -> (erlang:get({Target_N92819, '$class'})):clear(Target_N92819) end)(erlang:get({local, ?MODULE, 'N91922', destination})),
            (fun(Target_N92839) -> (erlang:get({Target_N92839, '$class'})):addAll(Target_N92839, Copy) end)(erlang:get({local, ?MODULE, 'N91922', destination})),
            throw({'$return', true});
            false -> ok
        end,
        case (((erlang:get({erlang:get({local, ?MODULE, 'N91922', target}), '$class'}) =:= erlang:get({Copy, '$class'})) andalso (fun(Target_N92944) -> (erlang:get({Target_N92944, '$class'})):isArray(Target_N92944) end)(erlang:get({erlang:get({local, ?MODULE, 'N91922', target}), '$class'}))) andalso ('JavaArray':getLength(allbinary_java:handout({local, ?MODULE, 'N91922', target})) =:= 'JavaArray':getLength(Copy))) of
            true ->
            allbinary_java:array_copy_into({local, ?MODULE, 'N91922', target}, Copy, 0, erlang:get({local, ?MODULE, 'N91922', target}), 0, 'JavaArray':getLength(Copy)),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
copyToArgument(This, Argument1, Argument2) ->
    'GDInstructionOperands':copyToArgument(This, Argument1, Argument2).

% throws Exception
adjusted(This, Original) when is_number(Original) ->
        (erlang:get({This, '$class'})):adjusted(This, Original, 2);
adjusted(This, Argument1) ->
    'GDInstructionOperands':adjusted(This, Argument1).

% throws Exception
adjusted(This, Original, Operator) when is_number(Original), is_integer(Operator) ->
        try
        Delta = (erlang:get({This, '$class'})):n(This, (((Operator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        begin
            Switch_N93381 = (erlang:get({This, '$class'})):p(This, Operator),
            case lists:member(Switch_N93381, ["+"]) of true ->
                throw({'$return', (Original + Delta)}); false ->
            case lists:member(Switch_N93381, ["-"]) of true ->
                throw({'$return', (Original - Delta)}); false ->
            case lists:member(Switch_N93381, ["*"]) of true ->
                throw({'$return', (Original * Delta)}); false ->
            case lists:member(Switch_N93381, ["/"]) of true ->
                throw({'$return', case (Delta == 0.0) of true -> Original; false -> (Original / Delta) end}); false ->
            case lists:member(Switch_N93381, ["="]) of true ->
                throw({'$return', Delta}); false ->
            begin
                erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Audio operator ", (erlang:get({This, '$class'})):p(This, Operator)])}) end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
adjusted(This, Argument1, Argument2) ->
    'GDInstructionOperands':adjusted(This, Argument1, Argument2).

% throws Exception
adjustAudioChannel(This) ->
        try
        Index = allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)),
        Channel = (fun(Target_N93844) -> (erlang:get({Target_N93844, '$class'})):get(Target_N93844, Index) end)((case ((("ModPlayingOffsetSoundChannel" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("SetSoundChannelPitch" =:= erlang:get({This, 'type_pGDInstruction'}))) orelse ("SetSoundChannelVolume" =:= erlang:get({This, 'type_pGDInstruction'}))) of true -> allbinary_java:handout({erlang:get({This, game}), soundChannels}); false -> allbinary_java:handout({erlang:get({This, game}), musicChannels}) end)),
        case (Channel =:= undefined) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (("ModPitchMusicChannel" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("SetSoundChannelPitch" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            'GDGlobals':applyPitch(erlang:get({Channel, player}), (erlang:get({This, '$class'})):adjusted(This, 'GDGlobals':pitch(Channel)));
            false ->
            case lists:prefix("ModPlayingOffset", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            Position = (erlang:get({This, '$class'})):adjusted(This, ((fun(Target_N94583) -> (erlang:get({Target_N94583, '$class'})):getMediaTime(Target_N94583) end)(erlang:get({Channel, player})) / 1000000.0)),
            (fun(Target_N94629) -> (erlang:get({Target_N94629, '$class'})):setMediaTime(Target_N94629, trunc(((erlang:max(0, Position) * 1000000)))) end)(erlang:get({Channel, player}));
            false ->
            Music = Channel,
            Volume = erlang:max(0, erlang:min(100, (erlang:get({This, '$class'})):adjusted(This, (erlang:get({Music, volume}) + erlang:get({Music, volumeFraction}))))),
            Rounded = trunc(erlang:round(Volume)),
            case (Rounded =/= erlang:get({Music, volume})) of
                true ->
                (erlang:get({Music, '$class'})):setVolume(Music, Rounded);
                false -> ok
            end,
            allbinary_java:rput({Music, volume}, Rounded),
            allbinary_java:rput({Music, volumeFraction}, (Volume - float(Rounded)))
        end
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
flag(This, Current) when is_boolean(Current) ->
        case ("Toggle" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (not Current); false -> (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true") end;
flag(This, Argument1) ->
    'GDInstructionOperands':flag(This, Argument1).

% throws Exception
toggle(This, Owner, Path) when (is_list(Path) orelse Path =:= undefined) ->
        (fun(Target_N95003) -> (erlang:get({Target_N95003, '$class'})):set(Target_N95003, Owner, Path, (not (erlang:get({true, '$class'})):equals(true, (fun(Target_N95068) -> (erlang:get({Target_N95068, '$class'})):get(Target_N95068, Owner, Path) end)(erlang:get({This, variables}))))) end)(erlang:get({This, variables}));
toggle(This, Argument1, Argument2) ->
    'GDInstructionOperands':toggle(This, Argument1, Argument2).

% throws Exception
matches(This, Left, Op) when is_number(Left), is_integer(Op) ->
        'GDInstructionOperands':compare(Left, (erlang:get({This, '$class'})):p(This, Op), (erlang:get({This, '$class'})):n(This, ((allbinary_java:string_concat([Op, 1]) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
matches(This, Argument1, Argument2) ->
    'GDInstructionOperands':matches(This, Argument1, Argument2).

% throws Exception
readStructure(This, Destination, Source) ->
        lists:foreach(fun(Key) ->
            try
            Child = Key,
            Value = (erlang:get({Source, '$class'})):get(Source, Child),
            case (allbinary_java:instance_of(Value, 'JSONObject') andalso (fun(Target_N95509) -> (erlang:get({Target_N95509, '$class'})):has(Target_N95509, Destination, Child) end)(erlang:get({This, variables}))) of
                true ->
                Nested = (fun(Target_N95571) -> (erlang:get({Target_N95571, '$class'})):get(Target_N95571, Destination, Child) end)(erlang:get({This, variables})),
                case (((not allbinary_java:instance_of(Nested, 'String')) andalso (not allbinary_java:instance_of(Nested, 'Number'))) andalso (not allbinary_java:instance_of(Nested, 'Boolean'))) of
                    true ->
                    (erlang:get({This, '$class'})):readStructure(This, Nested, Value),
                    throw('$continue');
                    false -> ok
                end;
                false -> ok
            end,
            (fun(Target_N95788) -> (erlang:get({Target_N95788, '$class'})):set(Target_N95788, Destination, Child, (erlang:get({This, '$class'})):jsonValue(This, Value)) end)(erlang:get({This, variables}))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list((erlang:get({Source, '$class'})):keysAsArray(Source))).

% throws Exception
jsonValue(This, Item) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N95977'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N95977'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N95977', values}]] end,
        try
        try
        case (Item =:= erlang:get(allbinary_java:static_key('JSONObject', 'NULL'))) of
            true ->
            throw({'$return', ""});
            false -> ok
        end,
        case allbinary_java:instance_of(Item, 'JSONObject') of
            true ->
            Structure = 'HashMap':new(),
            (erlang:get({This, '$class'})):readStructure(This, Structure, Item),
            throw({'$return', Structure});
            false -> ok
        end,
        case allbinary_java:instance_of(Item, 'JSONArray') of
            true ->
            Array = Item,
            erlang:put({local, ?MODULE, 'N95977', values}, array:new((erlang:get({Array, '$class'})):length(Array), {default, undefined})),
            lists:foreach(fun(I) ->
                erlang:put({local, ?MODULE, 'N95977', values}, allbinary_java:rc_set(I, (erlang:get({This, '$class'})):jsonValue(This, (erlang:get({Array, '$class'})):get(Array, I)), erlang:get({local, ?MODULE, 'N95977', values})))
            end, allbinary_java:seq(0, (erlang:get({Array, '$class'})):length(Array) - 1)),
            throw({'$return', allbinary_java:handout({local, ?MODULE, 'N95977', values})});
            false -> ok
        end,
        Item
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N95977'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
followGroup(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N96584'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N96584'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N96584', left}, {local, ?MODULE, 'N96584', top}, {local, ?MODULE, 'N96584', right}, {local, ?MODULE, 'N96584', bottom}]] end,
        try
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        case (fun(Target_N96642) -> (erlang:get({Target_N96642, '$class'})):isEmpty(Target_N96642) end)(erlang:get({This, selection})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        LayerName = allbinary_java:handout({erlang:get({(fun(Target_N96709) -> (erlang:get({Target_N96709, '$class'})):get(Target_N96709, 0) end)(erlang:get({This, selection})), gdObject}), gdLayerName}),
        erlang:put({local, ?MODULE, 'N96584', left}, 'Double':'POSITIVE_INFINITY'()),
        erlang:put({local, ?MODULE, 'N96584', top}, 'Double':'POSITIVE_INFINITY'()),
        erlang:put({local, ?MODULE, 'N96584', right}, 'Double':'NEGATIVE_INFINITY'()),
        erlang:put({local, ?MODULE, 'N96584', bottom}, 'Double':'NEGATIVE_INFINITY'()),
        lists:foreach(fun(Layer) ->
            try
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            AnyType = allbinary_java:handout({Layer, gdObject}),
            erlang:put({local, ?MODULE, 'N96584', left}, erlang:min(erlang:get({local, ?MODULE, 'N96584', left}), 'GDInstructionOperands':property(AnyType, "BoundingBoxLeft"))),
            erlang:put({local, ?MODULE, 'N96584', top}, erlang:min(erlang:get({local, ?MODULE, 'N96584', top}), 'GDInstructionOperands':property(AnyType, "BoundingBoxTop"))),
            erlang:put({local, ?MODULE, 'N96584', right}, erlang:max(erlang:get({local, ?MODULE, 'N96584', right}), 'GDInstructionOperands':property(AnyType, "BoundingBoxRight"))),
            erlang:put({local, ?MODULE, 'N96584', bottom}, erlang:max(erlang:get({local, ?MODULE, 'N96584', bottom}), 'GDInstructionOperands':property(AnyType, "BoundingBoxBottom")))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        case (not 'Double':isFinite(erlang:get({local, ?MODULE, 'N96584', left}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Width = ((erlang:get({local, ?MODULE, 'N96584', right}) - erlang:get({local, ?MODULE, 'N96584', left})) + (2.0 * (erlang:get({This, '$class'})):n(This, 2))),
        Height = ((erlang:get({local, ?MODULE, 'N96584', bottom}) - erlang:get({local, ?MODULE, 'N96584', top})) + (2.0 * (erlang:get({This, '$class'})):n(This, 3))),
        Wrapper = (erlang:get({This, 'type_pGDInstruction'}) =:= "FollowObjectsWithCamera::FollowObjectsWithCamera"),
        Maximum = (erlang:get({This, '$class'})):n(This, case Wrapper of true -> 5; false -> 4 end),
        Speed = (erlang:get({This, '$class'})):n(This, case Wrapper of true -> 8; false -> 5 end),
        Ratio = case (Speed > 0.0) of true -> Speed; false -> 0.05 end,
        ScreenWidth = (fun(Target_N97823) -> (erlang:get({Target_N97823, '$class'})):'SceneWindowWidth'(Target_N97823) end)(erlang:get({This, util})),
        ScreenHeight = (fun(Target_N97872) -> (erlang:get({Target_N97872, '$class'})):'SceneWindowHeight'(Target_N97872) end)(erlang:get({This, util})),
        TargetZoom = erlang:min(case (Maximum == 0.0) of true -> 1; false -> Maximum end, erlang:min(allbinary_java:divide(ScreenWidth, erlang:max(1, Width)), allbinary_java:divide(ScreenHeight, erlang:max(1, Height)))),
        (fun(Target_N98095) -> (erlang:get({Target_N98095, '$class'})):set(Target_N98095, erlang:get({This, scene}), "__FollowObjects.CameraWidth", Width) end)(erlang:get({This, variables})),
        (fun(Target_N98144) -> (erlang:get({Target_N98144, '$class'})):set(Target_N98144, erlang:get({This, scene}), "__FollowObjects.CameraHeight", Height) end)(erlang:get({This, variables})),
        (fun(Target_N98193) -> (erlang:get({Target_N98193, '$class'})):set(Target_N98193, erlang:get({This, scene}), "__FollowObjects.CameraZoom", TargetZoom) end)(erlang:get({This, variables})),
        (fun(Target_N98242) -> (erlang:get({Target_N98242, '$class'})):easeView(Target_N98242, LayerName, ((((erlang:get({local, ?MODULE, 'N96584', left}) + erlang:get({local, ?MODULE, 'N96584', right})) - float(ScreenWidth))) / 2.0), ((((erlang:get({local, ?MODULE, 'N96584', top}) + erlang:get({local, ?MODULE, 'N96584', bottom})) - float(ScreenHeight))) / 2.0), TargetZoom, Ratio) end)(erlang:get({This, state})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N96584'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
copyView(This) ->
        Source = (erlang:get({This, '$class'})):s(This, 1),
        Destination = (erlang:get({This, '$class'})):s(This, 3),
        Left = case (erlang:get({This, '$class'})):copySetting(This, 5) of true -> (fun(Target_N98601) -> (erlang:get({Target_N98601, '$class'})):cameraLeft(Target_N98601, Source) end)(erlang:get({This, state})); false -> (fun(Target_N98571) -> (erlang:get({Target_N98571, '$class'})):cameraLeft(Target_N98571, Destination) end)(erlang:get({This, state})) end,
        Top = case (erlang:get({This, '$class'})):copySetting(This, 6) of true -> (fun(Target_N98713) -> (erlang:get({Target_N98713, '$class'})):cameraTop(Target_N98713, Source) end)(erlang:get({This, state})); false -> (fun(Target_N98683) -> (erlang:get({Target_N98683, '$class'})):cameraTop(Target_N98683, Destination) end)(erlang:get({This, state})) end,
        (fun(Target_N98759) -> (erlang:get({Target_N98759, '$class'})):centerWorldView(Target_N98759, Destination, Left, Top) end)(erlang:get({This, state})),
        case (erlang:get({This, '$class'})):copySetting(This, 7) of
            true ->
            (fun(Target_N98835) -> (erlang:get({Target_N98835, '$class'})):setCameraZoom(Target_N98835, Destination, (fun(Target_N98863) -> (erlang:get({Target_N98863, '$class'})):cameraZoom(Target_N98863, Source) end)(erlang:get({This, state}))) end)(erlang:get({This, state}));
            false -> ok
        end,
        case (erlang:get({This, '$class'})):copySetting(This, 8) of
            true ->
            (fun(Target_N98928) -> (erlang:get({Target_N98928, '$class'})):put(Target_N98928, Destination, (fun(Target_N98964) -> (erlang:get({Target_N98964, '$class'})):getOrDefault(Target_N98964, Source, 0.0) end)(erlang:get({erlang:get({This, state}), cameraAngles}))) end)(erlang:get({erlang:get({This, state}), cameraAngles}));
            false -> ok
        end,
        true.

copySetting(This, Index) when is_integer(Index) ->
        Flag = (erlang:get({This, '$class'})):p(This, Index),
        ((((Flag =:= "") orelse string:equal("yes", Flag, true)) orelse string:equal("true", Flag, true)) orelse string:equal("oui", Flag, true));
copySetting(This, Argument1) ->
    'GDInstructionOperands':copySetting(This, Argument1).

% throws Exception
travel(This, Index, Picked) when is_integer(Index), (is_tuple(Picked) orelse Picked =:= undefined) ->
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        case (fun(Target_N99316) -> (erlang:get({Target_N99316, '$class'})):isEmpty(Target_N99316) end)(erlang:get({This, selection})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        erlang:put({This, selected}, 0),
        (fun Loop() -> case (erlang:get({This, selected}) < (fun(Target_N100369) -> (erlang:get({Target_N100369, '$class'})):size(Target_N100369) end)(erlang:get({This, selection}))) of true ->
            try
            Actor = (fun(Target_N99377) -> (erlang:get({Target_N99377, '$class'})):get(Target_N99377, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection})),
            case ((Index >= 0) andalso (Index =/= erlang:get({This, selected}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case ((array:size(Picked) > 0) andalso (Actor =/= (erlang:get({This, '$class'})):sourceLayerForTravel(This, Picked))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (((fun(Target_N99576) -> (erlang:get({Target_N99576, '$class'})):speed(Target_N99576, Actor) end)(erlang:get({erlang:get({This, state}), paths})) > 0) orelse (fun(Target_N99619) -> (erlang:get({Target_N99619, '$class'})):found(Target_N99619, Actor) end)(erlang:get({erlang:get({This, state}), paths}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Minimum = trunc(erlang:abs((erlang:get({This, '$class'})):n(This, 3))),
            Maximum = trunc(erlang:abs((erlang:get({This, '$class'})):n(This, 4))),
            Distance = (fun(Target_N99837) -> (erlang:get({Target_N99837, '$class'})):'RandomInRange'(Target_N99837, case (Minimum =:= 0) of true -> 100; false -> Minimum end, case (Maximum =:= 0) of true -> 200; false -> Maximum end) end)(erlang:get({This, util})),
            Spread = allbinary_java:d2i(((180.0 * ((1.0 - (erlang:get({This, '$class'})):n(This, 6)))))),
            Direction = ((((erlang:get({This, '$class'})):n(This, 5) + (fun(Target_N100076) -> (erlang:get({Target_N100076, '$class'})):'RandomInRange'(Target_N100076, (((-Spread) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Spread) end)(erlang:get({This, util})))) * math:pi() / 180),
            (fun(Target_N100137) -> (erlang:get({Target_N100137, '$class'})):destination(Target_N100137, Actor, ((erlang:get({Actor, '$class'})):getXP(Actor) + trunc(erlang:round((Distance * math:cos(Direction))))), ((erlang:get({Actor, '$class'})):getYP(Actor) + trunc(erlang:round((Distance * math:sin(Direction)))))) end)(erlang:get({erlang:get({This, state}), paths}))
            catch throw:'$continue' -> ok end,
            allbinary_java:rput({This, selected}, erlang:get({This, selected}) + 1),
            Loop();
        false -> ok end end)(),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
travel(This, Argument1, Argument2) ->
    'GDInstructionOperands':travel(This, Argument1, Argument2).

sourceLayerForTravel(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        try
        lists:foreach(fun(Layer) ->
            case ((Layer =/= undefined) andalso (fun(Target_N100560) -> (erlang:get({Target_N100560, '$class'})):contains(Target_N100560, Layer) end)(erlang:get({This, selection}))) of
                true ->
                throw({'$return', Layer});
                false -> ok
            end
        end, allbinary_java:for_each_list(Picked)),
        (fun(Target_N100655) -> (erlang:get({Target_N100655, '$class'})):get(Target_N100655, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
sourceLayerForTravel(This, Argument1) ->
    'GDInstructionOperands':sourceLayerForTravel(This, Argument1).

withSceneCondition(This, Node, Count) when is_integer(Count) ->
        (fun(Target_N100789) -> (erlang:get({Target_N100789, '$class'})):put(Target_N100789, erlang:get({This, 'type_pGDInstruction'}), Node) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})),
        erlang:put({This, 'sceneConditionArguments_pGDInstruction'}, Count),
        This;
withSceneCondition(This, Argument1, Argument2) ->
    'GDInstructionOperands':withSceneCondition(This, Argument1, Argument2).

% throws Exception
evaluateSceneCondition(This, Index, Picked) when is_integer(Index), (is_tuple(Picked) orelse Picked =:= undefined) ->
        try
        Node = (fun(Target_N100961) -> (erlang:get({Target_N100961, '$class'})):get(Target_N100961, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})),
        case (erlang:get({This, 'sceneConditionArguments_pGDInstruction'}) =:= 0) of
            true ->
            (erlang:get({Node, '$class'})):processExtensionParams(Node, array:new(1, {default, undefined}), array:new(1, {default, 0}), array:new(1, {default, 0}), array:new(1, {default, 0.0})),
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({true, '$class'})):equals(true, (erlang:get({Node, '$class'})):getReturnValue(Node)))});
            false -> ok
        end,
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        lists:foreach(fun(I) ->
            try
            Layer = (fun(Target_N101280) -> (erlang:get({Target_N101280, '$class'})):get(Target_N101280, I) end)(erlang:get({This, selection})),
            case ((Index >= 0) andalso (Index =/= I)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case ((array:size(Picked) > 0) andalso ((erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})) =/= Layer)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Node, '$class'})):processExtensionParams(Node, array:from_list(["", allbinary_java:rc_slot(Layer)]), array:new(2, {default, 0}), array:new(2, {default, 0}), array:new(2, {default, 0.0})),
            case (erlang:get({true, '$class'})):equals(true, (erlang:get({Node, '$class'})):getReturnValue(Node)) of
                true ->
                throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))});
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (fun(Target_N101670) -> (erlang:get({Target_N101670, '$class'})):size(Target_N101670) end)(erlang:get({This, selection})) - 1)),
        erlang:get({This, 'inverted_pGDInstruction'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
evaluateSceneCondition(This, Argument1, Argument2) ->
    'GDInstructionOperands':evaluateSceneCondition(This, Argument1, Argument2).

withSettingsClient(This, Client) ->
        (fun(Target_N101840) -> (erlang:get({Target_N101840, '$class'})):bind(Target_N101840, Client) end)(erlang:get({erlang:get({This, state}), dialogs})),
        This.

withFloatingLabel(This, Distance, Seconds) when is_number(Distance), is_number(Seconds) ->
        erlang:put({This, 'noticeDistance_pGDInstruction'}, Distance),
        erlang:put({This, 'noticeSeconds_pGDInstruction'}, Seconds),
        This;
withFloatingLabel(This, Argument1, Argument2) ->
    'GDInstructionOperands':withFloatingLabel(This, Argument1, Argument2).

afterDirectoryCreation(This, Result) when (is_list(Result) orelse Result =:= undefined) ->
        allbinary_java:rput({This, 'directoryResult_pGDInstruction'}, Result),
        This;
afterDirectoryCreation(This, Argument1) ->
    'GDInstructionOperands':afterDirectoryCreation(This, Argument1).

% throws Exception
transition(This, Start) when is_boolean(Start) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N102249'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N102249'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N102249', matched}]] end,
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
        erlang:put({local, ?MODULE, 'N102249', matched}, false),
        lists:foreach(fun(Layer) ->
            try
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (not Start) of
                true ->
                erlang:put({local, ?MODULE, 'N102249', matched}, (erlang:get({local, ?MODULE, 'N102249', matched}) or ((array:size(erlang:get({Layer, transition})) =/= 0) andalso (fun(Target_N102837) -> (erlang:get({Target_N102837, '$class'})):ended(Target_N102837) end)(array:get(0, erlang:get({Layer, transition}))))));
                false ->
                case ((array:size(erlang:get({Layer, transition})) =:= 0) orelse (fun(Target_N102425) -> (erlang:get({Target_N102425, '$class'})):ended(Target_N102425) end)(array:get(0, erlang:get({Layer, transition})))) of
                true ->
                Color = (erlang:get({This, '$class'})):s(This, 2),
                erlang:put({Layer, transition}, array:from_list([allbinary_java:rc_slot('GDFlashTransition':new(erlang:get({This, state}), case (erlang:get({Color, '$class'})):isEmpty(Color) of true -> 0; false -> 'GDRichText':rgb(Color) end, (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):s(This, 4), (erlang:get({This, '$class'})):s(This, 5), case (fun(Target_N102686) -> (erlang:get({Target_N102686, '$class'})):isEmpty(Target_N102686) end)((erlang:get({This, '$class'})):p(This, 6)) of true -> 255; false -> allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 6)) end))])),
                erlang:put({local, ?MODULE, 'N102249', matched}, true);
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N102249', matched}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N102249'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
transition(This, Argument1) ->
    'GDInstructionOperands':transition(This, Argument1).

% throws Exception
dialogueBox(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N102999'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N102999'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N102999', matches}]] end,
        try
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
        Operation = string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)),
        Frame = (fun(Target_N103163) -> (erlang:get({Target_N103163, '$class'})):frameIndex(Target_N103163) end)(erlang:get({This, state})),
        erlang:put({local, ?MODULE, 'N102999', matches}, false),
        lists:foreach(fun(Layer) ->
            try
            Box = allbinary_java:handout({Layer, dialogueBox}),
            case (Box =:= erlang:get(allbinary_java:static_key('GDDialogueBox', 'EMPTY'))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Box, '$class'})):input(Box, erlang:get({This, state}), Layer),
            begin
                Switch_N103364 = Operation,
                case lists:member(Switch_N103364, ["IsOpen"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):isOpen(Box))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["IsTyping"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):typing(Box))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["IsWaitingForChoice"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):waiting(Box))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["WasFinished"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):finished(Box, Frame))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["HasJustAdvanced"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):advanced(Box, Frame))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["WasTypedCharacter"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):typed(Box, Frame))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["WasChoicePicked"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or (erlang:get({Box, '$class'})):chose(Box, Frame))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["IsChoicePicked"]) of true ->
                    erlang:put({local, ?MODULE, 'N102999', matches}, (erlang:get({local, ?MODULE, 'N102999', matches}) or ((erlang:get({Box, '$class'})):chose(Box, Frame) andalso (fun(Target_N103845) -> (erlang:get({Target_N103845, '$class'})):equals(Target_N103845, (erlang:get({This, '$class'})):s(This, 1)) end)((erlang:get({Box, '$class'})):picked(Box, Frame))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N103364, ["Open"]) of true ->
                    (erlang:get({Box, '$class'})):open(Box, erlang:get({This, state})),
                    ok; false ->
                case lists:member(Switch_N103364, ["Close"]) of true ->
                    (erlang:get({Box, '$class'})):close(Box, erlang:get({This, state})),
                    ok; false ->
                case lists:member(Switch_N103364, ["Clear"]) of true ->
                    (erlang:get({Box, '$class'})):clear(Box),
                    ok; false ->
                case lists:member(Switch_N103364, ["SkipTyping"]) of true ->
                    (erlang:get({Box, '$class'})):skip(Box),
                    ok; false ->
                case lists:member(Switch_N103364, ["Advance"]) of true ->
                    (erlang:get({Box, '$class'})):advance(Box, erlang:get({This, state})),
                    ok; false ->
                case lists:member(Switch_N103364, ["AddLine", "ShowLine"]) of true ->
                    (erlang:get({Box, '$class'})):addLine(Box, erlang:get({This, state}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), (Operation =:= "ShowLine")),
                    ok; false ->
                case lists:member(Switch_N103364, ["AddChoice"]) of true ->
                    (erlang:get({Box, '$class'})):addChoice(Box, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2)),
                    ok; false ->
                case lists:member(Switch_N103364, ["SetTypingSpeed"]) of true ->
                    (erlang:get({Box, '$class'})):setSpeed(Box, (erlang:get({This, '$class'})):n(This, 1)),
                    ok; false ->
                case lists:member(Switch_N103364, ["SetShouldPauseGame"]) of true ->
                    (erlang:get({Box, '$class'})):setPause(Box, erlang:get({This, state}), (string:equal("yes", (erlang:get({This, '$class'})):p(This, 1), true) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))),
                    ok; false ->
                case lists:member(Switch_N103364, ["SetShouldShowPortrait"]) of true ->
                    (erlang:get({Box, '$class'})):setPortrait(Box, (string:equal("yes", (erlang:get({This, '$class'})):p(This, 1), true) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))),
                    ok; false ->
                begin
                    throw({'$return', false}) end end end end end end end end end end end end end end end end end end end
            end,
            erlang:put({local, ?MODULE, 'N102999', matches}, true)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N102999', matches}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N102999'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

withGamepadTester(This, Controls, Width, Height, SceneWidth, SceneHeight) when (is_tuple(Controls) orelse Controls =:= undefined), is_integer(Width), is_integer(Height), is_integer(SceneWidth), is_integer(SceneHeight) ->
        allbinary_java:took({This, 'testerControls_pGDInstruction'}, Controls),
        erlang:put({This, 'testerWidth_pGDInstruction'}, Width),
        erlang:put({This, 'testerHeight_pGDInstruction'}, Height),
        erlang:put({This, 'testerSceneWidth_pGDInstruction'}, SceneWidth),
        erlang:put({This, 'testerSceneHeight_pGDInstruction'}, SceneHeight),
        This;
withGamepadTester(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDInstructionOperands':withGamepadTester(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
weaponHud(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N105346'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N105346'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N105346', matched}]] end,
        try
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
        Operation = string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)),
        erlang:put({local, ?MODULE, 'N105346', matched}, false),
        lists:foreach(fun(Layer) ->
            try
            Hud = allbinary_java:handout({Layer, weaponHud}),
            case (Hud =:= erlang:get(allbinary_java:static_key('GDWeaponHud', 'EMPTY'))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            begin
                Switch_N105620 = Operation,
                case lists:member(Switch_N105620, ["WasWeaponChanged"]) of true ->
                    erlang:put({local, ?MODULE, 'N105346', matched}, (erlang:get({local, ?MODULE, 'N105346', matched}) or (erlang:get({Hud, '$class'})):changed(Hud, erlang:get({This, state}), Layer))),
                    throw('$continue'); false ->
                case lists:member(Switch_N105620, ["SetSlot"]) of true ->
                    (erlang:get({Hud, '$class'})):setSlot(Hud, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), (erlang:get({This, '$class'})):s(This, 3), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 5)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 6)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 7)), (("yes" =:= (erlang:get({This, '$class'})):p(This, 8)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 8)) =:= "true"))),
                    ok; false ->
                case lists:member(Switch_N105620, ["SelectSlot"]) of true ->
                    (erlang:get({Hud, '$class'})):select(Hud, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), (fun(Target_N106006) -> (erlang:get({Target_N106006, '$class'})):frameIndex(Target_N106006) end)(erlang:get({This, state}))),
                    ok; false ->
                case lists:member(Switch_N105620, ["SetAmmo"]) of true ->
                    (erlang:get({Hud, '$class'})):ammo(Hud, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3))),
                    ok; false ->
                case lists:member(Switch_N105620, ["SetReloadTimeLeft"]) of true ->
                    (erlang:get({Hud, '$class'})):reload(Hud, (erlang:get({This, '$class'})):n(This, 1), (erlang:get({This, '$class'})):n(This, 2)),
                    ok; false ->
                case lists:member(Switch_N105620, ["TriggerFireFlash", "TriggerEmptyFlash"]) of true ->
                    (erlang:get({Hud, '$class'})):flash(Hud, erlang:system_time(millisecond), (Operation =:= "TriggerEmptyFlash")),
                    ok; false ->
                begin
                    throw({'$return', false}) end end end end end end end
            end,
            erlang:put({local, ?MODULE, 'N105346', matched}, true)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N105346', matched}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N105346'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
upgradePicker(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N106466'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N106466'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N106466', matches}]] end,
        try
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
        Operation = string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)),
        Frame = (fun(Target_N106630) -> (erlang:get({Target_N106630, '$class'})):frameIndex(Target_N106630) end)(erlang:get({This, state})),
        erlang:put({local, ?MODULE, 'N106466', matches}, false),
        lists:foreach(fun(Layer) ->
            try
            Picker = allbinary_java:handout({Layer, upgradePicker}),
            case (Picker =:= erlang:get(allbinary_java:static_key('GDUpgradePicker', 'EMPTY'))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Picker, '$class'})):input(Picker, erlang:get({This, state}), Layer),
            begin
                Switch_N106831 = Operation,
                case lists:member(Switch_N106831, ["IsOpen"]) of true ->
                    erlang:put({local, ?MODULE, 'N106466', matches}, (erlang:get({local, ?MODULE, 'N106466', matches}) or (erlang:get({Picker, '$class'})):isOpen(Picker))),
                    throw('$continue'); false ->
                case lists:member(Switch_N106831, ["WasCardPicked"]) of true ->
                    erlang:put({local, ?MODULE, 'N106466', matches}, (erlang:get({local, ?MODULE, 'N106466', matches}) or (erlang:get({Picker, '$class'})):wasPicked(Picker, Frame))),
                    throw('$continue'); false ->
                case lists:member(Switch_N106831, ["IsCardPicked"]) of true ->
                    erlang:put({local, ?MODULE, 'N106466', matches}, (erlang:get({local, ?MODULE, 'N106466', matches}) or (erlang:get({Picker, '$class'})):picked(Picker, Frame, (erlang:get({This, '$class'})):s(This, 1)))),
                    throw('$continue'); false ->
                case lists:member(Switch_N106831, ["WasRerolled"]) of true ->
                    erlang:put({local, ?MODULE, 'N106466', matches}, (erlang:get({local, ?MODULE, 'N106466', matches}) or (erlang:get({Picker, '$class'})):rerolled(Picker, Frame))),
                    throw('$continue'); false ->
                case lists:member(Switch_N106831, ["Clear"]) of true ->
                    (erlang:get({Picker, '$class'})):clear(Picker),
                    ok; false ->
                case lists:member(Switch_N106831, ["AddCard"]) of true ->
                    (erlang:get({Picker, '$class'})):add(Picker, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), (erlang:get({This, '$class'})):s(This, 4), (erlang:get({This, '$class'})):s(This, 5), (erlang:get({This, '$class'})):s(This, 6), (erlang:get({This, '$class'})):s(This, 7)),
                    ok; false ->
                case lists:member(Switch_N106831, ["SetTitle"]) of true ->
                    allbinary_java:took({Picker, title}, (erlang:get({This, '$class'})):s(This, 1)),
                    ok; false ->
                case lists:member(Switch_N106831, ["SetSubtitle"]) of true ->
                    allbinary_java:took({Picker, subtitle}, (erlang:get({This, '$class'})):s(This, 1)),
                    ok; false ->
                case lists:member(Switch_N106831, ["SetRerollText"]) of true ->
                    allbinary_java:took({Picker, rerollText}, (erlang:get({This, '$class'})):s(This, 1)),
                    ok; false ->
                case lists:member(Switch_N106831, ["SetRerollCount"]) of true ->
                    allbinary_java:took({Picker, rerolls}, erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)))),
                    ok; false ->
                case lists:member(Switch_N106831, ["Open"]) of true ->
                    (erlang:get({Picker, '$class'})):open(Picker, erlang:get({This, state})),
                    ok; false ->
                case lists:member(Switch_N106831, ["Close"]) of true ->
                    (erlang:get({Picker, '$class'})):close(Picker, erlang:get({This, state})),
                    ok; false ->
                begin
                    throw({'$return', false}) end end end end end end end end end end end end end
            end,
            erlang:put({local, ?MODULE, 'N106466', matches}, true)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N106466', matches}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N106466'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
inventory(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N107836'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N107836'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N107836', matched}, {local, ?MODULE, 'N107836', i}]] end,
        try
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
        Op = string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)),
        erlang:put({local, ?MODULE, 'N107836', matched}, false),
        lists:foreach(fun(Layer) ->
            try
            Shop = erlang:get({Layer, shop}),
            case (Shop =:= erlang:get(allbinary_java:static_key('GDShopDialog', 'EMPTY'))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Shop, '$class'})):input(Shop, erlang:get({This, state}), Layer),
            begin
                Switch_N108152 = Op,
                case lists:member(Switch_N108152, ["IsOpen"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or (erlang:get({Layer, '$class'})):isVisible(Layer))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["IsItemBought"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or (not (fun(Target_N108250) -> (erlang:get({Target_N108250, '$class'})):isEmpty(Target_N108250) end)((erlang:get({Shop, '$class'})):bought(Shop))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["WasItemBought"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or (fun(Target_N108311) -> (erlang:get({Target_N108311, '$class'})):equals(Target_N108311, (erlang:get({This, '$class'})):s(This, 1)) end)((erlang:get({Shop, '$class'})):bought(Shop)))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["IsPurchaseFailed"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or (not (fun(Target_N108396) -> (erlang:get({Target_N108396, '$class'})):isEmpty(Target_N108396) end)((erlang:get({Shop, '$class'})):failure(Shop))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["WasClosed"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or (erlang:get({Shop, '$class'})):closed(Shop, (fun(Target_N108474) -> (erlang:get({Target_N108474, '$class'})):frameIndex(Target_N108474) end)(erlang:get({This, state}))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["IsItemLocked"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or ((erlang:get({Shop, '$class'})):known(Shop, (erlang:get({This, '$class'})):s(This, 1)) andalso erlang:get({(erlang:get({Shop, '$class'})):item(Shop, (erlang:get({This, '$class'})):s(This, 1)), locked})))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["Open"]) of true ->
                    (erlang:get({Shop, '$class'})):open(Shop, Layer, (fun(Target_N108667) -> (erlang:get({Target_N108667, '$class'})):frameIndex(Target_N108667) end)(erlang:get({This, state}))),
                    ok; false ->
                case lists:member(Switch_N108152, ["Amount"]) of true ->
                    erlang:put({local, ?MODULE, 'N107836', matched}, (erlang:get({local, ?MODULE, 'N107836', matched}) or (erlang:get({This, '$class'})):matches(This, (erlang:get({Shop, '$class'})):amount(Shop), 1))),
                    throw('$continue'); false ->
                case lists:member(Switch_N108152, ["SetAmount"]) of true ->
                    (erlang:get({Shop, '$class'})):amount(Shop, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, (erlang:get({Shop, '$class'})):amount(Shop), 1))),
                    ok; false ->
                case lists:member(Switch_N108152, ["SetAmountInstantly"]) of true ->
                    (erlang:get({Shop, '$class'})):amount(Shop, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))),
                    ok; false ->
                case lists:member(Switch_N108152, ["SetMoney"]) of true ->
                    (erlang:get({Shop, '$class'})):money(Shop, (erlang:get({This, '$class'})):s(This, 1), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))),
                    ok; false ->
                case lists:member(Switch_N108152, ["AddItem"]) of true ->
                    (erlang:get({Shop, '$class'})):add(Shop, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)), (erlang:get({This, '$class'})):s(This, 5), (erlang:get({This, '$class'})):s(This, 6)),
                    ok; false ->
                case lists:member(Switch_N108152, ["AddItemsFromVariable"]) of true ->
                    Source = (erlang:get({This, '$class'})):p(This, 1),
                    Values = (fun(Target_N109244) -> (erlang:get({Target_N109244, '$class'})):get(Target_N109244, (erlang:get({This, '$class'})):owner(This, Source), Source) end)(erlang:get({This, variables})),
                    erlang:put({local, ?MODULE, 'N107836', i}, 0),
                    (fun Loop() -> case (fun(Target_N109680) -> (erlang:get({Target_N109680, '$class'})):has(Target_N109680, Values, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N107836', i}))) end)(erlang:get({This, variables})) of true ->
                        Row = (fun(Target_N109338) -> (erlang:get({Target_N109338, '$class'})):get(Target_N109338, Values, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N107836', i}))) end)(erlang:get({This, variables})),
                        (erlang:get({Shop, '$class'})):add(Shop, (fun(Target_N109431) -> (erlang:get({Target_N109431, '$class'})):toString(Target_N109431) end)((fun(Target_N109438) -> (erlang:get({Target_N109438, '$class'})):get(Target_N109438, Row, "Id") end)(erlang:get({This, variables}))), (fun(Target_N109473) -> (erlang:get({Target_N109473, '$class'})):toString(Target_N109473) end)((fun(Target_N109480) -> (erlang:get({Target_N109480, '$class'})):get(Target_N109480, Row, "Title") end)(erlang:get({This, variables}))), (fun(Target_N109515) -> (erlang:get({Target_N109515, '$class'})):toString(Target_N109515) end)((fun(Target_N109522) -> (erlang:get({Target_N109522, '$class'})):get(Target_N109522, Row, "Description") end)(erlang:get({This, variables}))), trunc((erlang:get({This, '$class'})):numericVariable(This, Row, "Price")), (fun(Target_N109591) -> (erlang:get({Target_N109591, '$class'})):toString(Target_N109591) end)((fun(Target_N109598) -> (erlang:get({Target_N109598, '$class'})):get(Target_N109598, Row, "Icon") end)(erlang:get({This, variables}))), (fun(Target_N109633) -> (erlang:get({Target_N109633, '$class'})):toString(Target_N109633) end)((fun(Target_N109640) -> (erlang:get({Target_N109640, '$class'})):get(Target_N109640, Row, "Category") end)(erlang:get({This, variables})))),
                        erlang:put({local, ?MODULE, 'N107836', i}, ((erlang:get({local, ?MODULE, 'N107836', i}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        Loop();
                    false -> ok end end)(),
                    ok; false ->
                case lists:member(Switch_N108152, ["SaveToVariable", "LoadFromVariable"]) of true ->
                    Path = allbinary_java:string_concat([(erlang:get({This, '$class'})):p(This, 1), ".ShopInventory"]),
                    case ("SaveToVariable" =:= Op) of
                        true ->
                        (fun(Target_N110053) -> (erlang:get({Target_N110053, '$class'})):set(Target_N110053, (erlang:get({This, '$class'})):owner(This, Path), Path, (erlang:get({Shop, '$class'})):save(Shop)) end)(erlang:get({This, variables}));
                        false ->
                        case (fun(Target_N109902) -> (erlang:get({Target_N109902, '$class'})):has(Target_N109902, (erlang:get({This, '$class'})):owner(This, Path), Path) end)(erlang:get({This, variables})) of
                        true ->
                        (erlang:get({Shop, '$class'})):load(Shop, (fun(Target_N109979) -> (erlang:get({Target_N109979, '$class'})):toString(Target_N109979) end)((fun(Target_N109986) -> (erlang:get({Target_N109986, '$class'})):get(Target_N109986, (erlang:get({This, '$class'})):owner(This, Path), Path) end)(erlang:get({This, variables}))));
                        false -> ok
                    end
                    end,
                    ok; false ->
                begin
                    Id = (erlang:get({This, '$class'})):s(This, 1),
                    case (not (erlang:get({Shop, '$class'})):known(Shop, Id)) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    Item = (erlang:get({Shop, '$class'})):item(Shop, Id),
                    begin
                        Switch_N110305 = Op,
                        case lists:member(Switch_N110305, ["SetItemMaxLevel"]) of true ->
                            allbinary_java:rput({Item, max}, erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)))),
                            ok; false ->
                        case lists:member(Switch_N110305, ["SetItemLevel"]) of true ->
                            allbinary_java:took({Item, level}, erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)))),
                            ok; false ->
                        case lists:member(Switch_N110305, ["SetItemPriceMultiplier"]) of true ->
                            allbinary_java:took({Item, multiplier}, erlang:max(0, (erlang:get({This, '$class'})):n(This, 2))),
                            ok; false ->
                        case lists:member(Switch_N110305, ["SetItemCurrency"]) of true ->
                            allbinary_java:took({Item, currency}, (erlang:get({This, '$class'})):s(This, 2)),
                            ok; false ->
                        case lists:member(Switch_N110305, ["SetItemCanBeEquipped"]) of true ->
                            erlang:put({Item, equip}, (("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))),
                            ok; false ->
                        case lists:member(Switch_N110305, ["EquipItem"]) of true ->
                            (erlang:get({Shop, '$class'})):equip(Shop, Item),
                            ok; false ->
                        case lists:member(Switch_N110305, ["LockItem"]) of true ->
                            erlang:put({Item, locked}, (("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))),
                            allbinary_java:took({Item, lockReason}, (erlang:get({This, '$class'})):s(This, 3)),
                            ok; false ->
                        begin
                            throw({'$return', false}) end end end end end end end end
                    end,
                    ok end end end end end end end end end end end end end end end
            end,
            erlang:put({local, ?MODULE, 'N107836', matched}, true)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N107836', matched}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N107836'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
dialog(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N111130'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N111130'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N111130', matched}]] end,
        try
        try
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "SettingsDialog::IsToggleOn") of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((fun(Target_N111197) -> (erlang:get({Target_N111197, '$class'})):number(Target_N111197, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({erlang:get({This, state}), dialogs})) >= 0.5)))});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "SettingsDialog::ChoiceValue") of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((fun(Target_N111325) -> (erlang:get({Target_N111325, '$class'})):compareTo(Target_N111325, (erlang:get({This, '$class'})):s(This, 2)) end)((fun(Target_N111332) -> (erlang:get({Target_N111332, '$class'})):label(Target_N111332, (erlang:get({This, '$class'})):s(This, 3)) end)(erlang:get({erlang:get({This, state}), dialogs}))), (erlang:get({This, '$class'})):p(This, 1), 0))});
            false -> ok
        end,
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
        Operation = string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)),
        erlang:put({local, ?MODULE, 'N111130', matched}, false),
        lists:foreach(fun(Layer) ->
            try
            Dialog = erlang:get({Layer, dialog}),
            case (Dialog =:= erlang:get(allbinary_java:static_key('GDSettingsDialog', 'EMPTY'))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Dialog, '$class'})):input(Dialog, erlang:get({This, state}), Layer),
            begin
                Switch_N111739 = Operation,
                case lists:member(Switch_N111739, ["AddSlider"]) of true ->
                    (erlang:get({Dialog, '$class'})):slider(Dialog, erlang:get({This, state}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6), (erlang:get({This, '$class'})):s(This, 7), (erlang:get({This, '$class'})):s(This, 8)),
                    ok; false ->
                case lists:member(Switch_N111739, ["AddChoice"]) of true ->
                    (erlang:get({Dialog, '$class'})):choice(Dialog, erlang:get({This, state}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)), (erlang:get({This, '$class'})):s(This, 5)),
                    ok; false ->
                case lists:member(Switch_N111739, ["AddToggle"]) of true ->
                    (erlang:get({Dialog, '$class'})):toggle(Dialog, erlang:get({This, state}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (string:equal("yes", (erlang:get({This, '$class'})):p(This, 3), true) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 3)) =:= "true")), (erlang:get({This, '$class'})):s(This, 4)),
                    ok; false ->
                case lists:member(Switch_N111739, ["SetDescription"]) of true ->
                    (erlang:get({Dialog, '$class'})):describe(Dialog, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2)),
                    ok; false ->
                case lists:member(Switch_N111739, ["Open"]) of true ->
                    (erlang:get({Dialog, '$class'})):open(Dialog, erlang:get({This, state}), Layer),
                    ok; false ->
                case lists:member(Switch_N111739, ["IsOpen"]) of true ->
                    erlang:put({local, ?MODULE, 'N111130', matched}, (erlang:get({local, ?MODULE, 'N111130', matched}) or (erlang:get({Layer, '$class'})):isVisible(Layer))),
                    throw('$continue'); false ->
                case lists:member(Switch_N111739, ["WasClosed"]) of true ->
                    erlang:put({local, ?MODULE, 'N111130', matched}, (erlang:get({local, ?MODULE, 'N111130', matched}) or (erlang:get({Dialog, '$class'})):wasClosed(Dialog, (fun(Target_N112519) -> (erlang:get({Target_N112519, '$class'})):frameIndex(Target_N112519) end)(erlang:get({This, state}))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N111739, ["WasAnySettingChanged"]) of true ->
                    erlang:put({local, ?MODULE, 'N111130', matched}, (erlang:get({local, ?MODULE, 'N111130', matched}) or (erlang:get({Dialog, '$class'})):changed(Dialog, (fun(Target_N112593) -> (erlang:get({Target_N112593, '$class'})):frameIndex(Target_N112593) end)(erlang:get({This, state}))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N111739, ["IsSelectionMoved"]) of true ->
                    erlang:put({local, ?MODULE, 'N111130', matched}, (erlang:get({local, ?MODULE, 'N111130', matched}) or (erlang:get({Dialog, '$class'})):moved(Dialog, (fun(Target_N112667) -> (erlang:get({Target_N112667, '$class'})):frameIndex(Target_N112667) end)(erlang:get({This, state}))))),
                    throw('$continue'); false ->
                case lists:member(Switch_N111739, ["IsButtonClicked"]) of true ->
                    erlang:put({local, ?MODULE, 'N111130', matched}, (erlang:get({local, ?MODULE, 'N111130', matched}) or (erlang:get({Dialog, '$class'})):clicked(Dialog, (erlang:get({This, '$class'})):s(This, 1)))),
                    throw('$continue'); false ->
                begin
                    throw({'$return', false}) end end end end end end end end end end end
            end,
            erlang:put({local, ?MODULE, 'N111130', matched}, true)
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N111130', matched}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N111130'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

withAbsorptionSlots(This, Source, Target) when is_integer(Source), is_integer(Target) ->
        erlang:put({This, 'absorptionSource_pGDInstruction'}, Source),
        erlang:put({This, 'absorptionTarget_pGDInstruction'}, Target),
        This;
withAbsorptionSlots(This, Argument1, Argument2) ->
    'GDInstructionOperands':withAbsorptionSlots(This, Argument1, Argument2).

% throws Exception
execute(This, Index, Picked) when is_integer(Index), (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N113115'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N113115'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N113115', operation}, {local, ?MODULE, 'N113115', key}, {local, ?MODULE, 'N113115', value}, {local, ?MODULE, 'N113115', bird}, {local, ?MODULE, 'N113115', weight}, {local, ?MODULE, 'N113115', bird}, {local, ?MODULE, 'N113115', x}, {local, ?MODULE, 'N113115', y}, {local, ?MODULE, 'N113115', weight}, {local, ?MODULE, 'N113115', bird}, {local, ?MODULE, 'N113115', target}, {local, ?MODULE, 'N113115', weight}, {local, ?MODULE, 'N113115', bird}, {local, ?MODULE, 'N113115', accepted}, {local, ?MODULE, 'N113115', operation}, {local, ?MODULE, 'N113115', matched}, {local, ?MODULE, 'N113115', layer}, {local, ?MODULE, 'N113115', name}, {local, ?MODULE, 'N113115', clicked}, {local, ?MODULE, 'N113115', layer}, {local, ?MODULE, 'N113115', candidate}, {local, ?MODULE, 'N113115', name}, {local, ?MODULE, 'N113115', created}, {local, ?MODULE, 'N113115', painter}, {local, ?MODULE, 'N113115', key}, {local, ?MODULE, 'N113115', horizontal}, {local, ?MODULE, 'N113115', x}, {local, ?MODULE, 'N113115', y}, {local, ?MODULE, 'N113115', selectedOwner}, {local, ?MODULE, 'N113115', candidate}, {local, ?MODULE, 'N113115', owner}, {local, ?MODULE, 'N113115', owner}, {local, ?MODULE, 'N113115', x}, {local, ?MODULE, 'N113115', y}, {local, ?MODULE, 'N113115', target}, {local, ?MODULE, 'N113115', masked}, {local, ?MODULE, 'N113115', masked}, {local, ?MODULE, 'N113115', owner}, {local, ?MODULE, 'N113115', key}, {local, ?MODULE, 'N113115', button}, {local, ?MODULE, 'N113115', button}, {local, ?MODULE, 'N113115', button}, {local, ?MODULE, 'N113115', channel}, {local, ?MODULE, 'N113115', created}, {local, ?MODULE, 'N113115', angleValue}, {local, ?MODULE, 'N113115', channel}, {local, ?MODULE, 'N113115', left}, {local, ?MODULE, 'N113115', result}, {local, ?MODULE, 'N113115', horizontal}, {local, ?MODULE, 'N113115', candidate}, {local, ?MODULE, 'N113115', candidate}, {local, ?MODULE, 'N113115', joystickPressed}, {local, ?MODULE, 'N113115', painter}, {local, ?MODULE, 'N113115', booleanOwner}, {local, ?MODULE, 'N113115', current}, {local, ?MODULE, 'N113115', booleanOwner}, {local, ?MODULE, 'N113115', current}, {local, ?MODULE, 'N113115', value}, {local, ?MODULE, 'N113115', candidate}, {local, ?MODULE, 'N113115', first}, {local, ?MODULE, 'N113115', found}, {local, ?MODULE, 'N113115', attached}, {local, ?MODULE, 'N113115', parent}, {local, ?MODULE, 'N113115', child}, {local, ?MODULE, 'N113115', parent}, {local, ?MODULE, 'N113115', child}, {local, ?MODULE, 'N113115', source}, {local, ?MODULE, 'N113115', foundLink}, {local, ?MODULE, 'N113115', source}, {local, ?MODULE, 'N113115', candidate}, {local, ?MODULE, 'N113115', source}, {local, ?MODULE, 'N113115', selectedOwner}, {local, ?MODULE, 'N113115', first}, {local, ?MODULE, 'N113115', target}, {local, ?MODULE, 'N113115', target}, {local, ?MODULE, 'N113115', focus}, {local, ?MODULE, 'N113115', camera}, {local, ?MODULE, 'N113115', left}, {local, ?MODULE, 'N113115', top}, {local, ?MODULE, 'N113115', focus}, {local, ?MODULE, 'N113115', camera}, {local, ?MODULE, 'N113115', left}, {local, ?MODULE, 'N113115', top}, {local, ?MODULE, 'N113115', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N113115', picked}, Picked),
        try
        allbinary_java:took({This, context}, allbinary_java:handout({local, ?MODULE, 'N113115', picked})),
        (fun(Target_N113154) -> (erlang:get({Target_N113154, '$class'})):clear(Target_N113154) end)(erlang:get({This, selection})),
        erlang:put({This, selected}, 0),
        case ((not (erlang:get({This, 'directoryResult_pGDInstruction'}) =:= "")) andalso (not (fun(Target_N113233) -> (erlang:get({Target_N113233, '$class'})):equals(Target_N113233, (fun(Target_N113258) -> (erlang:get({Target_N113258, '$class'})):get(Target_N113258, erlang:get({This, scene}), erlang:get({This, 'directoryResult_pGDInstruction'})) end)(erlang:get({This, variables}))) end)(erlang:get(allbinary_java:static_key('GDDirectories', 'OK'))))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case ((((erlang:get({This, 'type_pGDInstruction'}) =:= "Absorbus::PlaceImage") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Absorbus::RemoveWithImage")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Absorbus::Absorb")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Absorbus::AreGoingNearer")) of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= begin erlang:erase({'$out_array', 'execute', 5, 3}), erlang:put({'$out_array_taking', 'execute', 5, 3}, true), OutArrayCall_N113467 = 'GDAbsorbus':execute(This, erlang:get({This, 'type_pGDInstruction'}), allbinary_java:handout({local, ?MODULE, 'N113115', picked}), erlang:get({This, 'absorptionSource_pGDInstruction'}), erlang:get({This, 'absorptionTarget_pGDInstruction'})), erlang:erase({'$out_array_taking', 'execute', 5, 3}), case erlang:erase({'$out_array', 'execute', 5, 3}) of undefined -> ok; OutArray_N113498 -> allbinary_java:out_array_back({local, ?MODULE, 'N113115', picked}, OutArray_N113498), erlang:put({'$out_array', 'execute', 2, 2}, OutArray_N113498) end, OutArrayCall_N113467 end)});
            false -> ok
        end,
        case lists:prefix("JointConnector::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', begin erlang:erase({'$out_array', 'execute', 4, 3}), erlang:put({'$out_array_taking', 'execute', 4, 3}, true), OutArrayCall_N113572 = 'GDJointConnector':execute(This, erlang:get({This, 'type_pGDInstruction'}), allbinary_java:handout({local, ?MODULE, 'N113115', picked}), Index), erlang:erase({'$out_array_taking', 'execute', 4, 3}), case erlang:erase({'$out_array', 'execute', 4, 3}) of undefined -> ok; OutArray_N113603 -> allbinary_java:out_array_back({local, ?MODULE, 'N113115', picked}, OutArray_N113603), erlang:put({'$out_array', 'execute', 2, 2}, OutArray_N113603) end, OutArrayCall_N113572 end});
            false -> ok
        end,
        case ((erlang:get({This, 'type_pGDInstruction'}) =:= "DungeonGenerator::GenerateDungeonRooms") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DungeonGenerator::GenerateDungeonCave")) of
            true ->
            throw({'$return', 'GDDungeonGenerator':generate(This, lists:suffix("Cave", erlang:get({This, 'type_pGDInstruction'})), erlang:get({This, 'namedObjects_pGDInstruction'}), erlang:get({This, 'dungeonImages_pGDInstruction'}))});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "DungeonGenerator::IsRoomEntrance") of
            true ->
            (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((not (fun(Target_N113877) -> (erlang:get({Target_N113877, '$class'})):isEmpty(Target_N113877) end)(erlang:get({This, selection}))) andalso ((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})), gdObject}), "__DungeonGenerator.IsRoomEntrance") =/= 0))))});
            false -> ok
        end,
        case lists:prefix("DialogueTree::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N114016) -> (erlang:get({Target_N114016, '$class'})):execute(Target_N114016, This, string:slice(erlang:get({This, 'type_pGDInstruction'}), string:length("DialogueTree::")), (fun(Target_N114081) -> (erlang:get({Target_N114081, '$class'})):frameIndex(Target_N114081) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), dialogue})))});
            false -> ok
        end,
        case lists:prefix("BoidsMovement::BoidsMovement::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            erlang:put({local, ?MODULE, 'N113115', operation}, string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2))),
            case ("MoveToObject" =:= erlang:get({local, ?MODULE, 'N113115', operation})) of
                true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), erlang:get({This, selection})),
                case (fun(Target_N115471) -> (erlang:get({Target_N115471, '$class'})):isEmpty(Target_N115471) end)(erlang:get({This, selection})) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N113115', target}, (fun(Target_N115524) -> (erlang:get({Target_N115524, '$class'})):get(Target_N115524, 0) end)(erlang:get({This, selection}))),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
                erlang:put({local, ?MODULE, 'N113115', weight}, (erlang:get({This, '$class'})):n(This, 3)),
                lists:foreach(fun(Item_N115661) -> erlang:put({local, ?MODULE, 'N113115', bird}, Item_N115661),
                    (fun(Target_N115672) -> (erlang:get({Target_N115672, '$class'})):seek(Target_N115672, erlang:get({local, ?MODULE, 'N113115', bird}), allbinary_java:handout({local, ?MODULE, 'N113115', target}), erlang:get({local, ?MODULE, 'N113115', weight})) end)(erlang:get({erlang:get({This, state}), flock}))
                end, allbinary_java:for_each_list(erlang:get({This, selection})));
                false ->
                case ("MoveToPosition" =:= erlang:get({local, ?MODULE, 'N113115', operation})) of
                true ->
                erlang:put({local, ?MODULE, 'N113115', x}, (erlang:get({This, '$class'})):n(This, 2)),
                erlang:put({local, ?MODULE, 'N113115', y}, (erlang:get({This, '$class'})):n(This, 3)),
                erlang:put({local, ?MODULE, 'N113115', weight}, (erlang:get({This, '$class'})):n(This, 4)),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
                lists:foreach(fun(Item_N115295) -> erlang:put({local, ?MODULE, 'N113115', bird}, Item_N115295),
                    (fun(Target_N115306) -> (erlang:get({Target_N115306, '$class'})):seek(Target_N115306, erlang:get({local, ?MODULE, 'N113115', bird}), erlang:get({local, ?MODULE, 'N113115', x}), erlang:get({local, ?MODULE, 'N113115', y}), erlang:get({local, ?MODULE, 'N113115', weight})) end)(erlang:get({erlang:get({This, state}), flock}))
                end, allbinary_java:for_each_list(erlang:get({This, selection})));
                false ->
                case ("AvoidObject" =:= erlang:get({local, ?MODULE, 'N113115', operation})) of
                true ->
                Radius = (erlang:get({This, '$class'})):n(This, 3),
                erlang:put({local, ?MODULE, 'N113115', weight}, (erlang:get({This, '$class'})):n(This, 4)),
                Obstacles = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Obstacles),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
                lists:foreach(fun(Item_N114857) -> erlang:put({local, ?MODULE, 'N113115', bird}, Item_N114857),
                    lists:foreach(fun(Obstacle) ->
                        case (erlang:get({local, ?MODULE, 'N113115', bird}) =/= Obstacle) of
                            true ->
                            (fun(Target_N114905) -> (erlang:get({Target_N114905, '$class'})):avoid(Target_N114905, erlang:get({local, ?MODULE, 'N113115', bird}), (fun(Target_N114941) -> (erlang:get({Target_N114941, '$class'})):'CenterX'(Target_N114941) end)(erlang:get({Obstacle, gdObject})), (fun(Target_N114965) -> (erlang:get({Target_N114965, '$class'})):'CenterY'(Target_N114965) end)(erlang:get({Obstacle, gdObject})), Radius, erlang:get({local, ?MODULE, 'N113115', weight})) end)(erlang:get({erlang:get({This, state}), flock}));
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(Obstacles))
                end, allbinary_java:for_each_list(erlang:get({This, selection})));
                false ->
                case lists:prefix("Set", erlang:get({local, ?MODULE, 'N113115', operation})) of
                true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
                erlang:put({local, ?MODULE, 'N113115', key}, string:slice(erlang:get({local, ?MODULE, 'N113115', operation}), 3)),
                erlang:put({local, ?MODULE, 'N113115', value}, (erlang:get({This, '$class'})):n(This, 2)),
                lists:foreach(fun(Item_N114493) -> erlang:put({local, ?MODULE, 'N113115', bird}, Item_N114493),
                    (fun(Target_N114504) -> (erlang:get({Target_N114504, '$class'})):set(Target_N114504, erlang:get({local, ?MODULE, 'N113115', bird}), allbinary_java:handout({local, ?MODULE, 'N113115', key}), erlang:get({local, ?MODULE, 'N113115', value})) end)(erlang:get({erlang:get({This, state}), flock}))
                end, allbinary_java:for_each_list(erlang:get({This, selection})));
                false -> ok
            end
            end
            end
            end,
            throw({'$return', true});
            false -> ok
        end,
        case ((erlang:get({This, 'type_pGDInstruction'}) =:= "GameOverDialog::GameOverDialog::SetScore") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "GameOverDialog::GameOverDialog::IsRetryClicked")) of
            true ->
            (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
            erlang:put({local, ?MODULE, 'N113115', accepted}, false),
            lists:foreach(fun(DialogLayer) ->
                try
                GameOver = allbinary_java:handout({DialogLayer, gameOverDialog}),
                case (GameOver =:= erlang:get(allbinary_java:static_key('GDGameOverDialog', 'EMPTY'))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case lists:suffix("::SetScore", erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    (erlang:get({GameOver, '$class'})):setScore(GameOver, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))),
                    erlang:put({local, ?MODULE, 'N113115', accepted}, true);
                    false ->
                    erlang:put({local, ?MODULE, 'N113115', accepted}, (erlang:get({local, ?MODULE, 'N113115', accepted}) or (erlang:get({GameOver, '$class'})):retryClicked(GameOver, erlang:get({This, state}), DialogLayer)))
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(erlang:get({This, selection}))),
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N113115', accepted}))});
            false -> ok
        end,
        case (erlang:get({erlang:get({erlang:get({This, state}), quests}), enabled}) andalso (((((((lists:prefix("InventoryUI::", erlang:get({This, 'type_pGDInstruction'})) orelse lists:prefix("Objectives::", erlang:get({This, 'type_pGDInstruction'}))) orelse lists:prefix("ObjectiveMarker::", erlang:get({This, 'type_pGDInstruction'}))) orelse lists:prefix("PauseMenu::PauseDialog::", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Inventories::SetItemCount")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Inventories::SetIsItemEquipped")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Inventories::RemoveItem")))) of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N116543) -> (erlang:get({Target_N116543, '$class'})):process(Target_N116543, This, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({erlang:get({This, state}), quests})))});
            false -> ok
        end,
        case lists:prefix("CharacterSelector::CharacterSelector::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
            erlang:put({local, ?MODULE, 'N113115', operation}, string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2))),
            erlang:put({local, ?MODULE, 'N113115', matched}, false),
            lists:foreach(fun(Item_N116791) -> erlang:put({local, ?MODULE, 'N113115', layer}, Item_N116791),
                case (erlang:get({erlang:get({local, ?MODULE, 'N113115', layer}), characterSelector}) =/= erlang:get(allbinary_java:static_key('GDCharacterSelector', 'EMPTY'))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N113115', matched}, (erlang:get({local, ?MODULE, 'N113115', matched}) or (fun(Target_N116859) -> (erlang:get({Target_N116859, '$class'})):process(Target_N116859, This, erlang:get({local, ?MODULE, 'N113115', layer}), erlang:get({local, ?MODULE, 'N113115', operation})) end)(erlang:get({erlang:get({local, ?MODULE, 'N113115', layer}), characterSelector}))));
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, selection}))),
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N113115', matched}))});
            false -> ok
        end,
        case lists:prefix("WeaponHUD::WeaponHUD::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):weaponHud(This)});
            false -> ok
        end,
        case lists:prefix("UpgradePicker::UpgradePicker::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):upgradePicker(This)});
            false -> ok
        end,
        case lists:prefix("DialogueBox::DialogueBox::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):dialogueBox(This)});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "FlashTransitionPainter::FlashTransitionPainter::PaintEffect") of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):transition(This, true)});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd") of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):transition(This, false)});
            false -> ok
        end,
        case (lists:prefix("Shop::ShopDialog::", erlang:get({This, 'type_pGDInstruction'})) orelse lists:prefix("Shop::CurrencyCounter::", erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):inventory(This)});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "FloatingText::FloatingText::SetText") of
            true ->
            (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 0), erlang:get({This, selection})),
            case (fun(Target_N117426) -> (erlang:get({Target_N117426, '$class'})):isEmpty(Target_N117426) end)(erlang:get({This, selection})) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Label = (fun(Target_N117479) -> (erlang:get({Target_N117479, '$class'})):get(Target_N117479, ((((fun(Target_N117503) -> (erlang:get({Target_N117503, '$class'})):size(Target_N117503) end)(erlang:get({This, selection})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, selection})),
            allbinary_java:took({Label, floatingLabel}, (erlang:get({This, '$class'})):s(This, 2)),
            (fun(Target_N117591) -> (erlang:get({Target_N117591, '$class'})):start(Target_N117591, Label, "Notice", false, ((erlang:get({Label, '$class'})):getYP(Label) - erlang:get({This, 'noticeDistance_pGDInstruction'})), "easeOutQuad", (fun(Target_N117671) -> (erlang:get({Target_N117671, '$class'})):sceneTime(Target_N117671) end)(erlang:get({This, state})), allbinary_java:d2l(((1000.0 * erlang:get({This, 'noticeSeconds_pGDInstruction'})))), true) end)(erlang:get({erlang:get({This, state}), tweens})),
            throw({'$return', true});
            false -> ok
        end,
        case (lists:prefix("SettingsDialog::", erlang:get({This, 'type_pGDInstruction'})) orelse lists:prefix("PauseMenu::PauseDialog::", erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):dialog(This)});
            false -> ok
        end,
        case lists:prefix("TitleMenu::TitleMenu::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            erlang:put({local, ?MODULE, 'N113115', name}, (erlang:get({This, '$class'})):p(This, 0)),
            (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N113115', name}), erlang:get({This, selection})),
            Check = lists:suffix("::WasAnyButtonClicked", erlang:get({This, 'type_pGDInstruction'})),
            erlang:put({local, ?MODULE, 'N113115', clicked}, false),
            lists:foreach(fun(Item_N118029) -> erlang:put({local, ?MODULE, 'N113115', layer}, Item_N118029),
                try
                Menu = allbinary_java:handout({erlang:get({local, ?MODULE, 'N113115', layer}), titleMenu}),
                case (Menu =:= erlang:get(allbinary_java:static_key('GDTitleMenu', 'EMPTY'))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (Check andalso (erlang:get({Menu, '$class'})):input(Menu, erlang:get({This, state}), erlang:get({local, ?MODULE, 'N113115', layer}))) of
                    true ->
                    (fun(Target_N118466) -> (erlang:get({Target_N118466, '$class'})):put(Target_N118466, erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({Menu, '$class'})):clicked(Menu)) end)(erlang:get({erlang:get({This, state}), titleClicks})),
                    erlang:put({local, ?MODULE, 'N113115', clicked}, true);
                    false ->
                    case lists:suffix("::SetButtonEnabled", erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    (erlang:get({Menu, '$class'})):enable(Menu, (erlang:get({This, '$class'})):s(This, 1), (string:equal("yes", (erlang:get({This, '$class'})):p(This, 2), true) orelse string:equal("true", (erlang:get({This, '$class'})):p(This, 2), true)));
                    false ->
                    case (lists:suffix("::ShowMenu", erlang:get({This, 'type_pGDInstruction'})) orelse lists:suffix("::HideMenu", erlang:get({This, 'type_pGDInstruction'}))) of
                    true ->
                    (erlang:get({Menu, '$class'})):show(Menu, erlang:get({local, ?MODULE, 'N113115', layer}), lists:suffix("::ShowMenu", erlang:get({This, 'type_pGDInstruction'})));
                    false -> ok
                end
                end
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(erlang:get({This, selection}))),
            case (Check andalso (not erlang:get({local, ?MODULE, 'N113115', clicked}))) of
                true ->
                (fun(Target_N118626) -> (erlang:get({Target_N118626, '$class'})):remove(Target_N118626, erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({erlang:get({This, state}), titleClicks}));
                false -> ok
            end,
            throw({'$return', ((not Check) orelse (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N113115', clicked})))});
            false -> ok
        end,
        case (array:size(erlang:get({This, 'choiceBounds_pGDInstruction'})) > 0) of
            true ->
            (erlang:get({This, '$class'})):collect(This, erlang:get({This, 'choiceName_pGDInstruction'}), erlang:get({This, selection})),
            lists:foreach(fun(Choice) ->
                case begin erlang:erase({'$out_array', 'choiceClicked', 2, 2}), erlang:put({'$out_array_taking', 'choiceClicked', 2, 2}, true), OutArrayCall_N118804 = (fun(Target_N118804) -> (erlang:get({Target_N118804, '$class'})):choiceClicked(Target_N118804, Choice, allbinary_java:handout({This, 'choiceBounds_pGDInstruction'})) end)(erlang:get({This, state})), erlang:erase({'$out_array_taking', 'choiceClicked', 2, 2}), case erlang:erase({'$out_array', 'choiceClicked', 2, 2}) of undefined -> ok; OutArray_N118832 -> allbinary_java:out_array_back({This, 'choiceBounds_pGDInstruction'}, OutArray_N118832) end, OutArrayCall_N118804 end of
                    true ->
                    throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))});
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, selection}))),
            throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})});
            false -> ok
        end,
        case (("RTSUnitSelection::IsSelected" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("RTSUnitSelection::IsPreSelected" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
            Pending = lists:suffix("::IsPreSelected", erlang:get({This, 'type_pGDInstruction'})),
            lists:foreach(fun(Unit) ->
                case ((Unit =/= undefined) andalso (fun(Target_N119134) -> (erlang:get({Target_N119134, '$class'})):contains(Target_N119134, Unit) end)(erlang:get({This, selection}))) of
                    true ->
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N119188) -> (erlang:get({Target_N119188, '$class'})):contains(Target_N119188, Unit, Pending) end)(erlang:get({erlang:get({This, state}), unitSelection})))});
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N113115', picked}))),
            lists:foreach(fun(I) ->
                try
                erlang:put({local, ?MODULE, 'N113115', candidate}, (fun(Target_N119306) -> (erlang:get({Target_N119306, '$class'})):get(Target_N119306, I) end)(erlang:get({This, selection}))),
                case ((Index >= 0) andalso (I =/= Index)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N119427) -> (erlang:get({Target_N119427, '$class'})):contains(Target_N119427, erlang:get({local, ?MODULE, 'N113115', candidate}), Pending) end)(erlang:get({erlang:get({This, state}), unitSelection}))) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (fun(Target_N119504) -> (erlang:get({Target_N119504, '$class'})):size(Target_N119504) end)(erlang:get({This, selection})) - 1)),
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "TileMapTools::TileIdAtObject") of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):gridCell(This)});
            false -> ok
        end,
        case (erlang:get({This, 'sceneConditionArguments_pGDInstruction'}) >= 0) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):evaluateSceneCondition(This, Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N113115', name}, (erlang:get({This, '$class'})):p(This, 0)),
        begin
            Switch_N119747 = erlang:get({This, 'type_pGDInstruction'}),
            case lists:member(Switch_N119747, ["ObjectSlicer::SliceObjectIntoPieces"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):sliceObjects(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["CreateByName"]) of true ->
                begin
                    Requested = (erlang:get({This, '$class'})):s(This, 2),
                    case (not (fun(Target_N119883) -> (erlang:get({Target_N119883, '$class'})):containsKey(Target_N119883, Requested) end)(erlang:get({This, 'namedObjects_pGDInstruction'}))) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', created}, (fun(Target_N119948) -> (erlang:get({Target_N119948, '$class'})):create(Target_N119948, erlang:get({This, state}), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)), (erlang:get({This, '$class'})):s(This, 5)) end)((fun(Target_N119955) -> (erlang:get({Target_N119955, '$class'})):get(Target_N119955, Requested) end)(erlang:get({This, 'namedObjects_pGDInstruction'})))),
                    begin OutArrayCall_N120089 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}), allbinary_java:handout({local, ?MODULE, 'N113115', created})), allbinary_java:out_array_back({local, ?MODULE, 'N113115', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N120089 end,
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["TileMapTools::SnapOnTile", "TileMapTools::SetTileIdAtObject", "TileMapTools::RemoveTileAtObject"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):gridCell(This)}); false ->
            case lists:member(Switch_N119747, ["RTSUnitSelection::RTSUnitSelection"]) of true ->
                begin
                    case (array:size(erlang:get({This, 'selectionBoxes_pGDInstruction'})) =:= 0) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    Boxes = array:get(0, erlang:get({This, 'selectionBoxes_pGDInstruction'})),
                    case ((fun(Target_N120315) -> (erlang:get({Target_N120315, '$class'})):size(Target_N120315) end)(erlang:get({Boxes, instances})) =:= 0) of
                        true ->
                        (erlang:get({Boxes, '$class'})):create(Boxes, erlang:get({This, state}), 0, 0, (erlang:get({This, '$class'})):s(This, 3));
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', painter}, (fun(Target_N120433) -> (erlang:get({Target_N120433, '$class'})):get(Target_N120433, 0) end)(erlang:get({Boxes, instances}))),
                    allbinary_java:rput({erlang:get({erlang:get({local, ?MODULE, 'N113115', painter}), gdObject}), zOrder}, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4))),
                    (fun(Target_N120551) -> (erlang:get({Target_N120551, '$class'})):setPosition(Target_N120551, (fun(Target_N120568) -> (erlang:get({Target_N120568, '$class'})):getXP(Target_N120568) end)(erlang:get({local, ?MODULE, 'N113115', painter})), (fun(Target_N120584) -> (erlang:get({Target_N120584, '$class'})):getYP(Target_N120584) end)(erlang:get({local, ?MODULE, 'N113115', painter})), allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N113115', painter}), gdObject}), zOrder})) end)(erlang:get({local, ?MODULE, 'N113115', painter})),
                    (fun(Target_N120630) -> (erlang:get({Target_N120630, '$class'})):updateDepth(Target_N120630, erlang:get({local, ?MODULE, 'N113115', painter})) end)(erlang:get({This, state})),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    (fun(Target_N120711) -> (erlang:get({Target_N120711, '$class'})):update(Target_N120711, erlang:get({This, state}), erlang:get({This, selection}), erlang:get({local, ?MODULE, 'N113115', painter}), (fun(Target_N120769) -> (erlang:get({Target_N120769, '$class'})):'MouseX'(Target_N120769) end)(erlang:get({This, util})), (fun(Target_N120788) -> (erlang:get({Target_N120788, '$class'})):'MouseY'(Target_N120788) end)(erlang:get({This, util})), (erlang:get({This, '$class'})):p(This, 7), (erlang:get({This, '$class'})):p(This, 5), (erlang:get({This, '$class'})):p(This, 6), erlang:get({This, 'boxColor_pGDInstruction'})) end)(erlang:get({erlang:get({This, state}), unitSelection})),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["RoomBasedCameraMovement::ActiveRoomChanged"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({erlang:get({erlang:get({This, state}), roomCamera}), changed}))}); false ->
            case lists:member(Switch_N119747, ["RoomBasedCameraMovement::IsCameraMoving"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({erlang:get({erlang:get({This, state}), roomCamera}), moving}))}); false ->
            case lists:member(Switch_N119747, ["RoomBasedCameraMovement::IsCameraZooming"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({erlang:get({erlang:get({This, state}), roomCamera}), zooming}))}); false ->
            case lists:member(Switch_N119747, ["RoomBasedCameraMovement::MoveCameraToActiveRoom"]) of true ->
                begin
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    Triggers = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Triggers),
                    case (erlang:get({Triggers, '$class'})):isEmpty(Triggers) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    (fun(Target_N121283) -> (erlang:get({Target_N121283, '$class'})):follow(Target_N121283, erlang:get({This, state}), erlang:get({This, selection}), allbinary_java:handout({(erlang:get({Triggers, '$class'})):get(Triggers, 0), gdObject}), (erlang:get({This, '$class'})):s(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6), (erlang:get({This, '$class'})):n(This, 7), (fun(Target_N121454) -> (erlang:get({Target_N121454, '$class'})):'SceneWindowWidth'(Target_N121454) end)(erlang:get({This, util})), (fun(Target_N121473) -> (erlang:get({Target_N121473, '$class'})):'SceneWindowHeight'(Target_N121473) end)(erlang:get({This, util}))) end)(erlang:get({erlang:get({This, state}), roomCamera})),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["Noise::Create"]) of true ->
                (fun(Target_N121524) -> (erlang:get({Target_N121524, '$class'})):putIfAbsent(Target_N121524, (erlang:get({This, '$class'})):s(This, 1), 1.0) end)(erlang:get({erlang:get({This, state}), noiseFrequencies})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Noise::SetSeed"]) of true ->
                (fun(Target_N121604) -> (erlang:get({Target_N121604, '$class'})):setSeed(Target_N121604, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({erlang:get({This, state}), noise})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Noise::SetFrequency"]) of true ->
                (fun(Target_N121688) -> (erlang:get({Target_N121688, '$class'})):put(Target_N121688, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 1)) end)(erlang:get({erlang:get({This, state}), noiseFrequencies})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Noise::SetOctaves"]) of true ->
                (fun(Target_N121782) -> (erlang:get({Target_N121782, '$class'})):put(Target_N121782, (erlang:get({This, '$class'})):s(This, 2), erlang:max(1, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)))) end)(erlang:get({erlang:get({This, state}), noiseOctaves})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Noise::SetPersistence"]) of true ->
                (fun(Target_N121907) -> (erlang:get({Target_N121907, '$class'})):put(Target_N121907, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 1)) end)(erlang:get({erlang:get({This, state}), noisePersistence})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Noise::SetLacunarity"]) of true ->
                (fun(Target_N122001) -> (erlang:get({Target_N122001, '$class'})):put(Target_N122001, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 1)) end)(erlang:get({erlang:get({This, state}), noiseLacunarity})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Checkpoints::SaveCheckpoint", "Checkpoints::CheckpointExist", "Checkpoints::LoadCheckpoint"]) of true ->
                begin
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    Save = lists:suffix("::SaveCheckpoint", erlang:get({This, 'type_pGDInstruction'})),
                    Exists = lists:suffix("::CheckpointExist", erlang:get({This, 'type_pGDInstruction'})),
                    case (fun(Target_N122285) -> (erlang:get({Target_N122285, '$class'})):isEmpty(Target_N122285) end)(erlang:get({This, selection})) of
                        true ->
                        throw({'$return', (Exists andalso erlang:get({This, 'inverted_pGDInstruction'}))});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', key}, (erlang:get({This, '$class'})):s(This, case Save of true -> 4; false -> case Exists of true -> 2; false -> 3 end end)),
                    erlang:put({local, ?MODULE, 'N113115', horizontal}, allbinary_java:string_concat(["__Checkpoints.Position.X", erlang:get({local, ?MODULE, 'N113115', key})])),
                    Vertical = allbinary_java:string_concat(["__Checkpoints.Position.Y", erlang:get({local, ?MODULE, 'N113115', key})]),
                    case Save of
                        true ->
                        erlang:put({local, ?MODULE, 'N113115', x}, (erlang:get({This, '$class'})):n(This, 2)),
                        erlang:put({local, ?MODULE, 'N113115', y}, (erlang:get({This, '$class'})):n(This, 3)),
                        erlang:put({local, ?MODULE, 'N113115', selectedOwner}, false),
                        try lists:foreach(fun(Item_N122665) -> erlang:put({local, ?MODULE, 'N113115', candidate}, Item_N122665),
                            case (fun(Target_N122676) -> (erlang:get({Target_N122676, '$class'})):contains(Target_N122676, erlang:get({local, ?MODULE, 'N113115', candidate})) end)(erlang:get({This, selection})) of
                                true ->
                                erlang:put({local, ?MODULE, 'N113115', selectedOwner}, true),
                                throw('$break');
                                false -> ok
                            end
                        end, allbinary_java:for_each_list(erlang:get({This, context}))) catch throw:'$break' -> ok end,
                        lists:foreach(fun(Item_N122782) -> erlang:put({local, ?MODULE, 'N113115', owner}, Item_N122782),
                            try
                            case (erlang:get({local, ?MODULE, 'N113115', selectedOwner}) andalso (erlang:get({local, ?MODULE, 'N113115', owner}) =/= (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})))) of
                                true ->
                                throw('$continue');
                                false -> ok
                            end,
                            (fun(Target_N122858) -> (erlang:get({Target_N122858, '$class'})):set(Target_N122858, allbinary_java:handout({erlang:get({local, ?MODULE, 'N113115', owner}), gdObject}), erlang:get({local, ?MODULE, 'N113115', horizontal}), erlang:get({local, ?MODULE, 'N113115', x})) end)(erlang:get({This, variables})),
                            (fun(Target_N122916) -> (erlang:get({Target_N122916, '$class'})):set(Target_N122916, allbinary_java:handout({erlang:get({local, ?MODULE, 'N113115', owner}), gdObject}), Vertical, erlang:get({local, ?MODULE, 'N113115', y})) end)(erlang:get({This, variables}))
                            catch throw:'$continue' -> ok end
                        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                        throw({'$return', true});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', owner}, allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})), gdObject})),
                    Present = ((fun(Target_N123115) -> (erlang:get({Target_N123115, '$class'})):has(Target_N123115, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), erlang:get({local, ?MODULE, 'N113115', horizontal})) end)(erlang:get({This, variables})) andalso (fun(Target_N123153) -> (erlang:get({Target_N123153, '$class'})):has(Target_N123153, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), Vertical) end)(erlang:get({This, variables}))),
                    case Exists of
                        true ->
                        throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= Present)});
                        false -> ok
                    end,
                    case ((not Present) andalso ((string:equal("yes", (erlang:get({This, '$class'})):p(This, 4), true) orelse string:equal("true", (erlang:get({This, '$class'})):p(This, 4), true)))) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', x}, case Present of true -> trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), erlang:get({local, ?MODULE, 'N113115', horizontal}))); false -> 0 end),
                    erlang:put({local, ?MODULE, 'N113115', y}, case Present of true -> trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), Vertical)); false -> 0 end),
                    Targets = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Targets),
                    lists:foreach(fun(Item_N123634) -> erlang:put({local, ?MODULE, 'N113115', target}, Item_N123634),
                        (fun(Target_N123645) -> (erlang:get({Target_N123645, '$class'})):setPosition(Target_N123645, erlang:get({local, ?MODULE, 'N113115', x}), erlang:get({local, ?MODULE, 'N113115', y}), (fun(Target_N123678) -> (erlang:get({Target_N123678, '$class'})):getZP(Target_N123678) end)(erlang:get({local, ?MODULE, 'N113115', target}))) end)(erlang:get({local, ?MODULE, 'N113115', target})),
                        (fun(Target_N123700) -> (erlang:get({Target_N123700, '$class'})):updateGDObject(Target_N123700, 0) end)(erlang:get({local, ?MODULE, 'N113115', target}))
                    end, allbinary_java:for_each_list(Targets)),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject"]) of true ->
                begin
                    Copies = (fun(Target_N123814) -> (erlang:get({Target_N123814, '$class'})):get(Target_N123814, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, 'namedObjects_pGDInstruction'})),
                    case (Copies =:= undefined) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    (erlang:get({Copies, '$class'})):createGrid(Copies, erlang:get({This, state}), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6), (erlang:get({This, '$class'})):n(This, 7), (erlang:get({This, '$class'})):s(This, 8), (erlang:get({This, '$class'})):s(This, 9), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 10))),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["RectangularFloodFill::RectangularFloodFill"]) of true ->
                begin
                    case (array:size(erlang:get({This, 'floodTiles_pGDInstruction'})) =:= 0) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    lists:foreach(fun(Rectangle) ->
                        (fun(Target_N124261) -> (erlang:get({Target_N124261, '$class'})):fill(Target_N124261, erlang:get({This, state}), allbinary_java:handout({Rectangle, gdObject}), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):s(This, 5), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 6))) end)(array:get(0, erlang:get({This, 'floodTiles_pGDInstruction'})))
                    end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["ChatBubble::ChatBubble::DrawChatBubble", "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag"]) of true ->
                (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N113115', name}), erlang:get({This, selection})),
                case ((fun(Target_N124526) -> (erlang:get({Target_N124526, '$class'})):isEmpty(Target_N124526) end)(erlang:get({This, selection})) orelse (erlang:get({This, 'bubble_pGDInstruction'}) =:= erlang:get(allbinary_java:static_key('GDChatBubble', 'NONE')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                (fun(Target_N124597) -> (erlang:get({Target_N124597, '$class'})):update(Target_N124597, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), (erlang:get({This, '$class'})):bubbleString(This, 0), (erlang:get({This, '$class'})):bubbleString(This, 1)) end)(erlang:get({This, 'bubble_pGDInstruction'})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SpriteMasking::Mask"]) of true ->
                Masks = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Masks),
                case (erlang:get({Masks, '$class'})):isEmpty(Masks) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                lists:foreach(fun(Item_N124917) -> erlang:put({local, ?MODULE, 'N113115', masked}, Item_N124917),
                    (fun(Target_N124928) -> (erlang:get({Target_N124928, '$class'})):clipToSprite(Target_N124928, (erlang:get({Masks, '$class'})):get(Masks, 0), erlang:get({This, 'maskAnchorX_pGDInstruction'}), erlang:get({This, 'maskAnchorY_pGDInstruction'})) end)(erlang:get({local, ?MODULE, 'N113115', masked}))
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', (not (fun(Target_N125044) -> (erlang:get({Target_N125044, '$class'})):isEmpty(Target_N125044) end)(erlang:get({This, selection})))}); false ->
            case lists:member(Switch_N119747, ["SpriteMasking::MaskWithShapePainter"]) of true ->
                Painters = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Painters),
                case (erlang:get({Painters, '$class'})):isEmpty(Painters) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                lists:foreach(fun(Item_N125266) -> erlang:put({local, ?MODULE, 'N113115', masked}, Item_N125266),
                    allbinary_java:rput({erlang:get({local, ?MODULE, 'N113115', masked}), fieldMask}, erlang:get({(erlang:get({Painters, '$class'})):get(Painters, 0), field}))
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', (not (fun(Target_N125381) -> (erlang:get({Target_N125381, '$class'})):isEmpty(Target_N125381) end)(erlang:get({This, selection})))}); false ->
            case lists:member(Switch_N119747, ["CurvedMovement::CreatePathFromSvg"]) of true ->
                (fun(Target_N125421) -> (erlang:get({Target_N125421, '$class'})):create(Target_N125421, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, state}), curves})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["CurvedMovement::ScalePath"]) of true ->
                (fun(Target_N125515) -> (erlang:get({Target_N125515, '$class'})):scale(Target_N125515, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({erlang:get({This, state}), curves})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetSceneVariableAsBoolean"]) of true ->
                BeforeFlag = case (fun(Target_N125645) -> (erlang:get({Target_N125645, '$class'})):has(Target_N125645, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})) of true -> (fun(Target_N125689) -> (erlang:get({Target_N125689, '$class'})):get(Target_N125689, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})); false -> undefined end,
                SceneFlag = (erlang:get({This, '$class'})):flag(This, case allbinary_java:instance_of(BeforeFlag, 'Number') of true -> ((erlang:get({(BeforeFlag), '$class'})):doubleValue((BeforeFlag)) =/= 0); false -> (erlang:get({true, '$class'})):equals(true, BeforeFlag) end),
                case allbinary_java:instance_of(BeforeFlag, 'Number') of
                    true ->
                    (fun(Target_N125982) -> (erlang:get({Target_N125982, '$class'})):set(Target_N125982, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name}), case SceneFlag of true -> 1; false -> 0 end) end)(erlang:get({This, variables}));
                    false ->
                    (fun(Target_N125922) -> (erlang:get({Target_N125922, '$class'})):set(Target_N125922, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name}), SceneFlag) end)(erlang:get({This, variables}))
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SceneVariableAsBoolean"]) of true ->
                FlagValue = (fun(Target_N126089) -> (erlang:get({Target_N126089, '$class'})):get(Target_N126089, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})),
                ActualFlag = case allbinary_java:instance_of(FlagValue, 'Number') of true -> ((erlang:get({(FlagValue), '$class'})):doubleValue((FlagValue)) =/= 0); false -> (erlang:get({true, '$class'})):equals(true, FlagValue) end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= ((ActualFlag =:= (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))))}); false ->
            case lists:member(Switch_N119747, ["ToggleSceneVariableAsBoolean"]) of true ->
                (erlang:get({This, '$class'})):toggle(This, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ToggleGlobalVariableAsBoolean"]) of true ->
                (erlang:get({This, '$class'})):toggle(This, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N113115', name})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["PushNumber", "SceneVariablePushNumber"]) of true ->
                (fun(Target_N126504) -> (erlang:get({Target_N126504, '$class'})):resize(Target_N126504, case (erlang:get({This, 'type_pGDInstruction'}) =:= "PushNumber") of true -> (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})); false -> erlang:get({This, scene}) end, erlang:get({local, ?MODULE, 'N113115', name}), 0, (erlang:get({This, '$class'})):n(This, 1), true) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["GlobalVariablePushString", "PushString"]) of true ->
                (fun(Target_N126664) -> (erlang:get({Target_N126664, '$class'})):pushString(Target_N126664, case (erlang:get({This, 'type_pGDInstruction'}) =:= "GlobalVariablePushString") of true -> erlang:get({This, game}); false -> (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})) end, erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ArrayTools::AppendAll"]) of true ->
                (fun(Target_N126803) -> (erlang:get({Target_N126803, '$class'})):appendAll(Target_N126803, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):p(This, 2)) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ArrayTools::ObjectShuffle"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                lists:foreach(fun(TargetLayer) ->
                    (fun(Target_N126955) -> (erlang:get({Target_N126955, '$class'})):reorder(Target_N126955, allbinary_java:handout({TargetLayer, gdObject}), (erlang:get({This, '$class'})):p(This, 2), true) end)(erlang:get({This, variables}))
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ArrayTools::Shuffle", "ArrayTools::Sort"]) of true ->
                (fun(Target_N127100) -> (erlang:get({Target_N127100, '$class'})):reorder(Target_N127100, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, 'type_pGDInstruction'}) =:= "ArrayTools::Shuffle")) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["VariableClearChildren", "ClearVariableChildren"]) of true ->
                allbinary_java:took({local, ?MODULE, 'N113115', owner}, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name}))),
                Children = (fun(Target_N127289) -> (erlang:get({Target_N127289, '$class'})):get(Target_N127289, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})),
                case allbinary_java:instance_of(Children, '') of
                    true ->
                    (fun(Target_N127605) -> (erlang:get({Target_N127605, '$class'})):set(Target_N127605, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), erlang:get({local, ?MODULE, 'N113115', name}), array:new(0, {default, array:new(0, {default, undefined})})) end)(erlang:get({This, variables}));
                    false ->
                    case ((Children =/= undefined) andalso (fun(Target_N127399) -> (erlang:get({Target_N127399, '$class'})):isArray(Target_N127399) end)(erlang:get({Children, '$class'}))) of
                    true ->
                    (fun(Target_N127508) -> (erlang:get({Target_N127508, '$class'})):set(Target_N127508, allbinary_java:handout({local, ?MODULE, 'N113115', owner}), erlang:get({local, ?MODULE, 'N113115', name}), 'JavaArray':newInstance((fun(Target_N127561) -> (erlang:get({Target_N127561, '$class'})):getComponentType(Target_N127561) end)(erlang:get({Children, '$class'})), 0)) end)(erlang:get({This, variables}));
                    false ->
                    case allbinary_java:instance_of(Children, 'HashMap') of
                    true ->
                    (erlang:get({(Children), '$class'})):clear((Children));
                    false -> ok
                end
                end
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SceneVariableRemoveAt", "GlobalVariableRemoveAt"]) of true ->
                (fun(Target_N127718) -> (erlang:get({Target_N127718, '$class'})):removeAt(Target_N127718, case (erlang:get({This, 'type_pGDInstruction'}) =:= "GlobalVariableRemoveAt") of true -> erlang:get({This, game}); false -> erlang:get({This, scene}) end, erlang:get({local, ?MODULE, 'N113115', name}), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SceneVariableChildCount"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N127881) -> (erlang:get({Target_N127881, '$class'})):count(Target_N127881, erlang:get({This, scene}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})), 1))}); false ->
            case lists:member(Switch_N119747, ["RemoveVariableAt"]) of true ->
                (fun(Target_N127949) -> (erlang:get({Target_N127949, '$class'})):resize(Target_N127949, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), erlang:get({local, ?MODULE, 'N113115', name}), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), 0, false) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["VariableRemoveChild"]) of true ->
                (fun(Target_N128063) -> (erlang:get({Target_N128063, '$class'})):removeChild(Target_N128063, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["VariableChildExists2"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N128176) -> (erlang:get({Target_N128176, '$class'})):has(Target_N128176, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N113115', name}), "."]), (erlang:get({This, '$class'})):s(This, 1)])) end)(erlang:get({This, variables})))}); false ->
            case lists:member(Switch_N119747, ["VariableChildCount"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N128308) -> (erlang:get({Target_N128308, '$class'})):count(Target_N128308, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})), 1))}); false ->
            case lists:member(Switch_N119747, ["CompareArgumentAsNumber"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):number(This, 'GDInstructionOperands':unquote(erlang:get({local, ?MODULE, 'N113115', name}))), 1))}); false ->
            case lists:member(Switch_N119747, ["CopyVariableToArgument", "CopyVariableToArgument2"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):copyToArgument(This, erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 1)))}); false ->
            case lists:member(Switch_N119747, ["CopyArgumentToVariable2"]) of true ->
                erlang:put({local, ?MODULE, 'N113115', key}, 'GDInstructionOperands':unquote(erlang:get({local, ?MODULE, 'N113115', name}))),
                case (not (fun(Target_N128634) -> (erlang:get({Target_N128634, '$class'})):containsKey(Target_N128634, allbinary_java:handout({local, ?MODULE, 'N113115', key})) end)(erlang:get({This, arguments}))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                Destination = (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 1)),
                (fun(Target_N128750) -> (erlang:get({Target_N128750, '$class'})):set(Target_N128750, (erlang:get({This, '$class'})):owner(This, Destination), Destination, 'GDInstruction':copyValue((fun(Target_N128817) -> (erlang:get({Target_N128817, '$class'})):get(Target_N128817, allbinary_java:handout({local, ?MODULE, 'N113115', key})) end)(erlang:get({This, arguments})))) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SendAsyncRequest"]) of true ->
                (fun(Target_N128879) -> (erlang:get({Target_N128879, '$class'})):request(Target_N128879, (erlang:get({This, '$class'})):s(This, 0), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), (erlang:get({This, '$class'})):p(This, 4), (erlang:get({This, '$class'})):p(This, 5), array:new(0, {default, undefined})) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["UnloadFile"]) of true ->
                (fun(Target_N129060) -> (erlang:get({Target_N129060, '$class'})):unloadStorage(Target_N129060, (erlang:get({This, '$class'})):s(This, 0)) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SpatialSound::SetSoundPosition"]) of true ->
                (fun(Target_N129128) -> (erlang:get({Target_N129128, '$class'})):positionSound(Target_N129128, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4)) end)(erlang:get({This, game})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SpatialSound::SetListenerPosition"]) of true ->
                (fun(Target_N129258) -> (erlang:get({Target_N129258, '$class'})):moveListener(Target_N129258, (erlang:get({This, '$class'})):n(This, 0), (erlang:get({This, '$class'})):n(This, 1), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({This, game})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["GlobalVariableAsBoolean"]) of true ->
                GlobalFlag = (fun(Target_N129377) -> (erlang:get({Target_N129377, '$class'})):get(Target_N129377, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})),
                ActiveFlag = case allbinary_java:instance_of(GlobalFlag, 'Number') of true -> ((erlang:get({(GlobalFlag), '$class'})):doubleValue((GlobalFlag)) =/= 0); false -> (erlang:get({true, '$class'})):equals(true, GlobalFlag) end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= ((ActiveFlag =:= (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))))}); false ->
            case lists:member(Switch_N119747, ["SetGlobalVariableAsBoolean"]) of true ->
                (fun(Target_N129657) -> (erlang:get({Target_N129657, '$class'})):set(Target_N129657, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N113115', name}), (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true")) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["GlobalVolume"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N129790) -> (erlang:get({Target_N129790, '$class'})):masterVolume(Target_N129790) end)(erlang:get({This, game})), 1))}); false ->
            case lists:member(Switch_N119747, ["Toolbar::SelectedTool"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((fun(Target_N129868) -> (erlang:get({Target_N129868, '$class'})):compareTo(Target_N129868, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, state}), selectedTool})), (erlang:get({This, '$class'})):p(This, 1), 0))}); false ->
            case lists:member(Switch_N119747, ["Toolbar::SetTool"]) of true ->
                allbinary_java:took({erlang:get({This, state}), selectedTool}, (erlang:get({This, '$class'})):s(This, 2)),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                lists:foreach(fun(Item_N130051) -> erlang:put({local, ?MODULE, 'N113115', button}, Item_N130051),
                    (fun(Target_N130062) -> (erlang:get({Target_N130062, '$class'})):setSwitch(Target_N130062, erlang:get({local, ?MODULE, 'N113115', button}), (fun(Target_N130090) -> (erlang:get({Target_N130090, '$class'})):equals(Target_N130090, (fun(Target_N130118) -> (erlang:get({Target_N130118, '$class'})):get(Target_N130118, allbinary_java:handout({erlang:get({local, ?MODULE, 'N113115', button}), gdObject}), "BuildingName") end)(erlang:get({This, variables}))) end)(erlang:get({erlang:get({This, state}), selectedTool}))) end)(erlang:get({This, state}))
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Toolbar::UpdateToolSelection"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                try lists:foreach(fun(Item_N130280) -> erlang:put({local, ?MODULE, 'N113115', button}, Item_N130280),
                    case (fun(Target_N130291) -> (erlang:get({Target_N130291, '$class'})):justSwitched(Target_N130291, erlang:get({local, ?MODULE, 'N113115', button}), true) end)(erlang:get({This, state})) of
                        true ->
                        lists:foreach(fun(OtherButton) ->
                            case (OtherButton =/= erlang:get({local, ?MODULE, 'N113115', button})) of
                                true ->
                                (fun(Target_N130370) -> (erlang:get({Target_N130370, '$class'})):setSwitch(Target_N130370, OtherButton, false) end)(erlang:get({This, state}));
                                false -> ok
                            end
                        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                        throw('$break');
                        false -> ok
                    end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))) catch throw:'$break' -> ok end,
                erlang:put({erlang:get({This, state}), selectedTool}, "None"),
                try lists:foreach(fun(Item_N130534) -> erlang:put({local, ?MODULE, 'N113115', button}, Item_N130534),
                    case (fun(Target_N130545) -> (erlang:get({Target_N130545, '$class'})):checked(Target_N130545, erlang:get({local, ?MODULE, 'N113115', button})) end)(erlang:get({This, state})) of
                        true ->
                        allbinary_java:took({erlang:get({This, state}), selectedTool}, allbinary_java:to_string((fun(Target_N130623) -> (erlang:get({Target_N130623, '$class'})):get(Target_N130623, allbinary_java:handout({erlang:get({local, ?MODULE, 'N113115', button}), gdObject}), "BuildingName") end)(erlang:get({This, variables})))),
                        throw('$break');
                        false -> ok
                    end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))) catch throw:'$break' -> ok end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetGlobalVolume", "ModGlobalVolume"]) of true ->
                (fun(Target_N130759) -> (erlang:get({Target_N130759, '$class'})):setMasterVolume(Target_N130759, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N130791) -> (erlang:get({Target_N130791, '$class'})):masterVolume(Target_N130791) end)(erlang:get({This, game})), 1)) end)(erlang:get({This, game})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetSoundChannelPitch", "SetSoundChannelVolume", "SetMusicChannelVolume", "ModVolumeMusicCanal", "ModPitchMusicChannel", "ModPlayingOffsetMusicChannel", "ModPlayingOffsetSoundChannel"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):adjustAudioChannel(This)}); false ->
            case lists:member(Switch_N119747, ["SoundChannelPlayingOffset", "MusicChannelPlayingOffset"]) of true ->
                Playback = (fun(Target_N130983) -> (erlang:get({Target_N130983, '$class'})):get(Target_N130983, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)((case ("SoundChannelPlayingOffset" =:= erlang:get({This, 'type_pGDInstruction'})) of true -> allbinary_java:handout({erlang:get({This, game}), soundChannels}); false -> allbinary_java:handout({erlang:get({This, game}), musicChannels}) end)),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, case (Playback =:= undefined) of true -> 0; false -> ((fun(Target_N131169) -> (erlang:get({Target_N131169, '$class'})):getMediaTime(Target_N131169) end)(erlang:get({Playback, player})) / 1000000.0) end, 2))}); false ->
            case lists:member(Switch_N119747, ["SoundChannelPitch"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, 'GDGlobals':pitch((fun(Target_N131274) -> (erlang:get({Target_N131274, '$class'})):get(Target_N131274, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({erlang:get({This, game}), soundChannels}))), 2))}); false ->
            case lists:member(Switch_N119747, ["StopSoundChannel"]) of true ->
                (fun(Target_N131359) -> (erlang:get({Target_N131359, '$class'})):stopSoundChannel(Target_N131359, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, game})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["StopMusicChannel"]) of true ->
                (fun(Target_N131435) -> (erlang:get({Target_N131435, '$class'})):stopMusicChannel(Target_N131435, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, game})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["UnloadAllAudio"]) of true ->
                begin erlang:erase({'$out_array', 'unloadAllAudio', 1, 1}), erlang:put({'$out_array_taking', 'unloadAllAudio', 1, 1}, true), OutArrayCall_N131511 = (fun(Target_N131511) -> (erlang:get({Target_N131511, '$class'})):unloadAllAudio(Target_N131511, allbinary_java:handout({This, 'channels_pGDInstruction'})) end)(erlang:get({This, game})), erlang:erase({'$out_array_taking', 'unloadAllAudio', 1, 1}), case erlang:erase({'$out_array', 'unloadAllAudio', 1, 1}) of undefined -> ok; OutArray_N131531 -> allbinary_java:out_array_back({This, 'channels_pGDInstruction'}, OutArray_N131531) end, OutArrayCall_N131511 end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["MusicPlaying"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N131587) -> (erlang:get({Target_N131587, '$class'})):musicPlaying(Target_N131587, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, game})))}); false ->
            case lists:member(Switch_N119747, ["MusicPaused"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N131671) -> (erlang:get({Target_N131671, '$class'})):musicPaused(Target_N131671, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, game})))}); false ->
            case lists:member(Switch_N119747, ["SoundChannelVolume"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N113115', channel}, (fun(Target_N131760) -> (erlang:get({Target_N131760, '$class'})):get(Target_N131760, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({erlang:get({This, game}), soundChannels}))),
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, case (erlang:get({local, ?MODULE, 'N113115', channel}) =:= undefined) of true -> 0; false -> (erlang:get({erlang:get({local, ?MODULE, 'N113115', channel}), volume}) + erlang:get({erlang:get({local, ?MODULE, 'N113115', channel}), volumeFraction})) end, 2))})
                end; false ->
            case lists:member(Switch_N119747, ["MusicChannelVolume", "MusicCanalVolume"]) of true ->
                Music = (fun(Target_N131988) -> (erlang:get({Target_N131988, '$class'})):get(Target_N131988, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({erlang:get({This, game}), musicChannels})),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, case (Music =:= undefined) of true -> 0; false -> (erlang:get({Music, volume}) + erlang:get({Music, volumeFraction})) end, 2))}); false ->
            case lists:member(Switch_N119747, ["FileSystem::MakeDirectory", "FileSystem.MakeDirectory"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N113115', created}, (fun(Target_N132219) -> (erlang:get({Target_N132219, '$class'})):makeDirectory(Target_N132219, (erlang:get({This, '$class'})):s(This, 0)) end)('GDDirectories':getInstance())),
                    case (not (fun(Target_N132283) -> (erlang:get({Target_N132283, '$class'})):isEmpty(Target_N132283) end)((erlang:get({This, '$class'})):p(This, 1))) of
                        true ->
                        (fun(Target_N132318) -> (erlang:get({Target_N132318, '$class'})):set(Target_N132318, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 1), case erlang:get({local, ?MODULE, 'N113115', created}) of true -> allbinary_java:handout(allbinary_java:static_key('GDDirectories', 'OK')); false -> allbinary_java:handout(allbinary_java:static_key('GDDirectories', 'ERROR')) end) end)(erlang:get({This, variables}));
                        false -> ok
                    end,
                    throw({'$return', erlang:get({local, ?MODULE, 'N113115', created})})
                end; false ->
            case lists:member(Switch_N119747, ["Screenshot::TakeScreenshot"]) of true ->
                (fun(Target_N132450) -> (erlang:get({Target_N132450, '$class'})):save(Target_N132450, (erlang:get({This, '$class'})):s(This, 1)) end)('GDScreenshot':getInstance()),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ShowLayer", "HideLayer"]) of true ->
                (fun(Target_N132536) -> (erlang:get({Target_N132536, '$class'})):setLayerVisible(Target_N132536, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, 'type_pGDInstruction'}) =:= "ShowLayer")) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["LayerVisible"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N132645) -> (erlang:get({Target_N132645, '$class'})):layerVisible(Target_N132645, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SetWindowTitle"]) of true ->
                (fun(Target_N132706) -> (erlang:get({Target_N132706, '$class'})):setTitle(Target_N132706, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({'ABToGBUtil':getInstance(), abCanvas})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetAdaptGameResolutionAtRuntime"]) of true ->
                (fun(Target_N132787) -> (erlang:get({Target_N132787, '$class'})):setAdaptResolution(Target_N132787, ((("yes" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 1))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true")), case (array:size(erlang:get({This, 'parameters_pGDInstruction'})) >= 4) of true -> allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)); false -> 0 end, case (array:size(erlang:get({This, 'parameters_pGDInstruction'})) >= 4) of true -> allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)); false -> 0 end) end)(erlang:get({This, util})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetGameResolutionResizeMode"]) of true ->
                (fun(Target_N133074) -> (erlang:get({Target_N133074, '$class'})):setResizeMode(Target_N133074, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, util})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["HideCursor", "CacheSouris"]) of true ->
                (fun(Target_N133155) -> (erlang:get({Target_N133155, '$class'})):setVisible(Target_N133155, false) end)('GDPointer':getInstance()),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ShowCursor", "MontreSouris"]) of true ->
                (fun(Target_N133227) -> (erlang:get({Target_N133227, '$class'})):setVisible(Target_N133227, true) end)('GDPointer':getInstance()),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["IsMouseInsideCanvas"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N133301) -> (erlang:get({Target_N133301, '$class'})):mouseInsideCanvas(Target_N133301) end)(erlang:get({This, util})))}); false ->
            case lists:member(Switch_N119747, ["CameraBorderLeft"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N133368) -> (erlang:get({Target_N133368, '$class'})):cameraLeft(Target_N133368, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})), 3))}); false ->
            case lists:member(Switch_N119747, ["CameraBorderTop"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N133462) -> (erlang:get({Target_N133462, '$class'})):cameraTop(Target_N133462, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})), 3))}); false ->
            case lists:member(Switch_N119747, ["CameraBorderRight"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N133560) -> (erlang:get({Target_N133560, '$class'})):cameraLeft(Target_N133560, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})) + (fun(Target_N133600) -> (erlang:get({Target_N133600, '$class'})):'SceneWindowWidth'(Target_N133600) end)(erlang:get({This, util}))), 3))}); false ->
            case lists:member(Switch_N119747, ["CameraBorderBottom"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N133678) -> (erlang:get({Target_N133678, '$class'})):cameraTop(Target_N133678, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})) + (fun(Target_N133718) -> (erlang:get({Target_N133718, '$class'})):'SceneWindowHeight'(Target_N133718) end)(erlang:get({This, util}))), 3))}); false ->
            case lists:member(Switch_N119747, ["CameraAngle"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N133792) -> (erlang:get({Target_N133792, '$class'})):getOrDefault(Target_N133792, (erlang:get({This, '$class'})):s(This, 3), 0.0) end)(erlang:get({erlang:get({This, state}), cameraAngles})), 1))}); false ->
            case lists:member(Switch_N119747, ["SetCameraAngle", "RotateCamera"]) of true ->
                AngleLayer = (erlang:get({This, '$class'})):s(This, 3),
                PreviousAngle = (fun(Target_N133951) -> (erlang:get({Target_N133951, '$class'})):getOrDefault(Target_N133951, AngleLayer, 0.0) end)(erlang:get({erlang:get({This, state}), cameraAngles})),
                erlang:put({local, ?MODULE, 'N113115', angleValue}, (erlang:get({This, '$class'})):n(This, 2)),
                begin
                    Switch_N134046 = (erlang:get({This, '$class'})):p(This, 1),
                    case lists:member(Switch_N134046, ["+"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', angleValue}, (PreviousAngle + erlang:get({local, ?MODULE, 'N113115', angleValue}))),
                        ok; false ->
                    case lists:member(Switch_N134046, ["-"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', angleValue}, (PreviousAngle - erlang:get({local, ?MODULE, 'N113115', angleValue}))),
                        ok; false ->
                    case lists:member(Switch_N134046, ["*"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', angleValue}, (PreviousAngle * erlang:get({local, ?MODULE, 'N113115', angleValue}))),
                        ok; false ->
                    case lists:member(Switch_N134046, ["/"]) of true ->
                        case (erlang:get({local, ?MODULE, 'N113115', angleValue}) == 0.0) of
                            true ->
                            throw({'$return', false});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N113115', angleValue}, (PreviousAngle / erlang:get({local, ?MODULE, 'N113115', angleValue}))),
                        ok; false ->
                    case lists:member(Switch_N134046, ["=", ""]) of true ->
                        ok; false ->
                    begin
                        erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Camera rotation operator ", (erlang:get({This, '$class'})):p(This, 1)])}) end end end end end end
                end,
                (fun(Target_N134425) -> (erlang:get({Target_N134425, '$class'})):put(Target_N134425, AngleLayer, erlang:get({local, ?MODULE, 'N113115', angleValue})) end)(erlang:get({erlang:get({This, state}), cameraAngles})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetGameResolutionSize"]) of true ->
                (fun(Target_N134499) -> (erlang:get({Target_N134499, '$class'})):setResolution(Target_N134499, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))) end)(erlang:get({This, util})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["FollowObjectsWithCamera::FollowObjectsWithCamera", "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):followGroup(This)}); false ->
            case lists:member(Switch_N119747, ["CopyCameraSettings::CopyCameraSettings"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):copyView(This)}); false ->
            case lists:member(Switch_N119747, ["TravelToRandomPositions::TravelToRandomPositions"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):travel(This, Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["Tween::TweenSceneVariableNumber3"]) of true ->
                (fun(Target_N134726) -> (erlang:get({Target_N134726, '$class'})):startSceneVariable(Target_N134726, erlang:get({This, scene}), allbinary_java:handout({This, variables}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 2)), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):s(This, 4), (fun(Target_N134862) -> (erlang:get({Target_N134862, '$class'})):sceneTime(Target_N134862) end)(erlang:get({This, state})), erlang:round((1000.0 * (erlang:get({This, '$class'})):n(This, 5)))) end)(erlang:get({erlang:get({This, state}), tweens})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Tween::TweenCameraPosition"]) of true ->
                (fun(Target_N134957) -> (erlang:get({Target_N134957, '$class'})):startCamera(Target_N134957, erlang:get({This, state}), (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 4), ((erlang:get({This, '$class'})):n(This, 2) - ((fun(Target_N135058) -> (erlang:get({Target_N135058, '$class'})):'SceneWindowWidth'(Target_N135058) end)(erlang:get({This, util})) / 2.0)), ((erlang:get({This, '$class'})):n(This, 3) - ((fun(Target_N135109) -> (erlang:get({Target_N135109, '$class'})):'SceneWindowHeight'(Target_N135109) end)(erlang:get({This, util})) / 2.0)), (erlang:get({This, '$class'})):s(This, 6), erlang:round((erlang:get({This, '$class'})):n(This, 5))) end)(erlang:get({erlang:get({This, state}), tweens})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ZoomCamera"]) of true ->
                (fun(Target_N135219) -> (erlang:get({Target_N135219, '$class'})):setCameraZoom(Target_N135219, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 1)) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetCameraCenterX"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):moveCamera(This, true)}); false ->
            case lists:member(Switch_N119747, ["SetCameraCenterY"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):moveCamera(This, false)}); false ->
            case lists:member(Switch_N119747, ["ClampCamera"]) of true ->
                (erlang:get({This, '$class'})):clampCamera(This),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["DragCameraWithPointer::DragCameraWithPointer"]) of true ->
                (erlang:get({This, '$class'})):dragCamera(This),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["PauseMusicChannel", "ResumeMusicChannel", "RePlaySoundCanal", "PauseSoundCanal", "FadeMusicVolume", "FadeSoundVolume"]) of true ->
                erlang:put({local, ?MODULE, 'N113115', channel}, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))),
                case (erlang:get({local, ?MODULE, 'N113115', channel}) >= 0) of
                    true ->
                    (fun(Target_N135605) -> (erlang:get({Target_N135605, '$class'})):channel(Target_N135605, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N113115', channel}), erlang:get({This, 'type_pGDInstruction'}), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({This, state}));
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["MouseX", "CursorX"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N135776) -> (erlang:get({Target_N135776, '$class'})):'MouseX'(Target_N135776) end)(erlang:get({This, util})) + (fun(Target_N135795) -> (erlang:get({Target_N135795, '$class'})):getOrDefault(Target_N135795, (erlang:get({This, '$class'})):s(This, 3), 0) end)(erlang:get({erlang:get({This, state}), cameraX}))), 1))}); false ->
            case lists:member(Switch_N119747, ["MouseY", "SourisY"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N135919) -> (erlang:get({Target_N135919, '$class'})):'MouseY'(Target_N135919) end)(erlang:get({This, util})) + (fun(Target_N135938) -> (erlang:get({Target_N135938, '$class'})):getOrDefault(Target_N135938, (erlang:get({This, '$class'})):s(This, 3), 0) end)(erlang:get({erlang:get({This, state}), cameraY}))), 1))}); false ->
            case lists:member(Switch_N119747, ["SoundPaused"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N136033) -> (erlang:get({Target_N136033, '$class'})):soundPaused(Target_N136033, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, game})))}); false ->
            case lists:member(Switch_N119747, ["SoundStopped"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N136117) -> (erlang:get({Target_N136117, '$class'})):soundStopped(Target_N136117, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, game})))}); false ->
            case lists:member(Switch_N119747, ["SoundPlaying"]) of true ->
                SoundIndex = allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((not (fun(Target_N136268) -> (erlang:get({Target_N136268, '$class'})):soundPaused(Target_N136268, SoundIndex) end)(erlang:get({This, game}))) andalso (not (fun(Target_N136303) -> (erlang:get({Target_N136303, '$class'})):soundStopped(Target_N136303, SoundIndex) end)(erlang:get({This, game}))))))}); false ->
            case lists:member(Switch_N119747, ["VarScene"]) of true ->
                case (string:find(erlang:get({local, ?MODULE, 'N113115', name}), "[") =/= nomatch) of
                    true ->
                    Reference = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                    erlang:put({local, ?MODULE, 'N113115', left}, case (fun(Target_N136462) -> (erlang:get({Target_N136462, '$class'})):has(Target_N136462, erlang:get({This, scene}), Reference) end)(erlang:get({This, variables})) of true -> (fun(Target_N136507) -> (erlang:get({Target_N136507, '$class'})):doubleValue(Target_N136507) end)(((fun(Target_N136520) -> (erlang:get({Target_N136520, '$class'})):get(Target_N136520, erlang:get({This, scene}), Reference) end)(erlang:get({This, variables})))); false -> 0 end),
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, erlang:get({local, ?MODULE, 'N113115', left}), 1))});
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):number(This, erlang:get({local, ?MODULE, 'N113115', name})), 1))}); false ->
            case lists:member(Switch_N119747, ["NumberVariable"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):number(This, erlang:get({local, ?MODULE, 'N113115', name})), 1))}); false ->
            case lists:member(Switch_N119747, ["StringVariable"]) of true ->
                StringField = case (string:find(erlang:get({local, ?MODULE, 'N113115', name}), "].") =/= nomatch) of true -> (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})); false -> erlang:get({local, ?MODULE, 'N113115', name}) end,
                StringOwner = (erlang:get({This, '$class'})):owner(This, StringField),
                CurrentText = case (fun(Target_N136894) -> (erlang:get({Target_N136894, '$class'})):has(Target_N136894, StringOwner, StringField) end)(erlang:get({This, variables})) of true -> (fun(Target_N136936) -> (erlang:get({Target_N136936, '$class'})):toString(Target_N136936) end)((fun(Target_N136943) -> (erlang:get({Target_N136943, '$class'})):get(Target_N136943, StringOwner, StringField) end)(erlang:get({This, variables}))); false -> "" end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((erlang:get({CurrentText, '$class'})):compareTo(CurrentText, (erlang:get({This, '$class'})):s(This, 2)), (erlang:get({This, '$class'})):p(This, 1), 0))}); false ->
            case lists:member(Switch_N119747, ["SetStringVariable"]) of true ->
                (fun(Target_N137116) -> (erlang:get({Target_N137116, '$class'})):set(Target_N137116, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), case (string:find(erlang:get({local, ?MODULE, 'N113115', name}), "].") =/= nomatch) of true -> (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})); false -> erlang:get({local, ?MODULE, 'N113115', name}) end, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["JSONToVariableStructure2", "JSONToGlobalVariableStructure"]) of true ->
                Serialized = (erlang:get({This, '$class'})):s(This, 0),
                case (Serialized =:= "") of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                Parsed = 'JSONObject':new(Serialized),
                DestinationPath = (erlang:get({This, '$class'})):p(This, 1),
                DestinationOwner = case (erlang:get({This, 'type_pGDInstruction'}) =:= "JSONToVariableStructure2") of true -> erlang:get({This, scene}); false -> erlang:get({This, game}) end,
                case (fun(Target_N137558) -> (erlang:get({Target_N137558, '$class'})):has(Target_N137558, DestinationOwner, DestinationPath) end)(erlang:get({This, variables})) of
                    true ->
                    (erlang:get({This, '$class'})):readStructure(This, (fun(Target_N137687) -> (erlang:get({Target_N137687, '$class'})):get(Target_N137687, DestinationOwner, DestinationPath) end)(erlang:get({This, variables})), Parsed);
                    false ->
                    (fun(Target_N137604) -> (erlang:get({Target_N137604, '$class'})):set(Target_N137604, DestinationOwner, DestinationPath, (erlang:get({This, '$class'})):jsonValue(This, Parsed)) end)(erlang:get({This, variables}))
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ModVarGlobalTxt"]) of true ->
                GlobalTextPath = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                FieldDot = allbinary_java:index_of(GlobalTextPath, $.),
                RootField = case (FieldDot > 0) of true -> string:slice(GlobalTextPath, 0, (FieldDot) - (0)); false -> GlobalTextPath end,
                case ((fun(Target_N137977) -> (erlang:get({Target_N137977, '$class'})):containsKey(Target_N137977, GlobalTextPath) end)(erlang:get({erlang:get({This, game}), implicitStructureStrings})) orelse (not (fun(Target_N138019) -> (erlang:get({Target_N138019, '$class'})):has(Target_N138019, erlang:get({This, game}), RootField) end)(erlang:get({This, variables})))) of
                    true ->
                    (fun(Target_N138070) -> (erlang:get({Target_N138070, '$class'})):put(Target_N138070, GlobalTextPath, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, game}), implicitStructureStrings})),
                    throw({'$return', true});
                    false -> ok
                end,
                (fun(Target_N138141) -> (erlang:get({Target_N138141, '$class'})):set(Target_N138141, erlang:get({This, game}), GlobalTextPath, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ModVarGlobal"]) of true ->
                (fun(Target_N138228) -> (erlang:get({Target_N138228, '$class'})):set(Target_N138228, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({This, '$class'})):adjusted(This, (erlang:get({This, '$class'})):numericVariable(This, erlang:get({This, game}), erlang:get({local, ?MODULE, 'N113115', name})), 1)) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ModVarSceneTxt"]) of true ->
                TextPath = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                TextPrefix = case (("+" =:= (erlang:get({This, '$class'})):p(This, 1)) andalso (fun(Target_N138459) -> (erlang:get({Target_N138459, '$class'})):has(Target_N138459, erlang:get({This, scene}), TextPath) end)(erlang:get({This, variables}))) of true -> allbinary_java:to_string((fun(Target_N138522) -> (erlang:get({Target_N138522, '$class'})):get(Target_N138522, erlang:get({This, scene}), TextPath) end)(erlang:get({This, variables}))); false -> "" end,
                (fun(Target_N138585) -> (erlang:get({Target_N138585, '$class'})):set(Target_N138585, erlang:get({This, scene}), TextPath, allbinary_java:string_concat([TextPrefix, (erlang:get({This, '$class'})):s(This, 2)])) end)(erlang:get({This, variables})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ModVarScene"]) of true ->
                NumericPath = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                Next = (erlang:get({This, '$class'})):n(This, 2),
                Accumulate = ((fun(Target_N138808) -> (erlang:get({Target_N138808, '$class'})):contains(Target_N138808, "TimeDelta(") end)((erlang:get({This, '$class'})):p(This, 2)) andalso ((("+" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse ("-" =:= (erlang:get({This, '$class'})):p(This, 1))))),
                Stored = case (("=" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse (not (fun(Target_N138991) -> (erlang:get({Target_N138991, '$class'})):has(Target_N138991, erlang:get({This, scene}), NumericPath) end)(erlang:get({This, variables})))) of true -> 0; false -> (fun(Target_N139034) -> (erlang:get({Target_N139034, '$class'})):doubleValue(Target_N139034) end)(((fun(Target_N139047) -> (erlang:get({Target_N139047, '$class'})):get(Target_N139047, erlang:get({This, scene}), NumericPath) end)(erlang:get({This, variables})))) end,
                Prior = case Accumulate of true -> (Stored + (fun(Target_N139165) -> (erlang:get({Target_N139165, '$class'})):getOrDefault(Target_N139165, NumericPath, 0.0) end)(erlang:get({erlang:get({This, state}), sceneFractions}))); false -> Stored end,
                erlang:put({local, ?MODULE, 'N113115', result}, 0.0),
                begin
                    Switch_N139251 = (erlang:get({This, '$class'})):p(This, 1),
                    case lists:member(Switch_N139251, ["+"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', result}, (Prior + Next)),
                        ok; false ->
                    case lists:member(Switch_N139251, ["-"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', result}, (Prior - Next)),
                        ok; false ->
                    case lists:member(Switch_N139251, ["*"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', result}, (Prior * Next)),
                        ok; false ->
                    case lists:member(Switch_N139251, ["/"]) of true ->
                        erlang:put({local, ?MODULE, 'N113115', result}, (Prior / Next)),
                        ok; false ->
                    begin
                        erlang:put({local, ?MODULE, 'N113115', result}, Next) end end end end end
                end,
                (fun(Target_N139541) -> (erlang:get({Target_N139541, '$class'})):set(Target_N139541, erlang:get({This, scene}), NumericPath, erlang:get({local, ?MODULE, 'N113115', result})) end)(erlang:get({This, variables})),
                case ((fun(Target_N139598) -> (erlang:get({Target_N139598, '$class'})):contains(Target_N139598, ".DraggableSliderControl::") end)((erlang:get({This, '$class'})):p(This, 2)) orelse (((("=" =:= (erlang:get({This, '$class'})):p(This, 1)) andalso (((fun(Target_N139682) -> (erlang:get({Target_N139682, '$class'})):contains(Target_N139682, "/") end)((erlang:get({This, '$class'})):p(This, 2)) orelse (fun(Target_N139715) -> (erlang:get({Target_N139715, '$class'})):contains(Target_N139715, "ExtendedMath::") end)((erlang:get({This, '$class'})):p(This, 2))))) andalso (erlang:get({local, ?MODULE, 'N113115', result}) /= allbinary_java:math_rint(erlang:get({local, ?MODULE, 'N113115', result})))))) of
                    true ->
                    (fun(Target_N139851) -> (erlang:get({Target_N139851, '$class'})):put(Target_N139851, NumericPath, erlang:get({local, ?MODULE, 'N113115', result})) end)(erlang:get({erlang:get({This, state}), sliderNumbers}));
                    false ->
                    (fun(Target_N139802) -> (erlang:get({Target_N139802, '$class'})):remove(Target_N139802, NumericPath) end)(erlang:get({erlang:get({This, state}), sliderNumbers}))
                end,
                case Accumulate of
                    true ->
                    Written = (fun(Target_N139988) -> (erlang:get({Target_N139988, '$class'})):doubleValue(Target_N139988) end)(((fun(Target_N140001) -> (erlang:get({Target_N140001, '$class'})):get(Target_N140001, erlang:get({This, scene}), NumericPath) end)(erlang:get({This, variables})))),
                    (fun(Target_N140068) -> (erlang:get({Target_N140068, '$class'})):put(Target_N140068, NumericPath, (erlang:get({local, ?MODULE, 'N113115', result}) - Written)) end)(erlang:get({erlang:get({This, state}), sceneFractions}));
                    false ->
                    (fun(Target_N139924) -> (erlang:get({Target_N139924, '$class'})):remove(Target_N139924, NumericPath) end)(erlang:get({erlang:get({This, state}), sceneFractions}))
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SetNumberVariable"]) of true ->
                case ((string:find(erlang:get({local, ?MODULE, 'N113115', name}), "].") =/= nomatch) andalso (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N113115', name}), $[) > 0)) of
                    true ->
                    Field = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                    Root = (erlang:get({This, '$class'})):owner(This, Field),
                    PriorChildValue = case ("=" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> 0; false -> (erlang:get({This, '$class'})):numericVariable(This, Root, Field) end,
                    (fun(Target_N140439) -> (erlang:get({Target_N140439, '$class'})):set(Target_N140439, Root, Field, (erlang:get({This, '$class'})):adjusted(This, PriorChildValue, 1)) end)(erlang:get({This, variables})),
                    throw({'$return', true});
                    false -> ok
                end,
                case (((((string:find(erlang:get({local, ?MODULE, 'N113115', name}), ".") =/= nomatch) andalso (not lists:prefix("this.", erlang:get({local, ?MODULE, 'N113115', name})))) andalso (fun(Target_N140585) -> (erlang:get({Target_N140585, '$class'})):has(Target_N140585, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), string:slice(erlang:get({local, ?MODULE, 'N113115', name}), 0, (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N113115', name}), $.)) - (0))) end)(erlang:get({This, variables})))) orelse ((((allbinary_java:index_of(erlang:get({local, ?MODULE, 'N113115', name}), $[) > 0) andalso lists:suffix("]", erlang:get({local, ?MODULE, 'N113115', name}))) andalso (fun(Target_N140744) -> (erlang:get({Target_N140744, '$class'})):has(Target_N140744, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), string:slice(erlang:get({local, ?MODULE, 'N113115', name}), 0, (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N113115', name}), $[)) - (0))) end)(erlang:get({This, variables}))))) of
                    true ->
                    Path = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                    VariableOwner = (erlang:get({This, '$class'})):owner(This, Path),
                    OldValue = case ("=" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> 0; false -> (erlang:get({This, '$class'})):numericVariable(This, VariableOwner, Path) end,
                    (fun(Target_N141058) -> (erlang:get({Target_N141058, '$class'})):set(Target_N141058, VariableOwner, Path, (erlang:get({This, '$class'})):adjusted(This, OldValue, 1)) end)(erlang:get({This, variables})),
                    throw({'$return', true});
                    false -> ok
                end,
                case (("=" =:= (erlang:get({This, '$class'})):p(This, 1)) andalso (fun(Target_N141174) -> (erlang:get({Target_N141174, '$class'})):has(Target_N141174, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables}))) of
                    true ->
                    (fun(Target_N141235) -> (erlang:get({Target_N141235, '$class'})):set(Target_N141235, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name})), erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({This, variables})),
                    throw({'$return', true});
                    false -> ok
                end,
                Previous = (fun(Target_N141335) -> (erlang:get({Target_N141335, '$class'})):getOrDefault(Target_N141335, erlang:get({local, ?MODULE, 'N113115', name}), 0.0) end)(erlang:get({erlang:get({This, state}), eventNumbers})),
                Operand = (erlang:get({This, '$class'})):n(This, 2),
                begin
                    Switch_N141437 = (erlang:get({This, '$class'})):p(This, 1),
                    case lists:member(Switch_N141437, ["+"]) of true ->
                        (fun(Target_N141477) -> (erlang:get({Target_N141477, '$class'})):put(Target_N141477, erlang:get({local, ?MODULE, 'N113115', name}), (Previous + Operand)) end)(erlang:get({erlang:get({This, state}), eventNumbers})),
                        ok; false ->
                    case lists:member(Switch_N141437, ["-"]) of true ->
                        (fun(Target_N141559) -> (erlang:get({Target_N141559, '$class'})):put(Target_N141559, erlang:get({local, ?MODULE, 'N113115', name}), (Previous - Operand)) end)(erlang:get({erlang:get({This, state}), eventNumbers})),
                        ok; false ->
                    case lists:member(Switch_N141437, ["*"]) of true ->
                        (fun(Target_N141641) -> (erlang:get({Target_N141641, '$class'})):put(Target_N141641, erlang:get({local, ?MODULE, 'N113115', name}), (Previous * Operand)) end)(erlang:get({erlang:get({This, state}), eventNumbers})),
                        ok; false ->
                    case lists:member(Switch_N141437, ["/"]) of true ->
                        (fun(Target_N141723) -> (erlang:get({Target_N141723, '$class'})):put(Target_N141723, erlang:get({local, ?MODULE, 'N113115', name}), (Previous / Operand)) end)(erlang:get({erlang:get({This, state}), eventNumbers})),
                        ok; false ->
                    begin
                        (fun(Target_N141798) -> (erlang:get({Target_N141798, '$class'})):put(Target_N141798, erlang:get({local, ?MODULE, 'N113115', name}), Operand) end)(erlang:get({erlang:get({This, state}), eventNumbers})) end end end end end
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["PinchGesture::IsPinching"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N141891) -> (erlang:get({Target_N141891, '$class'})):pinching(Target_N141891) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["TouchX", "TouchY"]) of true ->
                erlang:put({local, ?MODULE, 'N113115', horizontal}, (erlang:get({This, 'type_pGDInstruction'}) =:= "TouchX")),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N142031) -> (erlang:get({Target_N142031, '$class'})):touchCoordinate(Target_N142031, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), erlang:get({local, ?MODULE, 'N113115', horizontal})) end)(erlang:get({This, state})) + (case erlang:get({local, ?MODULE, 'N113115', horizontal}) of true -> (fun(Target_N142141) -> (erlang:get({Target_N142141, '$class'})):cameraLeft(Target_N142141, (erlang:get({This, '$class'})):s(This, 4)) end)(erlang:get({This, state})); false -> (fun(Target_N142101) -> (erlang:get({Target_N142101, '$class'})):cameraTop(Target_N142101, (erlang:get({This, '$class'})):s(This, 4)) end)(erlang:get({This, state})) end)), 2))}); false ->
            case lists:member(Switch_N119747, ["HasTouchEnded"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N142226) -> (erlang:get({Target_N142226, '$class'})):ended(Target_N142226, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SystemInfo::HasTouchScreen"]) of true ->
                TouchScreenFactory = 'TouchScreenFactory':getInstance(),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((erlang:get({TouchScreenFactory, '$class'})):isTouch(TouchScreenFactory) andalso (((not (fun(Target_N142398) -> (erlang:get({Target_N142398, '$class'})):isFingerControls(Target_N142398) end)('GDConfig':getInstance())) orelse ((erlang:get({TouchScreenFactory, '$class'})):getTouchScreenType(TouchScreenFactory) =/= erlang:get({'TouchScreenTypesFactory':getInstance(), 'NOTOUCH'})))))))}); false ->
            case lists:member(Switch_N119747, ["SystemInfo::IsPreview"]) of true ->
                throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})}); false ->
            case lists:member(Switch_N119747, ["AnyKeyReleased"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N142539) -> (erlang:get({Target_N142539, '$class'})):anyKeyReleased(Target_N142539) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["VoiceRecognition::StartListening"]) of true ->
                (fun(Target_N142579) -> (erlang:get({Target_N142579, '$class'})):listen(Target_N142579, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({erlang:get({This, state}), voiceRecognition})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["VoiceRecognition::OnSuccess"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N142670) -> (erlang:get({Target_N142670, '$class'})):success(Target_N142670) end)(erlang:get({erlang:get({This, state}), voiceRecognition})))}); false ->
            case lists:member(Switch_N119747, ["VoiceRecognition::OnError"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N142733) -> (erlang:get({Target_N142733, '$class'})):failed(Target_N142733) end)(erlang:get({erlang:get({This, state}), voiceRecognition})))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::C_Any_Button_pressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N142796) -> (erlang:get({Target_N142796, '$class'})):buttonHeld(Target_N142796, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), "") end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::C_Button_released"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N142884) -> (erlang:get({Target_N142884, '$class'})):buttonReleased(Target_N142884, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SpriteMultitouchJoystick::StickForce", "SpriteMultitouchJoystick::StickAngle"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((fun(Target_N143016) -> (erlang:get({Target_N143016, '$class'})):touchStick(Target_N143016, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), (erlang:get({This, '$class'})):s(This, 4), lists:suffix("StickAngle", erlang:get({This, 'type_pGDInstruction'}))) end)(erlang:get({This, state})), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):n(This, 2)))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::StickForce"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((fun(Target_N143199) -> (erlang:get({Target_N143199, '$class'})):stick(Target_N143199, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), (erlang:get({This, '$class'})):s(This, 4), false) end)(erlang:get({This, state})), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):n(This, 2)))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::IsButtonJustPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N143343) -> (erlang:get({Target_N143343, '$class'})):gamepadJustPressed(Target_N143343, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::C_any_button_released"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N143445) -> (erlang:get({Target_N143445, '$class'})):anyGamepadButtonReleased(Target_N143445, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SpriteMultitouchJoystick::HasTouchStartedOnScreenSide"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N143529) -> (erlang:get({Target_N143529, '$class'})):touchBeganOnSide(Target_N143529, string:equal("Left", (erlang:get({This, '$class'})):s(This, 2), true), (fun(Target_N143582) -> (erlang:get({Target_N143582, '$class'})):'SceneWindowWidth'(Target_N143582) end)(erlang:get({This, util}))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Player::IsSteppingOnFloor"]) of true ->
                begin
                    End = (((array:size(erlang:get({This, 'parameters_pGDInstruction'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
                    AnimationIndex = 'Integer':parseInt((erlang:get({This, '$class'})):p(This, End)),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    lists:foreach(fun(Player) ->
                        try
                        case ((not (fun(Target_N143821) -> (erlang:get({Target_N143821, '$class'})):grounded(Target_N143821, Player) end)(erlang:get({erlang:get({This, state}), platforms}))) orelse (not (fun(Target_N143864) -> (erlang:get({Target_N143864, '$class'})):equals(Target_N143864, (fun(Target_N143895) -> (erlang:get({Target_N143895, '$class'})):getAnimationFromIndex(Target_N143895, erlang:get({erlang:get({Player, gdObject}), animation})) end)(erlang:get({Player, gdObject}))) end)((erlang:get({This, '$class'})):p(This, AnimationIndex)))) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        Frame = (fun(Target_N143979) -> (erlang:get({Target_N143979, '$class'})):getFrame(Target_N143979) end)((erlang:get({Player, '$class'})):getIndexedAnimationInterface(Player)),
                        lists:foreach(fun(I) ->
                            case (Frame =:= 'Integer':parseInt((erlang:get({This, '$class'})):p(This, I))) of
                                true ->
                                throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))});
                                false -> ok
                            end
                        end, allbinary_java:seq((((AnimationIndex + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), End - 1))
                        catch throw:'$continue' -> ok end
                    end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                    throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})})
                end; false ->
            case lists:member(Switch_N119747, ["MousePointerLock::RequestPointerLock"]) of true ->
                (fun(Target_N144267) -> (erlang:get({Target_N144267, '$class'})):request(Target_N144267, (fun(Target_N144295) -> (erlang:get({Target_N144295, '$class'})):'MouseX'(Target_N144295) end)(erlang:get({This, util})), (fun(Target_N144314) -> (erlang:get({Target_N144314, '$class'})):'MouseY'(Target_N144314) end)(erlang:get({This, util}))) end)(erlang:get({erlang:get({This, state}), relativePointer})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::ExitPointerLock"]) of true ->
                (fun(Target_N144363) -> (erlang:get({Target_N144363, '$class'})):exit(Target_N144363) end)(erlang:get({erlang:get({This, state}), relativePointer})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::isPointerActuallyLocked"]) of true ->
                throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::isPointerLockUnavailable"]) of true ->
                throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::isPointerLocked", "MousePointerLock::isEmulatingPointerLock"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N144513) -> (erlang:get({Target_N144513, '$class'})):active(Target_N144513) end)(erlang:get({erlang:get({This, state}), relativePointer})))}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::IsMoving"]) of true ->
                (fun(Target_N144561) -> (erlang:get({Target_N144561, '$class'})):hover(Target_N144561, (fun(Target_N144589) -> (erlang:get({Target_N144589, '$class'})):'MouseX'(Target_N144589) end)(erlang:get({This, util})), (fun(Target_N144608) -> (erlang:get({Target_N144608, '$class'})):'MouseY'(Target_N144608) end)(erlang:get({This, util}))) end)(erlang:get({erlang:get({This, state}), relativePointer})),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((erlang:get({erlang:get({erlang:get({This, state}), relativePointer}), dx}) =/= 0) orelse (erlang:get({erlang:get({erlang:get({This, state}), relativePointer}), dy}) =/= 0))))}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::MovementX", "MousePointerLock::MovementY"]) of true ->
                (fun(Target_N144763) -> (erlang:get({Target_N144763, '$class'})):hover(Target_N144763, (fun(Target_N144791) -> (erlang:get({Target_N144791, '$class'})):'MouseX'(Target_N144791) end)(erlang:get({This, util})), (fun(Target_N144810) -> (erlang:get({Target_N144810, '$class'})):'MouseY'(Target_N144810) end)(erlang:get({This, util}))) end)(erlang:get({erlang:get({This, state}), relativePointer})),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, case lists:suffix("MovementX", erlang:get({This, 'type_pGDInstruction'})) of true -> erlang:get({erlang:get({erlang:get({This, state}), relativePointer}), dx}); false -> erlang:get({erlang:get({erlang:get({This, state}), relativePointer}), dy}) end, 1))}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::TouchSpeedFactor"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, allbinary_java:handout({erlang:get({erlang:get({This, state}), relativePointer}), touchSpeed}), 1))}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::SetMovementX"]) of true ->
                allbinary_java:rput({erlang:get({erlang:get({This, state}), relativePointer}), dx}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({erlang:get({erlang:get({This, state}), relativePointer}), dx}), 1)),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::SetMovementY"]) of true ->
                allbinary_java:rput({erlang:get({erlang:get({This, state}), relativePointer}), dy}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({erlang:get({erlang:get({This, state}), relativePointer}), dy}), 1)),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["MousePointerLock::SetTouchSpeedFactor"]) of true ->
                allbinary_java:rput({erlang:get({erlang:get({This, state}), relativePointer}), touchSpeed}, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({erlang:get({erlang:get({This, state}), relativePointer}), touchSpeed}), 1)),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["CursorMovement::CursorIsMoving"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N145384) -> (erlang:get({Target_N145384, '$class'})):cursorMoving(Target_N145384, (fun(Target_N145404) -> (erlang:get({Target_N145404, '$class'})):'MouseX'(Target_N145404) end)(erlang:get({This, util})), (fun(Target_N145423) -> (erlang:get({Target_N145423, '$class'})):'MouseY'(Target_N145423) end)(erlang:get({This, util}))) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["CursorMovement::CursorStayStill"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N145480) -> (erlang:get({Target_N145480, '$class'})):cursorStill(Target_N145480, (fun(Target_N145500) -> (erlang:get({Target_N145500, '$class'})):'MouseX'(Target_N145500) end)(erlang:get({This, util})), (fun(Target_N145519) -> (erlang:get({Target_N145519, '$class'})):'MouseY'(Target_N145519) end)(erlang:get({This, util})), (erlang:get({This, '$class'})):n(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::C_Controller_X_is_connected"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (not (fun(Target_N145598) -> (erlang:get({Target_N145598, '$class'})):isEmpty(Target_N145598) end)((fun(Target_N145605) -> (erlang:get({Target_N145605, '$class'})):gamepadType(Target_N145605, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({This, state})))))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::C_Controller_type"]) of true ->
                begin
                    ControllerPlayer = (erlang:get({This, '$class'})):n(This, 1),
                    ControllerType = (erlang:get({This, '$class'})):s(This, 2),
                    case ((((ControllerPlayer < 1.0) orelse (ControllerPlayer > 5.0)) orelse (ControllerPlayer /= float(allbinary_java:d2i(ControllerPlayer)))) orelse (ControllerType =:= "")) of
                        true ->
                        throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})});
                        false -> ok
                    end,
                    ControllerName = (fun(Target_N145920) -> (erlang:get({Target_N145920, '$class'})):gamepadType(Target_N145920, allbinary_java:d2i(ControllerPlayer)) end)(erlang:get({This, state})),
                    Length = string:length(ControllerType),
                    lists:foreach(fun(Offset) ->
                        case (erlang:get({ControllerName, '$class'})):regionMatches(ControllerName, true, Offset, ControllerType, 0, Length) of
                            true ->
                            throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))});
                            false -> ok
                        end
                    end, allbinary_java:seq(0, (((string:length(ControllerName) - Length) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
                    throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})})
                end; false ->
            case lists:member(Switch_N119747, ["Gamepads::C_Axis_pushed", "SpriteMultitouchJoystick::IsDirectionPushed4Way"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N146261) -> (erlang:get({Target_N146261, '$class'})):held(Target_N146261, (erlang:get({This, '$class'})):s(This, 3)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Gamepads::C_Button_pressed"]) of true ->
                case ((fun(Target_N146326) -> (erlang:get({Target_N146326, '$class'})):gamepadCount(Target_N146326) end)(erlang:get({This, state})) > 0) of
                    true ->
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N146373) -> (erlang:get({Target_N146373, '$class'})):buttonHeld(Target_N146373, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)), (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, state})))});
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N146462) -> (erlang:get({Target_N146462, '$class'})):held(Target_N146462, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SpriteMultitouchJoystick::IsButtonPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N146538) -> (erlang:get({Target_N146538, '$class'})):held(Target_N146538, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["BackButton::onBackButtonPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N146614) -> (erlang:get({Target_N146614, '$class'})):justPressed(Target_N146614, "Escape") end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["KeyFromTextPressed", "KeyPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N146689) -> (erlang:get({Target_N146689, '$class'})):held(Target_N146689, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["DeviceVibration::StartVibration"]) of true ->
                (fun(Target_N146750) -> (erlang:get({Target_N146750, '$class'})):start(Target_N146750, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 0))) end)(erlang:get({erlang:get({This, state}), vibration})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["DeviceVibration::StartVibrationPattern"]) of true ->
                (fun(Target_N146834) -> (erlang:get({Target_N146834, '$class'})):startPattern(Target_N146834, (erlang:get({This, '$class'})):s(This, 0)) end)(erlang:get({erlang:get({This, state}), vibration})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SaveState::SetVariableSaveConfiguration"]) of true ->
                (fun(Target_N146910) -> (erlang:get({Target_N146910, '$class'})):configure(Target_N146910, (erlang:get({This, '$class'})):p(This, 1), (string:equal("yes", (erlang:get({This, '$class'})):p(This, 2), true) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true")), (erlang:get({This, '$class'})):s(This, 3)) end)(erlang:get({erlang:get({This, state}), saves})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SaveState::SaveJustSucceeded", "SaveState::SaveJustFailed", "SaveState::LoadJustSucceeded", "SaveState::LoadJustFailed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N147133) -> (erlang:get({Target_N147133, '$class'})):completed(Target_N147133, lists:prefix("SaveState::Save", erlang:get({This, 'type_pGDInstruction'})), lists:suffix("Succeeded", erlang:get({This, 'type_pGDInstruction'})), (fun(Target_N147213) -> (erlang:get({Target_N147213, '$class'})):frameIndex(Target_N147213) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), saves})))}); false ->
            case lists:member(Switch_N119747, ["SaveState::TimeSinceLastSave", "SaveState::TimeSinceLastLoad"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N147295) -> (erlang:get({Target_N147295, '$class'})):elapsed(Target_N147295, lists:suffix("Save", erlang:get({This, 'type_pGDInstruction'})), (fun(Target_N147349) -> (erlang:get({Target_N147349, '$class'})):sceneTime(Target_N147349) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), saves})), 1))}); false ->
            case lists:member(Switch_N119747, ["DeviceSensors::ActivateOrientationListener"]) of true ->
                (fun(Target_N147397) -> (erlang:get({Target_N147397, '$class'})):listenForOrientation(Target_N147397, true) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["DeviceSensors::DeactivateOrientationListener"]) of true ->
                (fun(Target_N147451) -> (erlang:get({Target_N147451, '$class'})):listenForOrientation(Target_N147451, false) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["DeviceSensors::OrientationSensorActive"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N147520) -> (erlang:get({Target_N147520, '$class'})):orientationActive(Target_N147520) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["DeviceVibration::StopVibration"]) of true ->
                (fun(Target_N147560) -> (erlang:get({Target_N147560, '$class'})):stop(Target_N147560) end)(erlang:get({erlang:get({This, state}), vibration})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ResetTimer"]) of true ->
                (fun(Target_N147615) -> (erlang:get({Target_N147615, '$class'})):resetTimer(Target_N147615, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["NoCollisionPoint", "AnyCollisionPoint"]) of true ->
                begin
                    RequireHit = (erlang:get({This, 'type_pGDInstruction'}) =:= "AnyCollisionPoint"),
                    PointX = (erlang:get({This, '$class'})):n(This, 1),
                    PointY = (erlang:get({This, '$class'})):n(This, 2),
                    (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N113115', name}), erlang:get({This, selection})),
                    lists:foreach(fun(Item_N147891) -> erlang:put({local, ?MODULE, 'N113115', candidate}, Item_N147891),
                        case ((not (fun(Target_N147910) -> (erlang:get({Target_N147910, '$class'})):isDestroyed(Target_N147910) end)(erlang:get({local, ?MODULE, 'N113115', candidate}))) andalso (fun(Target_N147927) -> (erlang:get({Target_N147927, '$class'})):contains(Target_N147927, erlang:get({local, ?MODULE, 'N113115', candidate}), trunc(erlang:round((PointX + (erlang:get({This, 'originX_pGDInstruction'}) * erlang:abs(allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N113115', candidate}), gdObject}), scaleX})))))), trunc(erlang:round((PointY + (erlang:get({This, 'originY_pGDInstruction'}) * erlang:abs(allbinary_java:handout({erlang:get({erlang:get({local, ?MODULE, 'N113115', candidate}), gdObject}), scaleY}))))))) end)(erlang:get({erlang:get({This, state}), platforms}))) of
                            true ->
                            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= RequireHit)});
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =:= RequireHit)})
                end; false ->
            case lists:member(Switch_N119747, ["NoCursorOnVisibleObject", "NoCursorOnObject", "CursorOnAny"]) of true ->
                MatchRequired = (erlang:get({This, 'type_pGDInstruction'}) =:= "CursorOnAny"),
                VisibleOnly = (erlang:get({This, 'type_pGDInstruction'}) =:= "NoCursorOnVisibleObject"),
                (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N113115', name}), erlang:get({This, selection})),
                lists:foreach(fun(Item_N148465) -> erlang:put({local, ?MODULE, 'N113115', candidate}, Item_N148465),
                    try
                    case (VisibleOnly andalso (not (fun(Target_N148492) -> (erlang:get({Target_N148492, '$class'})):isVisible(Target_N148492) end)(erlang:get({local, ?MODULE, 'N113115', candidate})))) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    case ((not (fun(Target_N148532) -> (erlang:get({Target_N148532, '$class'})):isDestroyed(Target_N148532) end)(erlang:get({local, ?MODULE, 'N113115', candidate}))) andalso (fun(Target_N148549) -> (erlang:get({Target_N148549, '$class'})):overPointer(Target_N148549, erlang:get({local, ?MODULE, 'N113115', candidate}), (fun(Target_N148577) -> (erlang:get({Target_N148577, '$class'})):'MouseX'(Target_N148577) end)(erlang:get({This, util})), (fun(Target_N148596) -> (erlang:get({Target_N148596, '$class'})):'MouseY'(Target_N148596) end)(erlang:get({This, util}))) end)(erlang:get({This, state}))) of
                        true ->
                        throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= MatchRequired)});
                        false -> ok
                    end
                    catch throw:'$continue' -> ok end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =:= MatchRequired)}); false ->
            case lists:member(Switch_N119747, ["NoJoystickPressed", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed"]) of true ->
                (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N113115', name}), erlang:get({This, selection})),
                erlang:put({local, ?MODULE, 'N113115', joystickPressed}, false),
                try lists:foreach(fun(Joystick) ->
                    case (fun(Target_N148830) -> (erlang:get({Target_N148830, '$class'})):pressing(Target_N148830, Joystick) end)(erlang:get({This, state})) of
                        true ->
                        erlang:put({local, ?MODULE, 'N113115', joystickPressed}, true),
                        throw('$break');
                        false -> ok
                    end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))) catch throw:'$break' -> ok end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (case ("NoJoystickPressed" =:= erlang:get({This, 'type_pGDInstruction'})) of true -> (not erlang:get({local, ?MODULE, 'N113115', joystickPressed})); false -> erlang:get({local, ?MODULE, 'N113115', joystickPressed}) end))}); false ->
            case lists:member(Switch_N119747, ["MouseButtonFromTextPressed", "SourisBouton", "MouseButtonPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N149071) -> (erlang:get({Target_N149071, '$class'})):pointerDown(Target_N149071, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::EnableSwipeDetection"]) of true ->
                allbinary_java:rput({erlang:get({erlang:get({This, state}), swipe}), enabled}, (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true")),
                case (not erlang:get({erlang:get({erlang:get({This, state}), swipe}), enabled})) of
                    true ->
                    erlang:put({erlang:get({erlang:get({This, state}), swipe}), active}, false);
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::SetLayer"]) of true ->
                allbinary_java:rput({erlang:get({erlang:get({This, state}), swipe}), layer}, (erlang:get({This, '$class'})):s(This, 2)),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::DrawSwipe"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                case erlang:get({erlang:get({erlang:get({This, state}), swipe}), active}) of
                    true ->
                    lists:foreach(fun(Item_N149469) -> erlang:put({local, ?MODULE, 'N113115', painter}, Item_N149469),
                        case allbinary_java:instance_of(erlang:get({erlang:get({local, ?MODULE, 'N113115', painter}), primitiveDrawing}), 'GDPrimitiveDrawing') of
                            true ->
                            Swipe = erlang:get({erlang:get({This, state}), swipe}),
                            (fun(Target_N149577) -> (erlang:get({Target_N149577, '$class'})):draw(Target_N149577, false, (erlang:get({Swipe, x}) - (fun(Target_N149642) -> (erlang:get({Target_N149642, '$class'})):getXP(Target_N149642) end)(erlang:get({local, ?MODULE, 'N113115', painter}))), (erlang:get({Swipe, y}) - (fun(Target_N149679) -> (erlang:get({Target_N149679, '$class'})):getYP(Target_N149679) end)(erlang:get({local, ?MODULE, 'N113115', painter}))), (erlang:get({Swipe, lastX}) - (fun(Target_N149716) -> (erlang:get({Target_N149716, '$class'})):getXP(Target_N149716) end)(erlang:get({local, ?MODULE, 'N113115', painter}))), (erlang:get({Swipe, lastY}) - (fun(Target_N149753) -> (erlang:get({Target_N149753, '$class'})):getYP(Target_N149753) end)(erlang:get({local, ?MODULE, 'N113115', painter}))), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))) end)((allbinary_java:handout({erlang:get({local, ?MODULE, 'N113115', painter}), primitiveDrawing})));
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(erlang:get({This, selection})));
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::IsSwipeInProgress"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({erlang:get({erlang:get({This, state}), swipe}), active}))}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::HasSwipeJustEnded"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((fun(Target_N149961) -> (erlang:get({Target_N149961, '$class'})):frameIndex(Target_N149961) end)(erlang:get({This, state})) =:= erlang:get({erlang:get({erlang:get({This, state}), swipe}), endFrame}))))}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::SwipeDirection_4way"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N150045) -> (erlang:get({Target_N150045, '$class'})):direction(Target_N150045, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({erlang:get({This, state}), swipe})))}); false ->
            case lists:member(Switch_N119747, ["SwipeGesture::Distance", "SwipeGesture::Duration"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N150154) -> (erlang:get({Target_N150154, '$class'})):value(Target_N150154, erlang:get({This, 'type_pGDInstruction'}), (fun(Target_N150193) -> (erlang:get({Target_N150193, '$class'})):sceneTime(Target_N150193) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), swipe})), 1))}); false ->
            case lists:member(Switch_N119747, ["AnyKeyPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N150256) -> (erlang:get({Target_N150256, '$class'})):anyKeyPressed(Target_N150256) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["NbObjet"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):countInstances(This, erlang:get({local, ?MODULE, 'N113115', name}), (array:size(erlang:get({This, instanceFilters})) > 0)), 1))}); false ->
            case lists:member(Switch_N119747, ["KeyReleased"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N150415) -> (erlang:get({Target_N150415, '$class'})):justReleased(Target_N150415, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["MouseButtonReleased"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N150491) -> (erlang:get({Target_N150491, '$class'})):pointerReleased(Target_N150491, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Physics2::GravityY"]) of true ->
                (fun(Target_N150552) -> (erlang:get({Target_N150552, '$class'})):changeGravityY(Target_N150552, This) end)((fun(Target_N150559) -> (erlang:get({Target_N150559, '$class'})):physics(Target_N150559) end)(erlang:get({This, state}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Physics2::PrismaticJointLimitsEnabled", "Physics2::PrismaticJointMotorEnabled", "Physics2::RevoluteJointLimitsEnabled", "Physics2::RevoluteJointMotorEnabled", "Physics2::WheelJointMotorEnabled"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((fun(Target_N150687) -> (erlang:get({Target_N150687, '$class'})):jointValue(Target_N150687, string:slice(erlang:get({This, 'type_pGDInstruction'}), string:length("Physics2::")), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))) end)((fun(Target_N150694) -> (erlang:get({Target_N150694, '$class'})):physics(Target_N150694) end)(erlang:get({This, state}))) =/= 0)))}); false ->
            case lists:member(Switch_N119747, ["Physics2::DistanceJointDampingRatio", "Physics2::DistanceJointFrequency", "Physics2::DistanceJointLength", "Physics2::EnablePrismaticJointLimits", "Physics2::EnablePrismaticJointMotor", "Physics2::EnableRevoluteJointMotor", "Physics2::EnableWheelJointMotor", "Physics2::FrictionJointMaxForce", "Physics2::FrictionJointMaxTorque", "Physics2::GearJointRatio", "Physics2::MotorJointAngularOffset", "Physics2::MotorJointCorrectionFactor", "Physics2::MotorJointMaxForce", "Physics2::MotorJointMaxTorque", "Physics2::MotorJointOffset", "Physics2::MouseJointDampingRatio", "Physics2::MouseJointFrequency", "Physics2::MouseJointMaxForce", "Physics2::PrismaticJointLimits", "Physics2::PrismaticJointMaxMotorForce", "Physics2::PrismaticJointMotorSpeed", "Physics2::RevoluteJointLimits", "Physics2::RevoluteJointMaxMotorTorque", "Physics2::RopeJointMaxLength", "Physics2::WeldJointDampingRatio", "Physics2::WeldJointFrequency", "Physics2::WheelJointDampingRatio", "Physics2::WheelJointFrequency", "Physics2::RevoluteJointMotorSpeed", "Physics2::EnableRevoluteJointLimits", "Physics2::WheelJointMaxMotorTorque", "Physics2::WheelJointMotorSpeed"]) of true ->
                (fun(Target_N151207) -> (erlang:get({Target_N151207, '$class'})):adjustJoint(Target_N151207, erlang:get({This, 'type_pGDInstruction'}), This) end)((fun(Target_N151214) -> (erlang:get({Target_N151214, '$class'})):physics(Target_N151214) end)(erlang:get({This, state}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Physics2::Gravity"]) of true ->
                (fun(Target_N151279) -> (erlang:get({Target_N151279, '$class'})):gravity(Target_N151279, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)((fun(Target_N151286) -> (erlang:get({Target_N151286, '$class'})):physics(Target_N151286) end)(erlang:get({This, state}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Physics2::TimeScale"]) of true ->
                (fun(Target_N151373) -> (erlang:get({Target_N151373, '$class'})):timeScale(Target_N151373, (erlang:get({This, '$class'})):n(This, 2)) end)((fun(Target_N151380) -> (erlang:get({Target_N151380, '$class'})):physics(Target_N151380) end)(erlang:get({This, state}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Physics2::JointReactionForce"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N151476) -> (erlang:get({Target_N151476, '$class'})):reactionForce(Target_N151476, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))) end)((fun(Target_N151483) -> (erlang:get({Target_N151483, '$class'})):physics(Target_N151483) end)(erlang:get({This, state}))), 3))}); false ->
            case lists:member(Switch_N119747, ["Physics2::MouseJointTarget"]) of true ->
                (fun(Target_N151559) -> (erlang:get({Target_N151559, '$class'})):target(Target_N151559, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4)) end)((fun(Target_N151566) -> (erlang:get({Target_N151566, '$class'})):physics(Target_N151566) end)(erlang:get({This, state}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["Physics2::Remove joint"]) of true ->
                (fun(Target_N151679) -> (erlang:get({Target_N151679, '$class'})):remove(Target_N151679, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))) end)((fun(Target_N151686) -> (erlang:get({Target_N151686, '$class'})):physics(Target_N151686) end)(erlang:get({This, state}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["HasAnyTouchOrMouseStarted", "HasAnyTouchStarted"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({erlang:get({This, state}), touchStarted}))}); false ->
            case lists:member(Switch_N119747, ["KeyFromTextJustPressed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N151846) -> (erlang:get({Target_N151846, '$class'})):justPressed(Target_N151846, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["SetBooleanVariable"]) of true ->
                case (string:find(erlang:get({local, ?MODULE, 'N113115', name}), ".") =/= nomatch) of
                    true ->
                    allbinary_java:took({local, ?MODULE, 'N113115', booleanOwner}, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name}))),
                    erlang:put({local, ?MODULE, 'N113115', current}, ((fun(Target_N152013) -> (erlang:get({Target_N152013, '$class'})):has(Target_N152013, allbinary_java:handout({local, ?MODULE, 'N113115', booleanOwner}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})) andalso (erlang:get({true, '$class'})):equals(true, (fun(Target_N152076) -> (erlang:get({Target_N152076, '$class'})):get(Target_N152076, allbinary_java:handout({local, ?MODULE, 'N113115', booleanOwner}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables}))))),
                    (fun(Target_N152132) -> (erlang:get({Target_N152132, '$class'})):set(Target_N152132, allbinary_java:handout({local, ?MODULE, 'N113115', booleanOwner}), erlang:get({local, ?MODULE, 'N113115', name}), (erlang:get({This, '$class'})):flag(This, erlang:get({local, ?MODULE, 'N113115', current}))) end)(erlang:get({This, variables})),
                    throw({'$return', true});
                    false -> ok
                end,
                (fun(Target_N152207) -> (erlang:get({Target_N152207, '$class'})):put(Target_N152207, erlang:get({local, ?MODULE, 'N113115', name}), case (erlang:get({This, '$class'})):flag(This, ((fun(Target_N152262) -> (erlang:get({Target_N152262, '$class'})):getOrDefault(Target_N152262, erlang:get({local, ?MODULE, 'N113115', name}), 0.0) end)(erlang:get({erlang:get({This, state}), eventNumbers})) =/= 0)) of true -> 1.0; false -> 0.0 end) end)(erlang:get({erlang:get({This, state}), eventNumbers})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["BooleanVariable"]) of true ->
                case (string:find(erlang:get({local, ?MODULE, 'N113115', name}), ".") =/= nomatch) of
                    true ->
                    allbinary_java:took({local, ?MODULE, 'N113115', booleanOwner}, (erlang:get({This, '$class'})):owner(This, erlang:get({local, ?MODULE, 'N113115', name}))),
                    erlang:put({local, ?MODULE, 'N113115', current}, ((fun(Target_N152456) -> (erlang:get({Target_N152456, '$class'})):has(Target_N152456, allbinary_java:handout({local, ?MODULE, 'N113115', booleanOwner}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables})) andalso (erlang:get({true, '$class'})):equals(true, (fun(Target_N152519) -> (erlang:get({Target_N152519, '$class'})):get(Target_N152519, allbinary_java:handout({local, ?MODULE, 'N113115', booleanOwner}), erlang:get({local, ?MODULE, 'N113115', name})) end)(erlang:get({This, variables}))))),
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= ((erlang:get({local, ?MODULE, 'N113115', current}) =:= (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))))});
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((((fun(Target_N152681) -> (erlang:get({Target_N152681, '$class'})):getOrDefault(Target_N152681, erlang:get({local, ?MODULE, 'N113115', name}), 0.0) end)(erlang:get({erlang:get({This, state}), eventNumbers})) =/= 0)) =:= (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))))}); false ->
            case lists:member(Switch_N119747, ["VarGlobalTxt"]) of true ->
                begin
                    Variable = (erlang:get({This, '$class'})):structurePath(This, erlang:get({local, ?MODULE, 'N113115', name})),
                    erlang:put({local, ?MODULE, 'N113115', value}, case (fun(Target_N152868) -> (erlang:get({Target_N152868, '$class'})):has(Target_N152868, erlang:get({This, game}), Variable) end)(erlang:get({This, variables})) of true -> allbinary_java:to_string((fun(Target_N152968) -> (erlang:get({Target_N152968, '$class'})):get(Target_N152968, erlang:get({This, game}), Variable) end)(erlang:get({This, variables}))); false -> (fun(Target_N152909) -> (erlang:get({Target_N152909, '$class'})):getOrDefault(Target_N152909, Variable, "") end)(erlang:get({erlang:get({This, game}), implicitStructureStrings})) end),
                    throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((fun(Target_N153063) -> (erlang:get({Target_N153063, '$class'})):compareTo(Target_N153063, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({local, ?MODULE, 'N113115', value})), (erlang:get({This, '$class'})):p(This, 1), 0))})
                end; false ->
            case lists:member(Switch_N119747, ["BuiltinCommonInstructions::CompareStrings"]) of true ->
                case (lists:suffix(".ObjectName()", erlang:get({local, ?MODULE, 'N113115', name})) andalso (fun(Target_N153174) -> (erlang:get({Target_N153174, '$class'})):hasPointerInput(Target_N153174) end)(erlang:get({This, state}))) of
                    true ->
                    (erlang:get({This, '$class'})):collect(This, string:slice(erlang:get({local, ?MODULE, 'N113115', name}), 0, ((((string:length(erlang:get({local, ?MODULE, 'N113115', name})) - string:length(".ObjectName()")) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) - (0)), erlang:get({This, selection})),
                    lists:foreach(fun(Item_N153284) -> erlang:put({local, ?MODULE, 'N113115', candidate}, Item_N153284),
                        case ((((fun(Target_N153306) -> (erlang:get({Target_N153306, '$class'})):pressing(Target_N153306, erlang:get({local, ?MODULE, 'N113115', candidate})) end)(erlang:get({This, state})) orelse (fun(Target_N153336) -> (erlang:get({Target_N153336, '$class'})):clicked(Target_N153336, erlang:get({local, ?MODULE, 'N113115', candidate})) end)(erlang:get({This, state})))) andalso 'GDInstructionOperands':compare((fun(Target_N153385) -> (erlang:get({Target_N153385, '$class'})):compareTo(Target_N153385, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N113115', candidate}), gdObject}), name})), (erlang:get({This, '$class'})):p(This, 1), 0)) of
                            true ->
                            throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))});
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                    throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})});
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDInstructionOperands':compare((fun(Target_N153588) -> (erlang:get({Target_N153588, '$class'})):compareTo(Target_N153588, (erlang:get({This, '$class'})):s(This, 2)) end)((erlang:get({This, '$class'})):s(This, 0)), (erlang:get({This, '$class'})):p(This, 1), 0))}); false ->
            case lists:member(Switch_N119747, ["TimerPaused"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N153695) -> (erlang:get({Target_N153695, '$class'})):timerPaused(Target_N153695, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["PauseTimer"]) of true ->
                (fun(Target_N153756) -> (erlang:get({Target_N153756, '$class'})):pauseTimer(Target_N153756, (erlang:get({This, '$class'})):s(This, 1), true) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["UnPauseTimer"]) of true ->
                (fun(Target_N153828) -> (erlang:get({Target_N153828, '$class'})):pauseTimer(Target_N153828, (erlang:get({This, '$class'})):s(This, 1), false) end)(erlang:get({This, state})),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["RepeatEveryXSeconds::Repeat"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N153915) -> (erlang:get({Target_N153915, '$class'})):repeatEvery(Target_N153915, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["Timer"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (((fun(Target_N154016) -> (erlang:get({Target_N154016, '$class'})):timerSeconds(Target_N154016, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, state})) >= (erlang:get({This, '$class'})):n(This, 1))))}); false ->
            case lists:member(Switch_N119747, ["KeyFromTextReleased"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (fun(Target_N154112) -> (erlang:get({Target_N154112, '$class'})):justReleased(Target_N154112, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N119747, ["CompareTimer"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N154200) -> (erlang:get({Target_N154200, '$class'})):timerSeconds(Target_N154200, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})), 2))}); false ->
            case lists:member(Switch_N119747, ["Inventories::HasItem"]) of true ->
                Item = (erlang:get({This, '$class'})):s(This, 2),
                ItemCount = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Inventories.", (erlang:get({This, '$class'})):s(This, 1)]), "."]), Item]), ".Count"]),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= ((((not (erlang:get({Item, '$class'})):isEmpty(Item)) andalso (fun(Target_N154458) -> (erlang:get({Target_N154458, '$class'})):has(Target_N154458, erlang:get({This, scene}), ItemCount) end)(erlang:get({This, variables}))) andalso ((fun(Target_N154504) -> (erlang:get({Target_N154504, '$class'})):doubleValue(Target_N154504) end)(((fun(Target_N154517) -> (erlang:get({Target_N154517, '$class'})):get(Target_N154517, erlang:get({This, scene}), ItemCount) end)(erlang:get({This, variables})))) > 0))))}); false ->
            case lists:member(Switch_N119747, ["Inventories::AddItem", "Inventories::RemoveItem"]) of true ->
                throw({'$return', (fun(Target_N154610) -> (erlang:get({Target_N154610, '$class'})):processExtensionParams(Target_N154610, array:from_list(["", allbinary_java:rc_slot((erlang:get({This, '$class'})):s(This, 1)), allbinary_java:rc_slot((erlang:get({This, '$class'})):s(This, 2))]), array:new(3, {default, 0}), array:new(3, {default, 0}), array:new(3, {default, 0.0})) end)((fun(Target_N154617) -> (erlang:get({Target_N154617, '$class'})):get(Target_N154617, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})))}); false ->
            case lists:member(Switch_N119747, ["Sticker::IsStuck", "Sticker::Sticker::IsStuck"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N113115', first}, case (erlang:get({This, 'type_pGDInstruction'}) =:= "Sticker::IsStuck") of true -> 1; false -> 0 end),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, erlang:get({local, ?MODULE, 'N113115', first})), erlang:get({This, selection})),
                    Parents = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, (((erlang:get({local, ?MODULE, 'N113115', first}) + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)), Parents),
                    case (erlang:get({This, 'resultNode_pGDInstruction'}) >= 0) of
                        true ->
                        Matches = (fun(Target_N155092) -> (erlang:get({Target_N155092, '$class'})):picks(Target_N155092, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
                        (erlang:get({Matches, '$class'})):reset(Matches),
                        erlang:put({local, ?MODULE, 'N113115', found}, false),
                        lists:foreach(fun(Item_N155188) -> erlang:put({local, ?MODULE, 'N113115', child}, Item_N155188),
                            (erlang:get({Matches, '$class'})):consider(Matches, allbinary_java:handout({local, ?MODULE, 'N113115', child})),
                            erlang:put({local, ?MODULE, 'N113115', attached}, false),
                            try lists:foreach(fun(Item_N155254) -> erlang:put({local, ?MODULE, 'N113115', parent}, Item_N155254),
                                case (fun(Target_N155265) -> (erlang:get({Target_N155265, '$class'})):attached(Target_N155265, allbinary_java:handout({local, ?MODULE, 'N113115', child}), erlang:get({local, ?MODULE, 'N113115', parent})) end)(erlang:get({This, state})) of
                                    true ->
                                    erlang:put({local, ?MODULE, 'N113115', attached}, true),
                                    throw('$break');
                                    false -> ok
                                end
                            end, allbinary_java:for_each_list(Parents)) catch throw:'$break' -> ok end,
                            case (erlang:get({local, ?MODULE, 'N113115', attached}) =/= erlang:get({This, 'inverted_pGDInstruction'})) of
                                true ->
                                (erlang:get({Matches, '$class'})):include(Matches, allbinary_java:handout({local, ?MODULE, 'N113115', child})),
                                erlang:put({local, ?MODULE, 'N113115', found}, true);
                                false -> ok
                            end
                        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                        throw({'$return', erlang:get({local, ?MODULE, 'N113115', found})});
                        false -> ok
                    end,
                    lists:foreach(fun(Item_N155522) -> erlang:put({local, ?MODULE, 'N113115', child}, Item_N155522),
                        lists:foreach(fun(Item_N155530) -> erlang:put({local, ?MODULE, 'N113115', parent}, Item_N155530),
                            case (fun(Target_N155541) -> (erlang:get({Target_N155541, '$class'})):attached(Target_N155541, allbinary_java:handout({local, ?MODULE, 'N113115', child}), erlang:get({local, ?MODULE, 'N113115', parent})) end)(erlang:get({This, state})) of
                                true ->
                                throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))});
                                false -> ok
                            end
                        end, allbinary_java:for_each_list(Parents))
                    end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                    throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})})
                end; false ->
            case lists:member(Switch_N119747, ["Distance"]) of true ->
                case erlang:get({This, 'distanceTargets_pGDInstruction'}) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):selectDistanceTargets(This)});
                    false -> ok
                end,
                case (erlang:get({This, 'resultNode_pGDInstruction'}) >= 0) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):objects(This, erlang:get({local, ?MODULE, 'N113115', name}), Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))});
                    false -> ok
                end,
                (erlang:get({This, '$class'})):collect(This, erlang:get({local, ?MODULE, 'N113115', name}), erlang:get({This, selection})),
                DestinationsForDistance = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), DestinationsForDistance),
                DistanceLimit = (erlang:get({This, '$class'})):n(This, 2),
                lists:foreach(fun(From) ->
                    try
                    case (erlang:get({From, '$class'})):isDestroyed(From) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    lists:foreach(fun(To) ->
                        try
                        case ((From =:= To) orelse (erlang:get({To, '$class'})):isDestroyed(To)) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        Dx = ((fun(Target_N156147) -> (erlang:get({Target_N156147, '$class'})):'CenterX'(Target_N156147) end)(erlang:get({To, gdObject})) - (fun(Target_N156171) -> (erlang:get({Target_N156171, '$class'})):'CenterX'(Target_N156171) end)(erlang:get({From, gdObject}))),
                        Dy = ((fun(Target_N156230) -> (erlang:get({Target_N156230, '$class'})):'CenterY'(Target_N156230) end)(erlang:get({To, gdObject})) - (fun(Target_N156254) -> (erlang:get({Target_N156254, '$class'})):'CenterY'(Target_N156254) end)(erlang:get({From, gdObject}))),
                        case (erlang:get({This, 'inverted_pGDInstruction'}) =/= ((math:sqrt(((Dx * Dx) + (Dy * Dy))) < DistanceLimit))) of
                            true ->
                            begin OutArrayCall_N156401 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}), From), allbinary_java:out_array_back({local, ?MODULE, 'N113115', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N156401 end,
                            throw({'$return', true});
                            false -> ok
                        end
                        catch throw:'$continue' -> ok end
                    end, allbinary_java:for_each_list(DestinationsForDistance))
                    catch throw:'$continue' -> ok end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', false}); false ->
            case lists:member(Switch_N119747, ["LinkTools::LinkPathFinding::MoveTo", "LinkTools::LinkPathFinding::ForgetPath", "LinkTools::LinkPathFinding::HasReachedNode", "LinkTools::LinkPathFinding::HasReachedDestination", "LinkTools::LinkPathFinding::IsMoving"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDLinkedGrid':pathAction(This, string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2))))}); false ->
            case lists:member(Switch_N119747, ["LinkTools::CanReach"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):canReach(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["LinkTools::CanReachWithMaxWeight", "LinkTools::CanReachWithMaxLength"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= 'GDLinkedGrid':reach(This, erlang:get({This, 'resultNode_pGDInstruction'}), (erlang:get({This, 'type_pGDInstruction'}) =:= "LinkTools::CanReachWithMaxWeight")))}); false ->
            case lists:member(Switch_N119747, ["Isometry::SnapObjectToIsometricVirtualGrid"]) of true ->
                throw({'$return', 'GDLinkedGrid':snap(This)}); false ->
            case lists:member(Switch_N119747, ["LinkTools::LinkIsometricRectangularNeighbors"]) of true ->
                throw({'$return', 'GDLinkedGrid':linkIsometric(This)}); false ->
            case lists:member(Switch_N119747, ["MinesweeperFunctions::CalculateGridNeighbors"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):calculateGridNeighbors(This)}); false ->
            case lists:member(Switch_N119747, ["LinkTools::LinkHexagonalNeighbors"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):linkHexagonalNeighbors(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["LinkedObjects::PickObjectsLinkedTo"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                Sources = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Sources),
                case ((not (erlang:get({Sources, '$class'})):isEmpty(Sources)) andalso (array:size(erlang:get({local, ?MODULE, 'N113115', picked})) > 0)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N113115', source}, (erlang:get({This, '$class'})):sourceLayer(This, Sources)),
                    (erlang:get({Sources, '$class'})):clear(Sources),
                    (erlang:get({Sources, '$class'})):add(Sources, allbinary_java:handout({local, ?MODULE, 'N113115', source}));
                    false -> ok
                end,
                Linked = (fun(Target_N157363) -> (erlang:get({Target_N157363, '$class'})):picks(Target_N157363, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
                (erlang:get({Linked, '$class'})):reset(Linked),
                erlang:put({local, ?MODULE, 'N113115', foundLink}, false),
                lists:foreach(fun(Item_N157459) -> erlang:put({local, ?MODULE, 'N113115', candidate}, Item_N157459),
                    (erlang:get({Linked, '$class'})):consider(Linked, erlang:get({local, ?MODULE, 'N113115', candidate})),
                    try lists:foreach(fun(Item_N157498) -> erlang:put({local, ?MODULE, 'N113115', source}, Item_N157498),
                        case ((fun(Target_N157513) -> (erlang:get({Target_N157513, '$class'})):contains(Target_N157513, allbinary_java:handout({local, ?MODULE, 'N113115', source})) end)(erlang:get({erlang:get({local, ?MODULE, 'N113115', candidate}), linkedGDGameLayerList})) orelse (fun(Target_N157548) -> (erlang:get({Target_N157548, '$class'})):contains(Target_N157548, erlang:get({local, ?MODULE, 'N113115', candidate})) end)(erlang:get({erlang:get({local, ?MODULE, 'N113115', source}), linkedGDGameLayerList}))) of
                            true ->
                            (erlang:get({Linked, '$class'})):include(Linked, erlang:get({local, ?MODULE, 'N113115', candidate})),
                            case (not erlang:get({local, ?MODULE, 'N113115', foundLink})) of
                                true ->
                                begin OutArrayCall_N157644 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}), erlang:get({local, ?MODULE, 'N113115', candidate})), allbinary_java:out_array_back({local, ?MODULE, 'N113115', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N157644 end;
                                false -> ok
                            end,
                            erlang:put({local, ?MODULE, 'N113115', foundLink}, true),
                            throw('$break');
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(Sources)) catch throw:'$break' -> ok end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N113115', foundLink}))}); false ->
            case lists:member(Switch_N119747, ["LinkedObjects::RemoveLinkBetween"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                LinkedPartners = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), LinkedPartners),
                lists:foreach(fun(Item_N157984) -> erlang:put({local, ?MODULE, 'N113115', source}, Item_N157984),
                    lists:foreach(fun(Partner) ->
                        (fun(Target_N158003) -> (erlang:get({Target_N158003, '$class'})):remove(Target_N158003, Partner) end)(erlang:get({erlang:get({local, ?MODULE, 'N113115', source}), linkedGDGameLayerList})),
                        (fun(Target_N158042) -> (erlang:get({Target_N158042, '$class'})):remove(Target_N158042, allbinary_java:handout({local, ?MODULE, 'N113115', source})) end)(erlang:get({Partner, linkedGDGameLayerList}))
                    end, allbinary_java:for_each_list(LinkedPartners))
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["LinkedObjects::RemoveAllLinksOf"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                try lists:foreach(fun(Item_N158234) -> erlang:put({local, ?MODULE, 'N113115', selectedOwner}, Item_N158234),
                    case ((erlang:get({local, ?MODULE, 'N113115', selectedOwner}) =/= undefined) andalso (fun(Target_N158265) -> (erlang:get({Target_N158265, '$class'})):contains(Target_N158265, erlang:get({local, ?MODULE, 'N113115', selectedOwner})) end)(erlang:get({This, selection}))) of
                        true ->
                        (fun(Target_N158304) -> (erlang:get({Target_N158304, '$class'})):clear(Target_N158304) end)(erlang:get({This, selection})),
                        (fun(Target_N158327) -> (erlang:get({Target_N158327, '$class'})):add(Target_N158327, erlang:get({local, ?MODULE, 'N113115', selectedOwner})) end)(erlang:get({This, selection})),
                        throw('$break');
                        false -> ok
                    end
                end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N113115', picked}))) catch throw:'$break' -> ok end,
                lists:foreach(fun(LinkedOwner) ->
                    'GDInstruction':unlinkAll(LinkedOwner)
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["RectangleMovement::MoveToNearestCorner", "RectangleMovement::MoveAlongBorderOfObject"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):followRectangleBorder(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["LinkedObjects::LinkObjects"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                case (erlang:get({This, 'createdOrbitTarget_pGDInstruction'}) andalso ((fun(Target_N158640) -> (erlang:get({Target_N158640, '$class'})):size(Target_N158640) end)(erlang:get({This, selection})) > 1)) of
                    true ->
                    (fun(Target_N158673) -> (erlang:get({Target_N158673, '$class'})):clear(Target_N158673) end)((fun(Target_N158680) -> (erlang:get({Target_N158680, '$class'})):subList(Target_N158680, 0, ((((fun(Target_N158708) -> (erlang:get({Target_N158708, '$class'})):size(Target_N158708) end)(erlang:get({This, selection})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, selection})));
                    false -> ok
                end,
                Partners = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Partners),
                case ((array:size(erlang:get({This, instanceFilters})) > 0) andalso (array:size(erlang:get({local, ?MODULE, 'N113115', picked})) =:= 1)) of
                    true ->
                    'GDInstruction':restrictLinkSource(erlang:get({This, selection}), array:get(0, erlang:get({local, ?MODULE, 'N113115', picked}))),
                    'GDInstruction':restrictLinkSource(Partners, array:get(0, erlang:get({local, ?MODULE, 'N113115', picked})));
                    false -> ok
                end,
                case ((erlang:get({This, nearestNode}) >= 0) andalso (fun(Target_N159035) -> (erlang:get({Target_N159035, '$class'})):containsKey(Target_N159035, allbinary_java:handout({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode}))) of
                    true ->
                    Nearest = (fun(Target_N159100) -> (erlang:get({Target_N159100, '$class'})):get(Target_N159100, allbinary_java:handout({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode})),
                    case (fun(Target_N159160) -> (erlang:get({Target_N159160, '$class'})):contains(Target_N159160, Nearest) end)(erlang:get({This, selection})) of
                        true ->
                        (fun(Target_N159198) -> (erlang:get({Target_N159198, '$class'})):clear(Target_N159198) end)(erlang:get({This, selection})),
                        (fun(Target_N159221) -> (erlang:get({Target_N159221, '$class'})):add(Target_N159221, Nearest) end)(erlang:get({This, selection}));
                        false -> ok
                    end,
                    case (erlang:get({Partners, '$class'})):contains(Partners, Nearest) of
                        true ->
                        (erlang:get({Partners, '$class'})):clear(Partners),
                        (erlang:get({Partners, '$class'})):add(Partners, Nearest);
                        false -> ok
                    end;
                    false -> ok
                end,
                lists:foreach(fun(Item_N159347) -> erlang:put({local, ?MODULE, 'N113115', first}, Item_N159347),
                    lists:foreach(fun(Second) ->
                        'GDInstruction':link(erlang:get({local, ?MODULE, 'N113115', first}), Second)
                    end, allbinary_java:for_each_list(Partners))
                end, allbinary_java:for_each_list(erlang:get({This, selection}))),
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["CharacterMovement::ChooseAnimationDirection"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):objects(This, (erlang:get({This, '$class'})):p(This, 1), Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["PickRandomInstance", "AjoutHasard"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):objects(This, case (fun(Target_N159610) -> (erlang:get({Target_N159610, '$class'})):isEmpty(Target_N159610) end)((erlang:get({This, '$class'})):p(This, 1)) of true -> erlang:get({local, ?MODULE, 'N113115', name}); false -> (erlang:get({This, '$class'})):p(This, 1) end, Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["ObjectStack::Contains", "ObjectStack::ContainsAt", "ObjectStack::HasOnTop", "ObjectStack::ContainsBetween"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):objects(This, (erlang:get({This, '$class'})):p(This, 3), Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["SnapToGrid::SnapObjectToVirtualGrid"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):objects(This, (erlang:get({This, '$class'})):p(This, 1), Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}); false ->
            case lists:member(Switch_N119747, ["AjoutObjConcern", "PickAllInstances"]) of true ->
                (erlang:get({This, '$class'})):collect(This, case (fun(Target_N159904) -> (erlang:get({Target_N159904, '$class'})):isEmpty(Target_N159904) end)((erlang:get({This, '$class'})):p(This, 1)) of true -> erlang:get({local, ?MODULE, 'N113115', name}); false -> (erlang:get({This, '$class'})):p(This, 1) end, erlang:get({This, selection})),
                throw({'$return', (not erlang:get({This, 'inverted_pGDInstruction'}))}); false ->
            case lists:member(Switch_N119747, ["Raycaster3D::RaycastFromCameraCenter"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):castViewRay(This, allbinary_java:handout({local, ?MODULE, 'N113115', picked})))}); false ->
            case lists:member(Switch_N119747, ["SceneInstancesCount"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):countInstances(This, (erlang:get({This, '$class'})):p(This, 1), false), 2))}); false ->
            case lists:member(Switch_N119747, ["BuiltinCommonInstructions::CompareNumbers", "Egal"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):n(This, 0), 1))}); false ->
            case lists:member(Switch_N119747, ["RenderToSprite::RenderObject"]) of true ->
                begin
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    case (fun(Target_N160299) -> (erlang:get({Target_N160299, '$class'})):isEmpty(Target_N160299) end)(erlang:get({This, selection})) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    Sprites = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Sprites),
                    case (erlang:get({Sprites, '$class'})):isEmpty(Sprites) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', target}, case erlang:get({This, 'createdOrbitTarget_pGDInstruction'}) of true -> (erlang:get({Sprites, '$class'})):get(Sprites, ((((erlang:get({Sprites, '$class'})):size(Sprites) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)); false -> (erlang:get({This, '$class'})):sourceLayer(This, Sprites) end),
                    throw({'$return', (fun(Target_N160590) -> (erlang:get({Target_N160590, '$class'})):renderStroke(Target_N160590, (erlang:get({This, '$class'})):sourceLayer(This, erlang:get({This, selection})), allbinary_java:handout({local, ?MODULE, 'N113115', target})) end)(erlang:get({This, state}))})
                end; false ->
            case lists:member(Switch_N119747, ["AllBinaryProject::Show"]) of true ->
                begin
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    case (fun(Target_N160719) -> (erlang:get({Target_N160719, '$class'})):isEmpty(Target_N160719) end)(erlang:get({This, selection})) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end,
                    Canvas = (erlang:get({This, '$class'})):pickedViewLayer(This),
                    case (erlang:get({Canvas, renderView}) =:= erlang:get(allbinary_java:static_key('GDRenderView', 'EMPTY'))) of
                        true ->
                        allbinary_java:rput({Canvas, renderView}, 'GDRenderView':new());
                        false -> ok
                    end,
                    (fun(Target_N160887) -> (erlang:get({Target_N160887, '$class'})):showProject(Target_N160887, (erlang:get({This, '$class'})):s(This, 2), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4))) end)(erlang:get({Canvas, renderView})),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["RenderToSprite::RenderScene"]) of true ->
                begin
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    case (fun(Target_N161066) -> (erlang:get({Target_N161066, '$class'})):isEmpty(Target_N161066) end)(erlang:get({This, selection})) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', target}, (erlang:get({This, '$class'})):pickedViewLayer(This)),
                    case (erlang:get({erlang:get({local, ?MODULE, 'N113115', target}), renderView}) =:= erlang:get(allbinary_java:static_key('GDRenderView', 'EMPTY'))) of
                        true ->
                        allbinary_java:rput({erlang:get({local, ?MODULE, 'N113115', target}), renderView}, 'GDRenderView':new());
                        false -> ok
                    end,
                    (fun(Target_N161234) -> (erlang:get({Target_N161234, '$class'})):capture(Target_N161234, allbinary_java:handout({erlang:get({This, state}), layerManager}), (fun(Target_N161278) -> (erlang:get({Target_N161278, '$class'})):cameraLeft(Target_N161278, "") end)(erlang:get({This, state})), (fun(Target_N161304) -> (erlang:get({Target_N161304, '$class'})):cameraTop(Target_N161304, "") end)(erlang:get({This, state})), (fun(Target_N161330) -> (erlang:get({Target_N161330, '$class'})):'SceneWindowWidth'(Target_N161330) end)(erlang:get({This, util})), (fun(Target_N161349) -> (erlang:get({Target_N161349, '$class'})):'SceneWindowHeight'(Target_N161349) end)(erlang:get({This, util})), (erlang:get({This, '$class'})):p(This, 2)) end)(erlang:get({erlang:get({local, ?MODULE, 'N113115', target}), renderView})),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["FixCamera"]) of true ->
                begin
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                    case (fun(Target_N161470) -> (erlang:get({Target_N161470, '$class'})):isEmpty(Target_N161470) end)(erlang:get({This, selection})) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N113115', focus}, allbinary_java:handout({(erlang:get({This, '$class'})):pickedViewLayer(This), gdObject})),
                    erlang:put({local, ?MODULE, 'N113115', camera}, (erlang:get({This, '$class'})):s(This, 6)),
                    Width = (fun(Target_N161628) -> (erlang:get({Target_N161628, '$class'})):'SceneWindowWidth'(Target_N161628) end)(erlang:get({This, util})),
                    Height = (fun(Target_N161677) -> (erlang:get({Target_N161677, '$class'})):'SceneWindowHeight'(Target_N161677) end)(erlang:get({This, util})),
                    erlang:put({local, ?MODULE, 'N113115', left}, erlang:max(allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), erlang:min((((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)) - Width) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((fun(Target_N161829) -> (erlang:get({Target_N161829, '$class'})):'X'(Target_N161829) end)(erlang:get({local, ?MODULE, 'N113115', focus})) + allbinary_java:divide(((erlang:get({erlang:get({local, ?MODULE, 'N113115', focus}), width}) - Width)), 2))))),
                    erlang:put({local, ?MODULE, 'N113115', top}, erlang:max(allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), erlang:min((((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 5)) - Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000), ((fun(Target_N162025) -> (erlang:get({Target_N162025, '$class'})):'Y'(Target_N162025) end)(erlang:get({local, ?MODULE, 'N113115', focus})) + allbinary_java:divide(((erlang:get({erlang:get({local, ?MODULE, 'N113115', focus}), height}) - Height)), 2))))),
                    (fun(Target_N162103) -> (erlang:get({Target_N162103, '$class'})):centerWorldView(Target_N162103, erlang:get({local, ?MODULE, 'N113115', camera}), erlang:get({local, ?MODULE, 'N113115', left}), erlang:get({local, ?MODULE, 'N113115', top})) end)(erlang:get({This, state})),
                    throw({'$return', true})
                end; false ->
            case lists:member(Switch_N119747, ["CentreCamera", "CenterCameraOnObject"]) of true ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
                case (not (fun(Target_N162243) -> (erlang:get({Target_N162243, '$class'})):isEmpty(Target_N162243) end)(erlang:get({This, selection}))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N113115', focus}, allbinary_java:handout({(fun(Target_N162293) -> (erlang:get({Target_N162293, '$class'})):get(Target_N162293, 0) end)(erlang:get({This, selection})), gdObject})),
                    erlang:put({local, ?MODULE, 'N113115', camera}, (erlang:get({This, '$class'})):s(This, 3)),
                    erlang:put({local, ?MODULE, 'N113115', left}, (((fun(Target_N162414) -> (erlang:get({Target_N162414, '$class'})):'X'(Target_N162414) end)(erlang:get({local, ?MODULE, 'N113115', focus})) + allbinary_java:divide(erlang:get({erlang:get({local, ?MODULE, 'N113115', focus}), width}), 2)) - allbinary_java:divide((fun(Target_N162460) -> (erlang:get({Target_N162460, '$class'})):'SceneWindowWidth'(Target_N162460) end)(erlang:get({This, util})), 2))),
                    erlang:put({local, ?MODULE, 'N113115', top}, (((fun(Target_N162523) -> (erlang:get({Target_N162523, '$class'})):'Y'(Target_N162523) end)(erlang:get({local, ?MODULE, 'N113115', focus})) + allbinary_java:divide(erlang:get({erlang:get({local, ?MODULE, 'N113115', focus}), height}), 2)) - allbinary_java:divide((fun(Target_N162569) -> (erlang:get({Target_N162569, '$class'})):'SceneWindowHeight'(Target_N162569) end)(erlang:get({This, util})), 2))),
                    case erlang:get({This, 'roomView_pGDInstruction'}) of
                        true ->
                        (fun(Target_N162628) -> (erlang:get({Target_N162628, '$class'})):centerWorldView(Target_N162628, erlang:get({local, ?MODULE, 'N113115', camera}), erlang:get({local, ?MODULE, 'N113115', left}), erlang:get({local, ?MODULE, 'N113115', top})) end)(erlang:get({This, state})),
                        throw({'$return', true});
                        false -> ok
                    end,
                    PhysicsTarget = ((fun(Target_N162708) -> (erlang:get({Target_N162708, '$class'})):hasPhysics(Target_N162708) end)(erlang:get({This, state})) andalso (fun(Target_N162727) -> (erlang:get({Target_N162727, '$class'})):hasAnchor(Target_N162727, (fun(Target_N162755) -> (erlang:get({Target_N162755, '$class'})):get(Target_N162755, 0) end)(erlang:get({This, selection})), "Center") end)((fun(Target_N162734) -> (erlang:get({Target_N162734, '$class'})):physics(Target_N162734) end)(erlang:get({This, state})))),
                    case (PhysicsTarget andalso ((string:equal("yes", (erlang:get({This, '$class'})):p(This, 2), true) orelse string:equal("true", (erlang:get({This, '$class'})):p(This, 2), true)))) of
                        true ->
                        (fun(Target_N162899) -> (erlang:get({Target_N162899, '$class'})):followCamera(Target_N162899, erlang:get({local, ?MODULE, 'N113115', camera}), (fun(Target_N162935) -> (erlang:get({Target_N162935, '$class'})):get(Target_N162935, 0) end)(erlang:get({This, selection}))) end)((fun(Target_N162906) -> (erlang:get({Target_N162906, '$class'})):physics(Target_N162906) end)(erlang:get({This, state})));
                        false -> ok
                    end,
                    case ((((fun(Target_N162982) -> (erlang:get({Target_N162982, '$class'})):usesGroupCamera(Target_N162982, erlang:get({local, ?MODULE, 'N113115', camera})) end)(erlang:get({This, state})) orelse (fun(Target_N163012) -> (erlang:get({Target_N163012, '$class'})):hasBodies(Target_N163012) end)(erlang:get({erlang:get({This, state}), platforms}))) orelse (fun(Target_N163040) -> (erlang:get({Target_N163040, '$class'})):usesGrid(Target_N163040, (fun(Target_N163068) -> (erlang:get({Target_N163068, '$class'})):get(Target_N163068, 0) end)(erlang:get({This, selection}))) end)(erlang:get({erlang:get({This, state}), topDown}))) orelse (fun(Target_N163097) -> (erlang:get({Target_N163097, '$class'})):hasPhysics(Target_N163097) end)(erlang:get({This, state}))) of
                        true ->
                        (fun(Target_N163244) -> (erlang:get({Target_N163244, '$class'})):centerWorldView(Target_N163244, erlang:get({local, ?MODULE, 'N113115', camera}), erlang:get({local, ?MODULE, 'N113115', left}), erlang:get({local, ?MODULE, 'N113115', top})) end)(erlang:get({This, state}));
                        false ->
                        (erlang:get({This, '$class'})):setCameraOrigin(This, erlang:get({local, ?MODULE, 'N113115', camera}), ((fun(Target_N163149) -> (erlang:get({Target_N163149, '$class'})):cameraLeft(Target_N163149, erlang:get({local, ?MODULE, 'N113115', camera})) end)(erlang:get({This, state})) + erlang:get({local, ?MODULE, 'N113115', left})), ((fun(Target_N163192) -> (erlang:get({Target_N163192, '$class'})):cameraTop(Target_N163192, erlang:get({local, ?MODULE, 'N113115', camera})) end)(erlang:get({This, state})) + erlang:get({local, ?MODULE, 'N113115', top})))
                    end;
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["SceneJustResumed"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({erlang:get({This, state}), resumed}))}); false ->
            case lists:member(Switch_N119747, ["WithThreeJS::Rotate3DCameraLikeHead"]) of true ->
                Sign = case ("-" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (-1); false -> 1 end,
                case ("=" =:= (erlang:get({This, '$class'})):p(This, 1)) of
                    true ->
                    erlang:put({erlang:get({This, state}), cameraPitch}, 0),
                    erlang:put({erlang:get({This, state}), cameraYaw}, 0);
                    false -> ok
                end,
                case (not (fun(Target_N163575) -> (erlang:get({Target_N163575, '$class'})):isEmpty(Target_N163575) end)((erlang:get({This, '$class'})):p(This, 2))) of
                    true ->
                    allbinary_java:rput({erlang:get({This, state}), cameraPitch}, (erlang:get({erlang:get({This, state}), cameraPitch}) + (float(Sign) * (erlang:get({This, '$class'})):n(This, 2))));
                    false -> ok
                end,
                case (not (fun(Target_N163676) -> (erlang:get({Target_N163676, '$class'})):isEmpty(Target_N163676) end)((erlang:get({This, '$class'})):p(This, 3))) of
                    true ->
                    allbinary_java:rput({erlang:get({This, state}), cameraYaw}, (erlang:get({erlang:get({This, state}), cameraYaw}) + (float(Sign) * (erlang:get({This, '$class'})):n(This, 3))));
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ChangeTimeScale"]) of true ->
                Scale = (erlang:get({This, '$class'})):n(This, 1),
                case ((Scale >= 0.0) andalso 'Double':isFinite(Scale)) of
                    true ->
                    allbinary_java:rput({erlang:get({This, state}), timeScale}, Scale);
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["ChangeLayerTimeScale"]) of true ->
                LayerScale = (erlang:get({This, '$class'})):n(This, 2),
                case ((LayerScale >= 0.0) andalso 'Double':isFinite(LayerScale)) of
                    true ->
                    (fun(Target_N164070) -> (erlang:get({Target_N164070, '$class'})):put(Target_N164070, (erlang:get({This, '$class'})):s(This, 1), LayerScale) end)(erlang:get({erlang:get({This, state}), layerTimeScale}));
                    false -> ok
                end,
                throw({'$return', true}); false ->
            case lists:member(Switch_N119747, ["TimeScale"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, allbinary_java:handout({erlang:get({This, state}), timeScale}), 1))}); false ->
            case lists:member(Switch_N119747, ["CameraCenterX"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N164261) -> (erlang:get({Target_N164261, '$class'})):cameraLeft(Target_N164261, (erlang:get({This, '$class'})):s(This, 3)) end)(erlang:get({This, state})) + ((fun(Target_N164305) -> (erlang:get({Target_N164305, '$class'})):'SceneWindowWidth'(Target_N164305) end)(erlang:get({This, util})) / 2.0)), 1))}); false ->
            case lists:member(Switch_N119747, ["CameraCenterY"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, ((fun(Target_N164388) -> (erlang:get({Target_N164388, '$class'})):cameraTop(Target_N164388, (erlang:get({This, '$class'})):s(This, 3)) end)(erlang:get({This, state})) + ((fun(Target_N164432) -> (erlang:get({Target_N164432, '$class'})):'SceneWindowHeight'(Target_N164432) end)(erlang:get({This, util})) / 2.0)), 1))}); false ->
            case lists:member(Switch_N119747, ["LayerTimeScale"]) of true ->
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (fun(Target_N164511) -> (erlang:get({Target_N164511, '$class'})):getOrDefault(Target_N164511, (erlang:get({This, '$class'})):s(This, 1), 1.0) end)(erlang:get({erlang:get({This, state}), layerTimeScale})), 2))}); false ->
            begin
                throw({'$return', (erlang:get({This, '$class'})):objects(This, erlang:get({local, ?MODULE, 'N113115', name}), Index, allbinary_java:handout({local, ?MODULE, 'N113115', picked}))}) end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N113115'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
execute(This, Argument1, Argument2) ->
    'GDInstructionOperands':execute(This, Argument1, Argument2).

withNumberFilter(This, Name, Operator, Value, Inverted) when (is_list(Name) orelse Name =:= undefined), (is_list(Operator) orelse Operator =:= undefined), (is_list(Value) orelse Value =:= undefined), is_boolean(Inverted) ->
        (fun(Target_N164782) -> (erlang:get({Target_N164782, '$class'})):add(Target_N164782, array:from_list([allbinary_java:rc_slot(Name), allbinary_java:rc_slot(Operator), allbinary_java:rc_slot(Value), allbinary_java:rc_slot(allbinary_java:to_string(Inverted))])) end)(erlang:get({This, 'numberFilters_pGDInstruction'})),
        This;
withNumberFilter(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDInstructionOperands':withNumberFilter(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
matchesNumbers(This, AnyType) ->
        try
        lists:foreach(fun(Filter) ->
            Value = (erlang:get({This, '$class'})):numericVariable(This, AnyType, array:get(0, Filter)),
            case ((string:lowercase(array:get(3, Filter)) =:= "true") =:= 'GDInstructionOperands':compare(Value, array:get(1, Filter), (erlang:get({This, '$class'})):number(This, array:get(2, Filter)))) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'numberFilters_pGDInstruction'}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

withStringFilter(This, Name, Operator, Text, Inverted) when (is_list(Name) orelse Name =:= undefined), (is_list(Operator) orelse Operator =:= undefined), (is_list(Text) orelse Text =:= undefined), is_boolean(Inverted) ->
        (fun(Target_N165409) -> (erlang:get({Target_N165409, '$class'})):add(Target_N165409, array:from_list([allbinary_java:rc_slot(Name), allbinary_java:rc_slot(Operator), allbinary_java:rc_slot(Text), allbinary_java:rc_slot(allbinary_java:to_string(Inverted))])) end)(erlang:get({This, 'stringFilters_pGDInstruction'})),
        This;
withStringFilter(This, Argument1, Argument2, Argument3, Argument4) ->
    'GDInstructionOperands':withStringFilter(This, Argument1, Argument2, Argument3, Argument4).

withCaptionFilter(This, Operator, Text, Inverted) when (is_list(Operator) orelse Operator =:= undefined), (is_list(Text) orelse Text =:= undefined), is_boolean(Inverted) ->
        (fun(Target_N165707) -> (erlang:get({Target_N165707, '$class'})):add(Target_N165707, array:from_list([allbinary_java:rc_slot(Operator), allbinary_java:rc_slot(Text), allbinary_java:rc_slot(allbinary_java:to_string(Inverted))])) end)(erlang:get({This, 'captionFilters_pGDInstruction'})),
        This;
withCaptionFilter(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':withCaptionFilter(This, Argument1, Argument2, Argument3).

% throws Exception
matchesCaptions(This, Layer) ->
        try
        lists:foreach(fun(Filter) ->
            Comparison = (fun(Target_N165932) -> (erlang:get({Target_N165932, '$class'})):compareTo(Target_N165932, (erlang:get({This, '$class'})):text(This, array:get(1, Filter))) end)((erlang:get({Layer, '$class'})):'Text'(Layer)),
            case ((string:lowercase(array:get(2, Filter)) =:= "true") =:= 'GDInstructionOperands':compare(Comparison, array:get(0, Filter), 0)) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'captionFilters_pGDInstruction'}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
matchesStrings(This, AnyType) ->
        try
        lists:foreach(fun(Filter) ->
            Stored = case (fun(Target_N166257) -> (erlang:get({Target_N166257, '$class'})):has(Target_N166257, AnyType, array:get(0, Filter)) end)(erlang:get({This, variables})) of true -> (fun(Target_N166307) -> (erlang:get({Target_N166307, '$class'})):toString(Target_N166307) end)((fun(Target_N166314) -> (erlang:get({Target_N166314, '$class'})):get(Target_N166314, AnyType, array:get(0, Filter)) end)(erlang:get({This, variables}))); false -> "" end,
            case ((string:lowercase(array:get(3, Filter)) =:= "true") =:= 'GDInstructionOperands':compare((erlang:get({Stored, '$class'})):compareTo(Stored, (erlang:get({This, '$class'})):text(This, array:get(2, Filter))), array:get(1, Filter), 0)) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, 'stringFilters_pGDInstruction'}))),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

withAccumulatedForce(This) ->
        erlang:put({This, 'accumulatedForce_pGDInstruction'}, true),
        This.

withBehaviorAction(This, Node, Defaults) when (is_list(Defaults) orelse Defaults =:= undefined) ->
        erlang:put({This, 'behaviorAction_pGDInstruction'}, true),
        (fun(Target_N166970) -> (erlang:get({Target_N166970, '$class'})):put(Target_N166970, erlang:get({This, 'type_pGDInstruction'}), Node) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})),
        allbinary_java:took({This, 'behaviorDefaults_pGDInstruction'}, Defaults),
        This;
withBehaviorAction(This, Argument1, Argument2) ->
    'GDInstructionOperands':withBehaviorAction(This, Argument1, Argument2).

withHealthDefaults(This, Initial, Maximum) when (is_list(Initial) orelse Initial =:= undefined), (is_list(Maximum) orelse Maximum =:= undefined) ->
        erlang:put({This, 'healthDefaults_pGDInstruction'}, array:from_list([array:from_list(["Health", "Number", allbinary_java:rc_slot(Initial)]), array:from_list(["CurrentHealth", "Number", allbinary_java:rc_slot(Initial)]), array:from_list(["MaxHealth", "Number", allbinary_java:rc_slot(Maximum)])])),
        This;
withHealthDefaults(This, Argument1, Argument2) ->
    'GDInstructionOperands':withHealthDefaults(This, Argument1, Argument2).

withSwipe(This, Seconds, Distance) when is_number(Seconds), is_number(Distance) ->
        erlang:put({This, 'swipeSeconds_pGDInstruction'}, Seconds),
        erlang:put({This, 'swipeDistance_pGDInstruction'}, Distance),
        This;
withSwipe(This, Argument1, Argument2) ->
    'GDInstructionOperands':withSwipe(This, Argument1, Argument2).

withBehaviorExpression(This, Function, Node) when (is_list(Function) orelse Function =:= undefined) ->
        (fun(Target_N167659) -> (erlang:get({Target_N167659, '$class'})):put(Target_N167659, Function, Node) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})),
        This;
withBehaviorExpression(This, Argument1, Argument2) ->
    'GDInstructionOperands':withBehaviorExpression(This, Argument1, Argument2).

% throws Exception
behaviorValue(This, Layer, Function, Argument) when (is_list(Function) orelse Function =:= undefined), (is_list(Argument) orelse Argument =:= undefined) ->
        try
        Name = (erlang:get({Function, '$class'})):replace(Function, "::this.gdUtil.", "::"),
        case lists:suffix("::JoystickAngle", Name) of
            true ->
            throw({'$return', (fun(Target_N167881) -> (erlang:get({Target_N167881, '$class'})):joystick(Target_N167881, Layer, true) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case lists:suffix("::JoystickForce", Name) of
            true ->
            throw({'$return', (fun(Target_N167953) -> (erlang:get({Target_N167953, '$class'})):joystick(Target_N167953, Layer, false) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case lists:suffix(".ObjectStack::Height", Name) of
            true ->
            throw({'$return', float((fun(Target_N168025) -> (erlang:get({Target_N168025, '$class'})):size(Target_N168025) end)((fun(Target_N168032) -> (erlang:get({Target_N168032, '$class'})):stack(Target_N168032, Layer) end)(erlang:get({This, state}))))});
            false -> ok
        end,
        case lists:suffix(".ObjectStack::HeightOf", Name) of
            true ->
            Elements = 'ArrayList':new(),
            (erlang:get({This, '$class'})):collect(This, (erlang:get({Argument, '$class'})):trim(Argument), Elements),
            case (erlang:get({Elements, '$class'})):isEmpty(Elements) of
                true ->
                throw({'$return', float((-1))});
                false -> ok
            end,
            Stack = (fun(Target_N168257) -> (erlang:get({Target_N168257, '$class'})):stack(Target_N168257, Layer) end)(erlang:get({This, state})),
            case ((erlang:get({This, selected}) < (fun(Target_N168336) -> (erlang:get({Target_N168336, '$class'})):size(Target_N168336) end)(erlang:get({This, selection}))) andalso (erlang:get({Elements, '$class'})):contains(Elements, (fun(Target_N168373) -> (erlang:get({Target_N168373, '$class'})):get(Target_N168373, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection})))) of
                true ->
                throw({'$return', (erlang:get({Stack, '$class'})):indexOf(Stack, (fun(Target_N168434) -> (erlang:get({Target_N168434, '$class'})):get(Target_N168434, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection})))});
                false -> ok
            end,
            throw({'$return', (erlang:get({Stack, '$class'})):indexOf(Stack, (erlang:get({This, '$class'})):sourceLayer(This, Elements))});
            false -> ok
        end,
        case lists:suffix(".ObjectSpawner::SpawnerCapacity", Name) of
            true ->
            throw({'$return', erlang:get({(fun(Target_N168562) -> (erlang:get({Target_N168562, '$class'})):spawner(Target_N168562, Layer) end)(erlang:get({This, state})), capacity})});
            false -> ok
        end,
        case lists:suffix(".ObjectSpawner::SpawnPeriod", Name) of
            true ->
            throw({'$return', allbinary_java:handout({(fun(Target_N168638) -> (erlang:get({Target_N168638, '$class'})):spawner(Target_N168638, Layer) end)(erlang:get({This, state})), period})});
            false -> ok
        end,
        case (lists:suffix("::AimingAngle", Name) orelse (string:find(Name, ".PlayingCard::") =/= nomatch)) of
            true ->
            throw({'$return', 'GDInstructionOperands':behaviorValue(This, Layer, Function, Argument)});
            false -> ok
        end,
        Expression = (fun(Target_N168795) -> (erlang:get({Target_N168795, '$class'})):get(Target_N168795, Name) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})),
        case (Expression =:= undefined) of
            true ->
            throw({'$return', 'GDInstructionOperands':behaviorValue(This, Layer, Function, Argument)});
            false -> ok
        end,
        Behavior = string:slice(Name, (allbinary_java:index_of(Name, $.) + 1), (allbinary_java:index_of(Name, "::")) - ((allbinary_java:index_of(Name, $.) + 1))),
        allbinary_java:took({local, ?MODULE, 'N167778', arguments}, case (erlang:get({Argument, '$class'})):isEmpty(Argument) of true -> array:from_list(["", allbinary_java:rc_slot(Layer), allbinary_java:rc_slot(Behavior)]); false -> array:from_list(["", allbinary_java:rc_slot(Layer), allbinary_java:rc_slot(Behavior), allbinary_java:rc_slot((erlang:get({This, '$class'})):number(This, Argument))]) end),
        begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N169192 = (erlang:get({Expression, '$class'})):processExtensionParams(Expression, allbinary_java:handout({local, ?MODULE, 'N167778', arguments}), array:new(array:size(erlang:get({local, ?MODULE, 'N167778', arguments})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N167778', arguments})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N167778', arguments})), {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N169209 -> allbinary_java:out_array_back({local, ?MODULE, 'N167778', arguments}, OutArray_N169209) end, OutArrayCall_N169192 end,
        (fun(Target_N169316) -> (erlang:get({Target_N169316, '$class'})):doubleValue(Target_N169316) end)(((erlang:get({Expression, '$class'})):getReturnValue(Expression)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
behaviorValue(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':behaviorValue(This, Argument1, Argument2, Argument3).

withButtonFilter(This, Type, Inverted) when (is_list(Type) orelse Type =:= undefined), is_boolean(Inverted) ->
        allbinary_java:rput({This, 'buttonFilter_pGDInstruction'}, Type),
        erlang:put({This, 'buttonInverted_pGDInstruction'}, Inverted),
        This;
withButtonFilter(This, Argument1, Argument2) ->
    'GDInstructionOperands':withButtonFilter(This, Argument1, Argument2).

% throws Exception
buttonMatches(This, Layer, Type) when (is_list(Type) orelse Type =:= undefined) ->
        try
        case (not (fun(Target_N169706) -> (erlang:get({Target_N169706, '$class'})):layerVisible(Target_N169706, allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName})) end)(erlang:get({This, state}))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case lists:suffix("::IsClicked", Type) of
            true ->
            throw({'$return', (fun(Target_N169803) -> (erlang:get({Target_N169803, '$class'})):clicked(Target_N169803, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case lists:suffix("::IsPressed", Type) of
            true ->
            throw({'$return', (fun(Target_N169871) -> (erlang:get({Target_N169871, '$class'})):pressing(Target_N169871, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case lists:suffix("::IsPressedOutside", Type) of
            true ->
            throw({'$return', (fun(Target_N169939) -> (erlang:get({Target_N169939, '$class'})):pressedOutside(Target_N169939, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        Over = (fun(Target_N169991) -> (erlang:get({Target_N169991, '$class'})):hovered(Target_N169991, Layer, (fun(Target_N170019) -> (erlang:get({Target_N170019, '$class'})):'MouseX'(Target_N170019) end)(erlang:get({This, util})), (fun(Target_N170038) -> (erlang:get({Target_N170038, '$class'})):'MouseY'(Target_N170038) end)(erlang:get({This, util}))) end)(erlang:get({This, state})),
        case lists:suffix("::IsHovered", Type) of
            true ->
            throw({'$return', (Over andalso (not (fun(Target_N170121) -> (erlang:get({Target_N170121, '$class'})):pressing(Target_N170121, Layer) end)(erlang:get({This, state}))))});
            false -> ok
        end,
        (((not Over) andalso (not (fun(Target_N170185) -> (erlang:get({Target_N170185, '$class'})):pressing(Target_N170185, Layer) end)(erlang:get({This, state})))) andalso (not (fun(Target_N170221) -> (erlang:get({Target_N170221, '$class'})):pressedOutside(Target_N170221, Layer) end)(erlang:get({This, state}))))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
buttonMatches(This, Argument1, Argument2) ->
    'GDInstructionOperands':buttonMatches(This, Argument1, Argument2).

withPointerSelection(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        allbinary_java:rput({This, pointerSelection}, Name),
        This;
withPointerSelection(This, Argument1) ->
    'GDInstructionOperands':withPointerSelection(This, Argument1).

withCollisionOrigin(This, X, Y) when is_number(X), is_number(Y) ->
        erlang:put({This, 'originX_pGDInstruction'}, X),
        erlang:put({This, 'originY_pGDInstruction'}, Y),
        This;
withCollisionOrigin(This, Argument1, Argument2) ->
    'GDInstructionOperands':withCollisionOrigin(This, Argument1, Argument2).

withPointerSource(This) ->
        erlang:put({This, pointerSource}, true),
        This.

withPointerFilter(This) ->
        erlang:put({This, 'pointerFilter_pGDInstruction'}, true),
        This.

withCreatedMarchingField(This, Width, Height) when is_integer(Width), is_integer(Height) ->
        erlang:put({This, 'fieldCellWidth_pGDInstruction'}, Width),
        erlang:put({This, 'fieldCellHeight_pGDInstruction'}, Height),
        (erlang:get({This, '$class'})):withNewestInstance(This);
withCreatedMarchingField(This, Argument1, Argument2) ->
    'GDInstructionOperands':withCreatedMarchingField(This, Argument1, Argument2).

withNewestStackMember(This) ->
        erlang:put({This, 'newestStackMember_pGDInstruction'}, true),
        This.

withCreatedOrbitTarget(This) ->
        (erlang:get({This, '$class'})):withNewestInstance(This).

withNewestInstance(This) ->
        erlang:put({This, 'createdOrbitTarget_pGDInstruction'}, true),
        This.

withPlatformCollisionSelection(This) ->
        erlang:put({This, 'platformCollisionSelection_pGDInstruction'}, true),
        This.

withIteratedCollisionTarget(This) ->
        erlang:put({This, 'iteratedCollisionTarget_pGDInstruction'}, true),
        This.

withCollisionSlot(This, Slot) when is_integer(Slot) ->
        erlang:put({This, 'collisionSlot_pGDInstruction'}, Slot),
        This;
withCollisionSlot(This, Argument1) ->
    'GDInstructionOperands':withCollisionSlot(This, Argument1).

tileOverlap(Map, Left, Top, Right, Bottom) when is_number(Left), is_number(Top), is_number(Right), is_number(Bottom) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N171483'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N171483'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N171483', surfaces}]] end,
        try
        try
        allbinary_java:took({local, ?MODULE, 'N171483', surfaces}, allbinary_java:handout({Map, tileSurfaces})),
        lists:foreach(fun(I) ->
            case ((((Right > ((erlang:get({Map, '$class'})):getXP(Map) + array:get(I, erlang:get({local, ?MODULE, 'N171483', surfaces})))) andalso (Bottom > ((erlang:get({Map, '$class'})):getYP(Map) + array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N171483', surfaces}))))) andalso (Left < ((erlang:get({Map, '$class'})):getXP(Map) + array:get((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N171483', surfaces}))))) andalso (Top < ((erlang:get({Map, '$class'})):getYP(Map) + array:get((((I + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N171483', surfaces}))))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N171483', surfaces})) - 1, 4)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N171483'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
tileOverlap(Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDInstructionOperands':tileOverlap(Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
intersectsTiles(Map, Other) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N172042'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N172042'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N172042', surfaces}]] end,
        try
        try
        allbinary_java:took({local, ?MODULE, 'N172042', surfaces}, allbinary_java:handout({Other, tileSurfaces})),
        case (erlang:get({local, ?MODULE, 'N172042', surfaces}) =:= erlang:get(allbinary_java:static_key('GDGameLayer', 'NO_TILE_SURFACES'))) of
            true ->
            throw({'$return', 'GDInstruction':tileOverlap(Map, 'GDInstructionOperands':property(allbinary_java:handout({Other, gdObject}), "BoundingBoxLeft"), 'GDInstructionOperands':property(allbinary_java:handout({Other, gdObject}), "BoundingBoxTop"), 'GDInstructionOperands':property(allbinary_java:handout({Other, gdObject}), "BoundingBoxRight"), 'GDInstructionOperands':property(allbinary_java:handout({Other, gdObject}), "BoundingBoxBottom"))});
            false -> ok
        end,
        lists:foreach(fun(I) ->
            case 'GDInstruction':tileOverlap(Map, ((erlang:get({Other, '$class'})):getXP(Other) + array:get(I, erlang:get({local, ?MODULE, 'N172042', surfaces}))), ((erlang:get({Other, '$class'})):getYP(Other) + array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N172042', surfaces}))), ((erlang:get({Other, '$class'})):getXP(Other) + array:get((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N172042', surfaces}))), ((erlang:get({Other, '$class'})):getYP(Other) + array:get((((I + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N172042', surfaces})))) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N172042', surfaces})) - 1, 4)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N172042'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

orbitContact(Surface, Moving, Contact) when (is_tuple(Contact) orelse Contact =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N172801', contact}, Contact),
        try
        Angle = (((erlang:get({Surface, '$class'})):'Angle'(Surface)) * math:pi() / 180),
        Cos = math:cos(Angle),
        Sin = math:sin(Angle),
        Dx = ((erlang:get({Moving, '$class'})):'CenterX'(Moving) - (erlang:get({Surface, '$class'})):'CenterX'(Surface)),
        Dy = ((erlang:get({Moving, '$class'})):'CenterY'(Moving) - (erlang:get({Surface, '$class'})):'CenterY'(Surface)),
        C = erlang:abs(Cos),
        S = erlang:abs(Sin),
        case (((2 * erlang:abs(Dx)) > ((erlang:get({Moving, width}) + (C * erlang:get({Surface, width}))) + (S * erlang:get({Surface, height})))) orelse ((2 * erlang:abs(Dy)) > ((erlang:get({Moving, height}) + (S * erlang:get({Surface, width}))) + (C * erlang:get({Surface, height}))))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        U = ((Dx * Cos) + (Dy * Sin)),
        V = ((Dy * Cos) - (Dx * Sin)),
        Along = (((((erlang:get({Surface, width}) + (C * erlang:get({Moving, width}))) + (S * erlang:get({Moving, height})))) * 0.5) - erlang:abs(U)),
        Across = (((((erlang:get({Surface, height}) + (S * erlang:get({Moving, width}))) + (C * erlang:get({Moving, height})))) * 0.5) - erlang:abs(V)),
        case ((Along < 0.0) orelse (Across < 0.0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (array:size(erlang:get({local, ?MODULE, 'N172801', contact})) =:= 3) of
            true ->
            Sign = allbinary_java:math_copySign(1.0, case (Along < Across) of true -> U; false -> V end),
            erlang:put({local, ?MODULE, 'N172801', contact}, array:set(0, (Sign * (case (Along < Across) of true -> Cos; false -> (-Sin) end)), erlang:get({local, ?MODULE, 'N172801', contact}))), erlang:put({'$out_array', 'orbitContact', 3, 3}, erlang:get({local, ?MODULE, 'N172801', contact})),
            erlang:put({local, ?MODULE, 'N172801', contact}, array:set(1, (Sign * (case (Along < Across) of true -> Sin; false -> Cos end)), erlang:get({local, ?MODULE, 'N172801', contact}))), erlang:put({'$out_array', 'orbitContact', 3, 3}, erlang:get({local, ?MODULE, 'N172801', contact})),
            erlang:put({local, ?MODULE, 'N172801', contact}, array:set(2, (erlang:min(Along, Across) + 1), erlang:get({local, ?MODULE, 'N172801', contact}))), erlang:put({'$out_array', 'orbitContact', 3, 3}, erlang:get({local, ?MODULE, 'N172801', contact}));
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'orbitContact', 3, 3}) of true -> erlang:put({'$out_array', 'orbitContact', 3, 3}, erlang:get({local, ?MODULE, 'N172801', contact})); _ -> allbinary_java:publish_array_update(Contact, erlang:get({local, ?MODULE, 'N172801', contact})) end,
            ok end;
orbitContact(Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':orbitContact(Argument1, Argument2, Argument3).

fieldContact(Field, Body, Displacement) when (is_tuple(Displacement) orelse Displacement =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N174520'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N174520'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N174520', west}, {local, ?MODULE, 'N174520', east}, {local, ?MODULE, 'N174520', north}, {local, ?MODULE, 'N174520', south}, {local, ?MODULE, 'N174520', bounds}, {local, ?MODULE, 'N174520', displacement}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N174520', displacement}, Displacement),
        try
        Left = 'GDInstructionOperands':edgeCoordinate(Body, "BoundingBoxLeft"),
        Right = 'GDInstructionOperands':edgeCoordinate(Body, "BoundingBoxRight"),
        Top = 'GDInstructionOperands':edgeCoordinate(Body, "BoundingBoxTop"),
        Bottom = 'GDInstructionOperands':edgeCoordinate(Body, "BoundingBoxBottom"),
        erlang:put({local, ?MODULE, 'N174520', west}, 0.0),
        erlang:put({local, ?MODULE, 'N174520', east}, 0.0),
        erlang:put({local, ?MODULE, 'N174520', north}, 0.0),
        erlang:put({local, ?MODULE, 'N174520', south}, 0.0),
        allbinary_java:took({local, ?MODULE, 'N174520', bounds}, (erlang:get({Field, '$class'})):hitboxes(Field)),
        lists:foreach(fun(I) ->
            try
            X = array:get(I, erlang:get({local, ?MODULE, 'N174520', bounds})),
            Y = array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N174520', bounds})),
            EndX = (((X + array:get((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N174520', bounds}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            EndY = (((Y + array:get((((I + 3) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({local, ?MODULE, 'N174520', bounds}))) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case ((((Right =< float(X)) orelse (Left >= float(EndX))) orelse (Top >= float(EndY))) orelse (Bottom =< float(Y))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (array:size(erlang:get({local, ?MODULE, 'N174520', displacement})) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N174520', west}, erlang:max(erlang:get({local, ?MODULE, 'N174520', west}), (Right - float(X)))),
            erlang:put({local, ?MODULE, 'N174520', east}, erlang:max(erlang:get({local, ?MODULE, 'N174520', east}), (float(EndX) - Left))),
            erlang:put({local, ?MODULE, 'N174520', north}, erlang:max(erlang:get({local, ?MODULE, 'N174520', north}), (Bottom - float(Y)))),
            erlang:put({local, ?MODULE, 'N174520', south}, erlang:max(erlang:get({local, ?MODULE, 'N174520', south}), (float(EndY) - Top)))
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N174520', bounds})) - 1, 4)),
        case (erlang:get({local, ?MODULE, 'N174520', west}) == 0.0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Dx = case (erlang:get({local, ?MODULE, 'N174520', west}) < erlang:get({local, ?MODULE, 'N174520', east})) of true -> (-erlang:ceil(erlang:get({local, ?MODULE, 'N174520', west}))); false -> erlang:ceil(erlang:get({local, ?MODULE, 'N174520', east})) end,
        Dy = case (erlang:get({local, ?MODULE, 'N174520', north}) < erlang:get({local, ?MODULE, 'N174520', south})) of true -> (-erlang:ceil(erlang:get({local, ?MODULE, 'N174520', north}))); false -> erlang:ceil(erlang:get({local, ?MODULE, 'N174520', south})) end,
        erlang:put({local, ?MODULE, 'N174520', displacement}, array:set(0, case (erlang:abs(Dx) < erlang:abs(Dy)) of true -> Dx; false -> 0 end, erlang:get({local, ?MODULE, 'N174520', displacement}))), erlang:put({'$out_array', 'fieldContact', 3, 3}, erlang:get({local, ?MODULE, 'N174520', displacement})),
        erlang:put({local, ?MODULE, 'N174520', displacement}, array:set(1, case (erlang:abs(Dx) < erlang:abs(Dy)) of true -> 0; false -> Dy end, erlang:get({local, ?MODULE, 'N174520', displacement}))), erlang:put({'$out_array', 'fieldContact', 3, 3}, erlang:get({local, ?MODULE, 'N174520', displacement})),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'fieldContact', 3, 3}) of true -> erlang:put({'$out_array', 'fieldContact', 3, 3}, erlang:get({local, ?MODULE, 'N174520', displacement})); _ -> allbinary_java:publish_array_update(Displacement, erlang:get({local, ?MODULE, 'N174520', displacement})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N174520'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
fieldContact(Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':fieldContact(Argument1, Argument2, Argument3).

% throws Exception
intersects(First, Second) ->
        try
        case (((First =:= Second) orelse (erlang:get({First, '$class'})):isDestroyed(First)) orelse (erlang:get({Second, '$class'})):isDestroyed(Second)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({First, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
            true ->
            throw({'$return', 'GDInstruction':fieldContact(erlang:get({First, field}), Second, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_CONTACT')))});
            false -> ok
        end,
        case (erlang:get({Second, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
            true ->
            throw({'$return', 'GDInstruction':fieldContact(erlang:get({Second, field}), First, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_CONTACT')))});
            false -> ok
        end,
        case ((erlang:get({First, '$class'})):hasPathBox(First) andalso (erlang:get({Second, '$class'})):hasPathBox(Second)) of
            true ->
            throw({'$return', (erlang:get({First, '$class'})):pathContact(First, Second)});
            false -> ok
        end,
        A = allbinary_java:handout({First, gdObject}),
        B = allbinary_java:handout({Second, gdObject}),
        case (erlang:get({B, orbitSurface}) andalso ((erlang:get({A, '$class'})):'Angle'(A) =:= 0)) of
            true ->
            throw({'$return', 'GDInstruction':orbitContact(B, A, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_CONTACT')))});
            false -> ok
        end,
        case (erlang:get({A, orbitSurface}) andalso ((erlang:get({B, '$class'})):'Angle'(B) =:= 0)) of
            true ->
            throw({'$return', 'GDInstruction':orbitContact(A, B, allbinary_java:handout(allbinary_java:static_key('GDInstruction', 'NO_CONTACT')))});
            false -> ok
        end,
        case (((((((erlang:get({A, '$class'})):'Angle'(A) =:= 0) andalso ((erlang:get({B, '$class'})):'Angle'(B) =:= 0)) andalso (erlang:get({A, width}) > 0)) andalso (erlang:get({A, height}) > 0)) andalso (erlang:get({B, width}) > 0)) andalso (erlang:get({B, height}) > 0)) of
            true ->
            case ((array:size((erlang:get({A, '$class'})):collisionParts(A)) > 0) andalso (array:size((erlang:get({B, '$class'})):collisionParts(B)) =:= 0)) of
                true ->
                throw({'$return', (erlang:get({A, '$class'})):intersectsCenteredParts(A, B)});
                false -> ok
            end,
            case ((array:size((erlang:get({B, '$class'})):collisionParts(B)) > 0) andalso (array:size((erlang:get({A, '$class'})):collisionParts(A)) =:= 0)) of
                true ->
                throw({'$return', (erlang:get({B, '$class'})):intersectsCenteredParts(B, A)});
                false -> ok
            end;
            false -> ok
        end,
        case (((((erlang:get({A, width}) > 0) andalso (erlang:get({B, width}) > 0)) andalso (erlang:get({A, height}) > 0)) andalso (erlang:get({B, height}) > 0)) andalso ((((('GDInstructionOperands':property(A, "BoundingBoxRight") < 'GDInstructionOperands':property(B, "BoundingBoxLeft")) orelse ('GDInstructionOperands':property(B, "BoundingBoxRight") < 'GDInstructionOperands':property(A, "BoundingBoxLeft"))) orelse ('GDInstructionOperands':property(A, "BoundingBoxBottom") < 'GDInstructionOperands':property(B, "BoundingBoxTop"))) orelse ('GDInstructionOperands':property(B, "BoundingBoxBottom") < 'GDInstructionOperands':property(A, "BoundingBoxTop"))))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        case (erlang:get({First, tileSurfaces}) =/= erlang:get(allbinary_java:static_key('GDGameLayer', 'NO_TILE_SURFACES'))) of
            true ->
            throw({'$return', 'GDInstruction':intersectsTiles(First, Second)});
            false -> ok
        end,
        case (erlang:get({Second, tileSurfaces}) =/= erlang:get(allbinary_java:static_key('GDGameLayer', 'NO_TILE_SURFACES'))) of
            true ->
            throw({'$return', 'GDInstruction':intersectsTiles(Second, First)});
            false -> ok
        end,
        case ((((erlang:get({B, width}) =:= 0) andalso (erlang:get({B, height}) =:= 0)) andalso (erlang:get({A, width}) > 0)) andalso (erlang:get({A, height}) > 0)) of
            true ->
            throw({'$return', (fun(Target_N178114) -> (erlang:get({Target_N178114, '$class'})):isCollision(Target_N178114, Second, First) end)((erlang:get({Second, '$class'})):getCollidableInferface(Second))});
            false -> ok
        end,
        (fun(Target_N178168) -> (erlang:get({Target_N178168, '$class'})):isCollision(Target_N178168, First, Second) end)((erlang:get({First, '$class'})):getCollidableInferface(First))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

restrictLinkSource(Layers, Source) ->
        case (erlang:get({Layers, '$class'})):contains(Layers, Source) of
            true ->
            (erlang:get({Layers, '$class'})):clear(Layers),
            (erlang:get({Layers, '$class'})):add(Layers, Source);
            false -> ok
        end.

% throws Exception
followRectangleBorder(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N178615'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N178615'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N178615', selectedCenter}, {local, ?MODULE, 'N178615', distance}, {local, ?MODULE, 'N178615', center}, {local, ?MODULE, 'N178615', center}]] end,
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        case (array:size(Picked) =:= 1) of
            true ->
            'GDInstruction':restrictLinkSource(erlang:get({This, selection}), array:get(0, Picked));
            false -> ok
        end,
        Centers = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 3), Centers),
        ChooseCorner = (erlang:get({This, 'type_pGDInstruction'}) =:= "RectangleMovement::MoveToNearestCorner"),
        lists:foreach(fun(Moving) ->
            try
            case ((erlang:get({Moving, '$class'})):isDestroyed(Moving) orelse (erlang:get({Moving, rectanglePath}) =:= erlang:get(allbinary_java:static_key('GDRectanglePath', 'EMPTY')))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N178615', selectedCenter}, (-1)),
            erlang:put({local, ?MODULE, 'N178615', distance}, 'Double':'POSITIVE_INFINITY'()),
            try lists:foreach(fun(I) ->
                try
                erlang:put({local, ?MODULE, 'N178615', center}, (erlang:get({Centers, '$class'})):get(Centers, I)),
                case ((Moving =:= erlang:get({local, ?MODULE, 'N178615', center})) orelse (fun(Target_N179163) -> (erlang:get({Target_N179163, '$class'})):isDestroyed(Target_N179163) end)(erlang:get({local, ?MODULE, 'N178615', center}))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (fun(Target_N179194) -> (erlang:get({Target_N179194, '$class'})):contains(Target_N179194, erlang:get({local, ?MODULE, 'N178615', center})) end)(erlang:get({Moving, linkedGDGameLayerList})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N178615', selectedCenter}, I),
                    throw('$break');
                    false -> ok
                end,
                NextDistance = 'GDInstructionOperands':distanceToClosestEdge(erlang:get({local, ?MODULE, 'N178615', center}), Moving),
                case (NextDistance < erlang:get({local, ?MODULE, 'N178615', distance})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N178615', distance}, NextDistance),
                    erlang:put({local, ?MODULE, 'N178615', selectedCenter}, I);
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:seq(0, (erlang:get({Centers, '$class'})):size(Centers) - 1)) catch throw:'$break' -> ok end,
            case (erlang:get({local, ?MODULE, 'N178615', selectedCenter}) < 0) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N178615', center}, (erlang:get({Centers, '$class'})):get(Centers, erlang:get({local, ?MODULE, 'N178615', selectedCenter}))),
            case (not (fun(Target_N179585) -> (erlang:get({Target_N179585, '$class'})):contains(Target_N179585, erlang:get({local, ?MODULE, 'N178615', center})) end)(erlang:get({Moving, linkedGDGameLayerList}))) of
                true ->
                'GDInstruction':link(Moving, erlang:get({local, ?MODULE, 'N178615', center})),
                (fun(Target_N179668) -> (erlang:get({Target_N179668, '$class'})):set(Target_N179668, allbinary_java:handout({Moving, gdObject}), "__RectangleMovement.Linked", true) end)(erlang:get({This, variables})),
                (fun(Target_N179718) -> (erlang:get({Target_N179718, '$class'})):set(Target_N179718, allbinary_java:handout({Moving, gdObject}), "__RectangleMovement.DistanceToClosestEdge", erlang:get({local, ?MODULE, 'N178615', distance})) end)(erlang:get({This, variables}));
                false -> ok
            end,
            Path = allbinary_java:handout({Moving, rectanglePath}),
            (erlang:get({Path, '$class'})):set(Path, "SetLeft", 'GDInstructionOperands':edgeCoordinate(erlang:get({local, ?MODULE, 'N178615', center}), "BoundingBoxLeft")),
            (erlang:get({Path, '$class'})):set(Path, "SetRight", 'GDInstructionOperands':edgeCoordinate(erlang:get({local, ?MODULE, 'N178615', center}), "BoundingBoxRight")),
            (erlang:get({Path, '$class'})):set(Path, "SetTop", 'GDInstructionOperands':edgeCoordinate(erlang:get({local, ?MODULE, 'N178615', center}), "BoundingBoxTop")),
            (erlang:get({Path, '$class'})):set(Path, "SetBottom", 'GDInstructionOperands':edgeCoordinate(erlang:get({local, ?MODULE, 'N178615', center}), "BoundingBoxBottom")),
            case ChooseCorner of
                true ->
                (erlang:get({Path, '$class'})):nearestCorner(Path, 'GDInstructionOperands':movingCenter(Moving, true), 'GDInstructionOperands':movingCenter(Moving, false));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N178615'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
followRectangleBorder(This, Argument1) ->
    'GDInstructionOperands':followRectangleBorder(This, Argument1).

withUnlinkOnDelete(This) ->
        erlang:put({This, 'unlinkOnDelete_pGDInstruction'}, true),
        This.

% throws Exception
unlinkAll(Owner) ->
        Links = allbinary_java:handout({Owner, linkedGDGameLayerList}),
        lists:foreach(fun(N) ->
            Partner = (erlang:get({Links, '$class'})):get(Links, N),
            (fun(Target_N180500) -> (erlang:get({Target_N180500, '$class'})):remove(Target_N180500, Owner) end)(erlang:get({Partner, linkedGDGameLayerList}))
        end, allbinary_java:seq(((((erlang:get({Links, '$class'})):size(Links) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0, -1)),
        (erlang:get({Links, '$class'})):clear(Links).

% throws Exception
link(First, Second) ->
        try
        case (((First =:= Second) orelse (erlang:get({First, '$class'})):isDestroyed(First)) orelse (erlang:get({Second, '$class'})):isDestroyed(Second)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (not (fun(Target_N180790) -> (erlang:get({Target_N180790, '$class'})):contains(Target_N180790, Second) end)(erlang:get({First, linkedGDGameLayerList}))) of
            true ->
            (fun(Target_N180834) -> (erlang:get({Target_N180834, '$class'})):add(Target_N180834, Second) end)(erlang:get({First, linkedGDGameLayerList}));
            false -> ok
        end,
        case (not (fun(Target_N180880) -> (erlang:get({Target_N180880, '$class'})):contains(Target_N180880, First) end)(erlang:get({Second, linkedGDGameLayerList}))) of
            true ->
            (fun(Target_N180924) -> (erlang:get({Target_N180924, '$class'})):add(Target_N180924, First) end)(erlang:get({Second, linkedGDGameLayerList}));
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

bombCoordinate(Position) when is_integer(Position) ->
        (trunc(erlang:round((float(Position) / float(erlang:get(allbinary_java:static_key('GDInstruction', 'BOMB_CELL')))))) * erlang:get(allbinary_java:static_key('GDInstruction', 'BOMB_CELL')));
bombCoordinate(Argument1) ->
    'GDInstructionOperands':bombCoordinate(Argument1).

% throws Exception
canPutBomb(This, Player) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N181302'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N181302'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N181302', owned}]] end,
        try
        try
        Settings = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", (erlang:get({This, '$class'})):p(This, 1)]), "."]),
        Capacity = trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Player, gdObject}), allbinary_java:string_concat([Settings, "BombCapacity"]))),
        Id = trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Player, gdObject}), allbinary_java:string_concat([Settings, "Id"]))),
        X = 'GDInstruction':bombCoordinate((fun(Target_N181585) -> (erlang:get({Target_N181585, '$class'})):'X'(Target_N181585) end)(erlang:get({Player, gdObject}))),
        Y = 'GDInstruction':bombCoordinate((fun(Target_N181658) -> (erlang:get({Target_N181658, '$class'})):'Y'(Target_N181658) end)(erlang:get({Player, gdObject}))),
        (erlang:get({This, '$class'})):collectScene(This, (erlang:get({This, '$class'})):p(This, 2), allbinary_java:handout({erlang:get({This, state}), bombCandidates})),
        erlang:put({local, ?MODULE, 'N181302', owned}, 0),
        lists:foreach(fun(Bomb) ->
            try
            case (erlang:get({Bomb, '$class'})):isDestroyed(Bomb) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (((fun(Target_N181827) -> (erlang:get({Target_N181827, '$class'})):'X'(Target_N181827) end)(erlang:get({Bomb, gdObject})) =:= X) andalso ((fun(Target_N181864) -> (erlang:get({Target_N181864, '$class'})):'Y'(Target_N181864) end)(erlang:get({Bomb, gdObject})) =:= Y)) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Bomb, gdObject}), allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", (erlang:get({This, '$class'})):p(This, 3)]), ".PlayerId"])) =:= Id) of
                true ->
                erlang:put({local, ?MODULE, 'N181302', owned}, ((erlang:get({local, ?MODULE, 'N181302', owned}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({erlang:get({This, state}), bombCandidates}))),
        (erlang:get({local, ?MODULE, 'N181302', owned}) < Capacity)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N181302'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
putBomb(This, Player) ->
        try
        Factory = (fun(Target_N182180) -> (erlang:get({Target_N182180, '$class'})):get(Target_N182180, (erlang:get({This, '$class'})):p(This, 2)) end)(erlang:get({This, 'namedObjects_pGDInstruction'})),
        case ((Factory =:= undefined) orelse (not (erlang:get({This, '$class'})):canPutBomb(This, Player))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Settings = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", (erlang:get({This, '$class'})):p(This, 1)]), "."]),
        Id = trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Player, gdObject}), allbinary_java:string_concat([Settings, "Id"]))),
        Range = trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Player, gdObject}), allbinary_java:string_concat([Settings, "BombRange"]))),
        X = 'GDInstruction':bombCoordinate((fun(Target_N182573) -> (erlang:get({Target_N182573, '$class'})):'X'(Target_N182573) end)(erlang:get({Player, gdObject}))),
        Y = 'GDInstruction':bombCoordinate((fun(Target_N182646) -> (erlang:get({Target_N182646, '$class'})):'Y'(Target_N182646) end)(erlang:get({Player, gdObject}))),
        Bomb = (erlang:get({Factory, '$class'})):create(Factory, erlang:get({This, state}), X, Y, ""),
        Behavior = allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", (erlang:get({This, '$class'})):p(This, 3)]), "."]),
        (fun(Target_N182841) -> (erlang:get({Target_N182841, '$class'})):set(Target_N182841, allbinary_java:handout({Bomb, gdObject}), allbinary_java:string_concat([Behavior, "PlayerId"]), Id) end)(erlang:get({This, variables})),
        (fun(Target_N182908) -> (erlang:get({Target_N182908, '$class'})):set(Target_N182908, allbinary_java:handout({Bomb, gdObject}), allbinary_java:string_concat([(erlang:get({This, '$class'})):p(This, 3), "::PlayerId"]), Id) end)(erlang:get({This, variables})),
        (fun(Target_N182985) -> (erlang:get({Target_N182985, '$class'})):set(Target_N182985, allbinary_java:handout({Bomb, gdObject}), allbinary_java:string_concat([Behavior, "ExplosionRange"]), Range) end)(erlang:get({This, variables})),
        (fun(Target_N183052) -> (erlang:get({Target_N183052, '$class'})):set(Target_N183052, allbinary_java:handout({Bomb, gdObject}), allbinary_java:string_concat(["IsOverlaping.", Id]), true) end)(erlang:get({This, variables})),
        (fun(Target_N183115) -> (erlang:get({Target_N183115, '$class'})):resetObjectTimer(Target_N183115, Bomb, "Detonator") end)(erlang:get({This, state})),
        erlang:put({erlang:get({Bomb, gdObject}), zOrder}, ((erlang:get({erlang:get({Bomb, gdObject}), placementDepthBase}) + Y) + erlang:get(allbinary_java:static_key('GDInstruction', 'BOMB_DEPTH')))),
        (erlang:get({Bomb, '$class'})):moveDXYZ(Bomb, 0, 0, (erlang:get({erlang:get({Bomb, gdObject}), zOrder}) - (erlang:get({Bomb, '$class'})):getZP(Bomb))),
        (fun(Target_N183320) -> (erlang:get({Target_N183320, '$class'})):updateDepth(Target_N183320, Bomb) end)(erlang:get({This, state}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
bombContact(This, Player, Allow) when is_boolean(Allow) ->
        Key = allbinary_java:string_concat(["IsOverlaping.", trunc((erlang:get({This, '$class'})):numericVariable(This, allbinary_java:handout({Player, gdObject}), allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", (erlang:get({This, '$class'})):p(This, 1)]), ".Id"])))]),
        (erlang:get({This, '$class'})):collectScene(This, (erlang:get({This, '$class'})):p(This, 2), allbinary_java:handout({erlang:get({This, state}), bombCandidates})),
        lists:foreach(fun(Bomb) ->
            try
            case (erlang:get({Bomb, '$class'})):isDestroyed(Bomb) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Touching = 'GDInstruction':intersects(Player, Bomb),
            case Allow of
                true ->
                case Touching of
                    true ->
                    (fun(Target_N183724) -> (erlang:get({Target_N183724, '$class'})):set(Target_N183724, allbinary_java:handout({Bomb, gdObject}), Key, true) end)(erlang:get({This, variables}));
                    false -> ok
                end,
                throw('$continue');
                false -> ok
            end,
            case (erlang:get({true, '$class'})):equals(true, (fun(Target_N183812) -> (erlang:get({Target_N183812, '$class'})):get(Target_N183812, allbinary_java:handout({Bomb, gdObject}), Key) end)(erlang:get({This, variables}))) of
                true ->
                Distance = allbinary_java:math_hypot(((fun(Target_N183904) -> (erlang:get({Target_N183904, '$class'})):'CenterX'(Target_N183904) end)(erlang:get({Player, gdObject})) - (fun(Target_N183928) -> (erlang:get({Target_N183928, '$class'})):'CenterX'(Target_N183928) end)(erlang:get({Bomb, gdObject}))), ((fun(Target_N183957) -> (erlang:get({Target_N183957, '$class'})):'CenterY'(Target_N183957) end)(erlang:get({Player, gdObject})) - (fun(Target_N183981) -> (erlang:get({Target_N183981, '$class'})):'CenterY'(Target_N183981) end)(erlang:get({Bomb, gdObject})))),
                case (Distance =< erlang:get(allbinary_java:static_key('GDInstruction', 'BOMB_CLEARANCE'))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                (fun(Target_N184066) -> (erlang:get({Target_N184066, '$class'})):set(Target_N184066, allbinary_java:handout({Bomb, gdObject}), Key, false) end)(erlang:get({This, variables}));
                false -> ok
            end,
            case Touching of
                true ->
                (fun(Target_N184139) -> (erlang:get({Target_N184139, '$class'})):separate(Target_N184139, Player, Bomb) end)(erlang:get({erlang:get({This, state}), topDown}));
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({erlang:get({This, state}), bombCandidates})));
bombContact(This, Argument1, Argument2) ->
    'GDInstructionOperands':bombContact(This, Argument1, Argument2).

% throws Exception
calculateGridNeighbors(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N184316'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N184316'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N184316', count}]] end,
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        Neighbors = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Neighbors),
        lists:foreach(fun(Cell) ->
            try
            case (erlang:get({Cell, '$class'})):isDestroyed(Cell) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Tile = allbinary_java:handout({Cell, gdObject}),
            CenterX = (erlang:get({Tile, '$class'})):'CenterX'(Tile),
            CenterY = (erlang:get({Tile, '$class'})):'CenterY'(Tile),
            erlang:put({local, ?MODULE, 'N184316', count}, 0),
            lists:foreach(fun(Row) ->
                lists:foreach(fun(Column) ->
                    X = (CenterX + (Column * erlang:get({Tile, width}))),
                    Y = (CenterY + (Row * erlang:get({Tile, width}))),
                    try lists:foreach(fun(Neighbor) ->
                        try
                        case ((Neighbor =:= Cell) orelse (erlang:get({Neighbor, '$class'})):isDestroyed(Neighbor)) of
                            true ->
                            throw('$continue');
                            false -> ok
                        end,
                        case (erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X + (erlang:get({This, 'originX_pGDInstruction'}) * erlang:abs(allbinary_java:handout({erlang:get({Neighbor, gdObject}), scaleX})))), (Y + (erlang:get({This, 'originY_pGDInstruction'}) * erlang:abs(allbinary_java:handout({erlang:get({Neighbor, gdObject}), scaleY}))))) of
                            true ->
                            erlang:put({local, ?MODULE, 'N184316', count}, ((erlang:get({local, ?MODULE, 'N184316', count}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                            throw('$break');
                            false -> ok
                        end
                        catch throw:'$continue' -> ok end
                    end, allbinary_java:for_each_list(Neighbors)) catch throw:'$break' -> ok end
                end, allbinary_java:seq((-1), 1))
            end, allbinary_java:seq((-1), 1)),
            (fun(Target_N185284) -> (erlang:get({Target_N185284, '$class'})):set(Target_N185284, Tile, allbinary_java:handout(allbinary_java:static_key('GDInstructionOperands', 'GRID_NEIGHBORS')), erlang:get({local, ?MODULE, 'N184316', count})) end)(erlang:get({This, variables}))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        true
        after
            erlang:put({'$locals_depth', ?MODULE, 'N184316'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
linkHexagonalNeighbors(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        case (array:size(Picked) =:= 1) of
            true ->
            'GDInstruction':restrictLinkSource(erlang:get({This, selection}), array:get(0, Picked));
            false -> ok
        end,
        Neighbors = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Neighbors),
        Width = (erlang:get({This, '$class'})):n(This, 3),
        Row = ((erlang:get({This, '$class'})):n(This, 4) * 0.75),
        lists:foreach(fun(Source) ->
            try
            case (erlang:get({Source, '$class'})):isDestroyed(Source) of
                true ->
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Neighbor) ->
                try
                case ((Neighbor =:= Source) orelse (erlang:get({Neighbor, '$class'})):isDestroyed(Neighbor)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                X = ((fun(Target_N185893) -> (erlang:get({Target_N185893, '$class'})):'X'(Target_N185893) end)(erlang:get({Source, gdObject})) + (erlang:get({This, 'originX_pGDInstruction'}) * erlang:abs(allbinary_java:handout({erlang:get({Neighbor, gdObject}), scaleX})))),
                Y = ((fun(Target_N186011) -> (erlang:get({Target_N186011, '$class'})):'Y'(Target_N186011) end)(erlang:get({Source, gdObject})) + (erlang:get({This, 'originY_pGDInstruction'}) * erlang:abs(allbinary_java:handout({erlang:get({Neighbor, gdObject}), scaleY})))),
                case ((((((erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X + Width), Y) orelse (erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X - Width), Y)) orelse (erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X + (Width / 2.0)), (Y + Row))) orelse (erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X - (Width / 2.0)), (Y + Row))) orelse (erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X + (Width / 2.0)), (Y - Row))) orelse (erlang:get({This, '$class'})):linkPoint(This, Neighbor, (X - (Width / 2.0)), (Y - Row))) of
                    true ->
                    'GDInstruction':link(Source, Neighbor);
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Neighbors))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        true;
linkHexagonalNeighbors(This, Argument1) ->
    'GDInstructionOperands':linkHexagonalNeighbors(This, Argument1).

linkPoint(This, Neighbor, X, Y) when is_number(X), is_number(Y) ->
        (fun(Target_N186741) -> (erlang:get({Target_N186741, '$class'})):contains(Target_N186741, Neighbor, trunc(erlang:round(X)), trunc(erlang:round(Y))) end)(erlang:get({erlang:get({This, state}), platforms}));
linkPoint(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':linkPoint(This, Argument1, Argument2, Argument3).

% throws Exception
canReach(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N186935'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N186935'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N186935', candidate}, {local, ?MODULE, 'N186935', candidate}, {local, ?MODULE, 'N186935', head}, {local, ?MODULE, 'N186935', distance}, {local, ?MODULE, 'N186935', found}, {local, ?MODULE, 'N186935', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N186935', picked}, Picked),
        Result = (fun(Target_N186961) -> (erlang:get({Target_N186961, '$class'})):picks(Target_N186961, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
        (erlang:get({Result, '$class'})):reset(Result),
        (erlang:get({This, '$class'})):collectScene(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        lists:foreach(fun(Item_N187077) -> erlang:put({local, ?MODULE, 'N186935', candidate}, Item_N187077),
            (erlang:get({Result, '$class'})):consider(Result, erlang:get({local, ?MODULE, 'N186935', candidate}))
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        Remaining = 'IdentityHashMap':new(),
        lists:foreach(fun(Item_N187274) -> erlang:put({local, ?MODULE, 'N186935', candidate}, Item_N187274),
            case (not (fun(Target_N187289) -> (erlang:get({Target_N187289, '$class'})):isDestroyed(Target_N187289) end)(erlang:get({local, ?MODULE, 'N186935', candidate}))) of
                true ->
                (erlang:get({Remaining, '$class'})):put(Remaining, erlang:get({local, ?MODULE, 'N186935', candidate}), true);
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        Queue = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Queue),
        erlang:put({local, ?MODULE, 'N186935', head}, 0),
        erlang:put({local, ?MODULE, 'N186935', distance}, 0),
        erlang:put({local, ?MODULE, 'N186935', found}, false),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N186935', head}) < (erlang:get({Queue, '$class'})):size(Queue)) of true ->
            End = (erlang:get({Queue, '$class'})):size(Queue),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N186935', head}) < End) of true ->
                try
                Source = (erlang:get({Queue, '$class'})):get(Queue, allbinary_java:first(erlang:get({local, ?MODULE, 'N186935', head}), erlang:put({local, ?MODULE, 'N186935', head}, ((erlang:get({local, ?MODULE, 'N186935', head}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
                case (erlang:get({Source, '$class'})):isDestroyed(Source) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N186935', distance}) =:= 0) of
                    true ->
                    (fun(Target_N187775) -> (erlang:get({Target_N187775, '$class'})):set(Target_N187775, allbinary_java:handout({Source, gdObject}), "__linkTools.weightSum", 0) end)(erlang:get({This, variables}));
                    false -> ok
                end,
                Links = allbinary_java:handout({Source, linkedGDGameLayerList}),
                lists:foreach(fun(I) ->
                    try
                    Adjacent = (erlang:get({Links, '$class'})):get(Links, I),
                    case ((erlang:get({Remaining, '$class'})):remove(Remaining, Adjacent) =:= undefined) of
                        true ->
                        throw('$continue');
                        false -> ok
                    end,
                    (erlang:get({Result, '$class'})):include(Result, Adjacent),
                    (fun(Target_N188039) -> (erlang:get({Target_N188039, '$class'})):set(Target_N188039, allbinary_java:handout({Adjacent, gdObject}), "__linkTools.weightSum", (((erlang:get({local, ?MODULE, 'N186935', distance}) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, variables})),
                    (erlang:get({Queue, '$class'})):add(Queue, Adjacent),
                    case (not erlang:get({local, ?MODULE, 'N186935', found})) of
                        true ->
                        begin OutArrayCall_N188154 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N186935', picked}), Adjacent), allbinary_java:out_array_back({local, ?MODULE, 'N186935', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N188154 end;
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N186935', found}, true)
                    catch throw:'$continue' -> ok end
                end, allbinary_java:seq(0, (erlang:get({Links, '$class'})):size(Links) - 1))
                catch throw:'$continue' -> ok end,
                Loop();
            false -> ok end end)(),
            erlang:put({local, ?MODULE, 'N186935', distance}, ((erlang:get({local, ?MODULE, 'N186935', distance}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
            Loop();
        false -> ok end end)(),
        (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N186935', found}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N186935'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
canReach(This, Argument1) ->
    'GDInstructionOperands':canReach(This, Argument1).

withCollisionPair(This, Output, Moving) when is_integer(Output), is_boolean(Moving) ->
        erlang:put({This, 'resultNode_pGDInstruction'}, Output),
        erlang:put({This, 'pairSelection_pGDInstruction'}, true),
        erlang:put({This, 'movingPair_pGDInstruction'}, Moving),
        This;
withCollisionPair(This, Argument1, Argument2) ->
    'GDInstructionOperands':withCollisionPair(This, Argument1, Argument2).

% throws Exception
selectPhysicsPairs(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N188609'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N188609'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N188609', layer}, {local, ?MODULE, 'N188609', target}, {local, ?MODULE, 'N188609', found}, {local, ?MODULE, 'N188609', hit}, {local, ?MODULE, 'N188609', target}, {local, ?MODULE, 'N188609', layer}]] end,
        try
        Matches = (fun(Target_N188635) -> (erlang:get({Target_N188635, '$class'})):picks(Target_N188635, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
        (erlang:get({Matches, '$class'})):reset(Matches),
        Targets = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Targets),
        Started = (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::CollisionStarted"),
        lists:foreach(fun(Item_N188863) -> erlang:put({local, ?MODULE, 'N188609', layer}, Item_N188863),
            (erlang:get({Matches, '$class'})):consider(Matches, erlang:get({local, ?MODULE, 'N188609', layer}))
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        case (not erlang:get({This, 'inverted_pGDInstruction'})) of
            true ->
            lists:foreach(fun(Item_N188970) -> erlang:put({local, ?MODULE, 'N188609', target}, Item_N188970),
                (erlang:get({Matches, '$class'})):consider(Matches, allbinary_java:handout({local, ?MODULE, 'N188609', target}))
            end, allbinary_java:for_each_list(Targets));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N188609', found}, false),
        lists:foreach(fun(Item_N189080) -> erlang:put({local, ?MODULE, 'N188609', layer}, Item_N189080),
            try
            case (fun(Target_N189091) -> (erlang:get({Target_N189091, '$class'})):isDestroyed(Target_N189091) end)(erlang:get({local, ?MODULE, 'N188609', layer})) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N188609', hit}, false),
            lists:foreach(fun(Item_N189145) -> erlang:put({local, ?MODULE, 'N188609', target}, Item_N189145),
                case (((erlang:get({local, ?MODULE, 'N188609', layer}) =/= erlang:get({local, ?MODULE, 'N188609', target})) andalso (not (fun(Target_N189189) -> (erlang:get({Target_N189189, '$class'})):isDestroyed(Target_N189189) end)(erlang:get({local, ?MODULE, 'N188609', target})))) andalso (fun(Target_N189207) -> (erlang:get({Target_N189207, '$class'})):touching(Target_N189207, erlang:get({local, ?MODULE, 'N188609', layer}), allbinary_java:handout({local, ?MODULE, 'N188609', target}), Started) end)((fun(Target_N189214) -> (erlang:get({Target_N189214, '$class'})):physics(Target_N189214) end)(erlang:get({This, state})))) of
                    true ->
                    erlang:put({local, ?MODULE, 'N188609', hit}, true),
                    case (not erlang:get({This, 'inverted_pGDInstruction'})) of
                        true ->
                        (erlang:get({Matches, '$class'})):include(Matches, allbinary_java:handout({local, ?MODULE, 'N188609', target}));
                        false -> ok
                    end;
                    false -> ok
                end
            end, allbinary_java:for_each_list(Targets)),
            case (erlang:get({local, ?MODULE, 'N188609', hit}) =/= erlang:get({This, 'inverted_pGDInstruction'})) of
                true ->
                (erlang:get({Matches, '$class'})):include(Matches, erlang:get({local, ?MODULE, 'N188609', layer})),
                erlang:put({local, ?MODULE, 'N188609', found}, true);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        erlang:get({local, ?MODULE, 'N188609', found})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N188609'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
selectPair(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N189562'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N189562'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N189562', layer}, {local, ?MODULE, 'N189562', layer}, {local, ?MODULE, 'N189562', found}, {local, ?MODULE, 'N189562', blocked}]] end,
        try
        try
        Matches = (fun(Target_N189588) -> (erlang:get({Target_N189588, '$class'})):picks(Target_N189588, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
        (erlang:get({Matches, '$class'})):reset(Matches),
        Targets = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Targets),
        lists:foreach(fun(Item_N189760) -> erlang:put({local, ?MODULE, 'N189562', layer}, Item_N189760),
            (erlang:get({Matches, '$class'})):consider(Matches, erlang:get({local, ?MODULE, 'N189562', layer}))
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        lists:foreach(fun(Item_N189843) -> erlang:put({local, ?MODULE, 'N189562', layer}, Item_N189843),
            (erlang:get({Matches, '$class'})):consider(Matches, erlang:get({local, ?MODULE, 'N189562', layer}))
        end, allbinary_java:for_each_list(Targets)),
        erlang:put({local, ?MODULE, 'N189562', found}, false),
        lists:foreach(fun(Source) ->
            try
            case (erlang:get({Source, '$class'})):isDestroyed(Source) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N189562', blocked}, false),
            try lists:foreach(fun(Target) ->
                try
                case ((Source =:= Target) orelse (erlang:get({Target, '$class'})):isDestroyed(Target)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                A = allbinary_java:handout({Source, gdObject}),
                B = allbinary_java:handout({Target, gdObject}),
                X = ((erlang:get({A, '$class'})):'X'(A) - (erlang:get({A, boxOriginX}) * erlang:abs(allbinary_java:handout({A, scaleX})))),
                Y = ((erlang:get({A, '$class'})):'Y'(A) - (erlang:get({A, boxOriginY}) * erlang:abs(allbinary_java:handout({A, scaleY})))),
                U = ((erlang:get({B, '$class'})):'X'(B) - (erlang:get({B, boxOriginX}) * erlang:abs(allbinary_java:handout({B, scaleX})))),
                V = ((erlang:get({B, '$class'})):'Y'(B) - (erlang:get({B, boxOriginY}) * erlang:abs(allbinary_java:handout({B, scaleY})))),
                case (((((X + erlang:get({A, width})) =< U) orelse (X >= (U + erlang:get({B, width})))) orelse ((Y + erlang:get({A, height})) =< V)) orelse (Y >= (V + erlang:get({B, height})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case erlang:get({This, 'inverted_pGDInstruction'}) of
                    true ->
                    erlang:put({local, ?MODULE, 'N189562', blocked}, true),
                    throw('$break');
                    false -> ok
                end,
                case erlang:get({This, 'movingPair_pGDInstruction'}) of
                    true ->
                    case (((erlang:get({This, 'pairFrame_pGDInstruction'}) =:= (fun(Target_N190895) -> (erlang:get({Target_N190895, '$class'})):frameIndex(Target_N190895) end)(erlang:get({This, state}))) andalso (erlang:get({This, 'previousPairX_pGDInstruction'}) =:= (erlang:get({A, '$class'})):'X'(A))) andalso (erlang:get({This, 'previousPairY_pGDInstruction'}) =:= (erlang:get({A, '$class'})):'Y'(A))) of
                        true ->
                        erlang:error({'IllegalStateException', allbinary_java:string_concat(["Collision loop did not move ", erlang:get({A, name})])});
                        false -> ok
                    end,
                    erlang:put({This, 'pairFrame_pGDInstruction'}, (fun(Target_N191051) -> (erlang:get({Target_N191051, '$class'})):frameIndex(Target_N191051) end)(erlang:get({This, state}))),
                    erlang:put({This, 'previousPairX_pGDInstruction'}, (erlang:get({A, '$class'})):'X'(A)),
                    erlang:put({This, 'previousPairY_pGDInstruction'}, (erlang:get({A, '$class'})):'Y'(A));
                    false -> ok
                end,
                (erlang:get({Matches, '$class'})):include(Matches, Source),
                (erlang:get({Matches, '$class'})):include(Matches, Target),
                throw({'$return', true})
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Targets)) catch throw:'$break' -> ok end,
            case (erlang:get({This, 'inverted_pGDInstruction'}) andalso (not erlang:get({local, ?MODULE, 'N189562', blocked}))) of
                true ->
                (erlang:get({Matches, '$class'})):include(Matches, Source),
                erlang:put({local, ?MODULE, 'N189562', found}, true);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        erlang:get({local, ?MODULE, 'N189562', found})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N189562'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

saveActionPair(This, Source, Target) ->
        OutWriterOld_N191446 = erlang:get({This, 'collisionContext_pGDInstruction'}),
            erlang:put({This, 'collisionContext_pGDInstruction'}, allbinary_java:rc_set(0, Source, erlang:get({This, 'collisionContext_pGDInstruction'}))), allbinary_java:publish_array_update(OutWriterOld_N191446, erlang:get({This, 'collisionContext_pGDInstruction'}), {This, 'collisionContext_pGDInstruction'}),
        OutWriterOld_N191482 = erlang:get({This, 'collisionContext_pGDInstruction'}),
            erlang:put({This, 'collisionContext_pGDInstruction'}, allbinary_java:rc_set(1, Target, erlang:get({This, 'collisionContext_pGDInstruction'}))), allbinary_java:publish_array_update(OutWriterOld_N191482, erlang:get({This, 'collisionContext_pGDInstruction'}), {This, 'collisionContext_pGDInstruction'}),
        begin erlang:erase({'$out_array', 'pick', 2, 1}), erlang:put({'$out_array_taking', 'pick', 2, 1}, true), OutArrayCall_N191518 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({This, 'collisionContext_pGDInstruction'}), Source), erlang:erase({'$out_array_taking', 'pick', 2, 1}), case erlang:erase({'$out_array', 'pick', 2, 1}) of undefined -> ok; OutArray_N191530 -> allbinary_java:out_array_back({This, 'collisionContext_pGDInstruction'}, OutArray_N191530) end, OutArrayCall_N191518 end,
        TargetIndex = (((erlang:get({This, 'collisionActionOffset_pGDInstruction'}) + erlang:get({This, 'collisionSlot_pGDInstruction'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        case ((erlang:get({This, 'collisionSlot_pGDInstruction'}) >= 0) andalso (TargetIndex < array:size(erlang:get({This, 'collisionContext_pGDInstruction'})))) of
            true ->
            OutWriterOld_N191677 = erlang:get({This, 'collisionContext_pGDInstruction'}),
            erlang:put({This, 'collisionContext_pGDInstruction'}, allbinary_java:rc_set(TargetIndex, Target, erlang:get({This, 'collisionContext_pGDInstruction'}))), allbinary_java:publish_array_update(OutWriterOld_N191677, erlang:get({This, 'collisionContext_pGDInstruction'}), {This, 'collisionContext_pGDInstruction'});
            false -> ok
        end.

% throws Exception
filteredContact(This, Source, Target) ->
        try
        A = allbinary_java:handout({Source, gdObject}),
        B = allbinary_java:handout({Target, gdObject}),
        case (((array:size(erlang:get({This, 'parameters_pGDInstruction'})) > 4) andalso ((erlang:get({A, '$class'})):'Angle'(A) =:= 0)) andalso ((erlang:get({B, '$class'})):'Angle'(B) =:= 0)) of
            true ->
            Tolerance = case ("yes" =:= (erlang:get({This, '$class'})):p(This, 4)) of true -> 1; false -> 0 end,
            throw({'$return', ((((((erlang:get({A, '$class'})):'X'(A) + erlang:get({A, width})) >= ((erlang:get({B, '$class'})):'X'(B) + Tolerance)) andalso (((erlang:get({B, '$class'})):'X'(B) + erlang:get({B, width})) >= ((erlang:get({A, '$class'})):'X'(A) + Tolerance))) andalso (((erlang:get({A, '$class'})):'Y'(A) + erlang:get({A, height})) >= ((erlang:get({B, '$class'})):'Y'(B) + Tolerance))) andalso (((erlang:get({B, '$class'})):'Y'(B) + erlang:get({B, height})) >= ((erlang:get({A, '$class'})):'Y'(A) + Tolerance)))});
            false -> ok
        end,
        'GDInstruction':intersects(Source, Target)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
collisionSelection(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N192489'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N192489'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N192489', matched}, {local, ?MODULE, 'N192489', overlap}, {local, ?MODULE, 'N192489', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N192489', picked}, Picked),
        try
        Targets = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Targets),
        Filter = (erlang:get({This, 'type_pGDInstruction'}) =:= "CollisionNP"),
        Selection = (fun(Target_N192674) -> (erlang:get({Target_N192674, '$class'})):picks(Target_N192674, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
        case Filter of
            true ->
            (erlang:get({Selection, '$class'})):reset(Selection);
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N192489', matched}, false),
        lists:foreach(fun(Source) ->
            try
            case (erlang:get({Source, '$class'})):isDestroyed(Source) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N192489', overlap}, false),
            try lists:foreach(fun(Target) ->
                try
                case ((Source =:= Target) orelse (erlang:get({Target, '$class'})):isDestroyed(Target)) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N192489', overlap}, case Filter of true -> (erlang:get({This, '$class'})):filteredContact(This, Source, Target); false -> 'GDInstruction':intersects(Source, Target) end),
                case erlang:get({local, ?MODULE, 'N192489', overlap}) of
                    true ->
                    case (((Filter andalso (not erlang:get({local, ?MODULE, 'N192489', matched}))) andalso (not erlang:get({This, 'inverted_pGDInstruction'}))) andalso (erlang:get({This, 'collisionActionOffset_pGDInstruction'}) >= 0)) of
                        true ->
                        (erlang:get({This, '$class'})):saveActionPair(This, Source, Target);
                        false -> ok
                    end,
                    throw('$break');
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Targets)) catch throw:'$break' -> ok end,
            case Filter of
                true ->
                (erlang:get({Selection, '$class'})):consider(Selection, Source),
                case (erlang:get({This, 'inverted_pGDInstruction'}) =/= erlang:get({local, ?MODULE, 'N192489', overlap})) of
                    true ->
                    case (not erlang:get({local, ?MODULE, 'N192489', matched})) of
                        true ->
                        begin OutArrayCall_N193364 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N192489', picked}), Source), allbinary_java:out_array_back({local, ?MODULE, 'N192489', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N193364 end,
                        begin erlang:erase({'$out_array', 'pick', 2, 1}), erlang:put({'$out_array_taking', 'pick', 2, 1}, true), OutArrayCall_N193398 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({This, 'createSource_pGDInstruction'}), Source), erlang:erase({'$out_array_taking', 'pick', 2, 1}), case erlang:erase({'$out_array', 'pick', 2, 1}) of undefined -> ok; OutArray_N193410 -> allbinary_java:out_array_back({This, 'createSource_pGDInstruction'}, OutArray_N193410) end, OutArrayCall_N193398 end;
                        false -> ok
                    end,
                    (erlang:get({Selection, '$class'})):include(Selection, Source),
                    erlang:put({local, ?MODULE, 'N192489', matched}, true);
                    false -> ok
                end;
                false ->
                case (erlang:get({local, ?MODULE, 'N192489', overlap}) =/= (erlang:get({This, 'type_pGDInstruction'}) =:= "AllCollide")) of
                true ->
                throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})});
                false -> ok
            end
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        case Filter of true -> erlang:get({local, ?MODULE, 'N192489', matched}); false -> (not erlang:get({This, 'inverted_pGDInstruction'})) end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N192489'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
collisionSelection(This, Argument1) ->
    'GDInstructionOperands':collisionSelection(This, Argument1).

% throws Exception
colliding(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N193638'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N193638'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N193638', found}, {local, ?MODULE, 'N193638', contact}, {local, ?MODULE, 'N193638', first}, {local, ?MODULE, 'N193638', second}, {local, ?MODULE, 'N193638', second}, {local, ?MODULE, 'N193638', first}, {local, ?MODULE, 'N193638', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N193638', picked}, Picked),
        try
        Candidates = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Candidates),
        case ((erlang:get({This, 'iteratedCollisionTarget_pGDInstruction'}) andalso (erlang:get({This, 'collisionSlot_pGDInstruction'}) >= 0)) andalso (erlang:get({This, 'collisionSlot_pGDInstruction'}) < array:size(erlang:get({local, ?MODULE, 'N193638', picked})))) of
            true ->
            Iteration = array:get(erlang:get({This, 'collisionSlot_pGDInstruction'}), erlang:get({local, ?MODULE, 'N193638', picked})),
            case (not (erlang:get({Candidates, '$class'})):contains(Candidates, Iteration)) of
                true ->
                throw({'$return', erlang:get({This, 'inverted_pGDInstruction'})});
                false -> ok
            end,
            (erlang:get({Candidates, '$class'})):clear(Candidates),
            (erlang:get({Candidates, '$class'})):add(Candidates, Iteration);
            false -> ok
        end,
        case (erlang:get({This, 'targetCollision_pGDInstruction'}) >= 0) of
            true ->
            Hits = (fun(Target_N194045) -> (erlang:get({Target_N194045, '$class'})):picks(Target_N194045, erlang:get({This, 'targetCollision_pGDInstruction'})) end)(erlang:get({This, state})),
            (erlang:get({Hits, '$class'})):reset(Hits),
            erlang:put({local, ?MODULE, 'N193638', found}, false),
            lists:foreach(fun(Item_N194141) -> erlang:put({local, ?MODULE, 'N193638', second}, Item_N194141),
                try
                (erlang:get({Hits, '$class'})):consider(Hits, erlang:get({local, ?MODULE, 'N193638', second})),
                case (fun(Target_N194183) -> (erlang:get({Target_N194183, '$class'})):isDestroyed(Target_N194183) end)(erlang:get({local, ?MODULE, 'N193638', second})) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N193638', contact}, false),
                try lists:foreach(fun(Item_N194237) -> erlang:put({local, ?MODULE, 'N193638', first}, Item_N194237),
                    case (((erlang:get({local, ?MODULE, 'N193638', first}) =/= erlang:get({local, ?MODULE, 'N193638', second})) andalso (not (fun(Target_N194281) -> (erlang:get({Target_N194281, '$class'})):isDestroyed(Target_N194281) end)(erlang:get({local, ?MODULE, 'N193638', first})))) andalso (erlang:get({This, '$class'})):filteredContact(This, erlang:get({local, ?MODULE, 'N193638', first}), erlang:get({local, ?MODULE, 'N193638', second}))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N193638', contact}, true),
                        case (erlang:get({This, 'collisionActionOffset_pGDInstruction'}) >= 0) of
                            true ->
                            (erlang:get({This, '$class'})):saveActionPair(This, erlang:get({local, ?MODULE, 'N193638', first}), erlang:get({local, ?MODULE, 'N193638', second}));
                            false ->
                            begin erlang:erase({'$out_array', 'pick', 2, 1}), erlang:put({'$out_array_taking', 'pick', 2, 1}, true), OutArrayCall_N194387 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({This, 'collisionContext_pGDInstruction'}), erlang:get({local, ?MODULE, 'N193638', first})), erlang:erase({'$out_array_taking', 'pick', 2, 1}), case erlang:erase({'$out_array', 'pick', 2, 1}) of undefined -> ok; OutArray_N194399 -> allbinary_java:out_array_back({This, 'collisionContext_pGDInstruction'}, OutArray_N194399) end, OutArrayCall_N194387 end
                        end,
                        case ((erlang:get({This, 'collisionSlot_pGDInstruction'}) >= 0) andalso (erlang:get({This, 'collisionSlot_pGDInstruction'}) < array:size(erlang:get({This, 'collisionContext_pGDInstruction'})))) of
                            true ->
                            OutWriterOld_N194536 = erlang:get({This, 'collisionContext_pGDInstruction'}),
            erlang:put({This, 'collisionContext_pGDInstruction'}, allbinary_java:rc_set(erlang:get({This, 'collisionSlot_pGDInstruction'}), erlang:get({local, ?MODULE, 'N193638', second}), erlang:get({This, 'collisionContext_pGDInstruction'}))), allbinary_java:publish_array_update(OutWriterOld_N194536, erlang:get({This, 'collisionContext_pGDInstruction'}), {This, 'collisionContext_pGDInstruction'});
                            false -> ok
                        end,
                        throw('$break');
                        false -> ok
                    end
                end, allbinary_java:for_each_list(erlang:get({This, selection}))) catch throw:'$break' -> ok end,
                case (erlang:get({local, ?MODULE, 'N193638', contact}) =/= erlang:get({This, 'inverted_pGDInstruction'})) of
                    true ->
                    (erlang:get({Hits, '$class'})):include(Hits, erlang:get({local, ?MODULE, 'N193638', second})),
                    erlang:put({local, ?MODULE, 'N193638', found}, true);
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Candidates)),
            throw({'$return', erlang:get({local, ?MODULE, 'N193638', found})});
            false -> ok
        end,
        lists:foreach(fun(Item_N194772) -> erlang:put({local, ?MODULE, 'N193638', first}, Item_N194772),
            try
            case (fun(Target_N194783) -> (erlang:get({Target_N194783, '$class'})):isDestroyed(Target_N194783) end)(erlang:get({local, ?MODULE, 'N193638', first})) of
                true ->
                throw('$continue');
                false -> ok
            end,
            lists:foreach(fun(Item_N194810) -> erlang:put({local, ?MODULE, 'N193638', second}, Item_N194810),
                try
                case ((erlang:get({local, ?MODULE, 'N193638', first}) =:= erlang:get({local, ?MODULE, 'N193638', second})) orelse (fun(Target_N194846) -> (erlang:get({Target_N194846, '$class'})):isDestroyed(Target_N194846) end)(erlang:get({local, ?MODULE, 'N193638', second}))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case 'GDInstruction':intersects(erlang:get({local, ?MODULE, 'N193638', first}), erlang:get({local, ?MODULE, 'N193638', second})) of
                    true ->
                    case erlang:get({This, 'inverted_pGDInstruction'}) of
                        true ->
                        throw({'$return', false});
                        false -> ok
                    end,
                    case (erlang:get({This, 'collisionActionOffset_pGDInstruction'}) >= 0) of
                        true ->
                        (erlang:get({This, '$class'})):saveActionPair(This, erlang:get({local, ?MODULE, 'N193638', first}), erlang:get({local, ?MODULE, 'N193638', second}));
                        false -> ok
                    end,
                    begin OutArrayCall_N195015 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N193638', picked}), erlang:get({local, ?MODULE, 'N193638', first})), allbinary_java:out_array_back({local, ?MODULE, 'N193638', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N195015 end,
                    case ((erlang:get({This, 'collisionSlot_pGDInstruction'}) >= 0) andalso (erlang:get({This, 'collisionSlot_pGDInstruction'}) < array:size(erlang:get({local, ?MODULE, 'N193638', picked})))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N193638', picked}, allbinary_java:rc_set(erlang:get({This, 'collisionSlot_pGDInstruction'}), erlang:get({local, ?MODULE, 'N193638', second}), erlang:get({local, ?MODULE, 'N193638', picked}))), erlang:put({'$out_array', 'colliding', 1, 1}, erlang:get({local, ?MODULE, 'N193638', picked}));
                        false -> ok
                    end,
                    throw({'$return', true});
                    false -> ok
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Candidates))
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, selection}))),
        erlang:get({This, 'inverted_pGDInstruction'})
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            case erlang:get({'$out_array_taking', 'colliding', 1, 1}) of true -> erlang:put({'$out_array', 'colliding', 1, 1}, erlang:get({local, ?MODULE, 'N193638', picked})); _ -> allbinary_java:publish_array_update(Picked, erlang:get({local, ?MODULE, 'N193638', picked})) end,
            ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N193638'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
colliding(This, Argument1) ->
    'GDInstructionOperands':colliding(This, Argument1).

% throws Exception
dragCamera(This) ->
        try
        case (((fun(Target_N195432) -> (erlang:get({Target_N195432, '$class'})):startedTouches(Target_N195432) end)(erlang:get({This, state})) > 0) andalso (not (fun(Target_N195460) -> (erlang:get({Target_N195460, '$class'})):hasPointer(Target_N195460, erlang:get({This, 'cameraPointer_pGDInstruction'})) end)(erlang:get({This, state})))) of
            true ->
            erlang:put({This, 'cameraPointer_pGDInstruction'}, (fun(Target_N195518) -> (erlang:get({Target_N195518, '$class'})):startedId(Target_N195518, 0) end)(erlang:get({This, state}))),
            erlang:put({This, 'previousPointerX_pGDInstruction'}, (fun(Target_N195564) -> (erlang:get({Target_N195564, '$class'})):touchCoordinate(Target_N195564, erlang:get({This, 'cameraPointer_pGDInstruction'}), true) end)(erlang:get({This, state}))),
            erlang:put({This, 'previousPointerY_pGDInstruction'}, (fun(Target_N195621) -> (erlang:get({Target_N195621, '$class'})):touchCoordinate(Target_N195621, erlang:get({This, 'cameraPointer_pGDInstruction'}), false) end)(erlang:get({This, state})));
            false -> ok
        end,
        case (not (fun(Target_N195670) -> (erlang:get({Target_N195670, '$class'})):hasPointer(Target_N195670, erlang:get({This, 'cameraPointer_pGDInstruction'})) end)(erlang:get({This, state}))) of
            true ->
            erlang:put({This, 'cameraPointer_pGDInstruction'}, (-1)),
            throw({'$return', ok});
            false -> ok
        end,
        Name = (erlang:get({This, '$class'})):s(This, 2),
        Direction = (erlang:get({This, '$class'})):s(This, 3),
        X = (fun(Target_N195866) -> (erlang:get({Target_N195866, '$class'})):touchCoordinate(Target_N195866, erlang:get({This, 'cameraPointer_pGDInstruction'}), true) end)(erlang:get({This, state})),
        Y = (fun(Target_N195933) -> (erlang:get({Target_N195933, '$class'})):touchCoordinate(Target_N195933, erlang:get({This, 'cameraPointer_pGDInstruction'}), false) end)(erlang:get({This, state})),
        Dx = case (erlang:get({Direction, '$class'})):equals(Direction, "vertical") of true -> 0; false -> (((erlang:get({This, 'previousPointerX_pGDInstruction'}) - X) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        Dy = case (erlang:get({Direction, '$class'})):equals(Direction, "horizontal") of true -> 0; false -> (((erlang:get({This, 'previousPointerY_pGDInstruction'}) - Y) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end,
        erlang:put({This, 'previousPointerX_pGDInstruction'}, X),
        erlang:put({This, 'previousPointerY_pGDInstruction'}, Y),
        case erlang:get({This, 'roomView_pGDInstruction'}) of
            true ->
            Zoom = (fun(Target_N196245) -> (erlang:get({Target_N196245, '$class'})):cameraZoom(Target_N196245, Name) end)(erlang:get({This, state})),
            (fun(Target_N196290) -> (erlang:get({Target_N196290, '$class'})):centerWorldView(Target_N196290, Name, ((fun(Target_N196322) -> (erlang:get({Target_N196322, '$class'})):cameraLeft(Target_N196322, Name) end)(erlang:get({This, state})) + trunc(erlang:round((float(Dx) / Zoom)))), ((fun(Target_N196405) -> (erlang:get({Target_N196405, '$class'})):cameraTop(Target_N196405, Name) end)(erlang:get({This, state})) + trunc(erlang:round((float(Dy) / Zoom))))) end)(erlang:get({This, state})),
            throw({'$return', ok});
            false -> ok
        end,
        (erlang:get({This, '$class'})):setCameraOrigin(This, Name, ((fun(Target_N196520) -> (erlang:get({Target_N196520, '$class'})):cameraLeft(Target_N196520, Name) end)(erlang:get({This, state})) + Dx), ((fun(Target_N196563) -> (erlang:get({Target_N196563, '$class'})):cameraTop(Target_N196563, Name) end)(erlang:get({This, state})) + Dy))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

withDistanceTargets(This, Output) when is_integer(Output) ->
        erlang:put({This, 'distanceTargets_pGDInstruction'}, true),
        erlang:put({This, 'resultNode_pGDInstruction'}, Output),
        This;
withDistanceTargets(This, Argument1) ->
    'GDInstructionOperands':withDistanceTargets(This, Argument1).

% throws Exception
selectDistanceTargets(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N196771'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N196771'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N196771', matched}]] end,
        try
        Result = (fun(Target_N196797) -> (erlang:get({Target_N196797, '$class'})):picks(Target_N196797, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
        (erlang:get({Result, '$class'})):reset(Result),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        Nearest = (fun(Target_N196931) -> (erlang:get({Target_N196931, '$class'})):get(Target_N196931, allbinary_java:handout({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode})),
        erlang:put({local, ?MODULE, 'N196771', matched}, false),
        erlang:put({This, selected}, 0),
        (fun Loop() -> case (erlang:get({This, selected}) < (fun(Target_N197543) -> (erlang:get({Target_N197543, '$class'})):size(Target_N197543) end)(erlang:get({This, selection}))) of true ->
            try
            Target = (fun(Target_N197041) -> (erlang:get({Target_N197041, '$class'})):get(Target_N197041, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection})),
            (erlang:get({Result, '$class'})):consider(Result, Target),
            case ((((Nearest =:= undefined) orelse (Nearest =:= Target)) orelse (erlang:get({Nearest, '$class'})):isDestroyed(Nearest)) orelse (erlang:get({Target, '$class'})):isDestroyed(Target)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Dx = ((fun(Target_N197241) -> (erlang:get({Target_N197241, '$class'})):'CenterX'(Target_N197241) end)(erlang:get({Target, gdObject})) - (fun(Target_N197265) -> (erlang:get({Target_N197265, '$class'})):'CenterX'(Target_N197265) end)(erlang:get({Nearest, gdObject}))),
            Dy = ((fun(Target_N197324) -> (erlang:get({Target_N197324, '$class'})):'CenterY'(Target_N197324) end)(erlang:get({Target, gdObject})) - (fun(Target_N197348) -> (erlang:get({Target_N197348, '$class'})):'CenterY'(Target_N197348) end)(erlang:get({Nearest, gdObject}))),
            case (erlang:get({This, 'inverted_pGDInstruction'}) =/= ((allbinary_java:math_hypot(Dx, Dy) < (erlang:get({This, '$class'})):n(This, 2)))) of
                true ->
                (erlang:get({Result, '$class'})):include(Result, Target),
                erlang:put({local, ?MODULE, 'N196771', matched}, true);
                false -> ok
            end
            catch throw:'$continue' -> ok end,
            allbinary_java:rput({This, selected}, erlang:get({This, selected}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N196771', matched})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N196771'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

withNearestNode(This, Node) when is_integer(Node) ->
        allbinary_java:rput({This, nearestNode}, Node),
        This;
withNearestNode(This, Argument1) ->
    'GDInstructionOperands':withNearestNode(This, Argument1).

withObjectSlot(This, Slot) when is_integer(Slot) ->
        erlang:put({This, 'objectSlot_pGDInstruction'}, Slot),
        This;
withObjectSlot(This, Argument1) ->
    'GDInstructionOperands':withObjectSlot(This, Argument1).

pick(This, Picked, Layer) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        allbinary_java:took({local, ?MODULE, 'N197823', picked}, Picked),
        try
        case ((erlang:get({This, 'objectSlot_pGDInstruction'}) >= 0) andalso (erlang:get({This, 'objectSlot_pGDInstruction'}) < array:size(erlang:get({local, ?MODULE, 'N197823', picked})))) of
            true ->
            erlang:put({local, ?MODULE, 'N197823', picked}, allbinary_java:rc_set(erlang:get({This, 'objectSlot_pGDInstruction'}), Layer, erlang:get({local, ?MODULE, 'N197823', picked}))), erlang:put({'$out_array', 'pick', 2, 1}, erlang:get({local, ?MODULE, 'N197823', picked}));
            false -> ok
        end
        after
            case erlang:get({'$out_array_taking', 'pick', 2, 1}) of true -> erlang:put({'$out_array', 'pick', 2, 1}, erlang:get({local, ?MODULE, 'N197823', picked})); _ -> allbinary_java:publish_array_update(Picked, erlang:get({local, ?MODULE, 'N197823', picked})) end,
            ok end;
pick(This, Argument1, Argument2) ->
    'GDInstructionOperands':pick(This, Argument1, Argument2).

% throws Exception
objects(This, Name, Index, Picked) when (is_list(Name) orelse Name =:= undefined), is_integer(Index), (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N198012'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N198012'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N198012', layer}, {local, ?MODULE, 'N198012', layer}, {local, ?MODULE, 'N198012', layer}, {local, ?MODULE, 'N198012', action}, {local, ?MODULE, 'N198012', found}, {local, ?MODULE, 'N198012', layer}, {local, ?MODULE, 'N198012', nearest}, {local, ?MODULE, 'N198012', best}, {local, ?MODULE, 'N198012', action}, {local, ?MODULE, 'N198012', layer}, {local, ?MODULE, 'N198012', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N198012', picked}, Picked),
        try
        SceneIndex = (((Index >= 0) andalso (Name =:= allbinary_java:handout({This, pointerSelection}))) andalso (not (Name =:= ""))),
        case allbinary_java:instance_of((fun(Target_N198134) -> (erlang:get({Target_N198134, '$class'})):get(Target_N198134, Name) end)(erlang:get({This, arguments})), 'GDGameLayer') of
            true ->
            (fun(Target_N198285) -> (erlang:get({Target_N198285, '$class'})):add(Target_N198285, (fun(Target_N198308) -> (erlang:get({Target_N198308, '$class'})):get(Target_N198308, Name) end)(erlang:get({This, arguments}))) end)(erlang:get({This, selection}));
            false ->
            case SceneIndex of
            true ->
            (erlang:get({This, '$class'})):collectScene(This, Name, erlang:get({This, selection}));
            false ->
            (erlang:get({This, '$class'})):collect(This, Name, erlang:get({This, selection}))
        end
        end,
        case ((((((((((((erlang:get({This, 'type_pGDInstruction'}) =:= "VarObjet") andalso (fun(Target_N198425) -> (erlang:get({Target_N198425, '$class'})):contains(Target_N198425, ".Variable(") end)((erlang:get({This, '$class'})):p(This, 3))) andalso (not (fun(Target_N198463) -> (erlang:get({Target_N198463, '$class'})):startsWith(Target_N198463, allbinary_java:string_concat([Name, "."])) end)((erlang:get({This, '$class'})):p(This, 3))))) orelse erlang:get({This, 'platformCollisionSelection_pGDInstruction'})) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Raycast")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "RaycastToPosition")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CollisionPoint")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PickRandomInstance")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AjoutHasard")) orelse lists:prefix("ObjectStack::Contains", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::HasOnTop")) of
            true ->
            ok;
            false ->
            case ((erlang:get({This, 'objectSlot_pGDInstruction'}) >= 0) andalso (erlang:get({This, 'objectSlot_pGDInstruction'}) < array:size(erlang:get({local, ?MODULE, 'N198012', picked})))) of
            true ->
            erlang:put({local, ?MODULE, 'N198012', layer}, array:get(erlang:get({This, 'objectSlot_pGDInstruction'}), erlang:get({local, ?MODULE, 'N198012', picked}))),
            case ((((erlang:get({local, ?MODULE, 'N198012', layer}) =/= undefined) andalso (array:size(erlang:get({This, instanceFilters})) > 0)) andalso (Name =:= erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N198012', layer}), gdObject}), name}))) andalso (not (fun(Target_N199329) -> (erlang:get({Target_N199329, '$class'})):contains(Target_N199329, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection})))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((erlang:get({local, ?MODULE, 'N198012', layer}) =/= undefined) andalso (((Name =:= erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N198012', layer}), gdObject}), name})) orelse (fun(Target_N199450) -> (erlang:get({Target_N199450, '$class'})):contains(Target_N199450, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection}))))) of
                true ->
                (fun(Target_N199491) -> (erlang:get({Target_N199491, '$class'})):clear(Target_N199491) end)(erlang:get({This, selection})),
                (fun(Target_N199514) -> (erlang:get({Target_N199514, '$class'})):add(Target_N199514, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection}));
                false -> ok
            end;
            false ->
            try lists:foreach(fun(Item_N198778) -> erlang:put({local, ?MODULE, 'N198012', layer}, Item_N198778),
                case ((((erlang:get({local, ?MODULE, 'N198012', layer}) =/= undefined) andalso (array:size(erlang:get({This, instanceFilters})) > 0)) andalso (Name =:= erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N198012', layer}), gdObject}), name}))) andalso (not (fun(Target_N198894) -> (erlang:get({Target_N198894, '$class'})):contains(Target_N198894, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection})))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                case ((erlang:get({local, ?MODULE, 'N198012', layer}) =/= undefined) andalso (((Name =:= erlang:get({erlang:get({erlang:get({local, ?MODULE, 'N198012', layer}), gdObject}), name})) orelse (fun(Target_N199015) -> (erlang:get({Target_N199015, '$class'})):contains(Target_N199015, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection}))))) of
                    true ->
                    (fun(Target_N199056) -> (erlang:get({Target_N199056, '$class'})):clear(Target_N199056) end)(erlang:get({This, selection})),
                    (fun(Target_N199079) -> (erlang:get({Target_N199079, '$class'})):add(Target_N199079, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection})),
                    throw('$break');
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N198012', picked}))) catch throw:'$break' -> ok end
        end
        end,
        case ((erlang:get({This, 'createdOrbitTarget_pGDInstruction'}) andalso (Index < 0)) andalso ((fun(Target_N199603) -> (erlang:get({Target_N199603, '$class'})):size(Target_N199603) end)(erlang:get({This, selection})) > 1)) of
            true ->
            (fun(Target_N199636) -> (erlang:get({Target_N199636, '$class'})):clear(Target_N199636) end)((fun(Target_N199643) -> (erlang:get({Target_N199643, '$class'})):subList(Target_N199643, 0, ((((fun(Target_N199671) -> (erlang:get({Target_N199671, '$class'})):size(Target_N199671) end)(erlang:get({This, selection})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({This, selection})));
            false -> ok
        end,
        case (Index >= 0) of
            true ->
            case (Index >= (fun(Target_N199746) -> (erlang:get({Target_N199746, '$class'})):size(Target_N199746) end)(erlang:get({This, selection}))) of
                true ->
                (fun(Target_N200122) -> (erlang:get({Target_N200122, '$class'})):clear(Target_N200122) end)(erlang:get({This, selection}));
                false ->
                erlang:put({local, ?MODULE, 'N198012', layer}, (fun(Target_N199789) -> (erlang:get({Target_N199789, '$class'})):get(Target_N199789, Index) end)(erlang:get({This, selection}))),
                (fun(Target_N199838) -> (erlang:get({Target_N199838, '$class'})):clear(Target_N199838) end)(erlang:get({This, selection})),
                case ((not SceneIndex) orelse (fun(Target_N199878) -> (erlang:get({Target_N199878, '$class'})):overPointer(Target_N199878, erlang:get({local, ?MODULE, 'N198012', layer}), (fun(Target_N199906) -> (erlang:get({Target_N199906, '$class'})):'MouseX'(Target_N199906) end)(erlang:get({This, util})), (fun(Target_N199925) -> (erlang:get({Target_N199925, '$class'})):'MouseY'(Target_N199925) end)(erlang:get({This, util}))) end)(erlang:get({This, state}))) of
                    true ->
                    (fun(Target_N199955) -> (erlang:get({Target_N199955, '$class'})):add(Target_N199955, erlang:get({local, ?MODULE, 'N198012', layer})) end)(erlang:get({This, selection})),
                    case SceneIndex of
                        true ->
                        lists:foreach(fun(Node) ->
                            (fun(Target_N200013) -> (erlang:get({Target_N200013, '$class'})):restrict(Target_N200013, erlang:get({This, selection})) end)((fun(Target_N200020) -> (erlang:get({Target_N200020, '$class'})):picks(Target_N200020, Node) end)(erlang:get({This, state})))
                        end, allbinary_java:for_each_list(erlang:get({This, instanceFilters})));
                        false -> ok
                    end;
                    false -> ok
                end
            end;
            false -> ok
        end,
        case erlang:get({This, 'behaviorAction_pGDInstruction'}) of
            true ->
            erlang:put({local, ?MODULE, 'N198012', action}, (fun(Target_N200188) -> (erlang:get({Target_N200188, '$class'})):get(Target_N200188, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'}))),
            lists:foreach(fun(I) ->
                allbinary_java:rput({This, selected}, I),
                begin erlang:erase({'$out_array', 'applyTo', 3, 3}), erlang:put({'$out_array_taking', 'applyTo', 3, 3}, true), OutArrayCall_N200285 = (fun(Target_N200285) -> (erlang:get({Target_N200285, '$class'})):applyTo(Target_N200285, This, (fun(Target_N200305) -> (erlang:get({Target_N200305, '$class'})):get(Target_N200305, I) end)(erlang:get({This, selection})), allbinary_java:handout({This, 'healthDefaults_pGDInstruction'})) end)(erlang:get({local, ?MODULE, 'N198012', action})), erlang:erase({'$out_array_taking', 'applyTo', 3, 3}), case erlang:erase({'$out_array', 'applyTo', 3, 3}) of undefined -> ok; OutArray_N200335 -> allbinary_java:out_array_back({This, 'healthDefaults_pGDInstruction'}, OutArray_N200335) end, OutArrayCall_N200285 end
            end, allbinary_java:seq(0, (fun(Target_N200363) -> (erlang:get({Target_N200363, '$class'})):size(Target_N200363) end)(erlang:get({This, selection})) - 1)),
            throw({'$return', true});
            false -> ok
        end,
        case erlang:get({This, 'pairSelection_pGDInstruction'}) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):selectPair(This)});
            false -> ok
        end,
        case ((erlang:get({This, 'resultNode_pGDInstruction'}) >= 0) andalso (((erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::Collision") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::CollisionStarted")))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):selectPhysicsPairs(This)});
            false -> ok
        end,
        case (((erlang:get({This, 'type_pGDInstruction'}) =:= "NoneCollide") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AllCollide")) orelse (((erlang:get({This, 'type_pGDInstruction'}) =:= "CollisionNP") andalso (erlang:get({This, 'resultNode_pGDInstruction'}) >= 0)))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):collisionSelection(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked}))});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "CollisionNP") of
            true ->
            throw({'$return', begin OutArrayCall_N200777 = (erlang:get({This, '$class'})):colliding(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked})), allbinary_java:out_array_back({local, ?MODULE, 'N198012', picked}, erlang:get({local, ?MODULE, 'N193638', picked})), OutArrayCall_N200777 end});
            false -> ok
        end,
        case ((erlang:get({This, 'type_pGDInstruction'}) =:= "RaycastToPosition") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Raycast")) of
            true ->
            case (erlang:get({This, 'resultNode_pGDInstruction'}) >= 0) of
                true ->
                (fun(Target_N200899) -> (erlang:get({Target_N200899, '$class'})):reset(Target_N200899) end)((fun(Target_N200906) -> (erlang:get({Target_N200906, '$class'})):picks(Target_N200906, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})));
                false -> ok
            end,
            throw({'$return', (erlang:get({This, '$class'})):raycast(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked}))});
            false -> ok
        end,
        case ((((erlang:get({This, 'resultNode_pGDInstruction'}) >= 0) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PickRandomInstance")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AjoutHasard")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "EstTourne")) of
            true ->
            Matches = (fun(Target_N201112) -> (erlang:get({Target_N201112, '$class'})):picks(Target_N201112, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
            (erlang:get({Matches, '$class'})):reset(Matches),
            case ((erlang:get({This, 'type_pGDInstruction'}) =:= "PickRandomInstance") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AjoutHasard")) of
                true ->
                Chosen = (erlang:get({Matches, '$class'})):choose(Matches, erlang:get({This, selection}), allbinary_java:handout({erlang:get({This, state}), instanceRandom})),
                case (Chosen andalso (not erlang:get({This, 'inverted_pGDInstruction'}))) of
                    true ->
                    (erlang:get({Matches, '$class'})):restrict(Matches, erlang:get({This, selection})),
                    begin OutArrayCall_N201399 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked}), (fun(Target_N201419) -> (erlang:get({Target_N201419, '$class'})):get(Target_N201419, 0) end)(erlang:get({This, selection}))), allbinary_java:out_array_back({local, ?MODULE, 'N198012', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N201399 end;
                    false -> ok
                end,
                throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= Chosen)});
                false -> ok
            end,
            case (erlang:get({This, 'type_pGDInstruction'}) =:= "EstTourne") of
                true ->
                Targets = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Targets),
                throw({'$return', (erlang:get({Matches, '$class'})):facing(Matches, erlang:get({This, selection}), Targets, (erlang:get({This, '$class'})):n(This, 2), erlang:get({This, 'inverted_pGDInstruction'}))});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N198012', found}, false),
            erlang:put({This, selected}, 0),
            (fun Loop() -> case (erlang:get({This, selected}) < (fun(Target_N202102) -> (erlang:get({Target_N202102, '$class'})):size(Target_N202102) end)(erlang:get({This, selection}))) of true ->
                erlang:put({local, ?MODULE, 'N198012', layer}, (fun(Target_N201746) -> (erlang:get({Target_N201746, '$class'})):get(Target_N201746, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection}))),
                (erlang:get({Matches, '$class'})):consider(Matches, erlang:get({local, ?MODULE, 'N198012', layer})),
                case ((not (fun(Target_N201837) -> (erlang:get({Target_N201837, '$class'})):isDestroyed(Target_N201837) end)(erlang:get({local, ?MODULE, 'N198012', layer}))) andalso (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):test(This, erlang:get({local, ?MODULE, 'N198012', layer})))) of
                    true ->
                    (erlang:get({Matches, '$class'})):include(Matches, erlang:get({local, ?MODULE, 'N198012', layer})),
                    case (not erlang:get({local, ?MODULE, 'N198012', found})) of
                        true ->
                        case ("CollisionPoint" =:= erlang:get({This, 'type_pGDInstruction'})) of
                            true ->
                            begin OutArrayCall_N201987 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked}), erlang:get({local, ?MODULE, 'N198012', layer})), allbinary_java:out_array_back({local, ?MODULE, 'N198012', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N201987 end;
                            false -> ok
                        end,
                        begin erlang:erase({'$out_array', 'pick', 2, 1}), erlang:put({'$out_array_taking', 'pick', 2, 1}, true), OutArrayCall_N202024 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({This, 'createSource_pGDInstruction'}), erlang:get({local, ?MODULE, 'N198012', layer})), erlang:erase({'$out_array_taking', 'pick', 2, 1}), case erlang:erase({'$out_array', 'pick', 2, 1}) of undefined -> ok; OutArray_N202036 -> allbinary_java:out_array_back({This, 'createSource_pGDInstruction'}, OutArray_N202036) end, OutArrayCall_N202024 end;
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N198012', found}, true);
                    false -> ok
                end,
                allbinary_java:rput({This, selected}, erlang:get({This, selected}) + 1),
                Loop();
            false -> ok end end)(),
            throw({'$return', erlang:get({local, ?MODULE, 'N198012', found})});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "PickNearest") of
            true ->
            (fun(Target_N202217) -> (erlang:get({Target_N202217, '$class'})):remove(Target_N202217, allbinary_java:handout({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode})),
            case (fun(Target_N202262) -> (erlang:get({Target_N202262, '$class'})):isEmpty(Target_N202262) end)(erlang:get({This, selection})) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            X = (erlang:get({This, '$class'})):n(This, 1),
            Y = (erlang:get({This, '$class'})):n(This, 2),
            erlang:put({local, ?MODULE, 'N198012', nearest}, (fun(Target_N202404) -> (erlang:get({Target_N202404, '$class'})):get(Target_N202404, 0) end)(erlang:get({This, selection}))),
            erlang:put({local, ?MODULE, 'N198012', best}, allbinary_java:math_hypot(((fun(Target_N202478) -> (erlang:get({Target_N202478, '$class'})):'CenterX'(Target_N202478) end)(erlang:get({erlang:get({local, ?MODULE, 'N198012', nearest}), gdObject})) - X), ((fun(Target_N202515) -> (erlang:get({Target_N202515, '$class'})):'CenterY'(Target_N202515) end)(erlang:get({erlang:get({local, ?MODULE, 'N198012', nearest}), gdObject})) - Y))),
            lists:foreach(fun(Candidate) ->
                Distance = allbinary_java:math_hypot(((fun(Target_N202609) -> (erlang:get({Target_N202609, '$class'})):'CenterX'(Target_N202609) end)(erlang:get({Candidate, gdObject})) - X), ((fun(Target_N202646) -> (erlang:get({Target_N202646, '$class'})):'CenterY'(Target_N202646) end)(erlang:get({Candidate, gdObject})) - Y)),
                case case erlang:get({This, 'inverted_pGDInstruction'}) of true -> (Distance > erlang:get({local, ?MODULE, 'N198012', best})); false -> (Distance < erlang:get({local, ?MODULE, 'N198012', best})) end of
                    true ->
                    erlang:put({local, ?MODULE, 'N198012', nearest}, Candidate),
                    erlang:put({local, ?MODULE, 'N198012', best}, Distance);
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, selection}))),
            begin OutArrayCall_N202858 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked}), erlang:get({local, ?MODULE, 'N198012', nearest})), allbinary_java:out_array_back({local, ?MODULE, 'N198012', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N202858 end,
            case (erlang:get({This, nearestNode}) >= 0) of
                true ->
                (fun(Target_N202920) -> (erlang:get({Target_N202920, '$class'})):put(Target_N202920, allbinary_java:handout({This, nearestNode}), erlang:get({local, ?MODULE, 'N198012', nearest})) end)(erlang:get({erlang:get({This, state}), nearestByNode}));
                false -> ok
            end,
            throw({'$return', true});
            false -> ok
        end,
        case ((erlang:get({This, nearestNode}) >= 0) andalso (fun(Target_N203011) -> (erlang:get({Target_N203011, '$class'})):contains(Target_N203011, (fun(Target_N203031) -> (erlang:get({Target_N203031, '$class'})):get(Target_N203031, allbinary_java:handout({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode}))) end)(erlang:get({This, selection}))) of
            true ->
            (fun(Target_N203083) -> (erlang:get({Target_N203083, '$class'})):clear(Target_N203083) end)(erlang:get({This, selection})),
            (fun(Target_N203106) -> (erlang:get({Target_N203106, '$class'})):add(Target_N203106, (fun(Target_N203126) -> (erlang:get({Target_N203126, '$class'})):get(Target_N203126, allbinary_java:handout({This, nearestNode})) end)(erlang:get({erlang:get({This, state}), nearestByNode}))) end)(erlang:get({This, selection}));
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "PickedInstancesCount") of
            true ->
            throw({'$return', (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):pickedCount(This, Name, erlang:get({This, selection})), 1))});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N198012', action}, (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((lists:prefix("LevelSelector::LevelSelector::", erlang:get({This, 'type_pGDInstruction'})) andalso (not lists:suffix("::IsAnyLevelChosen", erlang:get({This, 'type_pGDInstruction'}))))) orelse (erlang:get({This, 'orbitDefaults_pGDInstruction'}) =/= erlang:get(allbinary_java:static_key('GDInstruction', 'NO_ORBIT')))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ObjectStack::AddOnTop")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ObjectStack::Remove")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ObjectStack::Clear")) orelse lists:prefix("Recolorizer::", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlayingCard::PlayingCard::SetCardId")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "GamepadTester::GamepadTester::SetPlayerId")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CancellableDraggable::CancellableDraggable::CancelLastDragging")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Sticker::Sticker::Unstick")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ObjectStack::MoveInto")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ObjectStack::Shuffle")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ThreeDFlip::ThreeDFlip::Flip")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Territory::Territory::Initialize")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PathPainter::PathPainter::Abort")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PathPainter::PathPainter::Reset")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PathPainter::PathPainter::DrawPathOnField")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) orelse ((lists:prefix("Turret::Turret::", erlang:get({This, 'type_pGDInstruction'})) andalso (not (erlang:get({This, 'type_pGDInstruction'}) =:= "Turret::Turret::IsMoving"))))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ThreeDFlip::ThreeDFlip::FlipToSecond")) orelse ((lists:prefix("Flash::Flash", erlang:get({This, 'type_pGDInstruction'})) andalso (not lists:suffix("::IsFlashing", erlang:get({This, 'type_pGDInstruction'})))))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) orelse lists:prefix("VideoAction::", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectSpawner::ObjectSpawner::SpawnObject")) orelse ((((lists:prefix("MarchingSquares::MarchingSquaresBehavior::", erlang:get({This, 'type_pGDInstruction'})) andalso (not lists:suffix("::ContainsPoint", erlang:get({This, 'type_pGDInstruction'})))) andalso (not lists:suffix("::CheckFieldValue", erlang:get({This, 'type_pGDInstruction'})))) andalso (not lists:suffix("::CheckFillOutside", erlang:get({This, 'type_pGDInstruction'})))))) orelse lists:prefix("PrimitiveDrawing::", erlang:get({This, 'type_pGDInstruction'}))) orelse ((lists:prefix("Physics2::Add", erlang:get({This, 'type_pGDInstruction'})) andalso (string:find(erlang:get({This, 'type_pGDInstruction'}), "Joint") =/= nomatch)))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::SetFixedRotation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::SetDynamic")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyImpulse")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyForceTowardPosition")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::SetStatic")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::LinearVelocityX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::LinearVelocityY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::LinearVelocityAngle")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::LinearDamping")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyForce")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyImpulseTowardPosition")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyPolarImpulse")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyPolarForce")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyTorque")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ModVarObjet")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "OpacityCapability::OpacityBehavior::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Player::PlayerBehavior::PutBomb")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Player::PlayerBehavior::AllowToWalkOnBomb")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Player::PlayerBehavior::SeparateFromBomb")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PauseObjectTimer")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "UnPauseObjectTimer")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "RemoveObjectTimer")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Delete")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ResetObjectTimer")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetNumberObjectVariable")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectPositionTween2")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectOpacityTween2")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::AddObjectOpacityTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::AddObjectScaleTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::AddObjectAngleTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::AddObjectPositionTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::AddObjectPositionXTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::AddObjectPositionYTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectPositionXTween2")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectPositionYTween2")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectScaleTween2")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetCenter")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetCenterX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetCenterY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "FlippableCapability::FlippableBehavior::FlipY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "FlippableCapability::FlippableBehavior::FlipX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ActivateBehavior")) orelse lists:prefix("TopDownMovementBehavior::Simulate", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AdvancedJump::HorizontalDash::SimulateDashKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AdvancedJump::DiveDash::SimulateDiveKey")) orelse lists:prefix("HedgehogPlatformer::HedgehogCharacter::Simulate", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateLeftKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateRightKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateJumpKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateUpKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateDownKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateLadderKey")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextContainerCapability::TextContainerBehavior::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextInput::TextInputObject::SetText")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextInput::TextInputObject::Focus")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextObject::String")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "EnableEffect")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetEffectStringParameter")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetEffectDoubleParameter")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SnapToGrid::SnapObjectToVirtualGrid")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetStringObjectVariable")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetBooleanObjectVariable")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetObjectVariableAsBoolean")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Sticker::Sticker::Stick")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ToggleObjectVariableAsBoolean")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PushStringToObjectVariable")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PushNumberToObjectVariable")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectVariableRemoveAt")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SetCanJump")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::JumpSpeed")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::SimulateControl")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::JumpSustainTime")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::Gravity")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::MaxFallingSpeed")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Show")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Hide")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "BehaviorRemapper::RemapForPlatformer::SetCustom")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PauseAnimation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlayAnimation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AnimatableCapability::AnimatableBehavior::PauseAnimation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AnimatableCapability::AnimatableBehavior::PlayAnimation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "BBText::SetWrappingWidth")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "BBText::SetColor")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextObject::Text::SetFontSize")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextObject::Scale")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TextObject::WrappingWidth")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ResourceBar::ResourceBar::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::StopTween")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectVariableTween3")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Tween::TweenBehavior::AddObjectOpacityTween3")) orelse ((lists:prefix("AbilityBar::AbilityBar::", erlang:get({This, 'type_pGDInstruction'})) andalso (not lists:suffix("::WasTriggered", erlang:get({This, 'type_pGDInstruction'})))))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ScoreCounter::ScoreCounter::SetScore")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteButton::PanelSpriteButton::SetLabelText")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteButton::PanelSpriteButton::SetOpacity")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteButton::PanelSpriteButton::Activate")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TopDownMovementBehavior::MaxSpeed")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TopDownMovementBehavior::Deceleration")) orelse lists:prefix("TileMap::Set", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TopDownMovementBehavior::IgnoreDefaultControls")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeLayer")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeScaleWidth")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeScaleHeight")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetXY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "MettreXY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "MettreX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "MettreY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Health::Health::Hit")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Health::Health::SetHealth")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "MagneticEffect::MagneticEffect::Attraction")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "MagneticEffect::MagneticEffect::StopAttraction")) orelse ((lists:prefix("RectangleMovement::RectangleMovement::", erlang:get({This, 'type_pGDInstruction'})) andalso (not (string:find(erlang:get({This, 'type_pGDInstruction'}), "::Is") =/= nomatch))))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CurvedMovement::SpeedPathMovement::SetPath")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CurvedMovement::SpeedPathMovement::AccelarateAt")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AddForceVers")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AddForceTowardObject")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PutAroundPosition")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PutAroundObject")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AddForceAL")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AddForceXY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeScale")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangePlan")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetZOrder")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SpineObject::SpineObject::SetAnimation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeAnimationSpeedScale")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PlatformBehavior::MaxSpeed")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "FlipX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AnimatableCapability::AnimatableBehavior::SetName")) orelse lists:prefix("Bounce::Bounce::BounceOff", erlang:get({This, 'type_pGDInstruction'}))) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggablePhysics::DraggablePhysics::SetMaxForce")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggablePhysics::DraggablePhysics::SetMouseButton")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggablePhysics::DraggablePhysics::SetFrequency")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggablePhysics::DraggablePhysics::SetDamping")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggablePhysics::DraggablePhysics::ReleaseDrag")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteSlider::PanelSpriteSlider::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PanelSpriteSlider::PanelSpriteSlider::Activate")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ScalableCapability::ScalableBehavior::SetX")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ScalableCapability::ScalableBehavior::SetY")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ResizableCapability::ResizableBehavior::SetWidth")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ResizableCapability::ResizableBehavior::SetHeight")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "FaceForward::FaceForward::SetRotationSpeed")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Checkbox::Checkbox::SetChecked")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggableSliderControl::DraggableSliderControl::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DraggableSliderControl::DraggableSliderControl::SetValueMax")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "BitmapText::SetTint")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "BitmapText::BitmapTextObject::SetText")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "BitmapText::BitmapTextObject::SetOpacity")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ScalableCapability::ScalableBehavior::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeColor")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Opacity")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Rotate")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "RotateTowardPosition")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TourneVersPos")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TourneVers")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "RotateTowardAngle")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TiledUnitsBar::TiledUnitsBar::SetValue")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TiledSpriteObject::Width")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TiledSpriteObject::SetOpacity")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TiledSpriteObject::XOffset")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "TiledSpriteObject::YOffset")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SeparateFromObjects")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AddForceTowardPosition")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PathfindingBehavior::MaxSpeed")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "PathfindingBehavior::SetDestination")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "NavMeshPathfinding::MoveTo")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "CharacterMovement::ChooseAnimationDirection")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "DrawPathfinding::DrawPathfinding::DrawPathfinding")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetAngle")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeDirection")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "Arreter")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ClearForces")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeSprite")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeAnimation")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetAnimationName")) orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "AnimatableCapability::AnimatableBehavior::SetIndex"))),
        End = (fun(Target_N210373) -> (erlang:get({Target_N210373, '$class'})):size(Target_N210373) end)(erlang:get({This, selection})),
        erlang:put({This, selected}, 0),
        (fun Loop() -> case (erlang:get({This, selected}) < End) of true ->
            try
            erlang:put({local, ?MODULE, 'N198012', layer}, (fun(Target_N210430) -> (erlang:get({Target_N210430, '$class'})):get(Target_N210430, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection}))),
            case erlang:get({local, ?MODULE, 'N198012', action}) of
                true ->
                case ((not (erlang:get({This, 'buttonFilter_pGDInstruction'}) =:= "")) andalso (erlang:get({This, 'buttonInverted_pGDInstruction'}) =:= (erlang:get({This, '$class'})):buttonMatches(This, erlang:get({local, ?MODULE, 'N198012', layer}), erlang:get({This, 'buttonFilter_pGDInstruction'})))) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (((erlang:get({This, '$class'})):matchesNumbers(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N198012', layer}), gdObject})) andalso (erlang:get({This, '$class'})):matchesStrings(This, allbinary_java:handout({erlang:get({local, ?MODULE, 'N198012', layer}), gdObject}))) andalso (erlang:get({This, '$class'})):matchesCaptions(This, erlang:get({local, ?MODULE, 'N198012', layer}))) of
                    true ->
                    (erlang:get({This, '$class'})):change(This, erlang:get({local, ?MODULE, 'N198012', layer}));
                    false -> ok
                end;
                false ->
                case (erlang:get({This, 'pointerFilter_pGDInstruction'}) andalso (not (fun(Target_N210512) -> (erlang:get({Target_N210512, '$class'})):overPointer(Target_N210512, erlang:get({local, ?MODULE, 'N198012', layer}), (fun(Target_N210540) -> (erlang:get({Target_N210540, '$class'})):'MouseX'(Target_N210540) end)(erlang:get({This, util})), (fun(Target_N210559) -> (erlang:get({Target_N210559, '$class'})):'MouseY'(Target_N210559) end)(erlang:get({This, util}))) end)(erlang:get({This, state})))) of
                true ->
                throw('$continue');
                false ->
                case (erlang:get({This, 'inverted_pGDInstruction'}) =/= (erlang:get({This, '$class'})):test(This, erlang:get({local, ?MODULE, 'N198012', layer}))) of
                true ->
                begin OutArrayCall_N210631 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N198012', picked}), erlang:get({local, ?MODULE, 'N198012', layer})), allbinary_java:out_array_back({local, ?MODULE, 'N198012', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N210631 end,
                throw({'$return', true});
                false -> ok
            end
            end
            end
            catch throw:'$continue' -> ok end,
            allbinary_java:rput({This, selected}, erlang:get({This, selected}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N198012', action})
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N198012'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
objects(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':objects(This, Argument1, Argument2, Argument3).

% throws Exception
test(This, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N211099'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N211099'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N211099', args}]] end,
        try
        try
        case ("GamepadTester::GamepadTester::PlayerId" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', ((array:size(erlang:get({Layer, gamepadTester})) > 0) andalso (erlang:get({This, '$class'})):matches(This, erlang:get({array:get(0, erlang:get({Layer, gamepadTester})), player}), 1))});
            false -> ok
        end,
        case ("ResizableCapability::ResizableBehavior::Width" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):matches(This, case (erlang:get({Layer, strokeSurface}) =:= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))) of true -> erlang:get({erlang:get({Layer, gdObject}), width}); false -> (fun(Target_N211325) -> (erlang:get({Target_N211325, '$class'})):width(Target_N211325) end)(erlang:get({Layer, strokeSurface})) end, 2)});
            false -> ok
        end,
        case ("ResizableCapability::ResizableBehavior::Height" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):matches(This, case (erlang:get({Layer, strokeSurface}) =:= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))) of true -> erlang:get({erlang:get({Layer, gdObject}), height}); false -> (fun(Target_N211473) -> (erlang:get({Target_N211473, '$class'})):height(Target_N211473) end)(erlang:get({Layer, strokeSurface})) end, 2)});
            false -> ok
        end,
        case lists:prefix("PathPainter::PathPainter::", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            case (not (fun(Target_N211573) -> (erlang:get({Target_N211573, '$class'})):containsKey(Target_N211573, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths}))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            Path = (fun(Target_N211646) -> (erlang:get({Target_N211646, '$class'})):get(Target_N211646, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths})),
            X = (erlang:get({This, '$class'})):number(This, "CursorX()"),
            Y = (erlang:get({This, '$class'})):number(This, "CursorY()"),
            case (erlang:get({Path, '$class'})):step(Path, (fun(Target_N211816) -> (erlang:get({Target_N211816, '$class'})):frameIndex(Target_N211816) end)(erlang:get({This, state})), (fun(Target_N211835) -> (erlang:get({Target_N211835, '$class'})):pointerDown(Target_N211835, "Left") end)(erlang:get({This, state})), X, Y) of
                true ->
                (erlang:get({Path, '$class'})):display(Path, Layer, X, Y);
                false -> ok
            end,
            case lists:suffix("::HasIntersectionWithBall", erlang:get({This, 'type_pGDInstruction'})) of
                true ->
                Fields = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Fields),
                lists:foreach(fun(Field) ->
                    case ((not (erlang:get({Field, '$class'})):isDestroyed(Field)) andalso (erlang:get({Path, '$class'})):intersects(Path, erlang:get({Field, field}), X, Y)) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end
                end, allbinary_java:for_each_list(Fields)),
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', (erlang:get({Path, '$class'})):condition(Path, erlang:get({This, 'type_pGDInstruction'}))});
            false -> ok
        end,
        AnyType = allbinary_java:handout({Layer, gdObject}),
        case lists:prefix("PlayingCard::PlayingCard::Check", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):checkCard(This, Layer, erlang:get({This, 'type_pGDInstruction'}), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):p(This, 2))});
            false -> ok
        end,
        case ("ObjectStack::ObjectStack::CheckHeight" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (float((fun(Target_N212465) -> (erlang:get({Target_N212465, '$class'})):size(Target_N212465) end)((fun(Target_N212472) -> (erlang:get({Target_N212472, '$class'})):stack(Target_N212472, Layer) end)(erlang:get({This, state})))) == (erlang:get({This, '$class'})):n(This, 2))});
            false -> ok
        end,
        case ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N212563) -> (erlang:get({Target_N212563, '$class'})):contains(Target_N212563, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({Layer, field}))});
            false -> ok
        end,
        case ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', ((fun(Target_N212671) -> (erlang:get({Target_N212671, '$class'})):valueAt(Target_N212671, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({Layer, field})) > (erlang:get({This, '$class'})):n(This, 4))});
            false -> ok
        end,
        case ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', ((fun(Target_N212798) -> (erlang:get({Target_N212798, '$class'})):fillOutside(Target_N212798) end)(erlang:get({Layer, field})) =:= (erlang:get({This, '$class'})):copySetting(This, 2))});
            false -> ok
        end,
        case ("ToggleSwitch::ToggleSwitch::IsChecked" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N212882) -> (erlang:get({Target_N212882, '$class'})):checked(Target_N212882) end)((erlang:get({Layer, '$class'})):control(Layer))});
            false -> ok
        end,
        case ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N212947) -> (erlang:get({Target_N212947, '$class'})):justSwitched(Target_N212947, Layer, (fun(Target_N212975) -> (erlang:get({Target_N212975, '$class'})):checked(Target_N212975, Layer) end)(erlang:get({This, state}))) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("PanelSpriteButton::PanelSpriteButton::IsActivated" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N213048) -> (erlang:get({Target_N213048, '$class'})):enabled(Target_N213048, Layer, "ButtonFSM") end)(erlang:get({This, state}))});
            false -> ok
        end,
        case (((lists:prefix("ButtonStates::ButtonFSM::", erlang:get({This, 'type_pGDInstruction'})) orelse lists:prefix("PanelSpriteButton::PanelSpriteButton::", erlang:get({This, 'type_pGDInstruction'})))) andalso (((((lists:suffix("::IsIdle", erlang:get({This, 'type_pGDInstruction'})) orelse lists:suffix("::IsClicked", erlang:get({This, 'type_pGDInstruction'}))) orelse lists:suffix("::IsPressed", erlang:get({This, 'type_pGDInstruction'}))) orelse lists:suffix("::IsPressedOutside", erlang:get({This, 'type_pGDInstruction'}))) orelse lists:suffix("::IsHovered", erlang:get({This, 'type_pGDInstruction'}))))) of
            true ->
            ButtonBehavior = case lists:prefix("PanelSpriteButton::", erlang:get({This, 'type_pGDInstruction'})) of true -> "ButtonFSM"; false -> (erlang:get({This, '$class'})):p(This, 1) end,
            throw({'$return', ((fun(Target_N213407) -> (erlang:get({Target_N213407, '$class'})):enabled(Target_N213407, Layer, ButtonBehavior) end)(erlang:get({This, state})) andalso (erlang:get({This, '$class'})):buttonMatches(This, Layer, erlang:get({This, 'type_pGDInstruction'})))});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned") of
            true ->
            throw({'$return', allbinary_java:handout({(fun(Target_N213527) -> (erlang:get({Target_N213527, '$class'})):spawner(Target_N213527, Layer) end)(erlang:get({This, state})), spawned})});
            false -> ok
        end,
        case ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N213599) -> (erlang:get({Target_N213599, '$class'})):checked(Target_N213599, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N213670) -> (erlang:get({Target_N213670, '$class'})):justSwitched(Target_N213670, Layer, true) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N213745) -> (erlang:get({Target_N213745, '$class'})):justSwitched(Target_N213745, Layer, false) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', ((erlang:get({Layer, '$class'})):isVisible(Layer) andalso (fun(Target_N213840) -> (erlang:get({Target_N213840, '$class'})):hovered(Target_N213840, Layer, (fun(Target_N213868) -> (erlang:get({Target_N213868, '$class'})):'MouseX'(Target_N213868) end)(erlang:get({This, util})), (fun(Target_N213887) -> (erlang:get({Target_N213887, '$class'})):'MouseY'(Target_N213887) end)(erlang:get({This, util}))) end)(erlang:get({This, state})))});
            false -> ok
        end,
        case ("DraggablePhysics::DraggablePhysics::IsBeingDragged" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N213950) -> (erlang:get({Target_N213950, '$class'})):dragging(Target_N213950, Layer) end)((fun(Target_N213957) -> (erlang:get({Target_N213957, '$class'})):physics(Target_N213957) end)(erlang:get({This, state})))});
            false -> ok
        end,
        case (("MultitouchJoystick::MultitouchJoystick::IsPressed" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("MultitouchJoystick::MultitouchButton::IsPressed" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            throw({'$return', (fun(Target_N214060) -> (erlang:get({Target_N214060, '$class'})):pressing(Target_N214060, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("MultitouchJoystick::MultitouchButton::IsReleased" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N214131) -> (erlang:get({Target_N214131, '$class'})):clicked(Target_N214131, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("ObjectStack::ObjectStack::Height" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N214214) -> (erlang:get({Target_N214214, '$class'})):size(Target_N214214) end)((fun(Target_N214221) -> (erlang:get({Target_N214221, '$class'})):stack(Target_N214221, Layer) end)(erlang:get({This, state}))), 2)});
            false -> ok
        end,
        case ("ObjectStack::ObjectStack::IsEmpty" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N214299) -> (erlang:get({Target_N214299, '$class'})):isEmpty(Target_N214299) end)((fun(Target_N214306) -> (erlang:get({Target_N214306, '$class'})):stack(Target_N214306, Layer) end)(erlang:get({This, state})))});
            false -> ok
        end,
        case (((("ObjectStack::Contains" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("ObjectStack::ContainsAt" =:= erlang:get({This, 'type_pGDInstruction'}))) orelse ("ObjectStack::HasOnTop" =:= erlang:get({This, 'type_pGDInstruction'}))) orelse ("ObjectStack::ContainsBetween" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            Owners = 'ArrayList':new(),
            (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Owners),
            try lists:foreach(fun(Candidate) ->
                case ((Candidate =/= undefined) andalso (erlang:get({Owners, '$class'})):contains(Owners, Candidate)) of
                    true ->
                    (erlang:get({Owners, '$class'})):clear(Owners),
                    (erlang:get({Owners, '$class'})):add(Owners, Candidate),
                    throw('$break');
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({This, context}))) catch throw:'$break' -> ok end,
            Interval = (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ContainsBetween"),
            At = (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::ContainsAt"),
            Low = case (Interval orelse At) of true -> allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)); false -> 0 end,
            High = case Interval of true -> allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 5)); false -> case At of true -> Low; false -> 'Integer':'MAX_VALUE'() end end,
            lists:foreach(fun(Owner) ->
                try
                Stack = (fun(Target_N215067) -> (erlang:get({Target_N215067, '$class'})):stack(Target_N215067, Owner) end)(erlang:get({This, state})),
                Position = (erlang:get({Stack, '$class'})):indexOf(Stack, Layer),
                case (Position < 0) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                case (erlang:get({This, 'type_pGDInstruction'}) =:= "ObjectStack::HasOnTop") of
                    true ->
                    case (Position =:= ((((erlang:get({Stack, '$class'})):size(Stack) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end;
                    false ->
                    case ((Position >= Low) andalso (Position =< High)) of
                    true ->
                    throw({'$return', true});
                    false -> ok
                end
                end
                catch throw:'$continue' -> ok end
            end, allbinary_java:for_each_list(Owners)),
            throw({'$return', false});
            false -> ok
        end,
        case ("ThreeDFlip::ThreeDFlip::IsFlipped" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N215461) -> (erlang:get({Target_N215461, '$class'})):flipped(Target_N215461, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case ("AdvancedJump::AdvancedJump::CanCoyoteJump" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N215532) -> (erlang:get({Target_N215532, '$class'})):canCoyoteJump(Target_N215532, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))});
            false -> ok
        end,
        case ("AbilityBar::AbilityBar::WasTriggered" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N215611) -> (erlang:get({Target_N215611, '$class'})):triggered(Target_N215611, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({Layer, abilities}))});
            false -> ok
        end,
        case ("ScoreCounter::ScoreCounter::Score" =:= erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):matches(This, (erlang:get({Layer, '$class'})):score(Layer), 1)});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "Swipe::Swipe::IsDone") of
            true ->
            Gesture = allbinary_java:handout({erlang:get({This, state}), objectSwipe}),
            erlang:put({Gesture, enabled}, true),
            throw({'$return', (((erlang:get({Gesture, endFrame}) =:= (fun(Target_N215890) -> (erlang:get({Target_N215890, '$class'})):frameIndex(Target_N215890) end)(erlang:get({This, state}))) andalso ((erlang:get({Gesture, 'end'}) - erlang:get({Gesture, start})) =< (erlang:get({This, 'swipeSeconds_pGDInstruction'}) * 1000.0))) andalso ((erlang:get({Gesture, '$class'})):measure(Gesture, "Length") >= erlang:get({This, 'swipeDistance_pGDInstruction'})))});
            false -> ok
        end,
        case (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" =:= erlang:get({This, 'type_pGDInstruction'})) andalso (fun(Target_N216050) -> (erlang:get({Target_N216050, '$class'})):hasViewControl(Target_N216050, Layer) end)(erlang:get({This, state}))) of
            true ->
            throw({'$return', (fun(Target_N216089) -> (erlang:get({Target_N216089, '$class'})):draggingControl(Target_N216089, Layer) end)(erlang:get({This, state}))});
            false -> ok
        end,
        case lists:prefix("RectangleMovement::RectangleMovement::Is", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            throw({'$return', (fun(Target_N216160) -> (erlang:get({Target_N216160, '$class'})):matches(Target_N216160, string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), $:) + 1))) end)(erlang:get({Layer, rectanglePath}))});
            false -> ok
        end,
        case (lists:prefix("Flash::Flash", erlang:get({This, 'type_pGDInstruction'})) andalso lists:suffix("::IsFlashing", erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            Kind = string:slice(erlang:get({This, 'type_pGDInstruction'}), 7, (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::")) - (7)),
            throw({'$return', (fun(Target_N216402) -> (erlang:get({Target_N216402, '$class'})):running(Target_N216402) end)((fun(Target_N216409) -> (erlang:get({Target_N216409, '$class'})):flash(Target_N216409, Layer, (erlang:get({This, '$class'})):p(This, 1), Kind, 0.1) end)(erlang:get({This, state})))});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "CurvedMovement::SpeedPathMovement::Speed") of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N216523) -> (erlang:get({Target_N216523, '$class'})):speed(Target_N216523, Layer) end)(erlang:get({erlang:get({This, state}), curves})), 2)});
            false -> ok
        end,
        case (erlang:get({This, 'type_pGDInstruction'}) =:= "Player::PlayerBehavior::CanPutBomb") of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):canPutBomb(This, Layer)});
            false -> ok
        end,
        case (fun(Target_N216637) -> (erlang:get({Target_N216637, '$class'})):containsKey(Target_N216637, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})) of
            true ->
            Node = (fun(Target_N216693) -> (erlang:get({Target_N216693, '$class'})):get(Target_N216693, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'})),
            erlang:put({local, ?MODULE, 'N211099', args}, array:new((((array:size(erlang:get({This, 'parameters_pGDInstruction'})) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
            OutWriterOld_N216831 = erlang:get({local, ?MODULE, 'N211099', args}),
            erlang:put({local, ?MODULE, 'N211099', args}, allbinary_java:rc_set(1, Layer, erlang:get({local, ?MODULE, 'N211099', args}))), allbinary_java:publish_array_update(OutWriterOld_N216831, erlang:get({local, ?MODULE, 'N211099', args}), {local, ?MODULE, 'N211099', args}),
            OutWriterOld_N216864 = erlang:get({local, ?MODULE, 'N211099', args}),
            erlang:put({local, ?MODULE, 'N211099', args}, allbinary_java:rc_set(2, (erlang:get({This, '$class'})):p(This, 1), erlang:get({local, ?MODULE, 'N211099', args}))), allbinary_java:publish_array_update(OutWriterOld_N216864, erlang:get({local, ?MODULE, 'N211099', args}), {local, ?MODULE, 'N211099', args}), allbinary_java:took_element({local, ?MODULE, 'N211099', args}, 2),
            Others = 'ArrayList':new(),
            lists:foreach(fun(P) ->
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, P), Others),
                OutWriterOld_N217022 = erlang:get({local, ?MODULE, 'N211099', args}),
            erlang:put({local, ?MODULE, 'N211099', args}, allbinary_java:rc_set((((P + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case (erlang:get({Others, '$class'})):isEmpty(Others) of true -> (erlang:get({This, '$class'})):s(This, P); false -> (erlang:get({Others, '$class'})):get(Others, 0) end, erlang:get({local, ?MODULE, 'N211099', args}))), allbinary_java:publish_array_update(OutWriterOld_N217022, erlang:get({local, ?MODULE, 'N211099', args}), {local, ?MODULE, 'N211099', args})
            end, allbinary_java:seq(2, array:size(erlang:get({This, 'parameters_pGDInstruction'})) - 1)),
            begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N217202 = (erlang:get({Node, '$class'})):processExtensionParams(Node, allbinary_java:handout({local, ?MODULE, 'N211099', args}), array:new(array:size(erlang:get({local, ?MODULE, 'N211099', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N211099', args})), {default, 0}), array:new(array:size(erlang:get({local, ?MODULE, 'N211099', args})), {default, 0.0})), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N217219 -> allbinary_java:out_array_back({local, ?MODULE, 'N211099', args}, OutArray_N217219) end, OutArrayCall_N217202 end,
            Result = (erlang:get({Node, '$class'})):getReturnValue(Node),
            case (allbinary_java:instance_of(Result, 'String') andalso (array:size(erlang:get({This, 'parameters_pGDInstruction'})) >= 4)) of
                true ->
                throw({'$return', 'GDInstructionOperands':compare((erlang:get({(Result), '$class'})):compareTo((Result), (erlang:get({This, '$class'})):s(This, 3)), (erlang:get({This, '$class'})):p(This, 2), 0)});
                false -> ok
            end,
            case ((allbinary_java:instance_of(Result, 'Number') andalso (array:size(erlang:get({This, 'parameters_pGDInstruction'})) >= 4)) andalso ((((("=" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("!=" =:= (erlang:get({This, '$class'})):p(This, 2))) orelse (fun(Target_N217677) -> (erlang:get({Target_N217677, '$class'})):startsWith(Target_N217677, "<") end)((erlang:get({This, '$class'})):p(This, 2))) orelse (fun(Target_N217711) -> (erlang:get({Target_N217711, '$class'})):startsWith(Target_N217711, ">") end)((erlang:get({This, '$class'})):p(This, 2))))) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (erlang:get({(Result), '$class'})):doubleValue((Result)), 2)});
                false -> ok
            end,
            throw({'$return', (erlang:get({true, '$class'})):equals(true, Result)});
            false -> ok
        end,
        begin
            Switch_N217851 = erlang:get({This, 'type_pGDInstruction'}),
            case lists:member(Switch_N217851, ["Tween::Exists", "Tween::HasFinished"]) of true ->
                throw({'$return', (fun(Target_N217897) -> (erlang:get({Target_N217897, '$class'})):finished(Target_N217897, Layer, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, state}), tweens}))}); false ->
            case lists:member(Switch_N217851, ["Tween::IsPlaying"]) of true ->
                throw({'$return', (fun(Target_N217973) -> (erlang:get({Target_N217973, '$class'})):playing(Target_N217973, Layer, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, state}), tweens}))}); false ->
            case lists:member(Switch_N217851, ["CompareObjectTimer"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N218061) -> (erlang:get({Target_N218061, '$class'})):objectSeconds(Target_N218061, Layer, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})), 2)}); false ->
            case lists:member(Switch_N217851, ["AnimatableCapability::AnimatableBehavior::Index"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({AnyType, animation}), 2)}); false ->
            case lists:member(Switch_N217851, ["OpacityCapability::OpacityBehavior::Value"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({AnyType, opacity}), 2)}); false ->
            case lists:member(Switch_N217851, ["SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way", "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way"]) of true ->
                case ((not allbinary_java:instance_of(AnyType, 'SoftJoystickInterface')) orelse (not (fun(Target_N218293) -> (erlang:get({Target_N218293, '$class'})):pointerDown(Target_N218293) end)(erlang:get({This, state})))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                Stick = AnyType,
                case (not (fun(Target_N218391) -> (erlang:get({Target_N218391, '$class'})):hasPointer(Target_N218391, (erlang:get({Stick, '$class'})):getId(Stick)) end)(erlang:get({This, state}))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                StickX = (erlang:get({Stick, '$class'})):'StickForceX'(Stick),
                StickY = (erlang:get({Stick, '$class'})):'StickForceY'(Stick),
                case (erlang:max(erlang:abs(StickX), erlang:abs(StickY)) < 0.1) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                case lists:suffix("8Way", erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    Vertical = case (erlang:abs(StickY) > (0.4142 * erlang:abs(StickX))) of true -> (case (StickY < 0.0) of true -> "Down"; false -> "Up" end); false -> "" end,
                    Horizontal = case (erlang:abs(StickX) > (0.4142 * erlang:abs(StickY))) of true -> (case (StickX < 0.0) of true -> "Left"; false -> "Right" end); false -> "" end,
                    throw({'$return', (fun(Target_N218966) -> (erlang:get({Target_N218966, '$class'})):equalsIgnoreCase(Target_N218966, (erlang:get({This, '$class'})):s(This, 1)) end)((allbinary_java:string_concat([Vertical, Horizontal])))});
                    false -> ok
                end,
                Pushed = case (erlang:abs(StickX) > erlang:abs(StickY)) of true -> (case (StickX < 0.0) of true -> "Left"; false -> "Right" end); false -> (case (StickY < 0.0) of true -> "Down"; false -> "Up" end) end,
                throw({'$return', string:equal(Pushed, (erlang:get({This, '$class'})):s(This, 1), true)}); false ->
            case lists:member(Switch_N217851, ["TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround"]) of true ->
                throw({'$return', (fun(Target_N219247) -> (erlang:get({Target_N219247, '$class'})):movingAround(Target_N219247, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({erlang:get({This, state}), topDown}))}); false ->
            case lists:member(Switch_N217851, ["TopDownMovementBehavior::IsMoving"]) of true ->
                throw({'$return', (((fun(Target_N219349) -> (erlang:get({Target_N219349, '$class'})):moving(Target_N219349, Layer) end)(erlang:get({erlang:get({This, state}), topDown})) orelse ((fun(Target_N219391) -> (erlang:get({Target_N219391, '$class'})):getUnscaled(Target_N219391) end)((fun(Target_N219398) -> (erlang:get({Target_N219398, '$class'})):getVelocityXBasicDecimalP(Target_N219398) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))) =/= 0)) orelse ((fun(Target_N219433) -> (erlang:get({Target_N219433, '$class'})):getUnscaled(Target_N219433) end)((fun(Target_N219440) -> (erlang:get({Target_N219440, '$class'})):getVelocityYBasicDecimalP(Target_N219440) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))) =/= 0))}); false ->
            case lists:member(Switch_N217851, ["Distance"]) of true ->
                DistanceTargets = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), DistanceTargets),
                Limit = (erlang:get({This, '$class'})):n(This, 2),
                lists:foreach(fun(OtherLayer) ->
                    case (((Layer =/= OtherLayer) andalso (not (erlang:get({OtherLayer, '$class'})):isDestroyed(OtherLayer))) andalso (allbinary_java:math_hypot(((fun(Target_N219726) -> (erlang:get({Target_N219726, '$class'})):'CenterX'(Target_N219726) end)(erlang:get({OtherLayer, gdObject})) - (erlang:get({AnyType, '$class'})):'CenterX'(AnyType)), ((fun(Target_N219771) -> (erlang:get({Target_N219771, '$class'})):'CenterY'(Target_N219771) end)(erlang:get({OtherLayer, gdObject})) - (erlang:get({AnyType, '$class'})):'CenterY'(AnyType))) < Limit)) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end
                end, allbinary_java:for_each_list(DistanceTargets)),
                throw({'$return', false}); false ->
            case lists:member(Switch_N217851, ["ZOrder", "Plan"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (erlang:get({AnyType, zOrder}) - erlang:get({AnyType, placementDepthBase})), 1)}); false ->
            case lists:member(Switch_N217851, ["TileMap::TilemapJsonFile"]) of true ->
                throw({'$return', (fun(Target_N219996) -> (erlang:get({Target_N219996, '$class'})):equals(Target_N219996, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({erlang:get({Layer, tiledScene}), file}))}); false ->
            case lists:member(Switch_N217851, ["TileMap::DisplayMode"]) of true ->
                throw({'$return', (fun(Target_N220069) -> (erlang:get({Target_N220069, '$class'})):equals(Target_N220069, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({erlang:get({Layer, tiledScene}), mode}))}); false ->
            case lists:member(Switch_N217851, ["TileMap::LayerIndex"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({erlang:get({Layer, tiledScene}), index}), 1)}); false ->
            case lists:member(Switch_N217851, ["Sprite"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N220216) -> (erlang:get({Target_N220216, '$class'})):getFrame(Target_N220216) end)((erlang:get({Layer, '$class'})):getIndexedAnimationInterface(Layer)), 1)}); false ->
            case lists:member(Switch_N217851, ["PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround"]) of true ->
                throw({'$return', (fun(Target_N220266) -> (erlang:get({Target_N220266, '$class'})):movingAround(Target_N220266, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({erlang:get({This, state}), paths}))}); false ->
            case lists:member(Switch_N217851, ["PathfindingBehavior::Speed"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N220372) -> (erlang:get({Target_N220372, '$class'})):speed(Target_N220372, Layer) end)(erlang:get({erlang:get({This, state}), paths})), 2)}); false ->
            case lists:member(Switch_N217851, ["BehaviorActivated"]) of true ->
                throw({'$return', (fun(Target_N220436) -> (erlang:get({Target_N220436, '$class'})):enabled(Target_N220436, Layer, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["CharacterMovement::IsMoving"]) of true ->
                throw({'$return', ((fun(Target_N220508) -> (erlang:get({Target_N220508, '$class'})):moving(Target_N220508, Layer) end)(erlang:get({erlang:get({This, state}), topDown})) orelse ((fun(Target_N220550) -> (erlang:get({Target_N220550, '$class'})):enabled(Target_N220550, Layer, (erlang:get({This, '$class'})):p(This, 2)) end)(erlang:get({This, state})) andalso ((fun(Target_N220602) -> (erlang:get({Target_N220602, '$class'})):distanceSquared(Target_N220602, Layer) end)(erlang:get({erlang:get({This, state}), navigation})) > 9)))}); false ->
            case lists:member(Switch_N217851, ["NavMeshPathfinding::DestinationReached"]) of true ->
                throw({'$return', (fun(Target_N220667) -> (erlang:get({Target_N220667, '$class'})):reached(Target_N220667, Layer) end)(erlang:get({erlang:get({This, state}), navigation}))}); false ->
            case lists:member(Switch_N217851, ["NavMeshPathfinding::PathFound"]) of true ->
                throw({'$return', (fun(Target_N220725) -> (erlang:get({Target_N220725, '$class'})):found(Target_N220725, Layer) end)(erlang:get({erlang:get({This, state}), navigation}))}); false ->
            case lists:member(Switch_N217851, ["Physics2::IsSleeping"]) of true ->
                throw({'$return', (fun(Target_N220783) -> (erlang:get({Target_N220783, '$class'})):sleeping(Target_N220783, Layer) end)((fun(Target_N220790) -> (erlang:get({Target_N220790, '$class'})):physics(Target_N220790) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N217851, ["Physics2::JointFirstObject"]) of true ->
                throw({'$return', (fun(Target_N220841) -> (erlang:get({Target_N220841, '$class'})):firstJointBody(Target_N220841, Layer, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))) end)((fun(Target_N220848) -> (erlang:get({Target_N220848, '$class'})):physics(Target_N220848) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N217851, ["PathfindingBehavior::PathFound"]) of true ->
                throw({'$return', (fun(Target_N220925) -> (erlang:get({Target_N220925, '$class'})):found(Target_N220925, Layer) end)(erlang:get({erlang:get({This, state}), paths}))}); false ->
            case lists:member(Switch_N217851, ["ScalableCapability::ScalableBehavior::X"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, allbinary_java:handout({AnyType, scaleX}), 2)}); false ->
            case lists:member(Switch_N217851, ["ScalableCapability::ScalableBehavior::Y"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, allbinary_java:handout({AnyType, scaleY}), 2)}); false ->
            case lists:member(Switch_N217851, ["ResizableCapability::ResizableBehavior::Width"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({AnyType, width}), 2)}); false ->
            case lists:member(Switch_N217851, ["ResizableCapability::ResizableBehavior::Height"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({AnyType, height}), 2)}); false ->
            case lists:member(Switch_N217851, ["ScaleWidth"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, allbinary_java:handout({AnyType, scaleX}), 1)}); false ->
            case lists:member(Switch_N217851, ["BBText::IsWrappingWidth"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, allbinary_java:handout({(erlang:get({Layer, '$class'})):textStyle(Layer), wrap}), 1)}); false ->
            case lists:member(Switch_N217851, ["Video::ToggleRequested"]) of true ->
                begin
                    case (not (fun(Target_N221324) -> (erlang:get({Target_N221324, '$class'})):overPointer(Target_N221324, Layer, (fun(Target_N221352) -> (erlang:get({Target_N221352, '$class'})):'MouseX'(Target_N221352) end)(erlang:get({This, util})), (fun(Target_N221371) -> (erlang:get({Target_N221371, '$class'})):'MouseY'(Target_N221371) end)(erlang:get({This, util}))) end)(erlang:get({This, state}))) of
                        true ->
                        throw({'$return', (fun(Target_N221401) -> (erlang:get({Target_N221401, '$class'})):toggleRequested(Target_N221401, false) end)(erlang:get({AnyType, video}))});
                        false -> ok
                    end,
                    case (fun(Target_N221439) -> (erlang:get({Target_N221439, '$class'})):held(Target_N221439, "Space") end)(erlang:get({This, state})) of
                        true ->
                        throw({'$return', (fun(Target_N221473) -> (erlang:get({Target_N221473, '$class'})):toggleRequested(Target_N221473, true) end)(erlang:get({AnyType, video}))});
                        false -> ok
                    end,
                    case (not (fun(Target_N221515) -> (erlang:get({Target_N221515, '$class'})):pointerReleased(Target_N221515, "Left") end)(erlang:get({This, state}))) of
                        true ->
                        throw({'$return', (fun(Target_N221550) -> (erlang:get({Target_N221550, '$class'})):toggleRequested(Target_N221550, false) end)(erlang:get({AnyType, video}))});
                        false -> ok
                    end,
                    VideoControls = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), VideoControls),
                    lists:foreach(fun(Button) ->
                        case (fun(Target_N221699) -> (erlang:get({Target_N221699, '$class'})):clicked(Target_N221699, Button) end)(erlang:get({This, state})) of
                            true ->
                            throw({'$return', (fun(Target_N221737) -> (erlang:get({Target_N221737, '$class'})):toggleRequested(Target_N221737, true) end)(erlang:get({AnyType, video}))});
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(VideoControls)),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), VideoControls),
                    lists:foreach(fun(Control) ->
                        case (fun(Target_N221868) -> (erlang:get({Target_N221868, '$class'})):clicked(Target_N221868, Control) end)(erlang:get({This, state})) of
                            true ->
                            throw({'$return', (fun(Target_N221906) -> (erlang:get({Target_N221906, '$class'})):toggleRequested(Target_N221906, false) end)(erlang:get({AnyType, video}))});
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(VideoControls)),
                    throw({'$return', (fun(Target_N221985) -> (erlang:get({Target_N221985, '$class'})):toggleRequested(Target_N221985, (fun(Target_N222010) -> (erlang:get({Target_N222010, '$class'})):clicked(Target_N222010, Layer) end)(erlang:get({This, state}))) end)(erlang:get({AnyType, video}))})
                end; false ->
            case lists:member(Switch_N217851, ["Video::WasPlaying"]) of true ->
                throw({'$return', (fun(Target_N222064) -> (erlang:get({Target_N222064, '$class'})):wasPlaying(Target_N222064) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N217851, ["Video::WasPaused"]) of true ->
                throw({'$return', (not (fun(Target_N222112) -> (erlang:get({Target_N222112, '$class'})):wasPlaying(Target_N222112) end)(erlang:get({AnyType, video})))}); false ->
            case lists:member(Switch_N217851, ["Video::Play"]) of true ->
                throw({'$return', (fun(Target_N222157) -> (erlang:get({Target_N222157, '$class'})):playing(Target_N222157) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N217851, ["Video::Pause"]) of true ->
                throw({'$return', (not (fun(Target_N222205) -> (erlang:get({Target_N222205, '$class'})):playing(Target_N222205) end)(erlang:get({AnyType, video})))}); false ->
            case lists:member(Switch_N217851, ["Video::Mute"]) of true ->
                throw({'$return', (fun(Target_N222250) -> (erlang:get({Target_N222250, '$class'})):muted(Target_N222250) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N217851, ["Video::Loop"]) of true ->
                throw({'$return', (fun(Target_N222294) -> (erlang:get({Target_N222294, '$class'})):looping(Target_N222294) end)(erlang:get({AnyType, video}))}); false ->
            case lists:member(Switch_N217851, ["Video::Volume"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N222350) -> (erlang:get({Target_N222350, '$class'})):volume(Target_N222350) end)(erlang:get({AnyType, video})), 1)}); false ->
            case lists:member(Switch_N217851, ["Video::CurrentTime"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N222412) -> (erlang:get({Target_N222412, '$class'})):time(Target_N222412) end)(erlang:get({AnyType, video})), 1)}); false ->
            case lists:member(Switch_N217851, ["Opacity", "CompareOpacity", "TextObject::Opacity"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({AnyType, opacity}), 1)}); false ->
            case lists:member(Switch_N217851, ["PosX"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (erlang:get({AnyType, '$class'})):'X'(AnyType), 1)}); false ->
            case lists:member(Switch_N217851, ["PosY"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (erlang:get({AnyType, '$class'})):'Y'(AnyType), 1)}); false ->
            case lists:member(Switch_N217851, ["ObjectVariableChildCount"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N222662) -> (erlang:get({Target_N222662, '$class'})):count(Target_N222662, AnyType, (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 1))) end)(erlang:get({This, variables})), 2)}); false ->
            case lists:member(Switch_N217851, ["BooleanObjectVariable"]) of true ->
                BooleanPath = case (fun(Target_N222768) -> (erlang:get({Target_N222768, '$class'})):contains(Target_N222768, "[") end)((erlang:get({This, '$class'})):p(This, 1)) of true -> (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 1)); false -> (erlang:get({This, '$class'})):p(This, 1) end,
                throw({'$return', ((((fun(Target_N222882) -> (erlang:get({Target_N222882, '$class'})):has(Target_N222882, AnyType, BooleanPath) end)(erlang:get({This, variables})) andalso (erlang:get({true, '$class'})):equals(true, (fun(Target_N222945) -> (erlang:get({Target_N222945, '$class'})):get(Target_N222945, AnyType, BooleanPath) end)(erlang:get({This, variables}))))) =:= (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))}); false ->
            case lists:member(Switch_N217851, ["ObjectVariableAsBoolean"]) of true ->
                throw({'$return', ((erlang:get({true, '$class'})):equals(true, (fun(Target_N223074) -> (erlang:get({Target_N223074, '$class'})):get(Target_N223074, AnyType, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables}))) =:= (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))}); false ->
            case lists:member(Switch_N217851, ["TextInput::TextInputObject::IsInputSubmitted"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):isSubmitted(This, Layer)}); false ->
            case lists:member(Switch_N217851, ["TextInput::TextInputObject::Focused"]) of true ->
                throw({'$return', (fun(Target_N223224) -> (erlang:get({Target_N223224, '$class'})):hasFocus(Target_N223224) end)((fun(Target_N223231) -> (erlang:get({Target_N223231, '$class'})):getAnimationBehavior(Target_N223231) end)((erlang:get({Layer, '$class'})):getDimensionalBehavior(Layer)))}); false ->
            case lists:member(Switch_N217851, ["CompareObjectText", "TextInput::TextInputObject::Text"]) of true ->
                throw({'$return', 'GDInstructionOperands':compare((fun(Target_N223306) -> (erlang:get({Target_N223306, '$class'})):compareTo(Target_N223306, (erlang:get({This, '$class'})):s(This, 2)) end)((erlang:get({Layer, '$class'})):'Text'(Layer)), (erlang:get({This, '$class'})):p(This, 1), 0)}); false ->
            case lists:member(Switch_N217851, ["TextContainerCapability::TextContainerBehavior::Value"]) of true ->
                throw({'$return', 'GDInstructionOperands':compare((fun(Target_N223412) -> (erlang:get({Target_N223412, '$class'})):compareTo(Target_N223412, (erlang:get({This, '$class'})):s(This, 3)) end)((erlang:get({Layer, '$class'})):'Text'(Layer)), (erlang:get({This, '$class'})):p(This, 2), 0)}); false ->
            case lists:member(Switch_N217851, ["VarObjet"]) of true ->
                case ((fun(Target_N223505) -> (erlang:get({Target_N223505, '$class'})):contains(Target_N223505, ".Variable(") end)((erlang:get({This, '$class'})):p(This, 3)) orelse allbinary_java:instance_of((fun(Target_N223541) -> (erlang:get({Target_N223541, '$class'})):get(Target_N223541, AnyType, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables})), 'String')) of
                    true ->
                    throw({'$return', (erlang:get({This, '$class'})):matches(This, (erlang:get({This, '$class'})):numericVariable(This, AnyType, (erlang:get({This, '$class'})):p(This, 1)), 2)});
                    false -> ok
                end,
                ObjectNumber = (fun(Target_N223707) -> (erlang:get({Target_N223707, '$class'})):get(Target_N223707, AnyType, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables})),
                throw({'$return', (erlang:get({This, '$class'})):matches(This, case allbinary_java:instance_of(ObjectNumber, 'Number') of true -> (erlang:get({(ObjectNumber), '$class'})):doubleValue((ObjectNumber)); false -> 0 end, 2)}); false ->
            case lists:member(Switch_N217851, ["NumberObjectVariable"]) of true ->
                ObjectNumber = (fun(Target_N223707) -> (erlang:get({Target_N223707, '$class'})):get(Target_N223707, AnyType, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables})),
                throw({'$return', (erlang:get({This, '$class'})):matches(This, case allbinary_java:instance_of(ObjectNumber, 'Number') of true -> (erlang:get({(ObjectNumber), '$class'})):doubleValue((ObjectNumber)); false -> 0 end, 2)}); false ->
            case lists:member(Switch_N217851, ["StringObjectVariable"]) of true ->
                Value = case (fun(Target_N223890) -> (erlang:get({Target_N223890, '$class'})):has(Target_N223890, AnyType, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables})) of true -> (fun(Target_N223942) -> (erlang:get({Target_N223942, '$class'})):toString(Target_N223942) end)((fun(Target_N223949) -> (erlang:get({Target_N223949, '$class'})):get(Target_N223949, AnyType, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables}))); false -> "" end,
                throw({'$return', 'GDInstructionOperands':compare((erlang:get({Value, '$class'})):compareTo(Value, (erlang:get({This, '$class'})):s(This, 3)), (erlang:get({This, '$class'})):p(This, 2), 0)}); false ->
            case lists:member(Switch_N217851, ["IsEffectEnabled"]) of true ->
                Effect = (erlang:get({This, '$class'})):s(This, 1),
                throw({'$return', ((erlang:get({AnyType, '$class'})):hasEffect(AnyType, Effect) andalso (not ("false" =:= (fun(Target_N224216) -> (erlang:get({Target_N224216, '$class'})):get(Target_N224216, Effect) end)((fun(Target_N224223) -> (erlang:get({Target_N224223, '$class'})):effects(Target_N224223, Layer) end)(erlang:get({This, state}))))))}); false ->
            case lists:member(Switch_N217851, ["Checkbox::Checkbox::IsChecked"]) of true ->
                throw({'$return', (fun(Target_N224289) -> (erlang:get({Target_N224289, '$class'})):checked(Target_N224289) end)((erlang:get({Layer, '$class'})):control(Layer))}); false ->
            case lists:member(Switch_N217851, ["PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged"]) of true ->
                throw({'$return', ((fun(Target_N224337) -> (erlang:get({Target_N224337, '$class'})):enabled(Target_N224337, Layer, "PanelSpriteSlider") end)(erlang:get({This, state})) andalso (fun(Target_N224371) -> (erlang:get({Target_N224371, '$class'})):pressing(Target_N224371, Layer) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N217851, ["LevelSelector::LevelSelector::IsAnyLevelChosen"]) of true ->
                throw({'$return', (erlang:get({erlang:get({Layer, selector}), chosen}) > 0)}); false ->
            case lists:member(Switch_N217851, ["TopDownMovementBehavior::XVelocity"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N224487) -> (erlang:get({Target_N224487, '$class'})):velocity(Target_N224487, Layer, true) end)(erlang:get({erlang:get({This, state}), topDown})), 2)}); false ->
            case lists:member(Switch_N217851, ["TopDownMovementBehavior::YVelocity"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, (fun(Target_N224567) -> (erlang:get({Target_N224567, '$class'})):velocity(Target_N224567, Layer, false) end)(erlang:get({erlang:get({This, state}), topDown})), 2)}); false ->
            case lists:member(Switch_N217851, ["Visible"]) of true ->
                throw({'$return', (erlang:get({Layer, '$class'})):isVisible(Layer)}); false ->
            case lists:member(Switch_N217851, ["Invisible"]) of true ->
                throw({'$return', (not (erlang:get({Layer, '$class'})):isVisible(Layer))}); false ->
            case lists:member(Switch_N217851, ["Arret"]) of true ->
                throw({'$return', ((((fun(Target_N224724) -> (erlang:get({Target_N224724, '$class'})):getUnscaled(Target_N224724) end)((fun(Target_N224731) -> (erlang:get({Target_N224731, '$class'})):getVelocityXBasicDecimalP(Target_N224731) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))) =:= 0) andalso ((fun(Target_N224765) -> (erlang:get({Target_N224765, '$class'})):getUnscaled(Target_N224765) end)((fun(Target_N224772) -> (erlang:get({Target_N224772, '$class'})):getVelocityYBasicDecimalP(Target_N224772) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))) =:= 0)) andalso ((fun(Target_N224807) -> (erlang:get({Target_N224807, '$class'})):getUnscaled(Target_N224807) end)((fun(Target_N224814) -> (erlang:get({Target_N224814, '$class'})):getVelocityZBasicDecimalP(Target_N224814) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))) =:= 0))}); false ->
            case lists:member(Switch_N217851, ["Animation"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, erlang:get({AnyType, animation}), 1)}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::CanJump"]) of true ->
                throw({'$return', (fun(Target_N224919) -> (erlang:get({Target_N224919, '$class'})):canJump(Target_N224919, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::IsJumping"]) of true ->
                throw({'$return', (fun(Target_N224977) -> (erlang:get({Target_N224977, '$class'})):jumping(Target_N224977, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["Turret::Turret::IsMoving"]) of true ->
                throw({'$return', (fun(Target_N225035) -> (erlang:get({Target_N225035, '$class'})):moving(Target_N225035) end)((fun(Target_N225042) -> (erlang:get({Target_N225042, '$class'})):turret(Target_N225042, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({Layer, gdObject})))}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::IsMoving"]) of true ->
                throw({'$return', (fun(Target_N225108) -> (erlang:get({Target_N225108, '$class'})):moving(Target_N225108, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle"]) of true ->
                throw({'$return', (fun(Target_N225166) -> (erlang:get({Target_N225166, '$class'})):movingEvenALittle(Target_N225166, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::IsFalling"]) of true ->
                throw({'$return', (fun(Target_N225224) -> (erlang:get({Target_N225224, '$class'})):falling(Target_N225224, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::IsOnLadder"]) of true ->
                throw({'$return', (fun(Target_N225282) -> (erlang:get({Target_N225282, '$class'})):onLadder(Target_N225282, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["PlatformBehavior::IsOnFloor"]) of true ->
                throw({'$return', (fun(Target_N225340) -> (erlang:get({Target_N225340, '$class'})):grounded(Target_N225340, Layer) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["PanelSpriteButton::PanelSpriteButton::IsClicked", "ButtonStates::ButtonFSM::IsClicked"]) of true ->
                throw({'$return', (fun(Target_N225411) -> (erlang:get({Target_N225411, '$class'})):clicked(Target_N225411, Layer) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["ObjectTimerPaused"]) of true ->
                throw({'$return', (fun(Target_N225461) -> (erlang:get({Target_N225461, '$class'})):objectTimerPaused(Target_N225461, Layer, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["ObjectTimer"]) of true ->
                throw({'$return', (fun(Target_N225529) -> (erlang:get({Target_N225529, '$class'})):objectTimerReached(Target_N225529, Layer, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["ButtonStates::ButtonFSM::IsHovered"]) of true ->
                throw({'$return', (fun(Target_N225615) -> (erlang:get({Target_N225615, '$class'})):hovered(Target_N225615, Layer, (fun(Target_N225643) -> (erlang:get({Target_N225643, '$class'})):'MouseX'(Target_N225643) end)(erlang:get({This, util})), (fun(Target_N225662) -> (erlang:get({Target_N225662, '$class'})):'MouseY'(Target_N225662) end)(erlang:get({This, util}))) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["PanelSpriteButton::PanelSpriteButton::IsPressed", "ButtonStates::ButtonFSM::IsPressed"]) of true ->
                throw({'$return', (fun(Target_N225716) -> (erlang:get({Target_N225716, '$class'})):pressing(Target_N225716, Layer) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["FlippableCapability::FlippableBehavior::FlippedX"]) of true ->
                throw({'$return', (erlang:get({AnyType, scaleX}) < 0)}); false ->
            case lists:member(Switch_N217851, ["FlippableCapability::FlippableBehavior::FlippedY"]) of true ->
                throw({'$return', (erlang:get({AnyType, scaleY}) < 0)}); false ->
            case lists:member(Switch_N217851, ["HasNoForces"]) of true ->
                throw({'$return', ((((fun(Target_N225868) -> (erlang:get({Target_N225868, '$class'})):speed(Target_N225868, Layer) end)(erlang:get({erlang:get({This, state}), eventForces})) =:= 0) andalso ((erlang:get({Layer, '$class'})):isMovingX(Layer) =:= 0)) andalso ((erlang:get({Layer, '$class'})):isMovingY(Layer) =:= 0))}); false ->
            case lists:member(Switch_N217851, ["DraggableBehavior::Dragged"]) of true ->
                throw({'$return', (fun(Target_N225983) -> (erlang:get({Target_N225983, '$class'})):dragging(Target_N225983, Layer, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["CancellableDraggable::CancellableDraggable::DraggingIsCancelled"]) of true ->
                throw({'$return', (fun(Target_N226051) -> (erlang:get({Target_N226051, '$class'})):dragCancelled(Target_N226051, Layer) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["DraggableBehavior::Dropped"]) of true ->
                throw({'$return', (fun(Target_N226101) -> (erlang:get({Target_N226101, '$class'})):dropped(Target_N226101, Layer) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["Physics2::IsStatic"]) of true ->
                throw({'$return', (fun(Target_N226151) -> (erlang:get({Target_N226151, '$class'})):stationary(Target_N226151, Layer) end)((fun(Target_N226158) -> (erlang:get({Target_N226158, '$class'})):physics(Target_N226158) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N217851, ["Physics2::LinearVelocityLength"]) of true ->
                throw({'$return', (erlang:get({This, '$class'})):matches(This, allbinary_java:math_hypot((fun(Target_N226238) -> (erlang:get({Target_N226238, '$class'})):velocity(Target_N226238, Layer, true) end)((fun(Target_N226245) -> (erlang:get({Target_N226245, '$class'})):physics(Target_N226245) end)(erlang:get({This, state}))), (fun(Target_N226280) -> (erlang:get({Target_N226280, '$class'})):velocity(Target_N226280, Layer, false) end)((fun(Target_N226287) -> (erlang:get({Target_N226287, '$class'})):physics(Target_N226287) end)(erlang:get({This, state})))), 2)}); false ->
            case lists:member(Switch_N217851, ["Physics2::CollisionStarted", "Physics2::Collision"]) of true ->
                Colliders = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Colliders),
                throw({'$return', (fun(Target_N226466) -> (erlang:get({Target_N226466, '$class'})):touching(Target_N226466, Layer, Colliders, ("Physics2::CollisionStarted" =:= erlang:get({This, 'type_pGDInstruction'}))) end)((fun(Target_N226473) -> (erlang:get({Target_N226473, '$class'})):physics(Target_N226473) end)(erlang:get({This, state})))}); false ->
            case lists:member(Switch_N217851, ["CollisionPoint"]) of true ->
                throw({'$return', (fun(Target_N226558) -> (erlang:get({Target_N226558, '$class'})):contains(Target_N226558, Layer, trunc(erlang:round(((erlang:get({This, '$class'})):n(This, 1) + (erlang:get({This, 'originX_pGDInstruction'}) * erlang:abs(allbinary_java:handout({AnyType, scaleX})))))), trunc(erlang:round(((erlang:get({This, '$class'})):n(This, 2) + (erlang:get({This, 'originY_pGDInstruction'}) * erlang:abs(allbinary_java:handout({AnyType, scaleY}))))))) end)(erlang:get({erlang:get({This, state}), platforms}))}); false ->
            case lists:member(Switch_N217851, ["SpineObject::SpineObject::Animation"]) of true ->
                throw({'$return', 'GDInstructionOperands':compare(allbinary_java:handout({AnyType, animationMixingDuration}), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):n(This, 2))}); false ->
            case lists:member(Switch_N217851, ["AnimatableCapability::AnimatableBehavior::Name"]) of true ->
                throw({'$return', 'GDInstructionOperands':compare((fun(Target_N226934) -> (erlang:get({Target_N226934, '$class'})):compareTo(Target_N226934, (erlang:get({This, '$class'})):s(This, 3)) end)((erlang:get({AnyType, '$class'})):getAnimationFromIndex(AnyType, erlang:get({AnyType, animation}))), (erlang:get({This, '$class'})):p(This, 2), 0)}); false ->
            case lists:member(Switch_N217851, ["AnimationName"]) of true ->
                throw({'$return', (fun(Target_N227042) -> (erlang:get({Target_N227042, '$class'})):equals(Target_N227042, (erlang:get({AnyType, '$class'})):getAnimationFromIndex(AnyType, erlang:get({AnyType, animation}))) end)((erlang:get({This, '$class'})):s(This, 1))}); false ->
            case lists:member(Switch_N217851, ["SourisSurObjet", "IsCursorOnObject"]) of true ->
                throw({'$return', (fun(Target_N227139) -> (erlang:get({Target_N227139, '$class'})):hovered(Target_N227139, Layer, (fun(Target_N227167) -> (erlang:get({Target_N227167, '$class'})):'MouseX'(Target_N227167) end)(erlang:get({This, util})), (fun(Target_N227186) -> (erlang:get({Target_N227186, '$class'})):'MouseY'(Target_N227186) end)(erlang:get({This, util}))) end)(erlang:get({This, state}))}); false ->
            case lists:member(Switch_N217851, ["AnimatableCapability::AnimatableBehavior::HasAnimationEnded"]) of true ->
                throw({'$return', ((erlang:get({Layer, '$class'})):singleFrameEnded(Layer) orelse (erlang:get({Layer, '$class'})):hasAnimationEnded(Layer))}); false ->
            case lists:member(Switch_N217851, ["AnimationEnded", "AnimationEnded2"]) of true ->
                throw({'$return', (erlang:get({Layer, '$class'})):hasAnimationEnded(Layer)}); false ->
            case lists:member(Switch_N217851, ["AngleOfDisplacement", "IsTotalForceAngleAround"]) of true ->
                Vx = (fun(Target_N227361) -> (erlang:get({Target_N227361, '$class'})):getUnscaled(Target_N227361) end)((fun(Target_N227368) -> (erlang:get({Target_N227368, '$class'})):getVelocityXBasicDecimalP(Target_N227368) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))),
                Vy = (fun(Target_N227423) -> (erlang:get({Target_N227423, '$class'})):getUnscaled(Target_N227423) end)((fun(Target_N227430) -> (erlang:get({Target_N227430, '$class'})):getVelocityYBasicDecimalP(Target_N227430) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))),
                Angle = case ((fun(Target_N227492) -> (erlang:get({Target_N227492, '$class'})):speed(Target_N227492, Layer) end)(erlang:get({erlang:get({This, state}), eventForces})) > 0) of true -> (fun(Target_N227589) -> (erlang:get({Target_N227589, '$class'})):angle(Target_N227589, Layer) end)(erlang:get({erlang:get({This, state}), eventForces})); false -> ((math:atan2(Vy, Vx)) * 180 / math:pi()) end,
                case ("AngleOfDisplacement" =:= erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    throw({'$return', (erlang:abs(((erlang:get({This, '$class'})):n(This, 1) - (case (Angle < 0.0) of true -> (Angle + 360.0); false -> Angle end))) < ((erlang:get({This, '$class'})):n(This, 2) / 2.0))});
                    false -> ok
                end,
                throw({'$return', 'GDInstruction':around(Angle, (erlang:get({This, '$class'})):n(This, 1), (erlang:get({This, '$class'})):n(This, 2))}); false ->
            begin
                throw({'$return', (erlang:get({This, '$class'})):matches(This, 'GDInstructionOperands':property(AnyType, erlang:get({This, 'type_pGDInstruction'})), 1)}) end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N211099'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

around(Angle, Target, Tolerance) when is_number(Angle), is_number(Target), is_number(Tolerance) ->
        (erlang:abs(allbinary_java:math_IEEEremainder((Angle - Target), 360)) =< Tolerance);
around(Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':around(Argument1, Argument2, Argument3).

% throws Exception
centerPosition(This, Position, Size, Op) when is_integer(Position), is_integer(Size), is_integer(Op) ->
        try
        Center = (float(Position) + (float(Size) * 0.5)),
        Value = (erlang:get({This, '$class'})):n(This, ((allbinary_java:string_concat([Op, 1]) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        begin
            Switch_N228303 = (erlang:get({This, '$class'})):p(This, Op),
            case lists:member(Switch_N228303, ["+"]) of true ->
                throw({'$return', (((Position + allbinary_java:d2i(Value)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)}); false ->
            case lists:member(Switch_N228303, ["-"]) of true ->
                throw({'$return', (((Position - allbinary_java:d2i(Value)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)}); false ->
            case lists:member(Switch_N228303, ["*"]) of true ->
                throw({'$return', allbinary_java:d2i((((Center * Value) - (float(Size) * 0.5))))}); false ->
            case lists:member(Switch_N228303, ["/"]) of true ->
                throw({'$return', case (Value == 0.0) of true -> Position; false -> allbinary_java:d2i((((Center / Value) - (float(Size) * 0.5)))) end}); false ->
            begin
                throw({'$return', allbinary_java:d2i(((Value - (float(Size) * 0.5))))}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
centerPosition(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':centerPosition(This, Argument1, Argument2, Argument3).

% throws Exception
reflect(This, Factory) ->
        try
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 5), erlang:get({This, selection})),
        case (fun(Target_N228814) -> (erlang:get({Target_N228814, '$class'})):isEmpty(Target_N228814) end)(erlang:get({This, selection})) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        Surface = (fun(Target_N228867) -> (erlang:get({Target_N228867, '$class'})):getYP(Target_N228867) end)((fun(Target_N228874) -> (erlang:get({Target_N228874, '$class'})):get(Target_N228874, 0) end)(erlang:get({This, selection}))),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), erlang:get({This, selection})),
        erlang:put({This, selected}, 0),
        (fun Loop() -> case (erlang:get({This, selected}) < (fun(Target_N230060) -> (erlang:get({Target_N230060, '$class'})):size(Target_N230060) end)(erlang:get({This, selection}))) of true ->
            try
            Source = (fun(Target_N228986) -> (erlang:get({Target_N228986, '$class'})):get(Target_N228986, allbinary_java:handout({This, selected})) end)(erlang:get({This, selection})),
            case (erlang:get({Source, '$class'})):isDestroyed(Source) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (not (fun(Target_N229072) -> (erlang:get({Target_N229072, '$class'})):containsKey(Target_N229072, Source) end)(erlang:get({erlang:get({This, state}), reflections}))) of
                true ->
                (fun(Target_N229119) -> (erlang:get({Target_N229119, '$class'})):put(Target_N229119, Source, 'HashMap':new()) end)(erlang:get({erlang:get({This, state}), reflections}));
                false -> ok
            end,
            Copies = (fun(Target_N229193) -> (erlang:get({Target_N229193, '$class'})):get(Target_N229193, Source) end)(erlang:get({erlang:get({This, state}), reflections})),
            Target = (erlang:get({This, '$class'})):p(This, 1),
            X = (erlang:get({Source, '$class'})):getXP(Source),
            Y = ((((((2 * Surface) + 16#80000000) band 16#FFFFFFFF - 16#80000000) - (erlang:get({Source, '$class'})):getYP(Source)) - erlang:get({erlang:get({Source, gdObject}), height})) + allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3))),
            case ((not (erlang:get({Copies, '$class'})):containsKey(Copies, Target)) orelse (fun(Target_N229531) -> (erlang:get({Target_N229531, '$class'})):isDestroyed(Target_N229531) end)((erlang:get({Copies, '$class'})):get(Copies, Target))) of
                true ->
                (erlang:get({Copies, '$class'})):put(Copies, Target, (erlang:get({Factory, '$class'})):create(Factory, erlang:get({This, state}), X, Y, (erlang:get({This, '$class'})):s(This, 7)));
                false -> ok
            end,
            Mirror = (erlang:get({Copies, '$class'})):get(Copies, Target),
            case (("yes" =:= (erlang:get({This, '$class'})):p(This, 8)) orelse ("true" =:= (erlang:get({This, '$class'})):p(This, 8))) of
                true ->
                (erlang:get({Mirror, '$class'})):setDestroyed(Mirror, true),
                (erlang:get({Copies, '$class'})):remove(Copies, Target),
                throw('$continue');
                false -> ok
            end,
            (erlang:get({Mirror, '$class'})):setVisible(Mirror, ((erlang:get({Source, '$class'})):isVisible(Source) andalso (Y >= ((erlang:get({Source, '$class'})):getYP(Source) + (erlang:get({This, '$class'})):n(This, 9))))),
            (erlang:get({Mirror, '$class'})):reflect(Mirror, Source, X, Y, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)))
            catch throw:'$continue' -> ok end,
            allbinary_java:rput({This, selected}, erlang:get({This, selected}) + 1),
            Loop();
        false -> ok end end)(),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
bounce(This, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N230187'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N230187'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N230187', shift}, {local, ?MODULE, 'N230187', horizontal}, {local, ?MODULE, 'N230187', sign}, {local, ?MODULE, 'N230187', value}, {local, ?MODULE, 'N230187', value}, {local, ?MODULE, 'N230187', contact}, {local, ?MODULE, 'N230187', horizontal}, {local, ?MODULE, 'N230187', sign}, {local, ?MODULE, 'N230187', value}, {local, ?MODULE, 'N230187', sign}, {local, ?MODULE, 'N230187', value}]] end,
        try
        Obstacles = 'ArrayList':new(),
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Obstacles),
        try lists:foreach(fun(Obstacle) ->
            try
            case ((Obstacle =:= Layer) orelse (erlang:get({Obstacle, '$class'})):isDestroyed(Obstacle)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case (erlang:get({Obstacle, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
                true ->
                erlang:put({local, ?MODULE, 'N230187', shift}, array:new(2, {default, 0.0})),
                case (not begin OutArrayCall_N230468 = 'GDInstruction':fieldContact(erlang:get({Obstacle, field}), Layer, allbinary_java:handout({local, ?MODULE, 'N230187', shift})), allbinary_java:out_array_back({local, ?MODULE, 'N230187', shift}, erlang:get({local, ?MODULE, 'N174520', displacement})), OutArrayCall_N230468 end) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N230187', horizontal}, (array:get(0, erlang:get({local, ?MODULE, 'N230187', shift})) /= 0.0)),
                erlang:put({local, ?MODULE, 'N230187', sign}, case ((case erlang:get({local, ?MODULE, 'N230187', horizontal}) of true -> array:get(0, erlang:get({local, ?MODULE, 'N230187', shift})); false -> array:get(1, erlang:get({local, ?MODULE, 'N230187', shift})) end) < 0.0) of true -> (-1); false -> 1 end),
                case erlang:get({local, ?MODULE, 'N230187', horizontal}) of
                    true ->
                    erlang:put({local, ?MODULE, 'N230187', value}, (fun(Target_N230880) -> (erlang:get({Target_N230880, '$class'})):getUnscaled(Target_N230880) end)((fun(Target_N230887) -> (erlang:get({Target_N230887, '$class'})):getVelocityXBasicDecimalP(Target_N230887) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer)))),
                    (fun(Target_N230927) -> (erlang:get({Target_N230927, '$class'})):setint(Target_N230927, (((erlang:get({local, ?MODULE, 'N230187', sign}) * trunc(erlang:abs(erlang:get({local, ?MODULE, 'N230187', value})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)((fun(Target_N230934) -> (erlang:get({Target_N230934, '$class'})):getVelocityXBasicDecimalP(Target_N230934) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer)));
                    false ->
                    erlang:put({local, ?MODULE, 'N230187', value}, (fun(Target_N230724) -> (erlang:get({Target_N230724, '$class'})):getUnscaled(Target_N230724) end)((fun(Target_N230731) -> (erlang:get({Target_N230731, '$class'})):getVelocityYBasicDecimalP(Target_N230731) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer)))),
                    (fun(Target_N230771) -> (erlang:get({Target_N230771, '$class'})):setint(Target_N230771, (((erlang:get({local, ?MODULE, 'N230187', sign}) * trunc(erlang:abs(erlang:get({local, ?MODULE, 'N230187', value})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)((fun(Target_N230778) -> (erlang:get({Target_N230778, '$class'})):getVelocityYBasicDecimalP(Target_N230778) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer)))
                end,
                (fun(Target_N231017) -> (erlang:get({Target_N231017, '$class'})):reflect(Target_N231017, Layer, erlang:get({local, ?MODULE, 'N230187', horizontal}), erlang:get({local, ?MODULE, 'N230187', sign})) end)(erlang:get({erlang:get({This, state}), eventForces})),
                (erlang:get({Layer, '$class'})):setPosition(Layer, ((erlang:get({Layer, '$class'})):getXP(Layer) + allbinary_java:d2i(array:get(0, erlang:get({local, ?MODULE, 'N230187', shift})))), ((erlang:get({Layer, '$class'})):getYP(Layer) + allbinary_java:d2i(array:get(1, erlang:get({local, ?MODULE, 'N230187', shift})))), (erlang:get({Layer, '$class'})):getZP(Layer)),
                allbinary_java:took({erlang:get({Layer, gdObject}), forceAngle}, (erlang:get({Layer, '$class'})):linearVelocityAngle(Layer)),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                throw('$break');
                false -> ok
            end,
            case (((erlang:get({erlang:get({Obstacle, gdObject}), orbitSurface}) andalso ((fun(Target_N231326) -> (erlang:get({Target_N231326, '$class'})):'Angle'(Target_N231326) end)(erlang:get({Layer, gdObject})) =:= 0)) andalso ((fun(Target_N231360) -> (erlang:get({Target_N231360, '$class'})):speed(Target_N231360, Layer) end)(erlang:get({erlang:get({This, state}), eventForces})) > 0)) andalso (erlang:get({This, 'type_pGDInstruction'}) =:= "Bounce::Bounce::BounceOff")) of
                true ->
                erlang:put({local, ?MODULE, 'N230187', contact}, array:new(3, {default, 0.0})),
                case (not begin OutArrayCall_N231497 = 'GDInstruction':orbitContact(allbinary_java:handout({Obstacle, gdObject}), allbinary_java:handout({Layer, gdObject}), allbinary_java:handout({local, ?MODULE, 'N230187', contact})), allbinary_java:out_array_back({local, ?MODULE, 'N230187', contact}, erlang:get({local, ?MODULE, 'N172801', contact})), OutArrayCall_N231497 end) of
                    true ->
                    throw('$continue');
                    false -> ok
                end,
                (fun(Target_N231571) -> (erlang:get({Target_N231571, '$class'})):reflectNormal(Target_N231571, Layer, array:get(0, erlang:get({local, ?MODULE, 'N230187', contact})), array:get(1, erlang:get({local, ?MODULE, 'N230187', contact}))) end)(erlang:get({erlang:get({This, state}), eventForces})),
                (erlang:get({Layer, '$class'})):setPosition(Layer, ((erlang:get({Layer, '$class'})):getXP(Layer) + trunc(erlang:round((array:get(0, erlang:get({local, ?MODULE, 'N230187', contact})) * array:get(2, erlang:get({local, ?MODULE, 'N230187', contact})))))), ((erlang:get({Layer, '$class'})):getYP(Layer) + trunc(erlang:round((array:get(1, erlang:get({local, ?MODULE, 'N230187', contact})) * array:get(2, erlang:get({local, ?MODULE, 'N230187', contact})))))), (erlang:get({Layer, '$class'})):getZP(Layer)),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                throw('$break');
                false -> ok
            end,
            Dx = (erlang:min((erlang:get({Layer, '$class'})):getX2(Layer), (erlang:get({Obstacle, '$class'})):getX2(Obstacle)) - erlang:max((erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Obstacle, '$class'})):getXP(Obstacle))),
            Dy = (erlang:min((erlang:get({Layer, '$class'})):getY2(Layer), (erlang:get({Obstacle, '$class'})):getY2(Obstacle)) - erlang:max((erlang:get({Layer, '$class'})):getYP(Layer), (erlang:get({Obstacle, '$class'})):getYP(Obstacle))),
            case ((Dx < 0) orelse (Dy < 0)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N230187', horizontal}, (lists:suffix("Horizontally", erlang:get({This, 'type_pGDInstruction'})) orelse (((not lists:suffix("Vertically", erlang:get({This, 'type_pGDInstruction'}))) andalso (Dx < Dy))))),
            X = (erlang:get({Layer, '$class'})):getXP(Layer),
            Y = (erlang:get({Layer, '$class'})):getYP(Layer),
            case erlang:get({local, ?MODULE, 'N230187', horizontal}) of
                true ->
                erlang:put({local, ?MODULE, 'N230187', sign}, case ((X + (erlang:get({Layer, '$class'})):getX2(Layer)) < ((erlang:get({Obstacle, '$class'})):getXP(Obstacle) + (erlang:get({Obstacle, '$class'})):getX2(Obstacle))) of true -> (-1); false -> 1 end),
                erlang:put({local, ?MODULE, 'N230187', value}, (fun(Target_N232999) -> (erlang:get({Target_N232999, '$class'})):getUnscaled(Target_N232999) end)((fun(Target_N233006) -> (erlang:get({Target_N233006, '$class'})):getVelocityXBasicDecimalP(Target_N233006) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer)))),
                (fun(Target_N233046) -> (erlang:get({Target_N233046, '$class'})):setint(Target_N233046, (((erlang:get({local, ?MODULE, 'N230187', sign}) * trunc(erlang:abs(erlang:get({local, ?MODULE, 'N230187', value})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)((fun(Target_N233053) -> (erlang:get({Target_N233053, '$class'})):getVelocityXBasicDecimalP(Target_N233053) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))),
                (fun(Target_N233133) -> (erlang:get({Target_N233133, '$class'})):reflect(Target_N233133, Layer, true, erlang:get({local, ?MODULE, 'N230187', sign})) end)(erlang:get({erlang:get({This, state}), eventForces})),
                (erlang:get({Layer, '$class'})):setPosition(Layer, (((X + (erlang:get({local, ?MODULE, 'N230187', sign}) * ((Dx + 1)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Y, (erlang:get({Layer, '$class'})):getZP(Layer));
                false ->
                erlang:put({local, ?MODULE, 'N230187', sign}, case ((Y + (erlang:get({Layer, '$class'})):getY2(Layer)) < ((erlang:get({Obstacle, '$class'})):getYP(Obstacle) + (erlang:get({Obstacle, '$class'})):getY2(Obstacle))) of true -> (-1); false -> 1 end),
                erlang:put({local, ?MODULE, 'N230187', value}, (fun(Target_N232577) -> (erlang:get({Target_N232577, '$class'})):getUnscaled(Target_N232577) end)((fun(Target_N232584) -> (erlang:get({Target_N232584, '$class'})):getVelocityYBasicDecimalP(Target_N232584) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer)))),
                (fun(Target_N232624) -> (erlang:get({Target_N232624, '$class'})):setint(Target_N232624, (((erlang:get({local, ?MODULE, 'N230187', sign}) * trunc(erlang:abs(erlang:get({local, ?MODULE, 'N230187', value})))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)((fun(Target_N232631) -> (erlang:get({Target_N232631, '$class'})):getVelocityYBasicDecimalP(Target_N232631) end)((erlang:get({Layer, '$class'})):getVelocityProperties(Layer))),
                (fun(Target_N232711) -> (erlang:get({Target_N232711, '$class'})):reflect(Target_N232711, Layer, false, erlang:get({local, ?MODULE, 'N230187', sign})) end)(erlang:get({erlang:get({This, state}), eventForces})),
                (erlang:get({Layer, '$class'})):setPosition(Layer, X, (((Y + (erlang:get({local, ?MODULE, 'N230187', sign}) * ((Dy + 1)))) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (erlang:get({Layer, '$class'})):getZP(Layer))
            end,
            allbinary_java:took({erlang:get({Layer, gdObject}), forceAngle}, (erlang:get({Layer, '$class'})):linearVelocityAngle(Layer)),
            (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
            throw('$break')
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(Obstacles)) catch throw:'$break' -> ok end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N230187'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
speedValue(This, Current, Operator) when is_number(Current), is_integer(Operator) ->
        try
        Operand = (erlang:get({This, '$class'})):n(This, (((Operator + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        begin
            Switch_N233525 = (erlang:get({This, '$class'})):p(This, Operator),
            case lists:member(Switch_N233525, ["+"]) of true ->
                throw({'$return', (Current + Operand)}); false ->
            case lists:member(Switch_N233525, ["-"]) of true ->
                throw({'$return', (Current - Operand)}); false ->
            case lists:member(Switch_N233525, ["*"]) of true ->
                throw({'$return', (Current * Operand)}); false ->
            case lists:member(Switch_N233525, ["/"]) of true ->
                throw({'$return', case (Operand == 0.0) of true -> Current; false -> (Current / Operand) end}); false ->
            begin
                throw({'$return', Operand}) end end end end end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
speedValue(This, Argument1, Argument2) ->
    'GDInstructionOperands':speedValue(This, Argument1, Argument2).

% throws Exception
spawn(This, Index, Picked, Target) when is_integer(Index), (is_tuple(Picked) orelse Picked =:= undefined) ->
        OutWriterOld_N233906 = erlang:get({This, 'spawnTarget_pGDInstruction'}),
            erlang:put({This, 'spawnTarget_pGDInstruction'}, allbinary_java:rc_set(0, Target, erlang:get({This, 'spawnTarget_pGDInstruction'}))), allbinary_java:publish_array_update(OutWriterOld_N233906, erlang:get({This, 'spawnTarget_pGDInstruction'}), {This, 'spawnTarget_pGDInstruction'}),
        (erlang:get({This, '$class'})):execute(This, Index, Picked);
spawn(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':spawn(This, Argument1, Argument2, Argument3).

moveStackRange(Destination, Height, Source, Lower, Upper) when is_integer(Height), is_integer(Lower), is_integer(Upper) ->
        try
        First = erlang:max(0, Lower),
        Last = erlang:min(Upper, ((((erlang:get({Source, '$class'})):size(Source) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
        case (First > Last) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Position = case (Height < 0) of true -> erlang:max(0, ((((erlang:get({Destination, '$class'})):size(Destination) + Height) + 16#80000000) band 16#FFFFFFFF - 16#80000000)); false -> erlang:min(Height, (erlang:get({Destination, '$class'})):size(Destination)) end,
        Moved = 'ArrayList':new((erlang:get({Source, '$class'})):subList(Source, First, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        (fun(Target_N234519) -> (erlang:get({Target_N234519, '$class'})):clear(Target_N234519) end)((erlang:get({Source, '$class'})):subList(Source, First, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
        (erlang:get({Destination, '$class'})):addAll(Destination, erlang:min(Position, (erlang:get({Destination, '$class'})):size(Destination)), Moved)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
moveStackRange(Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'GDInstructionOperands':moveStackRange(Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
change(This, Layer) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N234796'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N234796'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N234796', x}, {local, ?MODULE, 'N234796', y}, {local, ?MODULE, 'N234796', opacity}, {local, ?MODULE, 'N234796', fields}, {local, ?MODULE, 'N234796', field}, {local, ?MODULE, 'N234796', fields}, {local, ?MODULE, 'N234796', field}, {local, ?MODULE, 'N234796', x}, {local, ?MODULE, 'N234796', y}, {local, ?MODULE, 'N234796', jointId}, {local, ?MODULE, 'N234796', x}, {local, ?MODULE, 'N234796', y}, {local, ?MODULE, 'N234796', nextAnimation}, {local, ?MODULE, 'N234796', destination}, {local, ?MODULE, 'N234796', result}, {local, ?MODULE, 'N234796', field}, {local, ?MODULE, 'N234796', updated}, {local, ?MODULE, 'N234796', hitArgs}, {local, ?MODULE, 'N234796', healthArgs}, {local, ?MODULE, 'N234796', radius}, {local, ?MODULE, 'N234796', bearing}, {local, ?MODULE, 'N234796', radius}, {local, ?MODULE, 'N234796', bearing}, {local, ?MODULE, 'N234796', speed}, {local, ?MODULE, 'N234796', destination}, {local, ?MODULE, 'N234796', speed}, {local, ?MODULE, 'N234796', opacity}, {local, ?MODULE, 'N234796', base}]] end,
        try
        try
        case ((erlang:get({Layer, strokeSurface}) =/= erlang:get(allbinary_java:static_key('GDStrokeSurface', 'EMPTY'))) andalso lists:prefix("PrimitiveDrawing::", erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            Surface = allbinary_java:handout({Layer, strokeSurface}),
            begin
                Switch_N234930 = erlang:get({This, 'type_pGDInstruction'}),
                case lists:member(Switch_N234930, ["PrimitiveDrawing::Drawer::ClearShapes"]) of true ->
                    (erlang:get({Surface, '$class'})):clear(Surface),
                    throw({'$return', ok}); false ->
                case lists:member(Switch_N234930, ["PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor"]) of true ->
                    (erlang:get({Surface, '$class'})):setColor(Surface, 'GDRichText':rgb((erlang:get({This, '$class'})):s(This, 1))),
                    throw({'$return', ok}); false ->
                case lists:member(Switch_N234930, ["PrimitiveDrawing::LineV2"]) of true ->
                    begin
                        erlang:put({local, ?MODULE, 'N234796', x}, (erlang:get({This, '$class'})):n(This, 3)),
                        erlang:put({local, ?MODULE, 'N234796', y}, (erlang:get({This, '$class'})):n(This, 4)),
                        Start = (((erlang:get({Surface, '$class'})):width(Surface) =:= 0) andalso ((fun(Target_N235243) -> (erlang:get({Target_N235243, '$class'})):pressNumber(Target_N235243) end)(erlang:get({This, state})) > 0)),
                        PriorX = case Start of true -> erlang:get({local, ?MODULE, 'N234796', x}); false -> (erlang:get({This, '$class'})):n(This, 1) end,
                        PriorY = case Start of true -> erlang:get({local, ?MODULE, 'N234796', y}); false -> (erlang:get({This, '$class'})):n(This, 2) end,
                        (erlang:get({Surface, '$class'})):stroke(Surface, (PriorX - (erlang:get({Layer, '$class'})):getXP(Layer)), (PriorY - (erlang:get({Layer, '$class'})):getYP(Layer)), (erlang:get({local, ?MODULE, 'N234796', x}) - (erlang:get({Layer, '$class'})):getXP(Layer)), (erlang:get({local, ?MODULE, 'N234796', y}) - (erlang:get({Layer, '$class'})):getYP(Layer)), (erlang:get({This, '$class'})):n(This, 5)),
                        throw({'$return', ok})
                    end; false ->
                case lists:member(Switch_N234930, ["PrimitiveDrawing::Circle"]) of true ->
                    CenterX = ((erlang:get({This, '$class'})):n(This, 1) - (erlang:get({Layer, '$class'})):getXP(Layer)),
                    CenterY = ((erlang:get({This, '$class'})):n(This, 2) - (erlang:get({Layer, '$class'})):getYP(Layer)),
                    (erlang:get({Surface, '$class'})):stroke(Surface, CenterX, CenterY, CenterX, CenterY, (2.0 * (erlang:get({This, '$class'})):n(This, 3))),
                    throw({'$return', ok}); false ->
                begin
                    ok end end end end end
            end;
            false -> ok
        end,
        case ((erlang:get({This, 'fieldCellWidth_pGDInstruction'}) > 0) andalso (erlang:get({Layer, field}) =:= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY')))) of
            true ->
            (erlang:get({Layer, '$class'})):initField(Layer, (fun(Target_N235930) -> (erlang:get({Target_N235930, '$class'})):'SceneWindowWidth'(Target_N235930) end)(erlang:get({This, util})), (fun(Target_N235949) -> (erlang:get({Target_N235949, '$class'})):'SceneWindowHeight'(Target_N235949) end)(erlang:get({This, util})), erlang:get({This, 'fieldCellWidth_pGDInstruction'}), erlang:get({This, 'fieldCellHeight_pGDInstruction'})),
            (fun(Target_N235996) -> (erlang:get({Target_N235996, '$class'})):setInterpolated(Target_N235996, true) end)(erlang:get({Layer, field})),
            (fun(Target_N236031) -> (erlang:get({Target_N236031, '$class'})):setFill(Target_N236031, 255, 255, 255, 255) end)(erlang:get({Layer, field}));
            false -> ok
        end,
        case lists:prefix("Flash::Flash", erlang:get({This, 'type_pGDInstruction'})) of
            true ->
            Kind = string:slice(erlang:get({This, 'type_pGDInstruction'}), 7, (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::")) - (7)),
            Flash = (fun(Target_N236216) -> (erlang:get({Target_N236216, '$class'})):flash(Target_N236216, Layer, (erlang:get({This, '$class'})):p(This, 1), Kind, 0.1) end)(erlang:get({This, state})),
            case lists:suffix("::Stop", erlang:get({This, 'type_pGDInstruction'})) of
                true ->
                (erlang:get({Flash, '$class'})):stop(Flash, Layer, erlang:get({This, state}));
                false ->
                case lists:suffix("::SetHalfPeriodTime", erlang:get({This, 'type_pGDInstruction'})) of
                true ->
                (erlang:get({Flash, '$class'})):period(Flash, (erlang:get({This, '$class'})):adjusted(This, (erlang:get({Flash, '$class'})):period(Flash), 2));
                false ->
                case lists:suffix("::Flash", erlang:get({This, 'type_pGDInstruction'})) of
                true ->
                erlang:put({local, ?MODULE, 'N234796', opacity}, (Kind =:= "FlashOpacity")),
                (erlang:get({Flash, '$class'})):start(Flash, Layer, erlang:get({This, state}), (erlang:get({This, '$class'})):n(This, case erlang:get({local, ?MODULE, 'N234796', opacity}) of true -> 3; false -> 2 end), case (Kind =:= "FlashColor") of true -> (fun(Target_N236560) -> (erlang:get({Target_N236560, '$class'})):createTint(Target_N236560, 'GDInstruction':tintColor((erlang:get({This, '$class'})):s(This, 3))) end)(erlang:get({This, util})); false -> allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor}) end, case erlang:get({local, ?MODULE, 'N234796', opacity}) of true -> (erlang:get({This, '$class'})):n(This, 4); false -> 0 end, case (Kind =:= "FlashEffect") of true -> (erlang:get({This, '$class'})):s(This, 3); false -> "" end);
                false -> ok
            end
            end
            end,
            throw({'$return', ok});
            false -> ok
        end,
        try begin
            Switch_N236830 = erlang:get({This, 'type_pGDInstruction'}),
            case lists:member(Switch_N236830, ["PlayingCard::PlayingCard::SetCardId"]) of true ->
                (erlang:get({This, '$class'})):setCardId(This, Layer, (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):n(This, 2)),
                ok; false ->
            case lists:member(Switch_N236830, ["GamepadTester::GamepadTester::SetPlayerId"]) of true ->
                PriorId = case (array:size(erlang:get({Layer, gamepadTester})) =:= 0) of true -> 1; false -> erlang:get({array:get(0, erlang:get({Layer, gamepadTester})), player}) end,
                PlayerId = allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, PriorId, 1)),
                erlang:put({Layer, gamepadTester}, array:from_list([allbinary_java:rc_slot('GDGamepadTester':new(erlang:get({This, state}), PlayerId, allbinary_java:handout({This, 'testerControls_pGDInstruction'}), erlang:get({This, 'testerWidth_pGDInstruction'}), erlang:get({This, 'testerHeight_pGDInstruction'}), erlang:get({This, 'testerSceneWidth_pGDInstruction'}), erlang:get({This, 'testerSceneHeight_pGDInstruction'})))])),
                (erlang:get({Layer, '$class'})):setTextGeometry(Layer, erlang:get({This, 'testerWidth_pGDInstruction'}), erlang:get({This, 'testerHeight_pGDInstruction'})),
                ok; false ->
            case lists:member(Switch_N236830, ["Player::PlayerBehavior::PutBomb"]) of true ->
                (erlang:get({This, '$class'})):putBomb(This, Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["Player::PlayerBehavior::AllowToWalkOnBomb"]) of true ->
                (erlang:get({This, '$class'})):bombContact(This, Layer, true),
                ok; false ->
            case lists:member(Switch_N236830, ["Player::PlayerBehavior::SeparateFromBomb"]) of true ->
                (erlang:get({This, '$class'})):bombContact(This, Layer, false),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectStack::ObjectStack::MoveInto"]) of true ->
                begin
                    Sources = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 3), Sources),
                    Height = allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)),
                    Lower = allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 5)),
                    Upper = allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 6)),
                    lists:foreach(fun(Source) ->
                        'GDInstruction':moveStackRange((fun(Target_N237758) -> (erlang:get({Target_N237758, '$class'})):stack(Target_N237758, Layer) end)(erlang:get({This, state})), Height, (fun(Target_N237796) -> (erlang:get({Target_N237796, '$class'})):stack(Target_N237796, Source) end)(erlang:get({This, state})), Lower, Upper)
                    end, allbinary_java:for_each_list(Sources)),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["ObjectStack::ObjectStack::AddOnTop"]) of true ->
                Additions = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Additions),
                case (erlang:get({This, 'newestStackMember_pGDInstruction'}) andalso ((erlang:get({Additions, '$class'})):size(Additions) > 1)) of
                    true ->
                    (fun(Target_N238062) -> (erlang:get({Target_N238062, '$class'})):clear(Target_N238062) end)((erlang:get({Additions, '$class'})):subList(Additions, 0, ((((erlang:get({Additions, '$class'})):size(Additions) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)));
                    false -> ok
                end,
                Stack = (fun(Target_N238140) -> (erlang:get({Target_N238140, '$class'})):stack(Target_N238140, Layer) end)(erlang:get({This, state})),
                lists:foreach(fun(Addition) ->
                    case (not (erlang:get({Stack, '$class'})):contains(Stack, Addition)) of
                        true ->
                        (erlang:get({Stack, '$class'})):add(Stack, Addition);
                        false -> ok
                    end
                end, allbinary_java:for_each_list(Additions)),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectStack::ObjectStack::Remove"]) of true ->
                Removals = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Removals),
                (fun(Target_N238445) -> (erlang:get({Target_N238445, '$class'})):removeAll(Target_N238445, Removals) end)((fun(Target_N238452) -> (erlang:get({Target_N238452, '$class'})):stack(Target_N238452, Layer) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectStack::ObjectStack::Clear"]) of true ->
                (fun(Target_N238517) -> (erlang:get({Target_N238517, '$class'})):clear(Target_N238517) end)((fun(Target_N238524) -> (erlang:get({Target_N238524, '$class'})):stack(Target_N238524, Layer) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectStack::ObjectStack::Shuffle"]) of true ->
                begin
                    Cards = (fun(Target_N238598) -> (erlang:get({Target_N238598, '$class'})):stack(Target_N238598, Layer) end)(erlang:get({This, state})),
                    lists:foreach(fun(I) ->
                        OtherIndex = trunc(((rand:uniform() * ((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))),
                        Card = (erlang:get({Cards, '$class'})):get(Cards, I),
                        (erlang:get({Cards, '$class'})):set(Cards, I, (erlang:get({Cards, '$class'})):get(Cards, OtherIndex)),
                        (erlang:get({Cards, '$class'})):set(Cards, OtherIndex, Card)
                    end, allbinary_java:seq(((((erlang:get({Cards, '$class'})):size(Cards) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), 0 + 1, -1)),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["ThreeDFlip::ThreeDFlip::Flip"]) of true ->
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleX}, (-erlang:get({erlang:get({Layer, gdObject}), scaleX}))),
                ok; false ->
            case lists:member(Switch_N236830, ["ThreeDFlip::ThreeDFlip::FlipToSecond"]) of true ->
                (fun(Target_N239093) -> (erlang:get({Target_N239093, '$class'})):flip(Target_N239093, Layer, (("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("true" =:= (erlang:get({This, '$class'})):p(This, 2)))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectSpawner::ObjectSpawner::SetSpawnerCapacity"]) of true ->
                Owner = (fun(Target_N239232) -> (erlang:get({Target_N239232, '$class'})):spawner(Target_N239232, Layer) end)(erlang:get({This, state})),
                allbinary_java:rput({Owner, capacity}, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, erlang:get({Owner, capacity}), 2))),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectSpawner::ObjectSpawner::SetSpawnPeriod"]) of true ->
                allbinary_java:took({(fun(Target_N239378) -> (erlang:get({Target_N239378, '$class'})):spawner(Target_N239378, Layer) end)(erlang:get({This, state})), period}, erlang:max(0, (erlang:get({This, '$class'})):n(This, 2))),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectSpawner::ObjectSpawner::SpawnObject"]) of true ->
                (fun(Target_N239474) -> (erlang:get({Target_N239474, '$class'})):spawn(Target_N239474, erlang:get({This, state}), Layer, array:get(0, erlang:get({This, 'spawnTarget_pGDInstruction'}))) end)((fun(Target_N239481) -> (erlang:get({Target_N239481, '$class'})):spawner(Target_N239481, Layer) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["FlipX"]) of true ->
                LegacyFlip = ((("yes" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 1))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true")),
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleX}, (erlang:abs(allbinary_java:handout({erlang:get({Layer, gdObject}), scaleX})) * (case LegacyFlip of true -> (-1); false -> 1 end))),
                ok; false ->
            case lists:member(Switch_N236830, ["FlippableCapability::FlippableBehavior::FlipX", "FlippableCapability::FlippableBehavior::FlipY"]) of true ->
                Flip = ((("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 2))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true")),
                case lists:suffix("FlipY", erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    allbinary_java:rput({erlang:get({Layer, gdObject}), scaleY}, (erlang:abs(allbinary_java:handout({erlang:get({Layer, gdObject}), scaleY})) * (case Flip of true -> (-1); false -> 1 end)));
                    false ->
                    allbinary_java:rput({erlang:get({Layer, gdObject}), scaleX}, (erlang:abs(allbinary_java:handout({erlang:get({Layer, gdObject}), scaleX})) * (case Flip of true -> (-1); false -> 1 end)))
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::ClearField"]) of true ->
                (fun(Target_N240287) -> (erlang:get({Target_N240287, '$class'})):clear(Target_N240287) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::SetCellWidth"]) of true ->
                (fun(Target_N240334) -> (erlang:get({Target_N240334, '$class'})):setCellSize(Target_N240334, (erlang:get({This, '$class'})):n(This, 2), (fun(Target_N240377) -> (erlang:get({Target_N240377, '$class'})):cellHeight(Target_N240377) end)(erlang:get({Layer, field}))) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::SetCellHeight"]) of true ->
                (fun(Target_N240426) -> (erlang:get({Target_N240426, '$class'})):setCellSize(Target_N240426, (fun(Target_N240451) -> (erlang:get({Target_N240451, '$class'})):cellWidth(Target_N240451) end)(erlang:get({Layer, field})), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::SetFillOutside"]) of true ->
                (fun(Target_N240518) -> (erlang:get({Target_N240518, '$class'})):setFillOutside(Target_N240518, (erlang:get({This, '$class'})):copySetting(This, 2)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::SetThreshold"]) of true ->
                (fun(Target_N240586) -> (erlang:get({Target_N240586, '$class'})):setThreshold(Target_N240586, (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::MergeField"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N234796', fields}, 'ArrayList':new()),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), erlang:get({local, ?MODULE, 'N234796', fields})),
                    Operation = (erlang:get({This, '$class'})):s(This, 4),
                    lists:foreach(fun(Item_N240811) -> erlang:put({local, ?MODULE, 'N234796', field}, Item_N240811),
                        case (not (fun(Target_N240826) -> (erlang:get({Target_N240826, '$class'})):isDestroyed(Target_N240826) end)(erlang:get({local, ?MODULE, 'N234796', field}))) of
                            true ->
                            (fun(Target_N240851) -> (erlang:get({Target_N240851, '$class'})):merge(Target_N240851, erlang:get({erlang:get({local, ?MODULE, 'N234796', field}), field}), Operation) end)(erlang:get({Layer, field}));
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N234796', fields}))),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::TransformField"]) of true ->
                (fun(Target_N240971) -> (erlang:get({Target_N240971, '$class'})):transform(Target_N240971, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::FloodFrom", "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom"]) of true ->
                (fun(Target_N241070) -> (erlang:get({Target_N241070, '$class'})):flood(Target_N241070, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), case (fun(Target_N241170) -> (erlang:get({Target_N241170, '$class'})):isEmpty(Target_N241170) end)((erlang:get({This, '$class'})):p(This, 6)) of true -> 0; false -> (erlang:get({This, '$class'})):n(This, 6) end, lists:suffix("::UpsidedownFloodFrom", erlang:get({This, 'type_pGDInstruction'}))) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["Territory::Territory::Initialize"]) of true ->
                (fun(Target_N241270) -> (erlang:get({Target_N241270, '$class'})):initializeTerritory(Target_N241270, 19) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["PathPainter::PathPainter::DrawPathOnField"]) of true ->
                begin
                    case (not (fun(Target_N241333) -> (erlang:get({Target_N241333, '$class'})):containsKey(Target_N241333, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths}))) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N234796', fields}, 'ArrayList':new()),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), erlang:get({local, ?MODULE, 'N234796', fields})),
                    lists:foreach(fun(Item_N241486) -> erlang:put({local, ?MODULE, 'N234796', field}, Item_N241486),
                        case (not (fun(Target_N241501) -> (erlang:get({Target_N241501, '$class'})):isDestroyed(Target_N241501) end)(erlang:get({local, ?MODULE, 'N234796', field}))) of
                            true ->
                            (fun(Target_N241526) -> (erlang:get({Target_N241526, '$class'})):deposit(Target_N241526, erlang:get({erlang:get({local, ?MODULE, 'N234796', field}), field})) end)((fun(Target_N241533) -> (erlang:get({Target_N241533, '$class'})):get(Target_N241533, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths})));
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(erlang:get({local, ?MODULE, 'N234796', fields}))),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["PathPainter::PathPainter::Abort", "PathPainter::PathPainter::Reset"]) of true ->
                begin
                    case (not (fun(Target_N241682) -> (erlang:get({Target_N241682, '$class'})):containsKey(Target_N241682, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths}))) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    Path = (fun(Target_N241750) -> (erlang:get({Target_N241750, '$class'})):get(Target_N241750, Layer) end)(erlang:get({erlang:get({This, state}), fieldPaths})),
                    CursorX = (erlang:get({This, '$class'})):number(This, "CursorX()"),
                    CursorY = (erlang:get({This, '$class'})):number(This, "CursorY()"),
                    (erlang:get({Path, '$class'})):reset(Path, (lists:suffix("::Reset", erlang:get({This, 'type_pGDInstruction'})) andalso (fun(Target_N241950) -> (erlang:get({Target_N241950, '$class'})):pointerDown(Target_N241950, "Left") end)(erlang:get({This, state}))), CursorX, CursorY),
                    (erlang:get({Path, '$class'})):display(Path, Layer, CursorX, CursorY),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked"]) of true ->
                (fun(Target_N242067) -> (erlang:get({Target_N242067, '$class'})):setSwitch(Target_N242067, Layer, (not (fun(Target_N242099) -> (erlang:get({Target_N242099, '$class'})):checked(Target_N242099, Layer) end)(erlang:get({This, state})))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::ClampField"]) of true ->
                (fun(Target_N242155) -> (erlang:get({Target_N242155, '$class'})):clamp(Target_N242155, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::SetGridValue"]) of true ->
                (fun(Target_N242241) -> (erlang:get({Target_N242241, '$class'})):setGridValue(Target_N242241, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), (erlang:get({This, '$class'})):n(This, 4)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::AddHill"]) of true ->
                (fun(Target_N242361) -> (erlang:get({Target_N242361, '$class'})):hill(Target_N242361, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6), (erlang:get({This, '$class'})):n(This, 7), (erlang:get({This, '$class'})):s(This, 8)) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::AddLine"]) of true ->
                (fun(Target_N242537) -> (erlang:get({Target_N242537, '$class'})):stroke(Target_N242537, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6), (erlang:get({This, '$class'})):n(This, 7), false) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::AddDisk", "MarchingSquares::MarchingSquaresBehavior::MaskDisk"]) of true ->
                DiskX = (erlang:get({This, '$class'})):n(This, 2),
                DiskY = (erlang:get({This, '$class'})):n(This, 3),
                (fun(Target_N242808) -> (erlang:get({Target_N242808, '$class'})):stroke(Target_N242808, DiskX, DiskY, DiskX, DiskY, (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), lists:suffix("MaskDisk", erlang:get({This, 'type_pGDInstruction'})), (lists:suffix("AddDisk", erlang:get({This, 'type_pGDInstruction'})) andalso ("Addition" =:= (erlang:get({This, '$class'})):s(This, 6)))) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::DrawField"]) of true ->
                (fun(Target_N243016) -> (erlang:get({Target_N243016, '$class'})):draw(Target_N243016) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes"]) of true ->
                (fun(Target_N243063) -> (erlang:get({Target_N243063, '$class'})):updateHitboxes(Target_N243063) end)(erlang:get({Layer, field})),
                ok; false ->
            case lists:member(Switch_N236830, ["SnapToGrid::SnapObjectToVirtualGrid"]) of true ->
                begin
                    CellWidth = (erlang:get({This, '$class'})):n(This, 2),
                    CellHeight = (erlang:get({This, '$class'})):n(This, 3),
                    case ((CellWidth =< 0.0) orelse (CellHeight =< 0.0)) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    OffsetX = (erlang:get({This, '$class'})):n(This, 4),
                    OffsetY = (erlang:get({This, '$class'})):n(This, 5),
                    erlang:put({local, ?MODULE, 'N234796', x}, trunc(erlang:round(((CellWidth * erlang:floor((((((fun(Target_N243443) -> (erlang:get({Target_N243443, '$class'})):'X'(Target_N243443) end)(erlang:get({Layer, gdObject})) - OffsetX)) / CellWidth) + 0.5))) + OffsetX)))),
                    erlang:put({local, ?MODULE, 'N234796', y}, trunc(erlang:round(((CellHeight * erlang:floor((((((fun(Target_N243608) -> (erlang:get({Target_N243608, '$class'})):'Y'(Target_N243608) end)(erlang:get({Layer, gdObject})) - OffsetY)) / CellHeight) + 0.5))) + OffsetY)))),
                    (erlang:get({Layer, '$class'})):setPosition(Layer, erlang:get({local, ?MODULE, 'N234796', x}), erlang:get({local, ?MODULE, 'N234796', y}), (erlang:get({Layer, '$class'})):getZP(Layer)),
                    (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["PrimitiveDrawing::OutlineOpacity"]) of true ->
                case allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing') of
                    true ->
                    Outline = allbinary_java:handout({Layer, primitiveDrawing}),
                    allbinary_java:took({Outline, outlineOpacity}, erlang:max(0, erlang:min(255, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({Outline, outlineOpacity}), 1)))));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["PrimitiveDrawing::OutlineSize"]) of true ->
                case (erlang:get({This, 'drawingStyle_pGDInstruction'}) andalso allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing')) of
                    true ->
                    Outlines = allbinary_java:handout({Layer, primitiveDrawing}),
                    allbinary_java:took({Outlines, outlineSize}, erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({Outlines, outlineSize}), 1)))),
                    throw('$break');
                    false -> ok
                end,
                allbinary_java:took({(erlang:get({Layer, '$class'})):control(Layer), thickness}, erlang:max(0, trunc(erlang:round((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({(erlang:get({Layer, '$class'})):control(Layer), thickness}), 1))))),
                ok; false ->
            case lists:member(Switch_N236830, ["PrimitiveDrawing::Rectangle"]) of true ->
                case (erlang:get({This, 'drawingStyle_pGDInstruction'}) andalso allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing')) of
                    true ->
                    Rectangles = allbinary_java:handout({Layer, primitiveDrawing}),
                    Ox = case erlang:get({Rectangles, absolute}) of true -> (erlang:get({Layer, '$class'})):getXP(Layer); false -> 0 end,
                    Oy = case erlang:get({Rectangles, absolute}) of true -> (erlang:get({Layer, '$class'})):getYP(Layer); false -> 0 end,
                    (erlang:get({Rectangles, '$class'})):rectangle(Rectangles, (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)) - Ox) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)) - Oy) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)) - Ox) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)) - Oy) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    throw('$break');
                    false -> ok
                end,
                (fun(Target_N244819) -> (erlang:get({Target_N244819, '$class'})):addViewControl(Target_N244819, Layer) end)(erlang:get({This, state})),
                Absolute = (allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing') andalso erlang:get({(allbinary_java:handout({Layer, primitiveDrawing})), absolute})),
                ShiftX = case Absolute of true -> (erlang:get({Layer, '$class'})):getXP(Layer); false -> 0 end,
                ShiftY = case Absolute of true -> (erlang:get({Layer, '$class'})):getYP(Layer); false -> 0 end,
                (fun(Target_N245080) -> (erlang:get({Target_N245080, '$class'})):rectangle(Target_N245080, (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)) - ShiftX) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)) - ShiftY) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)) - ShiftX) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)) - ShiftY) + 16#80000000) band 16#FFFFFFFF - 16#80000000), erlang:get({(erlang:get({Layer, '$class'})):control(Layer), outline})) end)((erlang:get({Layer, '$class'})):control(Layer)),
                ok; false ->
            case lists:member(Switch_N236830, ["PrimitiveDrawing::FillOpacity"]) of true ->
                case (erlang:get({Layer, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) of
                    true ->
                    (fun(Target_N245355) -> (erlang:get({Target_N245355, '$class'})):setFillOpacity(Target_N245355, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, (fun(Target_N245395) -> (erlang:get({Target_N245395, '$class'})):fillOpacity(Target_N245395) end)(erlang:get({Layer, field})), 1))) end)(erlang:get({Layer, field}));
                    false -> ok
                end,
                case allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing') of
                    true ->
                    Painter = allbinary_java:handout({Layer, primitiveDrawing}),
                    allbinary_java:took({Painter, fillOpacity}, erlang:max(0, erlang:min(255, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({Painter, fillOpacity}), 1)))));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["PrimitiveDrawing::OutlineColor", "PrimitiveDrawing::FillColor", "PrimitiveDrawing::LineV2", "PrimitiveDrawing::Line", "PrimitiveDrawing::Circle"]) of true ->
                case ((erlang:get({Layer, field}) =/= erlang:get(allbinary_java:static_key('GDMarchingField', 'EMPTY'))) andalso (erlang:get({This, 'type_pGDInstruction'}) =:= "PrimitiveDrawing::FillColor")) of
                    true ->
                    (fun(Target_N245800) -> (erlang:get({Target_N245800, '$class'})):setFillColor(Target_N245800, 'GDRichText':rgb((erlang:get({This, '$class'})):s(This, 1))) end)(erlang:get({Layer, field})),
                    throw('$break');
                    false -> ok
                end,
                case allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing') of
                    true ->
                    Drawing = allbinary_java:handout({Layer, primitiveDrawing}),
                    case lists:suffix("Color", erlang:get({This, 'type_pGDInstruction'})) of
                        true ->
                        Rgb = (erlang:get({This, '$class'})):s(This, 1),
                        (erlang:get({Drawing, '$class'})):color(Drawing, lists:suffix("FillColor", erlang:get({This, 'type_pGDInstruction'})), case (";;" =:= Rgb) of true -> 0; false -> 'GDRichText':rgb(Rgb) end);
                        false ->
                        OriginX = case erlang:get({Drawing, absolute}) of true -> (erlang:get({Layer, '$class'})):getXP(Layer); false -> 0 end,
                        OriginY = case erlang:get({Drawing, absolute}) of true -> (erlang:get({Layer, '$class'})):getYP(Layer); false -> 0 end,
                        Circle = lists:suffix("Circle", erlang:get({This, 'type_pGDInstruction'})),
                        (erlang:get({Drawing, '$class'})):draw(Drawing, Circle, (((trunc(erlang:round((erlang:get({This, '$class'})):n(This, 1))) - OriginX) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (((trunc(erlang:round((erlang:get({This, '$class'})):n(This, 2))) - OriginY) + 16#80000000) band 16#FFFFFFFF - 16#80000000), case Circle of true -> 0; false -> (((trunc(erlang:round((erlang:get({This, '$class'})):n(This, 3))) - OriginX) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, case Circle of true -> 0; false -> (((trunc(erlang:round((erlang:get({This, '$class'})):n(This, 4))) - OriginY) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end, trunc(erlang:round((erlang:get({This, '$class'})):n(This, case Circle of true -> 3; false -> 5 end))))
                    end;
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::AddDistanceJoint", "Physics2::AddRevoluteJointBetweenTwoBodies", "Physics2::AddPrismaticJoint", "Physics2::AddPulleyJoint", "Physics2::AddGearJoint", "Physics2::AddWheelJoint", "Physics2::AddWeldJoint", "Physics2::AddRopeJoint", "Physics2::AddFrictionJoint", "Physics2::AddMotorJoint"]) of true ->
                erlang:put({local, ?MODULE, 'N234796', jointId}, 0),
                case ("Physics2::AddGearJoint" =:= erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N234796', jointId}, (fun(Target_N247207) -> (erlang:get({Target_N247207, '$class'})):gear(Target_N247207, This) end)((fun(Target_N247214) -> (erlang:get({Target_N247214, '$class'})):physics(Target_N247214) end)(erlang:get({This, state}))));
                    false ->
                    Partners = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, case ("Physics2::AddMotorJoint" =:= erlang:get({This, 'type_pGDInstruction'})) of true -> 2; false -> 4 end), Partners),
                    case (erlang:get({Partners, '$class'})):isEmpty(Partners) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N234796', jointId}, (fun(Target_N247109) -> (erlang:get({Target_N247109, '$class'})):connect(Target_N247109, erlang:get({This, 'type_pGDInstruction'}), Layer, (erlang:get({This, '$class'})):sourceLayer(This, Partners), This) end)((fun(Target_N247116) -> (erlang:get({Target_N247116, '$class'})):physics(Target_N247116) end)(erlang:get({This, state}))))
                end,
                Output = (erlang:get({This, '$class'})):p(This, (((array:size(erlang:get({This, 'parameters_pGDInstruction'})) - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                case ((erlang:get({local, ?MODULE, 'N234796', jointId}) > 0) andalso (not (erlang:get({Output, '$class'})):isEmpty(Output))) of
                    true ->
                    (fun(Target_N247375) -> (erlang:get({Target_N247375, '$class'})):set(Target_N247375, erlang:get({This, scene}), Output, erlang:get({local, ?MODULE, 'N234796', jointId})) end)(erlang:get({This, variables}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::AddMouseJoint"]) of true ->
                Handle = (fun(Target_N247465) -> (erlang:get({Target_N247465, '$class'})):mouse(Target_N247465, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), case (fun(Target_N247540) -> (erlang:get({Target_N247540, '$class'})):isEmpty(Target_N247540) end)((erlang:get({This, '$class'})):p(This, 4)) of true -> 500; false -> (erlang:get({This, '$class'})):n(This, 4) end, case (fun(Target_N247592) -> (erlang:get({Target_N247592, '$class'})):isEmpty(Target_N247592) end)((erlang:get({This, '$class'})):p(This, 5)) of true -> 10; false -> (erlang:get({This, '$class'})):n(This, 5) end, case (fun(Target_N247644) -> (erlang:get({Target_N247644, '$class'})):isEmpty(Target_N247644) end)((erlang:get({This, '$class'})):p(This, 6)) of true -> 1; false -> (erlang:get({This, '$class'})):n(This, 6) end) end)((fun(Target_N247472) -> (erlang:get({Target_N247472, '$class'})):physics(Target_N247472) end)(erlang:get({This, state}))),
                case (not (fun(Target_N247714) -> (erlang:get({Target_N247714, '$class'})):isEmpty(Target_N247714) end)((erlang:get({This, '$class'})):p(This, 7))) of
                    true ->
                    (fun(Target_N247749) -> (erlang:get({Target_N247749, '$class'})):set(Target_N247749, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 7), Handle) end)(erlang:get({This, variables}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::AddRevoluteJoint"]) of true ->
                case (not (fun(Target_N247838) -> (erlang:get({Target_N247838, '$class'})):ready(Target_N247838) end)((fun(Target_N247845) -> (erlang:get({Target_N247845, '$class'})):physics(Target_N247845) end)(erlang:get({This, state})))) of
                    true ->
                    (fun(Target_N247874) -> (erlang:get({Target_N247874, '$class'})):afterSeconds(Target_N247874, 0, 'GDInstruction_Anon_change_1':new(This)) end)(erlang:get({This, state})),
                    throw('$break');
                    false -> ok
                end,
                Joint = (fun(Target_N247940) -> (erlang:get({Target_N247940, '$class'})):pivot(Target_N247940, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), ("yes" =:= (erlang:get({This, '$class'})):p(This, 4)), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6), (erlang:get({This, '$class'})):n(This, 7), ("yes" =:= (erlang:get({This, '$class'})):p(This, 8)), (erlang:get({This, '$class'})):n(This, 9), (erlang:get({This, '$class'})):n(This, 10)) end)((fun(Target_N247947) -> (erlang:get({Target_N247947, '$class'})):physics(Target_N247947) end)(erlang:get({This, state}))),
                case (not (fun(Target_N248189) -> (erlang:get({Target_N248189, '$class'})):isEmpty(Target_N248189) end)((erlang:get({This, '$class'})):p(This, 11))) of
                    true ->
                    (fun(Target_N248224) -> (erlang:get({Target_N248224, '$class'})):set(Target_N248224, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 11), Joint) end)(erlang:get({This, variables}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::SetFixedRotation"]) of true ->
                (fun(Target_N248309) -> (erlang:get({Target_N248309, '$class'})):fixedRotation(Target_N248309, Layer, (("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))) end)((fun(Target_N248316) -> (erlang:get({Target_N248316, '$class'})):physics(Target_N248316) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::SetDynamic"]) of true ->
                (fun(Target_N248445) -> (erlang:get({Target_N248445, '$class'})):dynamic(Target_N248445, Layer) end)((fun(Target_N248452) -> (erlang:get({Target_N248452, '$class'})):physics(Target_N248452) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::SetStatic"]) of true ->
                (fun(Target_N248506) -> (erlang:get({Target_N248506, '$class'})):stationaryMode(Target_N248506, Layer) end)((fun(Target_N248513) -> (erlang:get({Target_N248513, '$class'})):physics(Target_N248513) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::LinearVelocityX", "Physics2::LinearVelocityY"]) of true ->
                Physics = (fun(Target_N248595) -> (erlang:get({Target_N248595, '$class'})):physics(Target_N248595) end)(erlang:get({This, state})),
                VelocityX = lists:suffix("X", erlang:get({This, 'type_pGDInstruction'})),
                V = (erlang:get({This, '$class'})):speedValue(This, (erlang:get({Physics, '$class'})):velocity(Physics, Layer, VelocityX), 2),
                (erlang:get({Physics, '$class'})):velocity(Physics, Layer, case VelocityX of true -> V; false -> (erlang:get({Physics, '$class'})):velocity(Physics, Layer, true) end, case VelocityX of true -> (erlang:get({Physics, '$class'})):velocity(Physics, Layer, false); false -> V end),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::LinearVelocityAngle"]) of true ->
                Radians = (((erlang:get({This, '$class'})):n(This, 2)) * math:pi() / 180),
                Velocity = (erlang:get({This, '$class'})):n(This, 3),
                (fun(Target_N249039) -> (erlang:get({Target_N249039, '$class'})):velocity(Target_N249039, Layer, (Velocity * math:cos(Radians)), (Velocity * math:sin(Radians))) end)((fun(Target_N249046) -> (erlang:get({Target_N249046, '$class'})):physics(Target_N249046) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::LinearDamping"]) of true ->
                (fun(Target_N249180) -> (erlang:get({Target_N249180, '$class'})):damping(Target_N249180, Layer, (erlang:get({This, '$class'})):speedValue(This, (fun(Target_N249228) -> (erlang:get({Target_N249228, '$class'})):damping(Target_N249228, Layer) end)((fun(Target_N249235) -> (erlang:get({Target_N249235, '$class'})):physics(Target_N249235) end)(erlang:get({This, state}))), 2)) end)((fun(Target_N249187) -> (erlang:get({Target_N249187, '$class'})):physics(Target_N249187) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::ApplyForce"]) of true ->
                (fun(Target_N249297) -> (erlang:get({Target_N249297, '$class'})):forceAt(Target_N249297, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5)) end)((fun(Target_N249304) -> (erlang:get({Target_N249304, '$class'})):physics(Target_N249304) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::ApplyPolarImpulse", "Physics2::ApplyPolarForce"]) of true ->
                ForceAngleRadians = (((erlang:get({This, '$class'})):n(This, 2)) * math:pi() / 180),
                Magnitude = (erlang:get({This, '$class'})):n(This, 3),
                case (erlang:get({This, 'type_pGDInstruction'}) =:= "Physics2::ApplyPolarImpulse") of
                    true ->
                    (fun(Target_N249757) -> (erlang:get({Target_N249757, '$class'})):impulseAt(Target_N249757, Layer, (math:cos(ForceAngleRadians) * Magnitude), (math:sin(ForceAngleRadians) * Magnitude), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5)) end)((fun(Target_N249764) -> (erlang:get({Target_N249764, '$class'})):physics(Target_N249764) end)(erlang:get({This, state})));
                    false ->
                    (fun(Target_N249592) -> (erlang:get({Target_N249592, '$class'})):forceAt(Target_N249592, Layer, (math:cos(ForceAngleRadians) * Magnitude), (math:sin(ForceAngleRadians) * Magnitude), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5)) end)((fun(Target_N249599) -> (erlang:get({Target_N249599, '$class'})):physics(Target_N249599) end)(erlang:get({This, state})))
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::ApplyTorque"]) of true ->
                (fun(Target_N249937) -> (erlang:get({Target_N249937, '$class'})):torque(Target_N249937, Layer, (erlang:get({This, '$class'})):n(This, 2)) end)((fun(Target_N249944) -> (erlang:get({Target_N249944, '$class'})):physics(Target_N249944) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::ApplyImpulse"]) of true ->
                (fun(Target_N250016) -> (erlang:get({Target_N250016, '$class'})):impulseAt(Target_N250016, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5)) end)((fun(Target_N250023) -> (erlang:get({Target_N250023, '$class'})):physics(Target_N250023) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::ApplyImpulseTowardPosition"]) of true ->
                (fun(Target_N250149) -> (erlang:get({Target_N250149, '$class'})):impulseToward(Target_N250149, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6)) end)((fun(Target_N250156) -> (erlang:get({Target_N250156, '$class'})):physics(Target_N250156) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Physics2::ApplyForceTowardPosition"]) of true ->
                (fun(Target_N250300) -> (erlang:get({Target_N250300, '$class'})):force(Target_N250300, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):n(This, 5), (erlang:get({This, '$class'})):n(This, 6)) end)((fun(Target_N250307) -> (erlang:get({Target_N250307, '$class'})):physics(Target_N250307) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["ActivateBehavior"]) of true ->
                Enabled = ((("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 2))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true")),
                case ("PlatformerObject" =:= (erlang:get({This, '$class'})):p(This, 1)) of
                    true ->
                    (fun(Target_N250702) -> (erlang:get({Target_N250702, '$class'})):active(Target_N250702, Layer, Enabled) end)(erlang:get({erlang:get({This, state}), platforms}));
                    false ->
                    (fun(Target_N250635) -> (erlang:get({Target_N250635, '$class'})):enableBehavior(Target_N250635, Layer, (erlang:get({This, '$class'})):p(This, 1), Enabled) end)(erlang:get({This, state}))
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["PanelSpriteButton::PanelSpriteButton::Activate"]) of true ->
                (fun(Target_N250774) -> (erlang:get({Target_N250774, '$class'})):enableBehavior(Target_N250774, Layer, "ButtonFSM", ((("yes" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 1))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl"]) of true ->
                (fun(Target_N250944) -> (erlang:get({Target_N250944, '$class'})):enableBehavior(Target_N250944, Layer, "Joystick", (("yes" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress"]) of true ->
                case (allbinary_java:instance_of(erlang:get({Layer, gdObject}), 'SoftJoystickInterface') andalso ((fun(Target_N251112) -> (erlang:get({Target_N251112, '$class'})):startedTouches(Target_N251112) end)(erlang:get({This, state})) > 0)) of
                    true ->
                    Id = (fun(Target_N251160) -> (erlang:get({Target_N251160, '$class'})):startedId(Target_N251160, 0) end)(erlang:get({This, state})),
                    (fun(Target_N251201) -> (erlang:get({Target_N251201, '$class'})):setId(Target_N251201, Id) end)((allbinary_java:handout({Layer, gdObject}))),
                    (erlang:get({Layer, '$class'})):setPosition(Layer, ((fun(Target_N251277) -> (erlang:get({Target_N251277, '$class'})):touchCoordinate(Target_N251277, Id, true) end)(erlang:get({This, state})) - allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), width}), 2)), ((fun(Target_N251349) -> (erlang:get({Target_N251349, '$class'})):touchCoordinate(Target_N251349, Id, false) end)(erlang:get({This, state})) - allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), height}), 2)), (erlang:get({Layer, '$class'})):getZP(Layer)),
                    (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                    (fun(Target_N251466) -> (erlang:get({Target_N251466, '$class'})):enableBehavior(Target_N251466, Layer, "Joystick", true) end)(erlang:get({This, state}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["TileMap::SetAnimationSpeedScale"]) of true ->
                allbinary_java:rput({erlang:get({Layer, tiledScene}), speed}, (erlang:get({This, '$class'})):adjusted(This, erlang:get({erlang:get({Layer, tiledScene}), speed}), 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["TileMap::SetDisplayMode"]) of true ->
                allbinary_java:took({erlang:get({Layer, tiledScene}), mode}, (erlang:get({This, '$class'})):s(This, 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["TileMap::SetLayerIndex"]) of true ->
                allbinary_java:rput({erlang:get({Layer, tiledScene}), index}, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, erlang:get({erlang:get({Layer, tiledScene}), index}), 1))),
                ok; false ->
            case lists:member(Switch_N236830, ["TileMap::SetTilemapJsonFile"]) of true ->
                allbinary_java:took({erlang:get({Layer, tiledScene}), file}, (erlang:get({This, '$class'})):p(This, 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::IgnoreDefaultControls"]) of true ->
                (fun(Target_N251866) -> (erlang:get({Target_N251866, '$class'})):ignoreDefaultControls(Target_N251866, Layer, (("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse string:equal("true", (erlang:get({This, '$class'})):p(This, 2), true))) end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::MaxSpeed", "TopDownMovementBehavior::Deceleration"]) of true ->
                SpeedSetting = lists:suffix("::MaxSpeed", erlang:get({This, 'type_pGDInstruction'})),
                MotionSetting = (fun(Target_N252082) -> (erlang:get({Target_N252082, '$class'})):setting(Target_N252082, Layer, SpeedSetting, erlang:get({This, 'initialMotionSetting_pGDInstruction'})) end)(erlang:get({erlang:get({This, state}), topDown})),
                (fun(Target_N252154) -> (erlang:get({Target_N252154, '$class'})):configure(Target_N252154, Layer, SpeedSetting, (erlang:get({This, '$class'})):adjusted(This, MotionSetting, 2)) end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::SimulateLeftKey"]) of true ->
                (fun(Target_N252249) -> (erlang:get({Target_N252249, '$class'})):control(Target_N252249, Layer, "Left") end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::SimulateRightKey"]) of true ->
                (fun(Target_N252314) -> (erlang:get({Target_N252314, '$class'})):control(Target_N252314, Layer, "Right") end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::SimulateUpKey"]) of true ->
                (fun(Target_N252379) -> (erlang:get({Target_N252379, '$class'})):control(Target_N252379, Layer, "Up") end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::SimulateDownKey"]) of true ->
                (fun(Target_N252444) -> (erlang:get({Target_N252444, '$class'})):control(Target_N252444, Layer, "Down") end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["TopDownMovementBehavior::SimulateControl"]) of true ->
                (fun(Target_N252509) -> (erlang:get({Target_N252509, '$class'})):control(Target_N252509, Layer, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, state}), topDown})),
                ok; false ->
            case lists:member(Switch_N236830, ["AdvancedJump::HorizontalDash::SimulateDashKey"]) of true ->
                case (fun(Target_N252588) -> (erlang:get({Target_N252588, '$class'})):enabled(Target_N252588, Layer, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, state})) of
                    true ->
                    (fun(Target_N252644) -> (erlang:get({Target_N252644, '$class'})):dash(Target_N252644, Layer) end)(erlang:get({erlang:get({This, state}), platforms}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["AdvancedJump::DiveDash::SimulateDiveKey"]) of true ->
                case (fun(Target_N252708) -> (erlang:get({Target_N252708, '$class'})):enabled(Target_N252708, Layer, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, state})) of
                    true ->
                    (fun(Target_N252764) -> (erlang:get({Target_N252764, '$class'})):dive(Target_N252764, Layer) end)(erlang:get({erlang:get({This, state}), platforms}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey"]) of true ->
                (fun(Target_N252828) -> (erlang:get({Target_N252828, '$class'})):control(Target_N252828, Layer, "Left") end)(erlang:get({erlang:get({This, state}), hedgehog})),
                ok; false ->
            case lists:member(Switch_N236830, ["HedgehogPlatformer::HedgehogCharacter::SimulateRightKey"]) of true ->
                (fun(Target_N252893) -> (erlang:get({Target_N252893, '$class'})):control(Target_N252893, Layer, "Right") end)(erlang:get({erlang:get({This, state}), hedgehog})),
                ok; false ->
            case lists:member(Switch_N236830, ["HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey", "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey"]) of true ->
                (fun(Target_N252971) -> (erlang:get({Target_N252971, '$class'})):control(Target_N252971, Layer, "Jump") end)(erlang:get({erlang:get({This, state}), hedgehog})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateLeftKey"]) of true ->
                (fun(Target_N253036) -> (erlang:get({Target_N253036, '$class'})):control(Target_N253036, Layer, "Left") end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateRightKey"]) of true ->
                (fun(Target_N253101) -> (erlang:get({Target_N253101, '$class'})):control(Target_N253101, Layer, "Right") end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateUpKey"]) of true ->
                (fun(Target_N253166) -> (erlang:get({Target_N253166, '$class'})):control(Target_N253166, Layer, "Up") end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateDownKey"]) of true ->
                (fun(Target_N253231) -> (erlang:get({Target_N253231, '$class'})):control(Target_N253231, Layer, "Down") end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateLadderKey"]) of true ->
                (fun(Target_N253296) -> (erlang:get({Target_N253296, '$class'})):control(Target_N253296, Layer, "Ladder") end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateJumpKey"]) of true ->
                (fun(Target_N253361) -> (erlang:get({Target_N253361, '$class'})):control(Target_N253361, Layer, "Jump") end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::StopTween"]) of true ->
                (fun(Target_N253426) -> (erlang:get({Target_N253426, '$class'})):stop(Target_N253426, Layer, (erlang:get({This, '$class'})):s(This, 2), (("yes" =:= (erlang:get({This, '$class'})):p(This, 3)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 3)) =:= "true"))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::TweenBehavior::AddObjectVariableTween3"]) of true ->
                (fun(Target_N253580) -> (erlang:get({Target_N253580, '$class'})):startVariable(Target_N253580, Layer, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 3)), allbinary_java:handout({This, variables}), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):s(This, 5), (fun(Target_N253713) -> (erlang:get({Target_N253713, '$class'})):sceneTime(Target_N253713) end)(erlang:get({This, state})), allbinary_java:d2l(((1000.0 * (erlang:get({This, '$class'})):n(This, 6)))), (("yes" =:= (erlang:get({This, '$class'})):p(This, 7)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 7)) =:= "true"))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::TweenBehavior::AddObjectOpacityTween3"]) of true ->
                (fun(Target_N253871) -> (erlang:get({Target_N253871, '$class'})):startOpacity(Target_N253871, Layer, (erlang:get({This, '$class'})):s(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):s(This, 5), (fun(Target_N253961) -> (erlang:get({Target_N253961, '$class'})):sceneTime(Target_N253961) end)(erlang:get({This, state})), allbinary_java:d2l(((1000.0 * (erlang:get({This, '$class'})):n(This, 6)))), (("yes" =:= (erlang:get({This, '$class'})):p(This, 7)) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 7)) =:= "true"))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::TweenBehavior::AddObjectOpacityTween2", "Tween::AddObjectOpacityTween"]) of true ->
                (fun(Target_N254132) -> (erlang:get({Target_N254132, '$class'})):startOpacity(Target_N254132, Layer, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):s(This, 4), (fun(Target_N254222) -> (erlang:get({Target_N254222, '$class'})):sceneTime(Target_N254222) end)(erlang:get({This, state})), allbinary_java:d2l((((erlang:get({This, '$class'})):n(This, 5) * float((case lists:suffix("Tween2", erlang:get({This, 'type_pGDInstruction'})) of true -> 1000; false -> 1 end))))), ((("yes" =:= (erlang:get({This, '$class'})):p(This, 6)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 6))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 6)) =:= "true"))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::TweenBehavior::AddObjectScaleTween2", "Tween::AddObjectScaleTween"]) of true ->
                (fun(Target_N254469) -> (erlang:get({Target_N254469, '$class'})):startScale(Target_N254469, Layer, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):s(This, 5), (fun(Target_N254577) -> (erlang:get({Target_N254577, '$class'})):sceneTime(Target_N254577) end)(erlang:get({This, state})), erlang:round(((erlang:get({This, '$class'})):n(This, 6) * float((case lists:suffix("Tween2", erlang:get({This, 'type_pGDInstruction'})) of true -> 1000; false -> 1 end)))), ((("yes" =:= (erlang:get({This, '$class'})):p(This, 7)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 7))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 7)) =:= "true"))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::AddObjectAngleTween"]) of true ->
                (fun(Target_N254818) -> (erlang:get({Target_N254818, '$class'})):startAngle(Target_N254818, Layer, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):s(This, 4), (fun(Target_N254908) -> (erlang:get({Target_N254908, '$class'})):sceneTime(Target_N254908) end)(erlang:get({This, state})), allbinary_java:d2l((erlang:get({This, '$class'})):n(This, 5)), (("yes" =:= (erlang:get({This, '$class'})):p(This, 6)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 6)))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::TweenBehavior::AddObjectPositionTween2", "Tween::AddObjectPositionTween"]) of true ->
                (fun(Target_N255062) -> (erlang:get({Target_N255062, '$class'})):startPosition(Target_N255062, Layer, (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4), (erlang:get({This, '$class'})):s(This, 5), (fun(Target_N255170) -> (erlang:get({Target_N255170, '$class'})):sceneTime(Target_N255170) end)(erlang:get({This, state})), allbinary_java:d2l((((erlang:get({This, '$class'})):n(This, 6) * float((case lists:suffix("Tween2", erlang:get({This, 'type_pGDInstruction'})) of true -> 1000; false -> 1 end))))), (("yes" =:= (erlang:get({This, '$class'})):p(This, 7)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 7)))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::TweenBehavior::AddObjectPositionXTween2", "Tween::TweenBehavior::AddObjectPositionYTween2"]) of true ->
                (fun(Target_N255375) -> (erlang:get({Target_N255375, '$class'})):start(Target_N255375, Layer, (erlang:get({This, '$class'})):s(This, 2), lists:suffix("XTween2", erlang:get({This, 'type_pGDInstruction'})), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):s(This, 4), (fun(Target_N255491) -> (erlang:get({Target_N255491, '$class'})):sceneTime(Target_N255491) end)(erlang:get({This, state})), allbinary_java:d2l((((erlang:get({This, '$class'})):n(This, 5) * 1000.0))), ((("yes" =:= (erlang:get({This, '$class'})):p(This, 6)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 6))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 6)) =:= "true"))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["Tween::AddObjectPositionXTween", "Tween::AddObjectPositionYTween"]) of true ->
                (fun(Target_N255700) -> (erlang:get({Target_N255700, '$class'})):start(Target_N255700, Layer, (erlang:get({This, '$class'})):s(This, 2), lists:suffix("XTween", erlang:get({This, 'type_pGDInstruction'})), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):s(This, 4), (fun(Target_N255816) -> (erlang:get({Target_N255816, '$class'})):sceneTime(Target_N255816) end)(erlang:get({This, state})), allbinary_java:d2l((erlang:get({This, '$class'})):n(This, 5)), (("yes" =:= (erlang:get({This, '$class'})):p(This, 6)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 6)))) end)(erlang:get({erlang:get({This, state}), tweens})),
                ok; false ->
            case lists:member(Switch_N236830, ["SetCenter", "SetCenterX", "SetCenterY"]) of true ->
                erlang:put({local, ?MODULE, 'N234796', x}, case (erlang:get({This, 'type_pGDInstruction'}) =:= "SetCenterY") of true -> (erlang:get({Layer, '$class'})):getXP(Layer); false -> (erlang:get({This, '$class'})):centerPosition(This, (erlang:get({Layer, '$class'})):getXP(Layer), erlang:get({erlang:get({Layer, gdObject}), width}), 1) end),
                erlang:put({local, ?MODULE, 'N234796', y}, case (erlang:get({This, 'type_pGDInstruction'}) =:= "SetCenterX") of true -> (erlang:get({Layer, '$class'})):getYP(Layer); false -> (erlang:get({This, '$class'})):centerPosition(This, (erlang:get({Layer, '$class'})):getYP(Layer), erlang:get({erlang:get({Layer, gdObject}), height}), case (erlang:get({This, 'type_pGDInstruction'}) =:= "SetCenter") of true -> 3; false -> 1 end) end),
                (erlang:get({Layer, '$class'})):setPosition(Layer, erlang:get({local, ?MODULE, 'N234796', x}), erlang:get({local, ?MODULE, 'N234796', y}), (erlang:get({Layer, '$class'})):getZP(Layer)),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::MaxSpeed"]) of true ->
                (fun(Target_N256386) -> (erlang:get({Target_N256386, '$class'})):setMaximumSpeed(Target_N256386, Layer, (erlang:get({This, '$class'})):speedValue(This, (fun(Target_N256434) -> (erlang:get({Target_N256434, '$class'})):maximumSpeed(Target_N256434, Layer) end)(erlang:get({erlang:get({This, state}), platforms})), 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["SpineObject::SpineObject::SetAnimation"]) of true ->
                Duration = (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({erlang:get({Layer, gdObject}), animationMixingDuration}), 1),
                case 'Float':isFinite(Duration) of
                    true ->
                    allbinary_java:took({erlang:get({Layer, gdObject}), animationMixingDuration}, erlang:max(0.0, Duration));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeAnimationSpeedScale", "AnimatableCapability::AnimatableBehavior::SetSpeedScale"]) of true ->
                allbinary_java:rput({erlang:get({Layer, gdObject}), timeScale}, (erlang:get({This, '$class'})):speedValue(This, allbinary_java:handout({erlang:get({Layer, gdObject}), timeScale}), case ("ChangeAnimationSpeedScale" =:= erlang:get({This, 'type_pGDInstruction'})) of true -> 1; false -> 2 end)),
                ok; false ->
            case lists:member(Switch_N236830, ["Show", "Hide"]) of true ->
                (erlang:get({Layer, '$class'})):setVisible(Layer, (erlang:get({This, 'type_pGDInstruction'}) =:= "Show")),
                ok; false ->
            case lists:member(Switch_N236830, ["PauseAnimation", "AnimatableCapability::AnimatableBehavior::PauseAnimation"]) of true ->
                (erlang:get({Layer, '$class'})):pauseAnimation(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["PlayAnimation", "AnimatableCapability::AnimatableBehavior::PlayAnimation"]) of true ->
                erlang:put({Layer, animationPaused}, false),
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeSprite"]) of true ->
                (erlang:get({Layer, '$class'})):changeFrame(Layer, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2))),
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeAnimation", "AnimatableCapability::AnimatableBehavior::SetIndex"]) of true ->
                AnimationOperand = case ("ChangeAnimation" =:= erlang:get({This, 'type_pGDInstruction'})) of true -> 2; false -> 3 end,
                case (("=" =:= (erlang:get({This, '$class'})):p(This, (((AnimationOperand - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) andalso (fun(Target_N257250) -> (erlang:get({Target_N257250, '$class'})):startsWith(Target_N257250, "\"") end)((erlang:get({This, '$class'})):p(This, AnimationOperand))) of
                    true ->
                    case (fun(Target_N257296) -> (erlang:get({Target_N257296, '$class'})):setAnimation(Target_N257296, (fun(Target_N257321) -> (erlang:get({Target_N257321, '$class'})):getAnimation(Target_N257321, (erlang:get({This, '$class'})):s(This, AnimationOperand)) end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject})) of
                        true ->
                        (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                        false -> ok
                    end,
                    throw('$break');
                    false -> ok
                end,
                OldAnimation = erlang:get({erlang:get({Layer, gdObject}), animation}),
                Change = allbinary_java:d2i((erlang:get({This, '$class'})):n(This, AnimationOperand)),
                erlang:put({local, ?MODULE, 'N234796', nextAnimation}, 0),
                begin
                    Switch_N257550 = (erlang:get({This, '$class'})):p(This, (((AnimationOperand - 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    case lists:member(Switch_N257550, ["+"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', nextAnimation}, (((OldAnimation + Change) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        ok; false ->
                    case lists:member(Switch_N257550, ["-"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', nextAnimation}, (((OldAnimation - Change) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        ok; false ->
                    case lists:member(Switch_N257550, ["*"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', nextAnimation}, (((OldAnimation * Change) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        ok; false ->
                    case lists:member(Switch_N257550, ["/"]) of true ->
                        case (Change =:= 0) of
                            true ->
                            throw({'$return', ok});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N234796', nextAnimation}, (((OldAnimation div Change) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        ok; false ->
                    begin
                        erlang:put({local, ?MODULE, 'N234796', nextAnimation}, Change) end end end end end
                end,
                case (fun(Target_N257884) -> (erlang:get({Target_N257884, '$class'})):setAnimationByIndex(Target_N257884, erlang:get({local, ?MODULE, 'N234796', nextAnimation})) end)(erlang:get({Layer, gdObject})) of
                    true ->
                    (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["AnimatableCapability::AnimatableBehavior::SetName", "SetAnimationName"]) of true ->
                NameIndex = case (erlang:get({This, 'type_pGDInstruction'}) =:= "SetAnimationName") of true -> 1; false -> 3 end,
                case (fun(Target_N258050) -> (erlang:get({Target_N258050, '$class'})):setAnimation(Target_N258050, (fun(Target_N258075) -> (erlang:get({Target_N258075, '$class'})):getAnimation(Target_N258075, (erlang:get({This, '$class'})):s(This, NameIndex)) end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject})) of
                    true ->
                    (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["TextContainerCapability::TextContainerBehavior::SetValue"]) of true ->
                (erlang:get({Layer, '$class'})):setText(Layer, (erlang:get({This, '$class'})):s(This, 3)),
                ok; false ->
            case lists:member(Switch_N236830, ["TextInput::TextInputObject::Focus"]) of true ->
                (fun(Target_N258236) -> (erlang:get({Target_N258236, '$class'})):focus(Target_N258236, Layer) end)('GDTextInputFocus':getInstance()),
                ok; false ->
            case lists:member(Switch_N236830, ["TextInput::TextInputObject::SetText", "TextObject::String"]) of true ->
                (erlang:get({Layer, '$class'})):setText(Layer, case ("+" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> ((erlang:get({Layer, '$class'})):'Text'(Layer) + (erlang:get({This, '$class'})):s(This, 2)); false -> (erlang:get({This, '$class'})):s(This, 2) end),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::JumpSpeed"]) of true ->
                (fun(Target_N258443) -> (erlang:get({Target_N258443, '$class'})):jumpSpeed(Target_N258443, Layer, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N258491) -> (erlang:get({Target_N258491, '$class'})):jumpSpeed(Target_N258491, Layer) end)(erlang:get({erlang:get({This, state}), platforms})), 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::Gravity"]) of true ->
                (fun(Target_N258560) -> (erlang:get({Target_N258560, '$class'})):gravity(Target_N258560, Layer, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N258608) -> (erlang:get({Target_N258608, '$class'})):gravity(Target_N258608, Layer) end)(erlang:get({erlang:get({This, state}), platforms})), 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::MaxFallingSpeed"]) of true ->
                (fun(Target_N258677) -> (erlang:get({Target_N258677, '$class'})):maxFall(Target_N258677, Layer, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N258725) -> (erlang:get({Target_N258725, '$class'})):maxFall(Target_N258725, Layer) end)(erlang:get({erlang:get({This, state}), platforms})), 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::JumpSustainTime"]) of true ->
                (fun(Target_N258794) -> (erlang:get({Target_N258794, '$class'})):sustain(Target_N258794, Layer, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N258842) -> (erlang:get({Target_N258842, '$class'})):sustain(Target_N258842, Layer) end)(erlang:get({erlang:get({This, state}), platforms})), 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight"]) of true ->
                (fun(Target_N258911) -> (erlang:get({Target_N258911, '$class'})):jumpHeight(Target_N258911, Layer, (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformerTrajectory::PlatformerEvaluator::DrawJump"]) of true ->
                begin
                    JumpPainters = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), JumpPainters),
                    lists:foreach(fun(JumpPainter) ->
                        case allbinary_java:instance_of(erlang:get({JumpPainter, primitiveDrawing}), 'GDPrimitiveDrawing') of
                            true ->
                            (fun(Target_N259142) -> (erlang:get({Target_N259142, '$class'})):drawJump(Target_N259142, Layer, allbinary_java:handout({JumpPainter, primitiveDrawing})) end)(erlang:get({erlang:get({This, state}), platforms}));
                            false -> ok
                        end
                    end, allbinary_java:for_each_list(JumpPainters)),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["PrimitiveDrawing::Drawer::ClearShapes"]) of true ->
                case allbinary_java:instance_of(erlang:get({Layer, primitiveDrawing}), 'GDPrimitiveDrawing') of
                    true ->
                    (fun(Target_N259313) -> (erlang:get({Target_N259313, '$class'})):clearShapes(Target_N259313) end)((allbinary_java:handout({Layer, primitiveDrawing})));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SetCanJump"]) of true ->
                (fun(Target_N259379) -> (erlang:get({Target_N259379, '$class'})):allowJump(Target_N259379, Layer) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["PlatformBehavior::SimulateControl"]) of true ->
                (fun(Target_N259440) -> (erlang:get({Target_N259440, '$class'})):control(Target_N259440, Layer, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeLayer"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N234796', destination}, (erlang:get({This, '$class'})):s(This, 1)),
                    AnyType = allbinary_java:handout({Layer, gdObject}),
                    case (fun(Target_N259626) -> (erlang:get({Target_N259626, '$class'})):equals(Target_N259626, allbinary_java:handout({AnyType, gdLayerName})) end)(erlang:get({local, ?MODULE, 'N234796', destination})) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    Offset = (fun(Target_N259690) -> (erlang:get({Target_N259690, '$class'})):layerDepthOffset(Target_N259690, allbinary_java:handout({local, ?MODULE, 'N234796', destination})) end)(erlang:get({This, state})),
                    allbinary_java:took({AnyType, gdLayerName}, allbinary_java:handout({local, ?MODULE, 'N234796', destination})),
                    case ((Offset > 200) orelse (erlang:get({AnyType, placementDepthBase}) > 200)) of
                        true ->
                        Logical = (erlang:get({AnyType, zOrder}) - erlang:get({AnyType, placementDepthBase})),
                        allbinary_java:rput({AnyType, placementDepthBase}, Offset),
                        erlang:put({AnyType, zOrder}, (((Logical + Offset) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                        case ((erlang:get({Layer, '$class'})):getZP(Layer) =/= erlang:get({AnyType, zOrder})) of
                            true ->
                            (erlang:get({Layer, '$class'})):setPosition(Layer, (erlang:get({Layer, '$class'})):getXP(Layer), (erlang:get({Layer, '$class'})):getYP(Layer), allbinary_java:handout({AnyType, zOrder})),
                            (fun(Target_N260085) -> (erlang:get({Target_N260085, '$class'})):updateDepth(Target_N260085, Layer) end)(erlang:get({This, state}));
                            false -> ok
                        end;
                        false -> ok
                    end,
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["SetXY", "MettreXY"]) of true ->
                case (("+" =:= (erlang:get({This, '$class'})):p(This, 1)) andalso ("+" =:= (erlang:get({This, '$class'})):p(This, 3))) of
                    true ->
                    (fun(Target_N260242) -> (erlang:get({Target_N260242, '$class'})):moveBy(Target_N260242, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 4), allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({erlang:get({This, state}), eventForces})),
                    throw('$break');
                    false -> ok
                end,
                NextX = trunc((((erlang:get({This, '$class'})):n(This, 2) * (case ("*" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (fun(Target_N260439) -> (erlang:get({Target_N260439, '$class'})):'X'(Target_N260439) end)(erlang:get({Layer, gdObject})); false -> 1 end)))),
                NextY = trunc((((erlang:get({This, '$class'})):n(This, 4) * (case ("*" =:= (erlang:get({This, '$class'})):p(This, 3)) of true -> (fun(Target_N260573) -> (erlang:get({Target_N260573, '$class'})):'Y'(Target_N260573) end)(erlang:get({Layer, gdObject})); false -> 1 end)))),
                (fun(Target_N260621) -> (erlang:get({Target_N260621, '$class'})):setX(Target_N260621, NextX) end)(erlang:get({Layer, gdObject})),
                (fun(Target_N260660) -> (erlang:get({Target_N260660, '$class'})):setY(Target_N260660, NextY) end)(erlang:get({Layer, gdObject})),
                (erlang:get({Layer, '$class'})):updatePosition(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["SetX", "SetY", "MettreX", "MettreY"]) of true ->
                Horizontal = ((erlang:get({This, 'type_pGDInstruction'}) =:= "MettreX") orelse (erlang:get({This, 'type_pGDInstruction'}) =:= "SetX")),
                Current = case Horizontal of true -> (fun(Target_N260914) -> (erlang:get({Target_N260914, '$class'})):'X'(Target_N260914) end)(erlang:get({Layer, gdObject})); false -> (fun(Target_N260890) -> (erlang:get({Target_N260890, '$class'})):'Y'(Target_N260890) end)(erlang:get({Layer, gdObject})) end,
                Operand = (erlang:get({This, '$class'})):n(This, 2),
                erlang:put({local, ?MODULE, 'N234796', result}, 0),
                begin
                    Switch_N261029 = (erlang:get({This, '$class'})):p(This, 1),
                    case lists:member(Switch_N261029, ["=", ""]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', result}, allbinary_java:d2i(Operand)),
                        ok; false ->
                    case lists:member(Switch_N261029, ["+"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', result}, allbinary_java:d2i(((float(Current) + Operand)))),
                        ok; false ->
                    case lists:member(Switch_N261029, ["-"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', result}, allbinary_java:d2i(((float(Current) - Operand)))),
                        ok; false ->
                    case lists:member(Switch_N261029, ["*"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', result}, allbinary_java:d2i(((float(Current) * Operand)))),
                        ok; false ->
                    case lists:member(Switch_N261029, ["/"]) of true ->
                        case (Operand == 0.0) of
                            true ->
                            throw({'$return', ok});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N234796', result}, allbinary_java:d2i(((float(Current) / Operand)))),
                        ok; false ->
                    begin
                        erlang:error({'IllegalArgumentException', (erlang:get({This, '$class'})):p(This, 1)}) end end end end end end
                end,
                case Horizontal of
                    true ->
                    (fun(Target_N261537) -> (erlang:get({Target_N261537, '$class'})):setX(Target_N261537, erlang:get({local, ?MODULE, 'N234796', result})) end)(erlang:get({Layer, gdObject}));
                    false ->
                    (fun(Target_N261491) -> (erlang:get({Target_N261491, '$class'})):setY(Target_N261491, erlang:get({local, ?MODULE, 'N234796', result})) end)(erlang:get({Layer, gdObject}))
                end,
                (erlang:get({Layer, '$class'})):updatePosition(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["VideoAction::Play"]) of true ->
                (fun(Target_N261618) -> (erlang:get({Target_N261618, '$class'})):play(Target_N261618) end)(erlang:get({erlang:get({Layer, gdObject}), video})),
                ok; false ->
            case lists:member(Switch_N236830, ["VideoAction::Pause"]) of true ->
                (fun(Target_N261673) -> (erlang:get({Target_N261673, '$class'})):pause(Target_N261673) end)(erlang:get({erlang:get({Layer, gdObject}), video})),
                ok; false ->
            case lists:member(Switch_N236830, ["VideoAction::Mute"]) of true ->
                (fun(Target_N261728) -> (erlang:get({Target_N261728, '$class'})):mute(Target_N261728, (string:equal("yes", (erlang:get({This, '$class'})):p(This, 1), true) orelse string:equal("true", (erlang:get({This, '$class'})):p(This, 1), true))) end)(erlang:get({erlang:get({Layer, gdObject}), video})),
                ok; false ->
            case lists:member(Switch_N236830, ["VideoAction::Loop"]) of true ->
                (fun(Target_N261857) -> (erlang:get({Target_N261857, '$class'})):loop(Target_N261857, (string:equal("yes", (erlang:get({This, '$class'})):p(This, 1), true) orelse string:equal("true", (erlang:get({This, '$class'})):p(This, 1), true))) end)(erlang:get({erlang:get({Layer, gdObject}), video})),
                ok; false ->
            case lists:member(Switch_N236830, ["VideoAction::SetVolume"]) of true ->
                (fun(Target_N261986) -> (erlang:get({Target_N261986, '$class'})):volume(Target_N261986, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N262031) -> (erlang:get({Target_N262031, '$class'})):volume(Target_N262031) end)(erlang:get({erlang:get({Layer, gdObject}), video})), 1)) end)(erlang:get({erlang:get({Layer, gdObject}), video})),
                ok; false ->
            case lists:member(Switch_N236830, ["VideoAction::SetTime"]) of true ->
                (fun(Target_N262094) -> (erlang:get({Target_N262094, '$class'})):seek(Target_N262094, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N262139) -> (erlang:get({Target_N262139, '$class'})):time(Target_N262139) end)(erlang:get({erlang:get({Layer, gdObject}), video})), 1)) end)(erlang:get({erlang:get({Layer, gdObject}), video})),
                ok; false ->
            case lists:member(Switch_N236830, ["ModVarObjet", "SetNumberObjectVariable"]) of true ->
                erlang:put({local, ?MODULE, 'N234796', field}, case (fun(Target_N262233) -> (erlang:get({Target_N262233, '$class'})):contains(Target_N262233, "[") end)((erlang:get({This, '$class'})):p(This, 1)) of true -> (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 1)); false -> (erlang:get({This, '$class'})):p(This, 1) end),
                Number = (erlang:get({This, '$class'})):n(This, 3),
                PriorNumber = case (("=" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse (not (fun(Target_N262443) -> (erlang:get({Target_N262443, '$class'})):has(Target_N262443, allbinary_java:handout({Layer, gdObject}), erlang:get({local, ?MODULE, 'N234796', field})) end)(erlang:get({This, variables})))) of true -> 0; false -> (fun(Target_N262491) -> (erlang:get({Target_N262491, '$class'})):doubleValue(Target_N262491) end)(((fun(Target_N262504) -> (erlang:get({Target_N262504, '$class'})):get(Target_N262504, allbinary_java:handout({Layer, gdObject}), erlang:get({local, ?MODULE, 'N234796', field})) end)(erlang:get({This, variables})))) end,
                erlang:put({local, ?MODULE, 'N234796', updated}, 0.0),
                begin
                    Switch_N262608 = (erlang:get({This, '$class'})):p(This, 2),
                    case lists:member(Switch_N262608, ["+"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', updated}, (PriorNumber + Number)),
                        ok; false ->
                    case lists:member(Switch_N262608, ["-"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', updated}, (PriorNumber - Number)),
                        ok; false ->
                    case lists:member(Switch_N262608, ["*"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', updated}, (PriorNumber * Number)),
                        ok; false ->
                    case lists:member(Switch_N262608, ["/"]) of true ->
                        case (Number == 0.0) of
                            true ->
                            throw({'$return', ok});
                            false -> ok
                        end,
                        erlang:put({local, ?MODULE, 'N234796', updated}, (PriorNumber / Number)),
                        ok; false ->
                    begin
                        erlang:put({local, ?MODULE, 'N234796', updated}, Number) end end end end end
                end,
                (fun(Target_N262929) -> (erlang:get({Target_N262929, '$class'})):set(Target_N262929, allbinary_java:handout({Layer, gdObject}), erlang:get({local, ?MODULE, 'N234796', field}), erlang:get({local, ?MODULE, 'N234796', updated})) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N236830, ["Bounce::Bounce::BounceOff", "Bounce::Bounce::BounceOffHorizontally", "Bounce::Bounce::BounceOffVertically"]) of true ->
                (erlang:get({This, '$class'})):bounce(This, Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue"]) of true ->
                (fun(Target_N263077) -> (erlang:get({Target_N263077, '$class'})):setMaximum(Target_N263077, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N263114) -> (erlang:get({Target_N263114, '$class'})):maximum(Target_N263114) end)((erlang:get({Layer, '$class'})):control(Layer)), 1)) end)((erlang:get({Layer, '$class'})):control(Layer)),
                ok; false ->
            case lists:member(Switch_N236830, ["PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue"]) of true ->
                case (fun(Target_N263169) -> (erlang:get({Target_N263169, '$class'})):isMeter(Target_N263169) end)(erlang:get({Layer, viewControl})) of
                    true ->
                    (fun(Target_N263201) -> (erlang:get({Target_N263201, '$class'})):setValue(Target_N263201, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N263238) -> (erlang:get({Target_N263238, '$class'})):value(Target_N263238) end)((erlang:get({Layer, '$class'})):control(Layer)), 1)) end)((erlang:get({Layer, '$class'})):control(Layer)),
                    throw('$break');
                    false -> ok
                end,
                (erlang:get({Layer, '$class'})):setBarValue(Layer, (erlang:get({This, '$class'})):adjusted(This, (erlang:get({Layer, '$class'})):barValue(Layer), 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["ResourceBar::ResourceBar::SetValue"]) of true ->
                (erlang:get({Layer, '$class'})):setBarValue(Layer, (erlang:get({This, '$class'})):adjusted(This, (erlang:get({Layer, '$class'})):barValue(Layer), 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["AbilityBar::AbilityBar::AddAbility"]) of true ->
                (fun(Target_N263432) -> (erlang:get({Target_N263432, '$class'})):add(Target_N263432, (erlang:get({This, '$class'})):s(This, 1), (erlang:get({This, '$class'})):s(This, 2), (erlang:get({This, '$class'})):s(This, 3), (erlang:get({This, '$class'})):s(This, 4), (erlang:get({This, '$class'})):n(This, 5), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 6))) end)(erlang:get({Layer, abilities})),
                ok; false ->
            case lists:member(Switch_N236830, ["AbilityBar::AbilityBar::SetLocked"]) of true ->
                (fun(Target_N263598) -> (erlang:get({Target_N263598, '$class'})):lock(Target_N263598, (erlang:get({This, '$class'})):s(This, 1), ((("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 2))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))) end)(erlang:get({Layer, abilities})),
                ok; false ->
            case lists:member(Switch_N236830, ["AbilityBar::AbilityBar::SetHighlighted"]) of true ->
                (fun(Target_N263779) -> (erlang:get({Target_N263779, '$class'})):highlight(Target_N263779, (erlang:get({This, '$class'})):s(This, 1), ((("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 2))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true"))) end)(erlang:get({Layer, abilities})),
                ok; false ->
            case lists:member(Switch_N236830, ["AbilityBar::AbilityBar::ResetAllCooldowns"]) of true ->
                (fun(Target_N263960) -> (erlang:get({Target_N263960, '$class'})):reset(Target_N263960) end)(erlang:get({Layer, abilities})),
                ok; false ->
            case lists:member(Switch_N236830, ["ScoreCounter::ScoreCounter::SetScore"]) of true ->
                (erlang:get({Layer, '$class'})):setScore(Layer, (erlang:get({This, '$class'})):adjusted(This, (erlang:get({Layer, '$class'})):score(Layer), 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["PanelSpriteButton::PanelSpriteButton::SetLabelText"]) of true ->
                case (fun(Target_N264083) -> (erlang:get({Target_N264083, '$class'})):setAnimation(Target_N264083, (fun(Target_N264108) -> (erlang:get({Target_N264108, '$class'})):getAnimation(Target_N264108, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject})) of
                    true ->
                    (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["TextObject::Text::SetFontSize"]) of true ->
                allbinary_java:rput({(erlang:get({Layer, '$class'})):textStyle(Layer), fontPixels}, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({(erlang:get({Layer, '$class'})):textStyle(Layer), fontPixels}), 1)),
                (fun(Target_N264280) -> (erlang:get({Target_N264280, '$class'})):refreshDimensions(Target_N264280) end)((erlang:get({Layer, '$class'})):textStyle(Layer)),
                ok; false ->
            case lists:member(Switch_N236830, ["TextObject::Scale"]) of true ->
                allbinary_java:took({(erlang:get({Layer, '$class'})):textStyle(Layer), fontScale}, erlang:abs((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({(erlang:get({Layer, '$class'})):textStyle(Layer), fontScale}), 1))),
                (fun(Target_N264421) -> (erlang:get({Target_N264421, '$class'})):refreshDimensions(Target_N264421) end)((erlang:get({Layer, '$class'})):textStyle(Layer)),
                ok; false ->
            case lists:member(Switch_N236830, ["TextObject::WrappingWidth"]) of true ->
                allbinary_java:rput({(erlang:get({Layer, '$class'})):textStyle(Layer), naturalWrap}, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({(erlang:get({Layer, '$class'})):textStyle(Layer), naturalWrap}), 1)),
                (fun(Target_N264543) -> (erlang:get({Target_N264543, '$class'})):refreshDimensions(Target_N264543) end)((erlang:get({Layer, '$class'})):textStyle(Layer)),
                ok; false ->
            case lists:member(Switch_N236830, ["BBText::SetWrappingWidth"]) of true ->
                allbinary_java:took({(erlang:get({Layer, '$class'})):textStyle(Layer), wrap}, erlang:max(0, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({(erlang:get({Layer, '$class'})):textStyle(Layer), wrap}), 1)))),
                ok; false ->
            case lists:member(Switch_N236830, ["BBText::SetColor"]) of true ->
                allbinary_java:rput({(erlang:get({Layer, '$class'})):textStyle(Layer), color}, 'GDRichText':rgb((erlang:get({This, '$class'})):s(This, 1))),
                ok; false ->
            case lists:member(Switch_N236830, ["OrbitingObjects::OrbitingObjectEmitter::SetRadiusX", "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY", "OrbitingObjects::OrbitingObjectEmitter::SetQuantity", "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed", "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed", "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects"]) of true ->
                (erlang:get({This, '$class'})):orbit(This, Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["ScalableCapability::ScalableBehavior::SetY", "ChangeScaleHeight"]) of true ->
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleY}, float(erlang:max(0, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({erlang:get({Layer, gdObject}), scaleY}), case (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeScaleHeight") of true -> 1; false -> 2 end)))),
                (erlang:get({Layer, '$class'})):setScalable(Layer),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                (erlang:get({Layer, '$class'})):updateSize(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["ScalableCapability::ScalableBehavior::SetX", "ChangeScaleWidth"]) of true ->
                (erlang:get({Layer, '$class'})):setScaleWidth(Layer, float(erlang:max(0, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({erlang:get({Layer, gdObject}), scaleX}), case (erlang:get({This, 'type_pGDInstruction'}) =:= "ChangeScaleWidth") of true -> 1; false -> 2 end)))),
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeScale"]) of true ->
                ScaleValue = (erlang:get({This, '$class'})):n(This, 2),
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleX}, ScaleValue),
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleY}, ScaleValue),
                (erlang:get({Layer, '$class'})):updateSize(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["LevelSelector::LevelSelector::SetUnlockedLevelCount"]) of true ->
                allbinary_java:rput({erlang:get({Layer, selector}), unlocked}, allbinary_java:d2i((erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({erlang:get({Layer, selector}), unlocked}), 1))),
                ok; false ->
            case lists:member(Switch_N236830, ["LevelSelector::LevelSelector::SetStarsFromArray"]) of true ->
                StarPath = (erlang:get({This, '$class'})):structurePath(This, (erlang:get({This, '$class'})):p(This, 1)),
                Stars = (fun(Target_N265675) -> (erlang:get({Target_N265675, '$class'})):get(Target_N265675, (erlang:get({This, '$class'})):owner(This, StarPath), StarPath) end)(erlang:get({This, variables})),
                case allbinary_java:instance_of(Stars, '') of
                    true ->
                    (fun(Target_N265779) -> (erlang:get({Target_N265779, '$class'})):setStars(Target_N265779, Stars) end)(erlang:get({Layer, selector}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["LevelSelector::LevelSelector::GoToPageOfLevel"]) of true ->
                (fun(Target_N265857) -> (erlang:get({Target_N265857, '$class'})):goToLevel(Target_N265857, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1))) end)(erlang:get({Layer, selector})),
                ok; false ->
            case lists:member(Switch_N236830, ["SetZOrder", "ChangePlan"]) of true ->
                OperandZ = (erlang:get({This, '$class'})):n(This, 2),
                allbinary_java:rput({erlang:get({Layer, gdObject}), zOrder}, trunc((case ("+" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (erlang:get({erlang:get({Layer, gdObject}), zOrder}) + OperandZ); false -> case ("-" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (erlang:get({erlang:get({Layer, gdObject}), zOrder}) - OperandZ); false -> OperandZ end end))),
                case ("=" =:= (erlang:get({This, '$class'})):p(This, 1)) of
                    true ->
                    allbinary_java:rput({erlang:get({Layer, gdObject}), zOrder}, (erlang:get({erlang:get({Layer, gdObject}), zOrder}) + allbinary_java:handout({erlang:get({Layer, gdObject}), placementDepthBase})));
                    false -> ok
                end,
                case ((erlang:get({Layer, '$class'})):getZP(Layer) =/= erlang:get({erlang:get({Layer, gdObject}), zOrder})) of
                    true ->
                    (erlang:get({Layer, '$class'})):moveDXYZ(Layer, 0, 0, (erlang:get({erlang:get({Layer, gdObject}), zOrder}) - (erlang:get({Layer, '$class'})):getZP(Layer))),
                    (fun(Target_N266425) -> (erlang:get({Target_N266425, '$class'})):updateDepth(Target_N266425, Layer) end)(erlang:get({This, state}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Health::Health::Hit"]) of true ->
                erlang:put({local, ?MODULE, 'N234796', hitArgs}, array:from_list([allbinary_java:rc_slot(allbinary_java:handout({This, 'healthDefaults_pGDInstruction'})), allbinary_java:rc_slot(Layer), allbinary_java:rc_slot((erlang:get({This, '$class'})):p(This, 1)), (erlang:get({This, '$class'})):n(This, 2), allbinary_java:rc_slot((erlang:get({This, '$class'})):p(This, 3)), allbinary_java:rc_slot((erlang:get({This, '$class'})):p(This, 4))])),
                begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N266618 = (fun(Target_N266618) -> (erlang:get({Target_N266618, '$class'})):processExtensionParams(Target_N266618, allbinary_java:handout({local, ?MODULE, 'N234796', hitArgs}), array:new(6, {default, 0}), array:new(6, {default, 0}), array:new(6, {default, 0.0})) end)((fun(Target_N266625) -> (erlang:get({Target_N266625, '$class'})):get(Target_N266625, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'}))), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N266660 -> allbinary_java:out_array_back({local, ?MODULE, 'N234796', hitArgs}, OutArray_N266660) end, OutArrayCall_N266618 end,
                ok; false ->
            case lists:member(Switch_N236830, ["Health::Health::SetHealth"]) of true ->
                erlang:put({local, ?MODULE, 'N234796', healthArgs}, array:from_list(["", allbinary_java:rc_slot(Layer), allbinary_java:rc_slot((erlang:get({This, '$class'})):p(This, 1)), (erlang:get({This, '$class'})):n(This, 2)])),
                begin erlang:erase({'$out_array', 'processExtensionParams', 4, 1}), erlang:put({'$out_array_taking', 'processExtensionParams', 4, 1}, true), OutArrayCall_N266844 = (fun(Target_N266844) -> (erlang:get({Target_N266844, '$class'})):processExtensionParams(Target_N266844, allbinary_java:handout({local, ?MODULE, 'N234796', healthArgs}), array:new(4, {default, 0}), array:new(4, {default, 0}), array:new(4, {default, 0.0})) end)((fun(Target_N266851) -> (erlang:get({Target_N266851, '$class'})):get(Target_N266851, erlang:get({This, 'type_pGDInstruction'})) end)(erlang:get({This, 'behaviorExpressions_pGDInstruction'}))), erlang:erase({'$out_array_taking', 'processExtensionParams', 4, 1}), case erlang:erase({'$out_array', 'processExtensionParams', 4, 1}) of undefined -> ok; OutArray_N266886 -> allbinary_java:out_array_back({local, ?MODULE, 'N234796', healthArgs}, OutArray_N266886) end, OutArrayCall_N266844 end,
                ok; false ->
            case lists:member(Switch_N236830, ["Turret::Turret::MoveClockwise"]) of true ->
                (fun(Target_N266976) -> (erlang:get({Target_N266976, '$class'})):moveClockwise(Target_N266976) end)((fun(Target_N266983) -> (erlang:get({Target_N266983, '$class'})):turret(Target_N266983, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({Layer, gdObject}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Turret::Turret::MoveCounterClockwise"]) of true ->
                (fun(Target_N267052) -> (erlang:get({Target_N267052, '$class'})):moveCounterClockwise(Target_N267052) end)((fun(Target_N267059) -> (erlang:get({Target_N267059, '$class'})):turret(Target_N267059, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({Layer, gdObject}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Turret::Turret::MoveToward"]) of true ->
                (fun(Target_N267128) -> (erlang:get({Target_N267128, '$class'})):moveToward(Target_N267128, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3), (erlang:get({This, '$class'})):n(This, 4)) end)((fun(Target_N267135) -> (erlang:get({Target_N267135, '$class'})):turret(Target_N267135, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({Layer, gdObject}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Turret::Turret::SetAimingAngleToward"]) of true ->
                (fun(Target_N267277) -> (erlang:get({Target_N267277, '$class'})):aimToward(Target_N267277, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)((fun(Target_N267284) -> (erlang:get({Target_N267284, '$class'})):turret(Target_N267284, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({Layer, gdObject}))),
                ok; false ->
            case lists:member(Switch_N236830, ["Turret::Turret::SetAimingAngle"]) of true ->
                (fun(Target_N267400) -> (erlang:get({Target_N267400, '$class'})):aim(Target_N267400, Layer, (erlang:get({This, '$class'})):n(This, 2)) end)((fun(Target_N267407) -> (erlang:get({Target_N267407, '$class'})):turret(Target_N267407, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({Layer, gdObject}))),
                ok; false ->
            case lists:member(Switch_N236830, ["PutAroundObject"]) of true ->
                begin
                    Centers = 'ArrayList':new(),
                    (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Centers),
                    case (erlang:get({Centers, '$class'})):isEmpty(Centers) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    Pivot = allbinary_java:handout({(erlang:get({This, '$class'})):sourceLayer(This, Centers), gdObject}),
                    erlang:put({local, ?MODULE, 'N234796', radius}, (erlang:get({This, '$class'})):n(This, 2)),
                    erlang:put({local, ?MODULE, 'N234796', bearing}, (((erlang:get({This, '$class'})):n(This, 3)) * math:pi() / 180)),
                    (erlang:get({Layer, '$class'})):setPosition(Layer, (trunc(erlang:round(((erlang:get({Pivot, '$class'})):'CenterX'(Pivot) + (erlang:get({local, ?MODULE, 'N234796', radius}) * math:cos(erlang:get({local, ?MODULE, 'N234796', bearing})))))) - allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), width}), 2)), (trunc(erlang:round(((erlang:get({Pivot, '$class'})):'CenterY'(Pivot) + (erlang:get({local, ?MODULE, 'N234796', radius}) * math:sin(erlang:get({local, ?MODULE, 'N234796', bearing})))))) - allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), height}), 2)), (erlang:get({Layer, '$class'})):getZP(Layer)),
                    (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["PutAroundPosition"]) of true ->
                begin
                    erlang:put({local, ?MODULE, 'N234796', radius}, (erlang:get({This, '$class'})):n(This, 3)),
                    erlang:put({local, ?MODULE, 'N234796', bearing}, (((erlang:get({This, '$class'})):n(This, 4)) * math:pi() / 180)),
                    (erlang:get({Layer, '$class'})):setPosition(Layer, (trunc(erlang:round(((erlang:get({This, '$class'})):n(This, 1) + (erlang:get({local, ?MODULE, 'N234796', radius}) * math:cos(erlang:get({local, ?MODULE, 'N234796', bearing})))))) - allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), width}), 2)), (trunc(erlang:round(((erlang:get({This, '$class'})):n(This, 2) + (erlang:get({local, ?MODULE, 'N234796', radius}) * math:sin(erlang:get({local, ?MODULE, 'N234796', bearing})))))) - allbinary_java:divide(erlang:get({erlang:get({Layer, gdObject}), height}), 2)), (erlang:get({Layer, '$class'})):getZP(Layer)),
                    (erlang:get({Layer, '$class'})):updateGDObject(Layer, 0),
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["MagneticEffect::MagneticEffect::StopAttraction"]) of true ->
                (fun(Target_N268624) -> (erlang:get({Target_N268624, '$class'})):remove(Target_N268624, Layer) end)(erlang:get({erlang:get({This, state}), attracted})),
                ok; false ->
            case lists:member(Switch_N236830, ["MagneticEffect::MagneticEffect::Attraction"]) of true ->
                Magnets = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Magnets),
                case (erlang:get({Magnets, '$class'})):isEmpty(Magnets) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                Magnet = (erlang:get({This, '$class'})):sourceLayer(This, Magnets),
                MagneticX = ((fun(Target_N268893) -> (erlang:get({Target_N268893, '$class'})):'CenterX'(Target_N268893) end)(erlang:get({Magnet, gdObject})) - (fun(Target_N268917) -> (erlang:get({Target_N268917, '$class'})):'CenterX'(Target_N268917) end)(erlang:get({Layer, gdObject}))),
                MagneticY = ((fun(Target_N268976) -> (erlang:get({Target_N268976, '$class'})):'CenterY'(Target_N268976) end)(erlang:get({Magnet, gdObject})) - (fun(Target_N269000) -> (erlang:get({Target_N269000, '$class'})):'CenterY'(Target_N269000) end)(erlang:get({Layer, gdObject}))),
                Separation = allbinary_java:math_hypot(MagneticX, MagneticY),
                case (Separation < (erlang:get({This, '$class'})):n(This, 3)) of
                    true ->
                    (fun(Target_N269144) -> (erlang:get({Target_N269144, '$class'})):put(Target_N269144, Layer, true) end)(erlang:get({erlang:get({This, state}), attracted}));
                    false -> ok
                end,
                case (fun(Target_N269205) -> (erlang:get({Target_N269205, '$class'})):containsKey(Target_N269205, Layer) end)(erlang:get({erlang:get({This, state}), attracted})) of
                    true ->
                    case ((Separation == 0.0) orelse 'GDInstruction':intersects(Layer, Magnet)) of
                        true ->
                        (fun(Target_N269540) -> (erlang:get({Target_N269540, '$class'})):stop(Target_N269540, Layer) end)(erlang:get({erlang:get({This, state}), eventForces}));
                        false ->
                        erlang:put({local, ?MODULE, 'N234796', speed}, (erlang:get({This, '$class'})):n(This, 4)),
                        case 'Double':isFinite(erlang:get({local, ?MODULE, 'N234796', speed})) of
                            true ->
                            (fun(Target_N269399) -> (erlang:get({Target_N269399, '$class'})):impulse(Target_N269399, Layer, ((math:atan2(MagneticY, MagneticX)) * 180 / math:pi()), erlang:get({local, ?MODULE, 'N234796', speed}), allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({erlang:get({This, state}), eventForces}));
                            false -> ok
                        end
                    end,
                    case (((not ("yes" =:= (erlang:get({This, '$class'})):p(This, 5))) andalso (not (string:lowercase((erlang:get({This, '$class'})):p(This, 5)) =:= "true"))) andalso (Separation >= (erlang:get({This, '$class'})):n(This, 3))) of
                        true ->
                        (fun(Target_N269714) -> (erlang:get({Target_N269714, '$class'})):remove(Target_N269714, Layer) end)(erlang:get({erlang:get({This, state}), attracted}));
                        false -> ok
                    end;
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["RectangleMovement::RectangleMovement::ToogleClockwise"]) of true ->
                (fun(Target_N269781) -> (erlang:get({Target_N269781, '$class'})):toggle(Target_N269781) end)(erlang:get({Layer, rectanglePath})),
                ok; false ->
            case lists:member(Switch_N236830, ["RectangleMovement::RectangleMovement::TeleportToCorner"]) of true ->
                (fun(Target_N269828) -> (erlang:get({Target_N269828, '$class'})):corner(Target_N269828, (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({Layer, rectanglePath})),
                ok; false ->
            case lists:member(Switch_N236830, ["RectangleMovement::RectangleMovement::SetLeft", "RectangleMovement::RectangleMovement::SetRight", "RectangleMovement::RectangleMovement::SetTop", "RectangleMovement::RectangleMovement::SetBottom", "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration", "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration"]) of true ->
                (fun(Target_N269961) -> (erlang:get({Target_N269961, '$class'})):set(Target_N269961, string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), $:) + 1)), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({Layer, rectanglePath})),
                ok; false ->
            case lists:member(Switch_N236830, ["CurvedMovement::SpeedPathMovement::SetPath"]) of true ->
                (fun(Target_N270086) -> (erlang:get({Target_N270086, '$class'})):assign(Target_N270086, Layer, (erlang:get({This, '$class'})):s(This, 2), (("yes" =:= (erlang:get({This, '$class'})):p(This, 4)) orelse ("true" =:= (erlang:get({This, '$class'})):p(This, 4)))) end)(erlang:get({erlang:get({This, state}), curves})),
                ok; false ->
            case lists:member(Switch_N236830, ["CurvedMovement::SpeedPathMovement::SetPositionOnPath"]) of true ->
                (fun(Target_N270236) -> (erlang:get({Target_N270236, '$class'})):position(Target_N270236, Layer, (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({erlang:get({This, state}), curves})),
                ok; false ->
            case lists:member(Switch_N236830, ["CurvedMovement::SpeedPathMovement::AccelarateAt"]) of true ->
                (fun(Target_N270315) -> (erlang:get({Target_N270315, '$class'})):accelerate(Target_N270315, Layer, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({erlang:get({This, state}), curves})),
                ok; false ->
            case lists:member(Switch_N236830, ["TourneVers", "AddForceTowardObject", "AddForceVers"]) of true ->
                Destinations = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Destinations),
                case (erlang:get({Destinations, '$class'})):isEmpty(Destinations) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                Target = allbinary_java:handout({(erlang:get({Destinations, '$class'})):get(Destinations, 0), gdObject}),
                Heading = ((math:atan2(((erlang:get({Target, '$class'})):'CenterY'(Target) - (fun(Target_N270705) -> (erlang:get({Target_N270705, '$class'})):'CenterY'(Target_N270705) end)(erlang:get({Layer, gdObject}))), ((erlang:get({Target, '$class'})):'CenterX'(Target) - (fun(Target_N270750) -> (erlang:get({Target_N270750, '$class'})):'CenterX'(Target_N270750) end)(erlang:get({Layer, gdObject}))))) * 180 / math:pi()),
                case ("TourneVers" =:= erlang:get({This, 'type_pGDInstruction'})) of
                    true ->
                    case (((erlang:get({Target, '$class'})):'CenterX'(Target) =/= (fun(Target_N270852) -> (erlang:get({Target_N270852, '$class'})):'CenterX'(Target_N270852) end)(erlang:get({Layer, gdObject}))) orelse ((erlang:get({Target, '$class'})):'CenterY'(Target) =/= (fun(Target_N270897) -> (erlang:get({Target_N270897, '$class'})):'CenterY'(Target_N270897) end)(erlang:get({Layer, gdObject})))) of
                        true ->
                        (fun(Target_N270931) -> (erlang:get({Target_N270931, '$class'})):setAngle(Target_N270931, trunc(erlang:round(Heading)), Layer) end)(erlang:get({Layer, gdObject}));
                        false -> ok
                    end,
                    throw('$break');
                    false -> ok
                end,
                case ((erlang:get({This, '$class'})):n(This, 3) == 0.0) of
                    true ->
                    (fun(Target_N271266) -> (erlang:get({Target_N271266, '$class'})):impulse(Target_N271266, Layer, Heading, (erlang:get({This, '$class'})):n(This, 2), allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({erlang:get({This, state}), eventForces}));
                    false ->
                    case ((erlang:get({This, 'type_pGDInstruction'}) =:= "AddForceTowardObject") andalso ("1" =:= (erlang:get({This, '$class'})):p(This, 3))) of
                    true ->
                    (fun(Target_N271190) -> (erlang:get({Target_N271190, '$class'})):add(Target_N271190, Layer, Heading, (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({erlang:get({This, state}), eventForces}));
                    false ->
                    (erlang:get({Layer, '$class'})):'AddForceUsingPolarCoordinates'(Layer, Heading, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3))
                end
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["AddForceAL"]) of true ->
                case ((((erlang:get({This, 'accumulatedForce_pGDInstruction'}) orelse erlang:get({This, 'createdOrbitTarget_pGDInstruction'})) orelse (fun(Target_N271421) -> (erlang:get({Target_N271421, '$class'})):contains(Target_N271421, ".Value(") end)((erlang:get({This, '$class'})):p(This, 2)))) andalso ((erlang:get({This, '$class'})):n(This, 3) /= 0.0)) of
                    true ->
                    (fun(Target_N271815) -> (erlang:get({Target_N271815, '$class'})):add(Target_N271815, Layer, (erlang:get({This, '$class'})):n(This, 1), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({erlang:get({This, state}), eventForces}));
                    false ->
                    case (((erlang:get({This, '$class'})):n(This, 3) == 0.0) andalso (not (fun(Target_N271522) -> (erlang:get({Target_N271522, '$class'})):contains(Target_N271522, "LinearVelocityAngle(") end)((erlang:get({This, '$class'})):p(This, 1)))) of
                    true ->
                    (fun(Target_N271702) -> (erlang:get({Target_N271702, '$class'})):impulse(Target_N271702, Layer, (erlang:get({This, '$class'})):n(This, 1), (erlang:get({This, '$class'})):n(This, 2), allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({erlang:get({This, state}), eventForces}));
                    false ->
                    (erlang:get({Layer, '$class'})):'AddForceUsingPolarCoordinates'(Layer, case (fun(Target_N271585) -> (erlang:get({Target_N271585, '$class'})):contains(Target_N271585, "LinearVelocityAngle(") end)((erlang:get({This, '$class'})):p(This, 1)) of true -> (erlang:get({Layer, '$class'})):linearVelocityAngle(Layer); false -> (erlang:get({This, '$class'})):n(This, 1) end, (erlang:get({This, '$class'})):n(This, 2), (erlang:get({This, '$class'})):n(This, 3))
                end
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["AddForceXY"]) of true ->
                ForceX = (erlang:get({This, '$class'})):n(This, 1),
                ForceY = (erlang:get({This, '$class'})):n(This, 2),
                case ("1" =:= (erlang:get({This, '$class'})):p(This, 3)) of
                    true ->
                    (fun(Target_N272163) -> (erlang:get({Target_N272163, '$class'})):setVelocity(Target_N272163, Layer, ForceX, ForceY) end)(erlang:get({erlang:get({This, state}), eventForces}));
                    false ->
                    (fun(Target_N272052) -> (erlang:get({Target_N272052, '$class'})):impulseXY(Target_N272052, Layer, ForceX, ForceY, allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta}), (fun(Target_N272131) -> (erlang:get({Target_N272131, '$class'})):frameIndex(Target_N272131) end)(erlang:get({This, state}))) end)(erlang:get({erlang:get({This, state}), eventForces}))
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Delete"]) of true ->
                case erlang:get({This, 'unlinkOnDelete_pGDInstruction'}) of
                    true ->
                    'GDInstruction':unlinkAll(Layer);
                    false -> ok
                end,
                (fun(Target_N272296) -> (erlang:get({Target_N272296, '$class'})):forgetStroke(Target_N272296, Layer) end)(erlang:get({This, state})),
                (fun(Target_N272330) -> (erlang:get({Target_N272330, '$class'})):remove(Target_N272330, Layer) end)(erlang:get({erlang:get({This, state}), flock})),
                (erlang:get({Layer, '$class'})):setDestroyed(Layer, true),
                ok; false ->
            case lists:member(Switch_N236830, ["PauseObjectTimer", "UnPauseObjectTimer"]) of true ->
                (fun(Target_N272431) -> (erlang:get({Target_N272431, '$class'})):pauseObjectTimer(Target_N272431, Layer, (erlang:get({This, '$class'})):s(This, 1), ("PauseObjectTimer" =:= erlang:get({This, 'type_pGDInstruction'}))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["RemoveObjectTimer"]) of true ->
                (fun(Target_N272528) -> (erlang:get({Target_N272528, '$class'})):removeObjectTimer(Target_N272528, Layer, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["ResetObjectTimer"]) of true ->
                (fun(Target_N272599) -> (erlang:get({Target_N272599, '$class'})):resetObjectTimer(Target_N272599, Layer, (erlang:get({This, '$class'})):s(This, 1)) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["DrawPathfinding::DrawPathfinding::DrawPathfinding"]) of true ->
                allbinary_java:took({Layer, pathOverlay}, allbinary_java:handout({erlang:get({This, state}), paths})),
                ok; false ->
            case lists:member(Switch_N236830, ["PathfindingBehavior::MaxSpeed"]) of true ->
                (fun(Target_N272733) -> (erlang:get({Target_N272733, '$class'})):setSpeedLimit(Target_N272733, Layer, (erlang:get({This, '$class'})):adjusted(This, (fun(Target_N272781) -> (erlang:get({Target_N272781, '$class'})):limit(Target_N272781, Layer) end)(erlang:get({erlang:get({This, state}), paths})), 2)) end)(erlang:get({erlang:get({This, state}), paths})),
                ok; false ->
            case lists:member(Switch_N236830, ["CharacterMovement::ChooseAnimationDirection"]) of true ->
                Walking = (fun(Target_N272865) -> (erlang:get({Target_N272865, '$class'})):moving(Target_N272865, Layer) end)(erlang:get({erlang:get({This, state}), topDown})),
                Navigating = ((fun(Target_N272937) -> (erlang:get({Target_N272937, '$class'})):enabled(Target_N272937, Layer, (erlang:get({This, '$class'})):p(This, 2)) end)(erlang:get({This, state})) andalso ((fun(Target_N272989) -> (erlang:get({Target_N272989, '$class'})):distanceSquared(Target_N272989, Layer) end)(erlang:get({erlang:get({This, state}), navigation})) > 9)),
                (fun(Target_N273048) -> (erlang:get({Target_N273048, '$class'})):enableBehavior(Target_N273048, Layer, (erlang:get({This, '$class'})):p(This, 4), Walking) end)(erlang:get({This, state})),
                (fun(Target_N273108) -> (erlang:get({Target_N273108, '$class'})):enableBehavior(Target_N273108, Layer, (erlang:get({This, '$class'})):p(This, 5), Navigating) end)(erlang:get({This, state})),
                case (((not Walking) andalso (not Navigating)) andalso (fun(Target_N273203) -> (erlang:get({Target_N273203, '$class'})):setAnimation(Target_N273203, (fun(Target_N273228) -> (erlang:get({Target_N273228, '$class'})):getAnimation(Target_N273228, "Idle") end)(erlang:get({Layer, gdObject}))) end)(erlang:get({Layer, gdObject}))) of
                    true ->
                    (erlang:get({Layer, '$class'})):resetAnimation(Layer);
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["NavMeshPathfinding::MoveTo"]) of true ->
                case (fun(Target_N273312) -> (erlang:get({Target_N273312, '$class'})):enabled(Target_N273312, Layer, (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, state})) of
                    true ->
                    (fun(Target_N273368) -> (erlang:get({Target_N273368, '$class'})):destination(Target_N273368, Layer, trunc(erlang:round((erlang:get({This, '$class'})):n(This, 2))), trunc(erlang:round((erlang:get({This, '$class'})):n(This, 3)))) end)(erlang:get({erlang:get({This, state}), navigation}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["PathfindingBehavior::SetDestination"]) of true ->
                (fun(Target_N273522) -> (erlang:get({Target_N273522, '$class'})):destination(Target_N273522, Layer, allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4))) end)(erlang:get({erlang:get({This, state}), paths})),
                ok; false ->
            case lists:member(Switch_N236830, ["MultitouchJoystick::MultitouchJoystick::ActivateJoystick"]) of true ->
                case (not (fun(Target_N273639) -> (erlang:get({Target_N273639, '$class'})):isEmpty(Target_N273639) end)(erlang:get({This, 'creationBindings_pGDInstruction'}))) of
                    true ->
                    (fun(Target_N273667) -> (erlang:get({Target_N273667, '$class'})):activateJoystick(Target_N273667, Layer, (fun(Target_N273695) -> (erlang:get({Target_N273695, '$class'})):get(Target_N273695, 0) end)(erlang:get({This, 'creationBindings_pGDInstruction'}))) end)(erlang:get({This, state}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["RotateTowardAngle"]) of true ->
                FromAngle = (fun(Target_N273764) -> (erlang:get({Target_N273764, '$class'})):'Angle'(Target_N273764) end)(erlang:get({Layer, gdObject})),
                AngleDistance = allbinary_java:math_IEEEremainder(((erlang:get({This, '$class'})):n(This, 1) - FromAngle), 360),
                TurnLimit = case ((erlang:get({This, '$class'})):n(This, 2) == 0.0) of true -> 180; false -> (erlang:abs((erlang:get({This, '$class'})):n(This, 2)) * (fun(Target_N273973) -> (erlang:get({Target_N273973, '$class'})):'TimeDelta'(Target_N273973) end)(erlang:get({This, util}))) end,
                (fun(Target_N274013) -> (erlang:get({Target_N274013, '$class'})):setAngle(Target_N274013, trunc(erlang:round((FromAngle + erlang:max((-TurnLimit), erlang:min(TurnLimit, AngleDistance))))), Layer) end)(erlang:get({Layer, gdObject})),
                ok; false ->
            case lists:member(Switch_N236830, ["TiledUnitsBar::TiledUnitsBar::SetValue"]) of true ->
                (erlang:get({Layer, '$class'})):setUnits(Layer, (erlang:get({This, '$class'})):n(This, 2)),
                ok; false ->
            case lists:member(Switch_N236830, ["TiledSpriteObject::XOffset"]) of true ->
                allbinary_java:rput({Layer, textureOffsetX}, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({Layer, textureOffsetX}), 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["TiledSpriteObject::YOffset"]) of true ->
                allbinary_java:rput({Layer, textureOffsetY}, (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({Layer, textureOffsetY}), 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["SeparateFromObjects"]) of true ->
                Barriers = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), Barriers),
                lists:foreach(fun(Barrier) ->
                    case ((Barrier =/= Layer) andalso (not (erlang:get({Barrier, '$class'})):isDestroyed(Barrier))) of
                        true ->
                        case (fun(Target_N274560) -> (erlang:get({Target_N274560, '$class'})):containsObstacle(Target_N274560, Barrier) end)(erlang:get({erlang:get({This, state}), navigation})) of
                            true ->
                            (fun(Target_N274663) -> (erlang:get({Target_N274663, '$class'})):useNavigationCollision(Target_N274663, Layer) end)(erlang:get({erlang:get({This, state}), topDown}));
                            false ->
                            (fun(Target_N274606) -> (erlang:get({Target_N274606, '$class'})):separate(Target_N274606, Layer, Barrier) end)(erlang:get({erlang:get({This, state}), topDown}))
                        end;
                        false -> ok
                    end
                end, allbinary_java:for_each_list(Barriers)),
                ok; false ->
            case lists:member(Switch_N236830, ["AddForceTowardPosition"]) of true ->
                AimX = ((erlang:get({This, '$class'})):n(This, 1) - (fun(Target_N274808) -> (erlang:get({Target_N274808, '$class'})):'CenterX'(Target_N274808) end)(erlang:get({Layer, gdObject}))),
                AimY = ((erlang:get({This, '$class'})):n(This, 2) - (fun(Target_N274885) -> (erlang:get({Target_N274885, '$class'})):'CenterY'(Target_N274885) end)(erlang:get({Layer, gdObject}))),
                case ((AimX /= 0.0) orelse (AimY /= 0.0)) of
                    true ->
                    TargetHeading = ((math:atan2(AimY, AimX)) * 180 / math:pi()),
                    case ("1" =:= (erlang:get({This, '$class'})):p(This, 4)) of
                        true ->
                        (fun(Target_N275199) -> (erlang:get({Target_N275199, '$class'})):add(Target_N275199, Layer, TargetHeading, (erlang:get({This, '$class'})):n(This, 3)) end)(erlang:get({erlang:get({This, state}), eventForces}));
                        false ->
                        (fun(Target_N275097) -> (erlang:get({Target_N275097, '$class'})):impulse(Target_N275097, Layer, TargetHeading, (erlang:get({This, '$class'})):n(This, 3), allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})) end)(erlang:get({erlang:get({This, state}), eventForces}))
                    end;
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["TourneVersPos", "RotateTowardPosition"]) of true ->
                Dx = (((erlang:get({This, '$class'})):n(This, 1) - (fun(Target_N275346) -> (erlang:get({Target_N275346, '$class'})):'X'(Target_N275346) end)(erlang:get({Layer, gdObject}))) - (erlang:get({erlang:get({Layer, gdObject}), width}) * 0.5)),
                Dy = (((erlang:get({This, '$class'})):n(This, 2) - (fun(Target_N275461) -> (erlang:get({Target_N275461, '$class'})):'Y'(Target_N275461) end)(erlang:get({Layer, gdObject}))) - (erlang:get({erlang:get({Layer, gdObject}), height}) * 0.5)),
                case ((Dx /= 0.0) orelse (Dy /= 0.0)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N234796', destination}, ((math:atan2(Dy, Dx)) * 180 / math:pi())),
                    erlang:put({local, ?MODULE, 'N234796', speed}, erlang:abs((erlang:get({This, '$class'})):n(This, 3))),
                    Limit = case (erlang:get({local, ?MODULE, 'N234796', speed}) == 0.0) of true -> 180; false -> (erlang:get({local, ?MODULE, 'N234796', speed}) * (fun(Target_N275780) -> (erlang:get({Target_N275780, '$class'})):'TimeDelta'(Target_N275780) end)(erlang:get({This, util}))) end,
                    Rotation = allbinary_java:math_IEEEremainder((erlang:get({local, ?MODULE, 'N234796', destination}) - (fun(Target_N275864) -> (erlang:get({Target_N275864, '$class'})):'Angle'(Target_N275864) end)(erlang:get({Layer, gdObject}))), 360),
                    Angle = ((fun(Target_N275929) -> (erlang:get({Target_N275929, '$class'})):'Angle'(Target_N275929) end)(erlang:get({Layer, gdObject})) + erlang:max((-Limit), erlang:min(Limit, Rotation))),
                    (fun(Target_N276036) -> (erlang:get({Target_N276036, '$class'})):setAngle(Target_N276036, trunc(erlang:round(Angle)), Layer) end)(erlang:get({Layer, gdObject}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["SpriteToggleSwitch::SpriteToggleSwitch::SetChecked"]) of true ->
                Setting = case ((array:size(erlang:get({This, 'parameters_pGDInstruction'})) > 2) andalso (not (fun(Target_N276186) -> (erlang:get({Target_N276186, '$class'})):isEmpty(Target_N276186) end)((erlang:get({This, '$class'})):p(This, 2)))) of true -> (erlang:get({This, '$class'})):p(This, 2); false -> (erlang:get({This, '$class'})):p(This, 1) end,
                (fun(Target_N276270) -> (erlang:get({Target_N276270, '$class'})):setSwitch(Target_N276270, Layer, (string:equal("yes", Setting, true) orelse (string:lowercase(Setting) =:= "true"))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["DraggablePhysics::DraggablePhysics::SetMouseButton"]) of true ->
                (fun(Target_N276378) -> (erlang:get({Target_N276378, '$class'})):dragButton(Target_N276378, Layer, (erlang:get({This, '$class'})):s(This, 3)) end)((fun(Target_N276385) -> (erlang:get({Target_N276385, '$class'})):physics(Target_N276385) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["DraggablePhysics::DraggablePhysics::ReleaseDrag"]) of true ->
                (fun(Target_N276457) -> (erlang:get({Target_N276457, '$class'})):release(Target_N276457, Layer) end)((fun(Target_N276464) -> (erlang:get({Target_N276464, '$class'})):physics(Target_N276464) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["DraggablePhysics::DraggablePhysics::SetMaxForce", "DraggablePhysics::DraggablePhysics::SetFrequency", "DraggablePhysics::DraggablePhysics::SetDamping"]) of true ->
                (fun(Target_N276544) -> (erlang:get({Target_N276544, '$class'})):dragSetting(Target_N276544, Layer, string:slice(erlang:get({This, 'type_pGDInstruction'}), (allbinary_java:last_index_of(erlang:get({This, 'type_pGDInstruction'}), "::") + 2)), (erlang:get({This, '$class'})):n(This, 3)) end)((fun(Target_N276551) -> (erlang:get({Target_N276551, '$class'})):physics(Target_N276551) end)(erlang:get({This, state}))),
                ok; false ->
            case lists:member(Switch_N236830, ["FaceForward::FaceForward::SetRotationSpeed"]) of true ->
                (fun(Target_N276680) -> (erlang:get({Target_N276680, '$class'})):set(Target_N276680, allbinary_java:handout({Layer, gdObject}), allbinary_java:string_concat([allbinary_java:string_concat(["__behavior.", (erlang:get({This, '$class'})):p(This, 1)]), ".RotationSpeed"]), (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N236830, ["PanelSpriteSlider::PanelSpriteSlider::SetValue"]) of true ->
                (fun(Target_N276795) -> (erlang:get({Target_N276795, '$class'})):set(Target_N276795, Layer, (erlang:get({This, '$class'})):n(This, 2)) end)(erlang:get({erlang:get({This, state}), panelControls})),
                ok; false ->
            case lists:member(Switch_N236830, ["PanelSpriteSlider::PanelSpriteSlider::Activate"]) of true ->
                (fun(Target_N276874) -> (erlang:get({Target_N276874, '$class'})):enableBehavior(Target_N276874, Layer, "PanelSpriteSlider", ((("yes" =:= (erlang:get({This, '$class'})):p(This, 1)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 1))) orelse (string:lowercase((erlang:get({This, '$class'})):p(This, 1)) =:= "true"))) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["Checkbox::Checkbox::SetChecked"]) of true ->
                (fun(Target_N277044) -> (erlang:get({Target_N277044, '$class'})):setChecked(Target_N277044, (erlang:get({This, '$class'})):copySetting(This, 2)) end)((erlang:get({Layer, '$class'})):control(Layer)),
                ok; false ->
            case lists:member(Switch_N236830, ["DraggableSliderControl::DraggableSliderControl::SetValue"]) of true ->
                InputValue = erlang:min((erlang:get({This, '$class'})):n(This, 2), (fun(Target_N277162) -> (erlang:get({Target_N277162, '$class'})):getOrDefault(Target_N277162, Layer, 'Double':'MAX_VALUE'()) end)(erlang:get({erlang:get({This, state}), sliderMaximum}))),
                (fun(Target_N277233) -> (erlang:get({Target_N277233, '$class'})):put(Target_N277233, Layer, InputValue) end)(erlang:get({erlang:get({This, state}), sliderValues})),
                case (fun(Target_N277283) -> (erlang:get({Target_N277283, '$class'})):hasViewControl(Target_N277283, Layer) end)(erlang:get({This, state})) of
                    true ->
                    (fun(Target_N277321) -> (erlang:get({Target_N277321, '$class'})):setValue(Target_N277321, InputValue) end)((erlang:get({Layer, '$class'})):control(Layer));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["DraggableSliderControl::DraggableSliderControl::SetValueMax"]) of true ->
                begin
                    Maximum = (erlang:get({This, '$class'})):n(This, 2),
                    (fun(Target_N277435) -> (erlang:get({Target_N277435, '$class'})):put(Target_N277435, Layer, Maximum) end)(erlang:get({erlang:get({This, state}), sliderMaximum})),
                    (fun(Target_N277485) -> (erlang:get({Target_N277485, '$class'})):put(Target_N277485, Layer, erlang:min(Maximum, (fun(Target_N277546) -> (erlang:get({Target_N277546, '$class'})):getOrDefault(Target_N277546, Layer, 0.0) end)(erlang:get({erlang:get({This, state}), sliderValues})))) end)(erlang:get({erlang:get({This, state}), sliderValues})),
                    case (fun(Target_N277596) -> (erlang:get({Target_N277596, '$class'})):hasViewControl(Target_N277596, Layer) end)(erlang:get({This, state})) of
                        true ->
                        (fun(Target_N277634) -> (erlang:get({Target_N277634, '$class'})):setMaximum(Target_N277634, Maximum) end)((erlang:get({Layer, '$class'})):control(Layer));
                        false -> ok
                    end,
                    ok
                end; false ->
            case lists:member(Switch_N236830, ["BitmapText::SetTint"]) of true ->
                (fun(Target_N277697) -> (erlang:get({Target_N277697, '$class'})):setTint(Target_N277697, 'GDInstruction':tintColor((erlang:get({This, '$class'})):s(This, 1))) end)(erlang:get({Layer, bitmapText})),
                ok; false ->
            case lists:member(Switch_N236830, ["BitmapText::BitmapTextObject::SetText"]) of true ->
                (fun(Target_N277784) -> (erlang:get({Target_N277784, '$class'})):setText(Target_N277784, ((case ("+" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (fun(Target_N277856) -> (erlang:get({Target_N277856, '$class'})):text(Target_N277856) end)(erlang:get({Layer, bitmapText})); false -> "" end) + (erlang:get({This, '$class'})):s(This, 2))) end)(erlang:get({Layer, bitmapText})),
                ok; false ->
            case lists:member(Switch_N236830, ["BehaviorRemapper::RemapForPlatformer::SetCustom"]) of true ->
                (fun(Target_N277926) -> (erlang:get({Target_N277926, '$class'})):mapControls(Target_N277926, Layer, (erlang:get({This, '$class'})):p(This, 2), (erlang:get({This, '$class'})):p(This, 3), (erlang:get({This, '$class'})):p(This, 4), (erlang:get({This, '$class'})):p(This, 5), (erlang:get({This, '$class'})):p(This, 6)) end)(erlang:get({erlang:get({This, state}), platforms})),
                ok; false ->
            case lists:member(Switch_N236830, ["Recolorizer::SpriteRecolorizer::Recolorize", "Recolorizer::PanelSpriteRecolorizer::Recolorize", "Recolorizer::TiledSpriteRecolorizer::Recolorize"]) of true ->
                (erlang:get({This, '$class'})):recolor(This, Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["Recolorizer::SpriteRecolorizer::ResetColor", "Recolorizer::PanelSpriteRecolorizer::ResetColor", "Recolorizer::TiledSpriteRecolorizer::ResetColor"]) of true ->
                allbinary_java:took({Layer, recolorizer}, allbinary_java:handout(allbinary_java:static_key('GDRecolorizer', 'EMPTY'))),
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeColor"]) of true ->
                Tint = case (fun(Target_N278252) -> (erlang:get({Target_N278252, '$class'})):contains(Target_N278252, "RandomColor::") end)((erlang:get({This, '$class'})):p(This, 1)) of true -> ((16#ff000000 bor (fun(Target_N278333) -> (erlang:get({Target_N278333, '$class'})):'Random'(Target_N278333, 16#ffffff) end)(erlang:get({This, util})))); false -> 'GDInstruction':tintColor((erlang:get({This, '$class'})):s(This, 1)) end,
                allbinary_java:took({erlang:get({Layer, gdObject}), basicColor}, (fun(Target_N278405) -> (erlang:get({Target_N278405, '$class'})):createTint(Target_N278405, Tint) end)(erlang:get({This, util}))),
                (erlang:get({Layer, '$class'})):setBasicColor(Layer, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor})),
                ok; false ->
            case lists:member(Switch_N236830, ["ResizableCapability::ResizableBehavior::SetWidth", "ResizableCapability::ResizableBehavior::SetHeight"]) of true ->
                ChangeWidth = lists:suffix("::SetWidth", erlang:get({This, 'type_pGDInstruction'})),
                Dimension = erlang:max(0, trunc(erlang:round((erlang:get({This, '$class'})):adjusted(This, case ChangeWidth of true -> erlang:get({erlang:get({Layer, gdObject}), width}); false -> erlang:get({erlang:get({Layer, gdObject}), height}) end, 2)))),
                (fun(Target_N278733) -> (erlang:get({Target_N278733, '$class'})):updateSize(Target_N278733, case ChangeWidth of true -> Dimension; false -> erlang:get({erlang:get({Layer, gdObject}), width}) end, case ChangeWidth of true -> erlang:get({erlang:get({Layer, gdObject}), height}); false -> Dimension end) end)(erlang:get({Layer, gdObject})),
                (erlang:get({Layer, '$class'})):updateSize(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["TiledSpriteObject::Width"]) of true ->
                (fun(Target_N278891) -> (erlang:get({Target_N278891, '$class'})):updateSize(Target_N278891, erlang:max(0, trunc(erlang:round((erlang:get({This, '$class'})):adjusted(This, erlang:get({erlang:get({Layer, gdObject}), width}), 1)))), erlang:get({erlang:get({Layer, gdObject}), height})) end)(erlang:get({Layer, gdObject})),
                (erlang:get({Layer, '$class'})):updateSize(Layer),
                ok; false ->
            case lists:member(Switch_N236830, ["OpacityCapability::OpacityBehavior::SetValue", "TiledSpriteObject::SetOpacity", "PanelSpriteButton::PanelSpriteButton::SetOpacity", "BitmapText::BitmapTextObject::SetOpacity", "Opacity"]) of true ->
                OperatorIndex = case (erlang:get({This, 'type_pGDInstruction'}) =:= "OpacityCapability::OpacityBehavior::SetValue") of true -> 2; false -> 1 end,
                Value = (erlang:get({This, '$class'})):n(This, (((OperatorIndex + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                erlang:put({local, ?MODULE, 'N234796', opacity}, 0.0),
                begin
                    Switch_N279285 = (erlang:get({This, '$class'})):p(This, OperatorIndex),
                    case lists:member(Switch_N279285, ["+"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', opacity}, allbinary_java:string_concat([erlang:get({erlang:get({Layer, gdObject}), opacity}), Value])),
                        ok; false ->
                    case lists:member(Switch_N279285, ["-"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', opacity}, (erlang:get({erlang:get({Layer, gdObject}), opacity}) - Value)),
                        ok; false ->
                    case lists:member(Switch_N279285, ["*"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', opacity}, (erlang:get({erlang:get({Layer, gdObject}), opacity}) * Value)),
                        ok; false ->
                    case lists:member(Switch_N279285, ["/"]) of true ->
                        erlang:put({local, ?MODULE, 'N234796', opacity}, case (Value == 0.0) of true -> erlang:get({erlang:get({Layer, gdObject}), opacity}); false -> (erlang:get({erlang:get({Layer, gdObject}), opacity}) / Value) end),
                        ok; false ->
                    begin
                        erlang:put({local, ?MODULE, 'N234796', opacity}, Value) end end end end end
                end,
                allbinary_java:rput({erlang:get({Layer, gdObject}), opacity}, float(erlang:max(0, erlang:min(255, erlang:get({local, ?MODULE, 'N234796', opacity}))))),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})),
                ok; false ->
            case lists:member(Switch_N236830, ["ScalableCapability::ScalableBehavior::SetValue"]) of true ->
                Scale = (erlang:get({This, '$class'})):adjusted(This, allbinary_java:handout({erlang:get({Layer, gdObject}), scaleX}), 2),
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleX}, Scale),
                allbinary_java:rput({erlang:get({Layer, gdObject}), scaleY}, Scale),
                (erlang:get({Layer, '$class'})):setScalable(Layer),
                (erlang:get({Layer, '$class'})):updateGDObject(Layer, allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta})),
                ok; false ->
            case lists:member(Switch_N236830, ["Rotate"]) of true ->
                (fun(Target_N280103) -> (erlang:get({Target_N280103, '$class'})):rotate(Target_N280103, Layer, ((erlang:get({This, '$class'})):n(This, 1) * (fun(Target_N280161) -> (erlang:get({Target_N280161, '$class'})):'TimeDelta'(Target_N280161) end)(erlang:get({This, util})))) end)(erlang:get({erlang:get({This, state}), eventForces})),
                ok; false ->
            case lists:member(Switch_N236830, ["ChangeDirection", "SetAngle"]) of true ->
                Delta = (erlang:get({This, '$class'})):n(This, 2),
                Previous = (fun(Target_N280282) -> (erlang:get({Target_N280282, '$class'})):'Angle'(Target_N280282) end)(erlang:get({Layer, gdObject})),
                (fun(Target_N280321) -> (erlang:get({Target_N280321, '$class'})):setAngle(Target_N280321, ((allbinary_java:d2i((case ("+" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (float(Previous) + Delta); false -> case ("-" =:= (erlang:get({This, '$class'})):p(This, 1)) of true -> (float(Previous) - Delta); false -> Delta end end)) + 16#8000) band 16#FFFF - 16#8000), Layer) end)(erlang:get({Layer, gdObject})),
                ok; false ->
            case lists:member(Switch_N236830, ["Arreter", "ClearForces"]) of true ->
                (fun(Target_N280528) -> (erlang:get({Target_N280528, '$class'})):stop(Target_N280528, Layer) end)(erlang:get({erlang:get({This, state}), eventForces})),
                ok; false ->
            case lists:member(Switch_N236830, ["SetStringObjectVariable"]) of true ->
                Prefix = case (("+" =:= (erlang:get({This, '$class'})):p(This, 2)) andalso (fun(Target_N280644) -> (erlang:get({Target_N280644, '$class'})):has(Target_N280644, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables}))) of true -> (fun(Target_N280705) -> (erlang:get({Target_N280705, '$class'})):toString(Target_N280705) end)((fun(Target_N280712) -> (erlang:get({Target_N280712, '$class'})):get(Target_N280712, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1)) end)(erlang:get({This, variables}))); false -> "" end,
                (fun(Target_N280789) -> (erlang:get({Target_N280789, '$class'})):set(Target_N280789, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1), allbinary_java:string_concat([Prefix, (erlang:get({This, '$class'})):s(This, 3)])) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N236830, ["CancellableDraggable::CancellableDraggable::CancelLastDragging", "CancellableDraggable::CancellableDraggable::CancelLastDraggingS"]) of true ->
                case (((fun(Target_N280920) -> (erlang:get({Target_N280920, '$class'})):size(Target_N280920) end)(erlang:get({This, selection})) =:= 1) orelse (fun(Target_N280944) -> (erlang:get({Target_N280944, '$class'})):dropped(Target_N280944, Layer) end)(erlang:get({This, state}))) of
                    true ->
                    Milliseconds = ((erlang:get({This, '$class'})):n(This, 2) * float((case lists:suffix("DraggingS", erlang:get({This, 'type_pGDInstruction'})) of true -> 1000; false -> 1 end))),
                    (fun(Target_N281078) -> (erlang:get({Target_N281078, '$class'})):cancelDrag(Target_N281078, Layer, erlang:round(Milliseconds), (erlang:get({This, '$class'})):s(This, 3)) end)(erlang:get({This, state}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["Sticker::Sticker::Unstick"]) of true ->
                (fun(Target_N281179) -> (erlang:get({Target_N281179, '$class'})):unstick(Target_N281179, Layer) end)(erlang:get({This, state})),
                ok; false ->
            case lists:member(Switch_N236830, ["Sticker::Sticker::Stick"]) of true ->
                Bases = 'ArrayList':new(),
                (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 2), Bases),
                case (not (erlang:get({Bases, '$class'})):isEmpty(Bases)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N234796', base}, (erlang:get({This, '$class'})):sourceLayer(This, Bases)),
                    case ((array:size(erlang:get({This, instanceFilters})) > 0) andalso ((erlang:get({Bases, '$class'})):size(Bases) > 1)) of
                        true ->
                        try lists:foreach(fun(Candidate) ->
                            case 'GDInstruction':intersects(Layer, Candidate) of
                                true ->
                                erlang:put({local, ?MODULE, 'N234796', base}, Candidate),
                                throw('$break');
                                false -> ok
                            end
                        end, allbinary_java:for_each_list(Bases)) catch throw:'$break' -> ok end;
                        false -> ok
                    end,
                    (fun(Target_N281605) -> (erlang:get({Target_N281605, '$class'})):stick(Target_N281605, Layer, erlang:get({local, ?MODULE, 'N234796', base})) end)(erlang:get({This, state}));
                    false -> ok
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["SetObjectVariableAsBoolean", "SetBooleanObjectVariable"]) of true ->
                case string:equal("Toggle", (erlang:get({This, '$class'})):p(This, 2), true) of
                    true ->
                    (erlang:get({This, '$class'})):toggle(This, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1));
                    false ->
                    (fun(Target_N281723) -> (erlang:get({Target_N281723, '$class'})):set(Target_N281723, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1), ((string:lowercase((erlang:get({This, '$class'})):p(This, 2)) =:= "true") orelse ("yes" =:= (erlang:get({This, '$class'})):p(This, 2)))) end)(erlang:get({This, variables}))
                end,
                ok; false ->
            case lists:member(Switch_N236830, ["ToggleObjectVariableAsBoolean"]) of true ->
                (erlang:get({This, '$class'})):toggle(This, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1)),
                ok; false ->
            case lists:member(Switch_N236830, ["PushStringToObjectVariable"]) of true ->
                (fun(Target_N282010) -> (erlang:get({Target_N282010, '$class'})):pushString(Target_N282010, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1), (erlang:get({This, '$class'})):s(This, 2)) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N236830, ["ObjectVariableRemoveAt"]) of true ->
                (fun(Target_N282107) -> (erlang:get({Target_N282107, '$class'})):resize(Target_N282107, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1), allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)), 0, false) end)(erlang:get({This, variables})),
                ok; false ->
            case lists:member(Switch_N236830, ["PushNumberToObjectVariable"]) of true ->
                (fun(Target_N282220) -> (erlang:get({Target_N282220, '$class'})):resize(Target_N282220, allbinary_java:handout({Layer, gdObject}), (erlang:get({This, '$class'})):p(This, 1), 0, (erlang:get({This, '$class'})):n(This, 2), true) end)(erlang:get({This, variables})),
                ok; false ->
            begin
                Effect = (erlang:get({This, '$class'})):s(This, 1),
                case (not (fun(Target_N282374) -> (erlang:get({Target_N282374, '$class'})):hasEffect(Target_N282374, Effect) end)(erlang:get({Layer, gdObject}))) of
                    true ->
                    throw({'$return', ok});
                    false -> ok
                end,
                Effects = (fun(Target_N282439) -> (erlang:get({Target_N282439, '$class'})):effects(Target_N282439, Layer) end)(erlang:get({This, state})),
                case (erlang:get({This, 'type_pGDInstruction'}) =:= "EnableEffect") of
                    true ->
                    (erlang:get({Effects, '$class'})):put(Effects, Effect, allbinary_java:to_string((("yes" =:= (erlang:get({This, '$class'})):p(This, 2)) orelse ("oui" =:= (erlang:get({This, '$class'})):p(This, 2)))));
                    false ->
                    (erlang:get({Effects, '$class'})):put(Effects, allbinary_java:string_concat([allbinary_java:string_concat([Effect, "/"]), (erlang:get({This, '$class'})):s(This, 2)]), case (erlang:get({This, 'type_pGDInstruction'}) =:= "SetEffectDoubleParameter") of true -> allbinary_java:to_string((erlang:get({This, '$class'})):n(This, 3)); false -> (erlang:get({This, '$class'})):s(This, 3) end)
                end,
                (erlang:get({This, '$class'})):applyEffectColor(This, Layer, Effect, Effects) end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end end
        end catch throw:'$break' -> ok end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N234796'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

tintColor(Color) when (is_list(Color) orelse Color =:= undefined) ->
        try
        case (((erlang:get({Color, '$class'})):length(Color) =:= 7) andalso (erlang:get({Color, '$class'})):startsWith(Color, "#")) of
            true ->
            throw({'$return', (16#ff000000 bor 'Integer':parseInt((erlang:get({Color, '$class'})):substring(Color, 1), 16))});
            false -> ok
        end,
        First = (erlang:get({Color, '$class'})):indexOf(Color, $;),
        Last = (erlang:get({Color, '$class'})):lastIndexOf(Color, $;),
        case ((First < 1) orelse (Last =< First)) of
            true ->
            erlang:error({'NumberFormatException', Color});
            false -> ok
        end,
        (fun(Target_N283239) -> (erlang:get({Target_N283239, '$class'})):getARGB(Target_N283239, 255, 'Integer':parseInt(string:trim((erlang:get({Color, '$class'})):substring(Color, 0, First))), 'Integer':parseInt(string:trim((erlang:get({Color, '$class'})):substring(Color, (((First + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Last))), 'Integer':parseInt(string:trim((erlang:get({Color, '$class'})):substring(Color, (((Last + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000))))) end)('BasicColorUtil':getInstance())
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
tintColor(Argument1) ->
    'GDInstructionOperands':tintColor(Argument1).

applyEffectColor(This, Layer, Effect, Effects) when (is_list(Effect) orelse Effect =:= undefined) ->
        try
        Color = (erlang:get({Effects, '$class'})):getOrDefault(Effects, allbinary_java:string_concat([Effect, "/color"]), ""),
        case ("false" =:= (erlang:get({Effects, '$class'})):get(Effects, Effect)) of
            true ->
            case ((Effect =:= (erlang:get({Effects, '$class'})):get(Effects, "/activeColor")) andalso (fun(Target_N283693) -> (erlang:get({Target_N283693, '$class'})):containsKey(Target_N283693, Layer) end)(erlang:get({erlang:get({This, state}), originalColors}))) of
                true ->
                allbinary_java:took({erlang:get({Layer, gdObject}), basicColor}, (fun(Target_N283768) -> (erlang:get({Target_N283768, '$class'})):remove(Target_N283768, Layer) end)(erlang:get({erlang:get({This, state}), originalColors}))),
                (erlang:get({Layer, '$class'})):setBasicColor(Layer, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor})),
                (erlang:get({Effects, '$class'})):remove(Effects, "/activeColor");
                false -> ok
            end,
            throw({'$return', ok});
            false -> ok
        end,
        case (erlang:get({Color, '$class'})):isEmpty(Color) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N283512', argb}, 0),
        try
            erlang:put({local, ?MODULE, 'N283512', argb}, 'GDInstruction':tintColor(Color))
        catch Class_N283951:Exception_N283951:Stack_N283951 when Exception_N283951 =/= '$break', Exception_N283951 =/= '$continue', (not is_tuple(Exception_N283951) orelse (element(1, Exception_N283951) =/= '$return' andalso element(1, Exception_N283951) =/= '$break' andalso element(1, Exception_N283951) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N283951, [['NumberFormatException']]) of
            1 -> InvalidColor = Exception_N283951,
            throw({'$return', ok});
            _ -> erlang:raise(Class_N283951, Exception_N283951, Stack_N283951) end
        end,
        case (not (fun(Target_N284054) -> (erlang:get({Target_N284054, '$class'})):containsKey(Target_N284054, Layer) end)(erlang:get({erlang:get({This, state}), originalColors}))) of
            true ->
            (fun(Target_N284101) -> (erlang:get({Target_N284101, '$class'})):put(Target_N284101, Layer, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor})) end)(erlang:get({erlang:get({This, state}), originalColors}));
            false -> ok
        end,
        (erlang:get({Effects, '$class'})):put(Effects, "/activeColor", Effect),
        allbinary_java:took({erlang:get({Layer, gdObject}), basicColor}, (fun(Target_N284233) -> (erlang:get({Target_N284233, '$class'})):getAndOrCreate(Target_N284233, erlang:get({local, ?MODULE, 'N283512', argb})) end)('SmallBasicColorCacheFactory':getInstance())),
        (erlang:get({Layer, '$class'})):setBasicColor(Layer, allbinary_java:handout({erlang:get({Layer, gdObject}), basicColor}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
applyEffectColor(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':applyEffectColor(This, Argument1, Argument2, Argument3).

clamp(Offset, Min, Max, Size) when is_integer(Offset), is_integer(Min), is_integer(Max), is_integer(Size) ->
        try
        case ((((Max - Min) + 16#80000000) band 16#FFFFFFFF - 16#80000000) < Size) of
            true ->
            throw({'$return', (((Min + ((((((Max - Min) - Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2)) + 16#80000000) band 16#FFFFFFFF - 16#80000000)});
            false -> ok
        end,
        erlang:max(Min, erlang:min(Offset, (((Max - Size) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
clamp(Argument1, Argument2, Argument3, Argument4) ->
    'GDInstructionOperands':clamp(Argument1, Argument2, Argument3, Argument4).

expressionProperty(This, AnyType, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case ((("ClampCamera" =:= erlang:get({This, 'type_pGDInstruction'})) orelse ("SetCameraCenterX" =:= erlang:get({This, 'type_pGDInstruction'}))) orelse ("SetCameraCenterY" =:= erlang:get({This, 'type_pGDInstruction'}))) of
            true ->
            case ("X" =:= Name) of
                true ->
                throw({'$return', (((erlang:get({AnyType, '$class'})):'X'(AnyType) + (fun(Target_N284887) -> (erlang:get({Target_N284887, '$class'})):cameraLeft(Target_N284887, allbinary_java:handout({AnyType, gdLayerName})) end)(erlang:get({This, state}))) - (fun(Target_N284926) -> (erlang:get({Target_N284926, '$class'})):projectedOrigin(Target_N284926, allbinary_java:handout({AnyType, gdLayerName}), true) end)(erlang:get({This, state})))});
                false -> ok
            end,
            case ("Y" =:= Name) of
                true ->
                throw({'$return', (((erlang:get({AnyType, '$class'})):'Y'(AnyType) + (fun(Target_N285031) -> (erlang:get({Target_N285031, '$class'})):cameraTop(Target_N285031, allbinary_java:handout({AnyType, gdLayerName})) end)(erlang:get({This, state}))) - (fun(Target_N285070) -> (erlang:get({Target_N285070, '$class'})):projectedOrigin(Target_N285070, allbinary_java:handout({AnyType, gdLayerName}), false) end)(erlang:get({This, state})))});
                false -> ok
            end;
            false -> ok
        end,
        'GDInstructionOperands':expressionProperty(This, AnyType, Name)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
expressionProperty(This, Argument1, Argument2) ->
    'GDInstructionOperands':expressionProperty(This, Argument1, Argument2).

pickedViewLayer(This) ->
        try
        lists:foreach(fun(Layer) ->
            case ((Layer =/= undefined) andalso (fun(Target_N285270) -> (erlang:get({Target_N285270, '$class'})):contains(Target_N285270, Layer) end)(erlang:get({This, selection}))) of
                true ->
                throw({'$return', Layer});
                false -> ok
            end
        end, allbinary_java:for_each_list(erlang:get({This, context}))),
        (fun(Target_N285368) -> (erlang:get({Target_N285368, '$class'})):get(Target_N285368, 0) end)(erlang:get({This, selection}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
clampCamera(This) ->
        Name = (erlang:get({This, '$class'})):s(This, 5),
        Width = (fun(Target_N285495) -> (erlang:get({Target_N285495, '$class'})):'SceneWindowWidth'(Target_N285495) end)(erlang:get({This, util})),
        Height = (fun(Target_N285544) -> (erlang:get({Target_N285544, '$class'})):'SceneWindowHeight'(Target_N285544) end)(erlang:get({This, util})),
        Zoom = (fun(Target_N285593) -> (erlang:get({Target_N285593, '$class'})):cameraZoom(Target_N285593, Name) end)(erlang:get({This, state})),
        VisibleWidth = erlang:max(1, trunc(erlang:round((float(Width) / Zoom)))),
        VisibleHeight = erlang:max(1, trunc(erlang:round((float(Height) / Zoom)))),
        Dx = (((((Width - VisibleWidth) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2),
        Dy = (((((Height - VisibleHeight) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) div 2),
        Left = (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 1)) - Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Top = (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 2)) - Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Right = (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 3)) - Dx) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Bottom = (((allbinary_java:d2i((erlang:get({This, '$class'})):n(This, 4)) - Dy) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        (fun(Target_N286248) -> (erlang:get({Target_N286248, '$class'})):limitFollow(Target_N286248, Name, Left, Top, Right, Bottom, VisibleWidth, VisibleHeight) end)(erlang:get({This, state})),
        (erlang:get({This, '$class'})):setCameraOrigin(This, Name, 'GDInstruction':clamp((fun(Target_N286367) -> (erlang:get({Target_N286367, '$class'})):cameraLeft(Target_N286367, Name) end)(erlang:get({This, state})), Left, Right, VisibleWidth), 'GDInstruction':clamp((fun(Target_N286440) -> (erlang:get({Target_N286440, '$class'})):cameraTop(Target_N286440, Name) end)(erlang:get({This, state})), Top, Bottom, VisibleHeight)).

% throws Exception
moveCamera(This, Horizontal) when is_boolean(Horizontal) ->
        try
        Name = (erlang:get({This, '$class'})):s(This, 3),
        Left = (fun(Target_N286605) -> (erlang:get({Target_N286605, '$class'})):cameraLeft(Target_N286605, Name) end)(erlang:get({This, state})),
        Top = (fun(Target_N286665) -> (erlang:get({Target_N286665, '$class'})):cameraTop(Target_N286665, Name) end)(erlang:get({This, state})),
        HalfSize = allbinary_java:divide((case Horizontal of true -> (fun(Target_N286762) -> (erlang:get({Target_N286762, '$class'})):'SceneWindowWidth'(Target_N286762) end)(erlang:get({This, util})); false -> (fun(Target_N286743) -> (erlang:get({Target_N286743, '$class'})):'SceneWindowHeight'(Target_N286743) end)(erlang:get({This, util})) end), 2),
        Center = ((((case Horizontal of true -> Left; false -> Top end) + HalfSize) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
        Operand = (erlang:get({This, '$class'})):n(This, 2),
        erlang:put({local, ?MODULE, 'N286527', next}, 0),
        begin
            Switch_N286953 = (erlang:get({This, '$class'})):p(This, 1),
            case lists:member(Switch_N286953, ["+"]) of true ->
                erlang:put({local, ?MODULE, 'N286527', next}, allbinary_java:d2i(((float(Center) + Operand)))),
                ok; false ->
            case lists:member(Switch_N286953, ["-"]) of true ->
                erlang:put({local, ?MODULE, 'N286527', next}, allbinary_java:d2i(((float(Center) - Operand)))),
                ok; false ->
            case lists:member(Switch_N286953, ["*"]) of true ->
                erlang:put({local, ?MODULE, 'N286527', next}, allbinary_java:d2i(((float(Center) * Operand)))),
                ok; false ->
            case lists:member(Switch_N286953, ["/"]) of true ->
                case (Operand == 0.0) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N286527', next}, allbinary_java:d2i(((float(Center) / Operand)))),
                ok; false ->
            case lists:member(Switch_N286953, ["=", ""]) of true ->
                erlang:put({local, ?MODULE, 'N286527', next}, allbinary_java:d2i(Operand)),
                ok; false ->
            begin
                erlang:error({'IllegalArgumentException', allbinary_java:string_concat(["Camera operator ", (erlang:get({This, '$class'})):p(This, 1)])}) end end end end end end
        end,
        case erlang:get({This, 'roomView_pGDInstruction'}) of
            true ->
            (fun(Target_N287547) -> (erlang:get({Target_N287547, '$class'})):centerWorldView(Target_N287547, Name, case Horizontal of true -> (((erlang:get({local, ?MODULE, 'N286527', next}) - HalfSize) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> Left end, case Horizontal of true -> Top; false -> (((erlang:get({local, ?MODULE, 'N286527', next}) - HalfSize) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end) end)(erlang:get({This, state}));
            false ->
            (erlang:get({This, '$class'})):setCameraOrigin(This, Name, case Horizontal of true -> (((erlang:get({local, ?MODULE, 'N286527', next}) - HalfSize) + 16#80000000) band 16#FFFFFFFF - 16#80000000); false -> Left end, case Horizontal of true -> Top; false -> (((erlang:get({local, ?MODULE, 'N286527', next}) - HalfSize) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end)
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
moveCamera(This, Argument1) ->
    'GDInstructionOperands':moveCamera(This, Argument1).

% throws Exception
setCameraOrigin(This, Name, NextX, NextY) when (is_list(Name) orelse Name =:= undefined), is_integer(NextX), is_integer(NextY) ->
        try
        case ((fun(Target_N287742) -> (erlang:get({Target_N287742, '$class'})):hasPhysics(Target_N287742) end)(erlang:get({This, state})) orelse (fun(Target_N287761) -> (erlang:get({Target_N287761, '$class'})):hasBodies(Target_N287761) end)(erlang:get({erlang:get({This, state}), platforms}))) of
            true ->
            (fun(Target_N287797) -> (erlang:get({Target_N287797, '$class'})):centerWorldView(Target_N287797, Name, NextX, NextY) end)(erlang:get({This, state})),
            throw({'$return', ok});
            false -> ok
        end,
        DeltaX = ((fun(Target_N287876) -> (erlang:get({Target_N287876, '$class'})):cameraLeft(Target_N287876, Name) end)(erlang:get({This, state})) - NextX),
        DeltaY = ((fun(Target_N287949) -> (erlang:get({Target_N287949, '$class'})):cameraTop(Target_N287949, Name) end)(erlang:get({This, state})) - NextY),
        case ((DeltaX =:= 0) andalso (DeltaY =:= 0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Manager = allbinary_java:handout({erlang:get({This, state}), layerManager}),
        case (Manager =/= undefined) of
            true ->
            lists:foreach(fun(I) ->
                case allbinary_java:instance_of((erlang:get({Manager, '$class'})):getLayerAt(Manager, I), 'GDGameLayer') of
                    true ->
                    Layer = (erlang:get({Manager, '$class'})):getLayerAt(Manager, I),
                    case (Name =:= allbinary_java:handout({erlang:get({Layer, gdObject}), gdLayerName})) of
                        true ->
                        (erlang:get({Layer, '$class'})):setPosition(Layer, ((erlang:get({Layer, '$class'})):getXP(Layer) + DeltaX), ((erlang:get({Layer, '$class'})):getYP(Layer) + DeltaY), (erlang:get({Layer, '$class'})):getZP(Layer)),
                        (erlang:get({Layer, '$class'})):updateGDObject(Layer, allbinary_java:handout({erlang:get({erlang:get({This, util}), globalsGameTickTimeDelayHelper}), timeDelta}));
                        false -> ok
                    end;
                    false -> ok
                end
            end, allbinary_java:seq(0, (erlang:get({Manager, '$class'})):getSize(Manager) - 1));
            false -> ok
        end,
        (fun(Target_N288542) -> (erlang:get({Target_N288542, '$class'})):put(Target_N288542, Name, NextX) end)(erlang:get({erlang:get({This, state}), cameraX})),
        (fun(Target_N288592) -> (erlang:get({Target_N288592, '$class'})):put(Target_N288592, Name, NextY) end)(erlang:get({erlang:get({This, state}), cameraY}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
setCameraOrigin(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':setCameraOrigin(This, Argument1, Argument2, Argument3).

hit(X, Y, Dx, Dy, Left, Top, Right, Bottom, Far) when is_number(X), is_number(Y), is_number(Dx), is_number(Dy), is_number(Left), is_number(Top), is_number(Right), is_number(Bottom), is_boolean(Far) ->
        try
        erlang:put({local, ?MODULE, 'N288734', enter}, 0.0),
        erlang:put({local, ?MODULE, 'N288734', exit}, 1.0),
        case (Dx == 0.0) of
            true ->
            case ((X < Left) orelse (X > Right)) of
                true ->
                throw({'$return', 'Double':'NaN'()});
                false -> ok
            end;
            false ->
            erlang:put({local, ?MODULE, 'N288734', enter}, erlang:max(erlang:get({local, ?MODULE, 'N288734', enter}), ((((case (Dx > 0.0) of true -> Left; false -> Right end) - X)) / Dx))),
            erlang:put({local, ?MODULE, 'N288734', exit}, erlang:min(erlang:get({local, ?MODULE, 'N288734', exit}), ((((case (Dx > 0.0) of true -> Right; false -> Left end) - X)) / Dx)))
        end,
        case (Dy == 0.0) of
            true ->
            case ((Y < Top) orelse (Y > Bottom)) of
                true ->
                throw({'$return', 'Double':'NaN'()});
                false -> ok
            end;
            false ->
            erlang:put({local, ?MODULE, 'N288734', enter}, erlang:max(erlang:get({local, ?MODULE, 'N288734', enter}), ((((case (Dy > 0.0) of true -> Top; false -> Bottom end) - Y)) / Dy))),
            erlang:put({local, ?MODULE, 'N288734', exit}, erlang:min(erlang:get({local, ?MODULE, 'N288734', exit}), ((((case (Dy > 0.0) of true -> Bottom; false -> Top end) - Y)) / Dy)))
        end,
        case (erlang:get({local, ?MODULE, 'N288734', enter}) > erlang:get({local, ?MODULE, 'N288734', exit})) of true -> 'Double':'NaN'(); false -> case Far of true -> erlang:get({local, ?MODULE, 'N288734', exit}); false -> erlang:get({local, ?MODULE, 'N288734', enter}) end end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
hit(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9) ->
    'GDInstructionOperands':hit(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8, Argument9).

boxHit(State, Distance, Left, Top, Right, Bottom, Z, Depth) when is_number(Distance), is_number(Left), is_number(Top), is_number(Right), is_number(Bottom), is_number(Z), is_number(Depth) ->
        try
        Dx = (erlang:get({State, rayDX}) * Distance),
        Dy = (erlang:get({State, rayDY}) * Distance),
        erlang:put({local, ?MODULE, 'N289760', entry}, 'GDInstruction':hit(allbinary_java:handout({State, rayX}), allbinary_java:handout({State, rayY}), Dx, Dy, Left, Top, Right, Bottom, false)),
        erlang:put({local, ?MODULE, 'N289760', exit}, 'GDInstruction':hit(allbinary_java:handout({State, rayX}), allbinary_java:handout({State, rayY}), Dx, Dy, Left, Top, Right, Bottom, true)),
        Dz = (erlang:get({State, rayDZ}) * Distance),
        case (Dz == 0.0) of
            true ->
            case ((erlang:get({State, rayZ}) < Z) orelse (erlang:get({State, rayZ}) > (Z + Depth))) of
                true ->
                throw({'$return', 'Double':'NaN'()});
                false -> ok
            end;
            false ->
            erlang:put({local, ?MODULE, 'N289760', entry}, erlang:max(erlang:get({local, ?MODULE, 'N289760', entry}), ((((case (Dz > 0.0) of true -> Z; false -> (Z + Depth) end) - erlang:get({State, rayZ}))) / Dz))),
            erlang:put({local, ?MODULE, 'N289760', exit}, erlang:min(erlang:get({local, ?MODULE, 'N289760', exit}), ((((case (Dz > 0.0) of true -> (Z + Depth); false -> Z end) - erlang:get({State, rayZ}))) / Dz)))
        end,
        case (erlang:get({local, ?MODULE, 'N289760', entry}) =< erlang:get({local, ?MODULE, 'N289760', exit})) of true -> (erlang:get({local, ?MODULE, 'N289760', entry}) * Distance); false -> 'Double':'NaN'() end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
boxHit(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8) ->
    'GDInstructionOperands':boxHit(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7, Argument8).

% throws Exception
castViewRay(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N290862'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N290862'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N290862', best}, {local, ?MODULE, 'N290862', nearest}, {local, ?MODULE, 'N290862', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N290862', picked}, Picked),
        try
        case (not erlang:get({erlang:get({This, state}), hasViewRay})) of
            true ->
            erlang:error({'IllegalStateException', "Camera view ray unavailable"});
            false -> ok
        end,
        Range = (erlang:get({This, '$class'})):n(This, 2),
        case (not (Range > 0.0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({This, '$class'})):collect(This, (erlang:get({This, '$class'})):p(This, 1), erlang:get({This, selection})),
        erlang:put({local, ?MODULE, 'N290862', best}, (-1)),
        erlang:put({local, ?MODULE, 'N290862', nearest}, 'Double':'POSITIVE_INFINITY'()),
        lists:foreach(fun(Index) ->
            try
            Layer = (fun(Target_N291165) -> (erlang:get({Target_N291165, '$class'})):get(Target_N291165, Index) end)(erlang:get({This, selection})),
            case (erlang:get({Layer, '$class'})):isDestroyed(Layer) of
                true ->
                throw('$continue');
                false -> ok
            end,
            AnyType = allbinary_java:handout({Layer, gdObject}),
            case (not (fun(Target_N291298) -> (erlang:get({Target_N291298, '$class'})):has(Target_N291298, AnyType, "ProjectionDepth") end)(erlang:get({This, variables}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Z = (fun(Target_N291362) -> (erlang:get({Target_N291362, '$class'})):doubleValue(Target_N291362) end)(((fun(Target_N291375) -> (erlang:get({Target_N291375, '$class'})):get(Target_N291375, AnyType, "ProjectionZ") end)(erlang:get({This, variables})))),
            Depth = (fun(Target_N291450) -> (erlang:get({Target_N291450, '$class'})):doubleValue(Target_N291450) end)(((fun(Target_N291463) -> (erlang:get({Target_N291463, '$class'})):get(Target_N291463, AnyType, "ProjectionDepth") end)(erlang:get({This, variables})))),
            Hit = 'GDInstruction':boxHit(erlang:get({This, state}), Range, (erlang:get({AnyType, '$class'})):'X'(AnyType), (erlang:get({AnyType, '$class'})):'Y'(AnyType), (erlang:get({AnyType, '$class'})):'X2'(AnyType), (erlang:get({AnyType, '$class'})):'Y2'(AnyType), Z, Depth),
            case (Hit < erlang:get({local, ?MODULE, 'N290862', nearest})) of
                true ->
                erlang:put({local, ?MODULE, 'N290862', nearest}, Hit),
                erlang:put({local, ?MODULE, 'N290862', best}, Index);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, (fun(Target_N291764) -> (erlang:get({Target_N291764, '$class'})):size(Target_N291764) end)(erlang:get({This, selection})) - 1)),
        case (erlang:get({local, ?MODULE, 'N290862', best}) < 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        allbinary_java:rput({erlang:get({This, state}), intersectionX}, (erlang:get({erlang:get({This, state}), rayX}) + (erlang:get({local, ?MODULE, 'N290862', nearest}) * erlang:get({erlang:get({This, state}), rayDX})))),
        allbinary_java:rput({erlang:get({This, state}), intersectionY}, (erlang:get({erlang:get({This, state}), rayY}) + (erlang:get({local, ?MODULE, 'N290862', nearest}) * erlang:get({erlang:get({This, state}), rayDY})))),
        begin OutArrayCall_N292034 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N290862', picked}), (fun(Target_N292054) -> (erlang:get({Target_N292054, '$class'})):get(Target_N292054, erlang:get({local, ?MODULE, 'N290862', best})) end)(erlang:get({This, selection}))), allbinary_java:out_array_back({local, ?MODULE, 'N290862', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N292034 end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N290862'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
castViewRay(This, Argument1) ->
    'GDInstructionOperands':castViewRay(This, Argument1).

withRayMask(This, Name, Animation, Polygons) when (is_list(Name) orelse Name =:= undefined), is_integer(Animation), (is_tuple(Polygons) orelse Polygons =:= undefined) ->
        erlang:put({local, ?MODULE, 'N292273', masks}, array:new((((array:size(erlang:get({This, 'rayMasks_pGDInstruction'})) + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, undefined})),
        allbinary_java:array_copy_into({local, ?MODULE, 'N292273', masks}, erlang:get({This, 'rayMasks_pGDInstruction'}), 0, erlang:get({local, ?MODULE, 'N292273', masks}), 0, array:size(erlang:get({This, 'rayMasks_pGDInstruction'}))),
        OutWriterOld_N292439 = erlang:get({local, ?MODULE, 'N292273', masks}),
            erlang:put({local, ?MODULE, 'N292273', masks}, allbinary_java:rc_set(array:size(erlang:get({This, 'rayMasks_pGDInstruction'})), 'RayMask':new(Name, Animation, Polygons), erlang:get({local, ?MODULE, 'N292273', masks}))), allbinary_java:publish_array_update(OutWriterOld_N292439, erlang:get({local, ?MODULE, 'N292273', masks}), {local, ?MODULE, 'N292273', masks}),
        allbinary_java:took({This, 'rayMasks_pGDInstruction'}, allbinary_java:handout({local, ?MODULE, 'N292273', masks})),
        This;
withRayMask(This, Argument1, Argument2, Argument3) ->
    'GDInstructionOperands':withRayMask(This, Argument1, Argument2, Argument3).

hitPolygon(Points, X, Y, Dx, Dy, Far) when (is_tuple(Points) orelse Points =:= undefined), is_number(X), is_number(Y), is_number(Dx), is_number(Dy), is_boolean(Far) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N292649'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N292649'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N292649', best}]] end,
        try
        erlang:put({local, ?MODULE, 'N292649', best}, 'Double':'NaN'()),
        lists:foreach(fun(I) ->
            try
            Next = (((((I + 2) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) rem array:size(Points)),
            EdgeX = (array:get(Next, Points) - array:get(I, Points)),
            EdgeY = (array:get((((Next + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points) - array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points)),
            Cross = ((Dx * EdgeY) - (Dy * EdgeX)),
            case (erlang:abs(Cross) < 1.0e-10) of
                true ->
                throw('$continue');
                false -> ok
            end,
            Px = (array:get(I, Points) - X),
            Py = (array:get((((I + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000), Points) - Y),
            T = ((((Px * EdgeY) - (Py * EdgeX))) / Cross),
            U = ((((Px * Dy) - (Py * Dx))) / Cross),
            case ((((U < 0.0) orelse (U > 1.0)) orelse (T < 0.0)) orelse (T > 1.0)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case ('Double':isNaN(erlang:get({local, ?MODULE, 'N292649', best})) orelse (case Far of true -> (T > erlang:get({local, ?MODULE, 'N292649', best})); false -> (T < erlang:get({local, ?MODULE, 'N292649', best})) end)) of
                true ->
                erlang:put({local, ?MODULE, 'N292649', best}, T);
                false -> ok
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(Points) - 1, 2)),
        erlang:get({local, ?MODULE, 'N292649', best})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N292649'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
hitPolygon(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GDInstructionOperands':hitPolygon(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

spriteHit(This, AnyType, X, Y, Dx, Dy, Far) when is_number(X), is_number(Y), is_number(Dx), is_number(Dy), is_boolean(Far) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N293857'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N293857'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N293857', best}, {local, ?MODULE, 'N293857', polygon}]] end,
        try
        try
        lists:foreach(fun(Mask) ->
            try
            case ((not (fun(Target_N293884) -> (erlang:get({Target_N293884, '$class'})):equals(Target_N293884, erlang:get({AnyType, name})) end)(erlang:get({Mask, name}))) orelse (erlang:get({Mask, animation}) =/= erlang:get({AnyType, animation}))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            case ((erlang:get({AnyType, scaleX}) =:= 0) orelse (erlang:get({AnyType, scaleY}) =:= 0)) of
                true ->
                throw({'$return', 'Double':'NaN'()});
                false -> ok
            end,
            OriginX = case (erlang:get({AnyType, scaleX}) < 0) of true -> (erlang:get({AnyType, '$class'})):'X2'(AnyType); false -> (erlang:get({AnyType, '$class'})):'X'(AnyType) end,
            OriginY = case (erlang:get({AnyType, scaleY}) < 0) of true -> (erlang:get({AnyType, '$class'})):'Y2'(AnyType); false -> (erlang:get({AnyType, '$class'})):'Y'(AnyType) end,
            erlang:put({local, ?MODULE, 'N293857', best}, 'Double':'NaN'()),
            lists:foreach(fun(Item_N294284) -> erlang:put({local, ?MODULE, 'N293857', polygon}, Item_N294284),
                T = begin erlang:erase({'$out_array', 'hitPolygon', 6, 1}), erlang:put({'$out_array_taking', 'hitPolygon', 6, 1}, true), OutArrayCall_N294310 = 'GDInstruction':hitPolygon(allbinary_java:handout({local, ?MODULE, 'N293857', polygon}), (((X - OriginX)) / erlang:get({AnyType, scaleX})), (((Y - OriginY)) / erlang:get({AnyType, scaleY})), (Dx / erlang:get({AnyType, scaleX})), (Dy / erlang:get({AnyType, scaleY})), Far), erlang:erase({'$out_array_taking', 'hitPolygon', 6, 1}), case erlang:erase({'$out_array', 'hitPolygon', 6, 1}) of undefined -> ok; OutArray_N294327 -> allbinary_java:out_array_back({local, ?MODULE, 'N293857', polygon}, OutArray_N294327) end, OutArrayCall_N294310 end,
                case ('Double':isNaN(erlang:get({local, ?MODULE, 'N293857', best})) orelse (case Far of true -> (T > erlang:get({local, ?MODULE, 'N293857', best})); false -> (T < erlang:get({local, ?MODULE, 'N293857', best})) end)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N293857', best}, T);
                    false -> ok
                end
            end, allbinary_java:for_each_list(erlang:get({Mask, polygons}))),
            throw({'$return', erlang:get({local, ?MODULE, 'N293857', best})})
            catch throw:'$continue' -> ok end
        end, allbinary_java:for_each_list(erlang:get({This, 'rayMasks_pGDInstruction'}))),
        'GDInstruction':hit(X, Y, Dx, Dy, (erlang:get({AnyType, '$class'})):'X'(AnyType), (erlang:get({AnyType, '$class'})):'Y'(AnyType), (erlang:get({AnyType, '$class'})):'X2'(AnyType), (erlang:get({AnyType, '$class'})):'Y2'(AnyType), Far)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N293857'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
spriteHit(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'GDInstructionOperands':spriteHit(This, Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

% throws Exception
raycast(This, Picked) when (is_tuple(Picked) orelse Picked =:= undefined) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N295011'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N295011'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N295011', best}, {local, ?MODULE, 'N295011', found}, {local, ?MODULE, 'N295011', picked}]] end,
        try
        allbinary_java:took({local, ?MODULE, 'N295011', picked}, Picked),
        try
        X = (erlang:get({This, '$class'})):n(This, 1),
        Y = (erlang:get({This, '$class'})):n(This, 2),
        Polar = (erlang:get({This, 'type_pGDInstruction'}) =:= "Raycast"),
        First = (erlang:get({This, '$class'})):n(This, 3),
        Second = (erlang:get({This, '$class'})):n(This, 4),
        Dx = case Polar of true -> (math:cos(((First) * math:pi() / 180)) * Second); false -> (First - X) end,
        Dy = case Polar of true -> (math:sin(((First) * math:pi() / 180)) * Second); false -> (Second - Y) end,
        Far = erlang:get({This, 'inverted_pGDInstruction'}),
        erlang:put({local, ?MODULE, 'N295011', best}, float(case Far of true -> (-1); false -> 2 end)),
        erlang:put({local, ?MODULE, 'N295011', found}, (-1)),
        lists:foreach(fun(I) ->
            AnyType = allbinary_java:handout({(fun(Target_N295669) -> (erlang:get({Target_N295669, '$class'})):get(Target_N295669, I) end)(erlang:get({This, selection})), gdObject}),
            Radians = ((case Polar of true -> (erlang:get({AnyType, '$class'})):'Angle'(AnyType); false -> 0 end) * math:pi() / 180),
            Cos = math:cos(Radians),
            Sin = math:sin(Radians),
            Ox = ((X + (erlang:get({This, 'originX_pGDInstruction'}) * erlang:abs(allbinary_java:handout({AnyType, scaleX})))) - (erlang:get({AnyType, '$class'})):'CenterX'(AnyType)),
            Oy = ((Y + (erlang:get({This, 'originY_pGDInstruction'}) * erlang:abs(allbinary_java:handout({AnyType, scaleY})))) - (erlang:get({AnyType, '$class'})):'CenterY'(AnyType)),
            Fraction = (erlang:get({This, '$class'})):spriteHit(This, AnyType, (((erlang:get({AnyType, '$class'})):'CenterX'(AnyType) + (Ox * Cos)) + (Oy * Sin)), (((erlang:get({AnyType, '$class'})):'CenterY'(AnyType) + (Oy * Cos)) - (Ox * Sin)), ((Dx * Cos) + (Dy * Sin)), ((Dy * Cos) - (Dx * Sin)), Far),
            case case Far of true -> (Fraction >= erlang:get({local, ?MODULE, 'N295011', best})); false -> (Fraction =< erlang:get({local, ?MODULE, 'N295011', best})) end of
                true ->
                erlang:put({local, ?MODULE, 'N295011', best}, Fraction),
                erlang:put({local, ?MODULE, 'N295011', found}, I);
                false -> ok
            end
        end, allbinary_java:seq(0, (fun(Target_N296564) -> (erlang:get({Target_N296564, '$class'})):size(Target_N296564) end)(erlang:get({This, selection})) - 1)),
        case (erlang:get({local, ?MODULE, 'N295011', found}) < 0) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (fun(Target_N296666) -> (erlang:get({Target_N296666, '$class'})):set(Target_N296666, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 5), (X + (erlang:get({local, ?MODULE, 'N295011', best}) * Dx))) end)(erlang:get({This, variables})),
        (fun(Target_N296755) -> (erlang:get({Target_N296755, '$class'})):set(Target_N296755, erlang:get({This, scene}), (erlang:get({This, '$class'})):p(This, 6), (Y + (erlang:get({local, ?MODULE, 'N295011', best}) * Dy))) end)(erlang:get({This, variables})),
        case (erlang:get({This, 'resultNode_pGDInstruction'}) >= 0) of
            true ->
            Hits = (fun(Target_N296887) -> (erlang:get({Target_N296887, '$class'})):picks(Target_N296887, erlang:get({This, 'resultNode_pGDInstruction'})) end)(erlang:get({This, state})),
            lists:foreach(fun(Target) ->
                (erlang:get({Hits, '$class'})):consider(Hits, Target)
            end, allbinary_java:for_each_list(erlang:get({This, selection}))),
            (erlang:get({Hits, '$class'})):include(Hits, (fun(Target_N297039) -> (erlang:get({Target_N297039, '$class'})):get(Target_N297039, erlang:get({local, ?MODULE, 'N295011', found})) end)(erlang:get({This, selection})));
            false -> ok
        end,
        begin OutArrayCall_N297078 = (erlang:get({This, '$class'})):pick(This, allbinary_java:handout({local, ?MODULE, 'N295011', picked}), (fun(Target_N297098) -> (erlang:get({Target_N297098, '$class'})):get(Target_N297098, erlang:get({local, ?MODULE, 'N295011', found})) end)(erlang:get({This, selection}))), allbinary_java:out_array_back({local, ?MODULE, 'N295011', picked}, erlang:get({local, ?MODULE, 'N197823', picked})), OutArrayCall_N297078 end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N295011'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
raycast(This, Argument1) ->
    'GDInstructionOperands':raycast(This, Argument1).

