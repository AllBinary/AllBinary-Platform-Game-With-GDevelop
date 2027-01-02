% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.canvas
% import java.util.WeakHashMap
% import java.util.concurrent.ConcurrentLinkedQueue
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.animation.Animation
% import org.allbinary.game.input.GDRGameInputProcessor
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.input.GameInputStrings
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.PlayerInput
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.game.canvas.GDSceneGlobals
% import org.allbinary.game.canvas.GDGameInputProcessor.PhysicalKey
% import org.allbinary.game.canvas.GDSpecialAnimation

-module('GDGameInputProcessor').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    allbinary_java:rput({?MODULE, 'LETTER_SCENES'}, 'WeakHashMap':new()),
    allbinary_java:rput({?MODULE, 'NO_LETTERS'}, 'ConcurrentLinkedQueue':new()),
    allbinary_java:rput({?MODULE, activeLetters}, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'NO_LETTERS'))),
    erlang:put({?MODULE, boundLetters}, 0),
    allbinary_java:rput({?MODULE, 'SPACE'}, 'PhysicalKey':new(32)),
    allbinary_java:rput({?MODULE, 'CONTROL'}, 'PhysicalKey':new(17)),
    allbinary_java:rput({?MODULE, 'RETURN'}, 'PhysicalKey':new(allbinary_java:handout(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')))),
    allbinary_java:took({?MODULE, 'DIGITS'}, 'GDGameInputProcessor':createDigitKeys()),
    ok.

init_fields(This) ->
    allbinary_java:rput({This,logUtil}, 'LogUtil':getInstance()),
    allbinary_java:rput({This,'gameInputStrings_pGDGameInputProcessor'}, 'GameInputStrings':getInstance()),
    erlang:put({This,'heldLetters_pGDGameInputProcessor'}, array:new(26, {default, false})),
    allbinary_java:rput({This,'currentLetters_pGDGameInputProcessor'}, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'NO_LETTERS'))),
    allbinary_java:took({This,'digitEvents_pGDGameInputProcessor'}, (erlang:get({This, '$class'})):createDigitEvents(This)),
    allbinary_java:rput({This,'physicalSpace_pGDGameInputProcessor'}, 'GameKeyEvent':createEvent(This, 0, erlang:get({erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'SPACE')), 'code_pPhysicalKey'}))),
    allbinary_java:rput({This,'physicalControl_pGDGameInputProcessor'}, 'GameKeyEvent':createEvent(This, 0, erlang:get({erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'CONTROL')), 'code_pPhysicalKey'}))),
    allbinary_java:rput({This,'gameKeyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,'removalGameKeyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,'keyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,'removalKeyEventList_pGDGameInputProcessor'}, 'BasicArrayListD':new()),
    allbinary_java:rput({This,'playerGameInput_pGDGameInputProcessor'}, 'PlayerInput':new(erlang:get({This, 'keyEventList_pGDGameInputProcessor'}), erlang:get({This, 'removalKeyEventList_pGDGameInputProcessor'}), erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'}), erlang:get({This, 'removalGameKeyEventList_pGDGameInputProcessor'}), 0)),
    ok.

'$fields'() -> [logUtil, 'gameInputStrings_pGDGameInputProcessor', 'heldLetters_pGDGameInputProcessor', 'currentLetters_pGDGameInputProcessor', 'digitEvents_pGDGameInputProcessor', 'physicalSpace_pGDGameInputProcessor', 'physicalControl_pGDGameInputProcessor', 'gameKeyEventList_pGDGameInputProcessor', 'removalGameKeyEventList_pGDGameInputProcessor', 'keyEventList_pGDGameInputProcessor', 'removalKeyEventList_pGDGameInputProcessor', 'playerGameInput_pGDGameInputProcessor'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


enqueueBoundLetter(Letter, Down) when is_integer(Letter), is_boolean(Down) ->
        try
        case (((Letter < $A) orelse (Letter > $Z)) orelse (((erlang:get(allbinary_java:static_key('GDGameInputProcessor', boundLetters)) band ((((1 bsl ((((Letter - $A) + 16#80000000) band 16#FFFFFFFF - 16#80000000))) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))) =:= 0)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        'GDGameInputProcessor':enqueueLetter(Letter, Down)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

registerLetterInput(Scene) ->
        begin % synchronized
            case (not (fun(Target_N66673) -> (erlang:get({Target_N66673, '$class'})):containsKey(Target_N66673, Scene) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'LETTER_SCENES')))) of
                true ->
                (fun(Target_N66717) -> (erlang:get({Target_N66717, '$class'})):put(Target_N66717, Scene, 'ConcurrentLinkedQueue':new()) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'LETTER_SCENES')));
                false -> ok
            end
        end.

enqueueLetter(Letter, Down) when is_integer(Letter), is_boolean(Down) ->
        try
        Events = erlang:get(allbinary_java:static_key('GDGameInputProcessor', activeLetters)),
        case (((Events =:= erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'NO_LETTERS'))) orelse (Letter < $A)) orelse (Letter > $Z)) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        (erlang:get({Events, '$class'})):offer(Events, case Down of true -> Letter; false -> (((-Letter) + 16#80000000) band 16#FFFFFFFF - 16#80000000) end),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processLetters(This, Globals, Manager) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67234'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67234'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N67234', events}, {local, ?MODULE, 'N67234', key}, {local, ?MODULE, 'N67234', bindings}, {local, ?MODULE, 'N67234', key}]] end,
        try
        try
        erlang:put({local, ?MODULE, 'N67234', events}, undefined),
        Polled = (fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):polledLetterMask(Target_N67305) end)(erlang:get({Globals, instructions})),
        begin % synchronized
            case ((Polled =/= 0) andalso (not (fun(Target_N67377) -> (erlang:get({Target_N67377, '$class'})):containsKey(Target_N67377, Globals) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'LETTER_SCENES'))))) of
                true ->
                'GDGameInputProcessor':registerLetterInput(Globals);
                false -> ok
            end,
            case (not (fun(Target_N67460) -> (erlang:get({Target_N67460, '$class'})):containsKey(Target_N67460, Globals) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'LETTER_SCENES')))) of
                true ->
                erlang:put({local, ?MODULE, 'N67234', key}, $a),
                try (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N67234', key}) =< $z) andalso (erlang:get({local, ?MODULE, 'N67234', key}) < array:size(erlang:get({Globals, inputProcessorArray})))) of true ->
                    case allbinary_java:instance_of(array:get(erlang:get({local, ?MODULE, 'N67234', key}), erlang:get({Globals, inputProcessorArray})), 'GDRGameInputProcessor') of
                        true ->
                        'GDGameInputProcessor':registerLetterInput(Globals),
                        throw('$break');
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N67234', key}, ((erlang:get({local, ?MODULE, 'N67234', key}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)),
                    Loop();
                false -> ok end end)() catch throw:'$break' -> ok end;
                false -> ok
            end,
            allbinary_java:took({local, ?MODULE, 'N67234', events}, (fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):getOrDefault(Target_N67716, Globals, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'NO_LETTERS'))) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'LETTER_SCENES'))))
        end,
        case (erlang:get({This, 'currentLetters_pGDGameInputProcessor'}) =/= erlang:get({local, ?MODULE, 'N67234', events})) of
            true ->
            lists:foreach(fun(I) ->
                OutWriterOld_N67831 = erlang:get({This, 'heldLetters_pGDGameInputProcessor'}),
            erlang:put({This, 'heldLetters_pGDGameInputProcessor'}, array:set(I, false, erlang:get({This, 'heldLetters_pGDGameInputProcessor'}))), allbinary_java:publish_array_update(OutWriterOld_N67831, erlang:get({This, 'heldLetters_pGDGameInputProcessor'}), {This, 'heldLetters_pGDGameInputProcessor'})
            end, allbinary_java:seq(0, array:size(erlang:get({This, 'heldLetters_pGDGameInputProcessor'})) - 1)),
            allbinary_java:rput({This, 'currentLetters_pGDGameInputProcessor'}, allbinary_java:handout({local, ?MODULE, 'N67234', events}));
            false -> ok
        end,
        allbinary_java:rput(allbinary_java:static_key('GDGameInputProcessor', activeLetters), allbinary_java:handout({local, ?MODULE, 'N67234', events})),
        case (erlang:get({local, ?MODULE, 'N67234', events}) =:= erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'NO_LETTERS'))) of
            true ->
            erlang:put(allbinary_java:static_key('GDGameInputProcessor', boundLetters), 0),
            throw({'$return', ok});
            false -> ok
        end,
        Edge = (fun(Target_N68095) -> (erlang:get({Target_N68095, '$class'})):poll(Target_N68095) end)(erlang:get({local, ?MODULE, 'N67234', events})),
        case (Edge =/= undefined) of
            true ->
            Letter = erlang:abs(Edge),
            (fun(Target_N68215) -> (erlang:get({Target_N68215, '$class'})):key(Target_N68215, Letter, (Edge > 0)) end)(erlang:get({Globals, instructions})),
            OutWriterOld_N68271 = erlang:get({This, 'heldLetters_pGDGameInputProcessor'}),
            erlang:put({This, 'heldLetters_pGDGameInputProcessor'}, array:set((((Letter - $A) + 16#80000000) band 16#FFFFFFFF - 16#80000000), (Edge > 0), erlang:get({This, 'heldLetters_pGDGameInputProcessor'}))), allbinary_java:publish_array_update(OutWriterOld_N68271, erlang:get({This, 'heldLetters_pGDGameInputProcessor'}), {This, 'heldLetters_pGDGameInputProcessor'});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67234', bindings}, Polled),
        lists:foreach(fun(I) ->
            try
            Code = ((($a + I) + 16#80000000) band 16#FFFFFFFF - 16#80000000),
            case ((Code >= array:size(erlang:get({Globals, inputProcessorArray}))) orelse (not allbinary_java:instance_of(array:get(Code, erlang:get({Globals, inputProcessorArray})), 'GDRGameInputProcessor'))) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67234', bindings}, (erlang:get({local, ?MODULE, 'N67234', bindings}) bor (((1 bsl I) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            Released = ((Edge =/= undefined) andalso (Edge =:= (((-((($A + I) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) + 16#80000000) band 16#FFFFFFFF - 16#80000000))),
            case ((not array:get(I, erlang:get({This, 'heldLetters_pGDGameInputProcessor'}))) andalso (not Released)) of
                true ->
                throw('$continue');
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67234', key}, 'GameKeyEvent':createEvent(This, 0, Code)),
            case Released of
                true ->
                (fun(Target_N68861) -> (erlang:get({Target_N68861, '$class'})):processReleasedEvent(Target_N68861, Manager, erlang:get({local, ?MODULE, 'N67234', key})) end)(array:get(Code, erlang:get({Globals, inputProcessorArray})));
                false ->
                (fun(Target_N68795) -> (erlang:get({Target_N68795, '$class'})):processEvent(Target_N68795, Manager, erlang:get({local, ?MODULE, 'N67234', key})) end)(array:get(Code, erlang:get({Globals, inputProcessorArray})))
            end
            catch throw:'$continue' -> ok end
        end, allbinary_java:seq(0, array:size(erlang:get({This, 'heldLetters_pGDGameInputProcessor'})) - 1)),
        allbinary_java:rput(allbinary_java:static_key('GDGameInputProcessor', boundLetters), erlang:get({local, ?MODULE, 'N67234', bindings}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67234'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

createDigitKeys() ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69402'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69402'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69402', keys}]] end,
        try
        erlang:put({local, ?MODULE, 'N69402', keys}, array:new(10, {default, undefined})),
        erlang:put({local, ?MODULE, 'N69402', keys}, allbinary_java:rc_set(0, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'RETURN')), erlang:get({local, ?MODULE, 'N69402', keys}))),
        lists:foreach(fun(Digit) ->
            erlang:put({local, ?MODULE, 'N69402', keys}, allbinary_java:rc_set(Digit, 'PhysicalKey':new((erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')) + Digit)), erlang:get({local, ?MODULE, 'N69402', keys})))
        end, allbinary_java:seq(1, array:size(erlang:get({local, ?MODULE, 'N69402', keys})) - 1)),
        allbinary_java:handout({local, ?MODULE, 'N69402', keys})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69402'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

createDigitEvents(This) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N69712'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N69712'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N69712', events}]] end,
        try
        erlang:put({local, ?MODULE, 'N69712', events}, array:new(array:size(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'DIGITS'))), {default, undefined})),
        lists:foreach(fun(Digit) ->
            erlang:put({local, ?MODULE, 'N69712', events}, allbinary_java:rc_set(Digit, 'GameKeyEvent':createEvent(This, 0, erlang:get({array:get(Digit, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'DIGITS'))), 'code_pPhysicalKey'})), erlang:get({local, ?MODULE, 'N69712', events})))
        end, allbinary_java:seq(0, array:size(erlang:get({local, ?MODULE, 'N69712', events})) - 1)),
        allbinary_java:handout({local, ?MODULE, 'N69712', events})
        after
            erlang:put({'$locals_depth', ?MODULE, 'N69712'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

enqueueDigit(Digit, Down) when is_integer(Digit), is_boolean(Down) ->
        (fun(Target_N70025) -> (erlang:get({Target_N70025, '$class'})):enqueue(Target_N70025, Down) end)(array:get(Digit, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'DIGITS')))).

enqueueControl(Down) when is_boolean(Down) ->
        (fun(Target_N70317) -> (erlang:get({Target_N70317, '$class'})):enqueue(Target_N70317, Down) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'CONTROL'))).

enqueueSpace(Down) when is_boolean(Down) ->
        (fun(Target_N70409) -> (erlang:get({Target_N70409, '$class'})):enqueue(Target_N70409, Down) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'SPACE'))).

enqueueReturn(Down) when is_boolean(Down) ->
        (fun(Target_N70501) -> (erlang:get({Target_N70501, '$class'})):enqueue(Target_N70501, Down) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'RETURN'))).

% throws Exception
process(This, AllbinaryLayerManager, SpecialAnimation) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70867'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70867'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N70867', gameKeyEvent}, {local, ?MODULE, 'N70867', keyAsInteger}]] end,
        try
        try
        case (SpecialAnimation =:= 'SpecialAnimation':getInstance()) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Globals = (erlang:get({(SpecialAnimation), '$class'})):getGlobals((SpecialAnimation)),
        (erlang:get({This, '$class'})):processLetters(This, Globals, AllbinaryLayerManager),
        (fun(Target_N71034) -> (erlang:get({Target_N71034, '$class'})):process(Target_N71034, Globals, AllbinaryLayerManager, erlang:get({This, 'physicalSpace_pGDGameInputProcessor'})) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'SPACE'))),
        (fun(Target_N71092) -> (erlang:get({Target_N71092, '$class'})):process(Target_N71092, Globals, AllbinaryLayerManager, erlang:get({This, 'physicalControl_pGDGameInputProcessor'})) end)(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'CONTROL'))),
        lists:foreach(fun(Digit) ->
            (fun(Target_N71158) -> (erlang:get({Target_N71158, '$class'})):process(Target_N71158, Globals, AllbinaryLayerManager, array:get(Digit, erlang:get({This, 'digitEvents_pGDGameInputProcessor'}))) end)(array:get(Digit, erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'DIGITS'))))
        end, allbinary_java:seq(0, array:size(erlang:get(allbinary_java:static_key('GDGameInputProcessor', 'DIGITS'))) - 1)),
        erlang:put({local, ?MODULE, 'N70867', gameKeyEvent}, undefined),
        Size = (fun(Target_N71364) -> (erlang:get({Target_N71364, '$class'})):size(Target_N71364) end)(erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70867', gameKeyEvent}, (fun(Target_N71421) -> (erlang:get({Target_N71421, '$class'})):get(Target_N71421, Index) end)(erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N71465) -> (erlang:get({Target_N71465, '$class'})):key(Target_N71465, (fun(Target_N71490) -> (erlang:get({Target_N71490, '$class'})):getKey(Target_N71490) end)(erlang:get({local, ?MODULE, 'N70867', gameKeyEvent})), true) end)(erlang:get({Globals, instructions})),
            (fun(Target_N71520) -> (erlang:get({Target_N71520, '$class'})):processEvent(Target_N71520, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N70867', gameKeyEvent})) end)(array:get((fun(Target_N71530) -> (erlang:get({Target_N71530, '$class'})):getKey(Target_N71530) end)(erlang:get({local, ?MODULE, 'N70867', gameKeyEvent})), erlang:get({Globals, inputProcessorArray})))
        end, allbinary_java:seq(0, Size - 1)),
        Size2 = (fun(Target_N71672) -> (erlang:get({Target_N71672, '$class'})):size(Target_N71672) end)(erlang:get({This, 'removalGameKeyEventList_pGDGameInputProcessor'})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70867', gameKeyEvent}, (fun(Target_N71729) -> (erlang:get({Target_N71729, '$class'})):get(Target_N71729, Index) end)(erlang:get({This, 'removalGameKeyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N71773) -> (erlang:get({Target_N71773, '$class'})):key(Target_N71773, (fun(Target_N71798) -> (erlang:get({Target_N71798, '$class'})):getKey(Target_N71798) end)(erlang:get({local, ?MODULE, 'N70867', gameKeyEvent})), false) end)(erlang:get({Globals, instructions})),
            (fun(Target_N71828) -> (erlang:get({Target_N71828, '$class'})):processReleasedEvent(Target_N71828, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N70867', gameKeyEvent})) end)(array:get((fun(Target_N71838) -> (erlang:get({Target_N71838, '$class'})):getKey(Target_N71838) end)(erlang:get({local, ?MODULE, 'N70867', gameKeyEvent})), erlang:get({Globals, inputProcessorArray})))
        end, allbinary_java:seq(0, Size2 - 1)),
        erlang:put({local, ?MODULE, 'N70867', keyAsInteger}, undefined),
        Size3 = (fun(Target_N72007) -> (erlang:get({Target_N72007, '$class'})):size(Target_N72007) end)(erlang:get({This, 'keyEventList_pGDGameInputProcessor'})),
        case (Size3 > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N70867', keyAsInteger}, (fun(Target_N72081) -> (erlang:get({Target_N72081, '$class'})):get(Target_N72081, 0) end)(erlang:get({This, 'keyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N72121) -> (erlang:get({Target_N72121, '$class'})):process(Target_N72121, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N70867', keyAsInteger})) end)(array:get(0, erlang:get({Globals, anyKeyProcessorArray})));
            false -> ok
        end,
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70867', keyAsInteger}, (fun(Target_N72202) -> (erlang:get({Target_N72202, '$class'})):get(Target_N72202, Index) end)(erlang:get({This, 'keyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N72246) -> (erlang:get({Target_N72246, '$class'})):process(Target_N72246, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N70867', keyAsInteger})) end)(array:get((fun(Target_N72256) -> (erlang:get({Target_N72256, '$class'})):intValue(Target_N72256) end)(erlang:get({local, ?MODULE, 'N70867', keyAsInteger})), erlang:get({Globals, unmappedInputProcessorArray})))
        end, allbinary_java:seq(0, Size3 - 1)),
        Size4 = (fun(Target_N72402) -> (erlang:get({Target_N72402, '$class'})):size(Target_N72402) end)(erlang:get({This, 'removalKeyEventList_pGDGameInputProcessor'})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70867', keyAsInteger}, (fun(Target_N72459) -> (erlang:get({Target_N72459, '$class'})):get(Target_N72459, Index) end)(erlang:get({This, 'removalKeyEventList_pGDGameInputProcessor'}))),
            (fun(Target_N72503) -> (erlang:get({Target_N72503, '$class'})):processReleased(Target_N72503, AllbinaryLayerManager, erlang:get({local, ?MODULE, 'N70867', keyAsInteger})) end)(array:get((fun(Target_N72513) -> (erlang:get({Target_N72513, '$class'})):intValue(Target_N72513) end)(erlang:get({local, ?MODULE, 'N70867', keyAsInteger})), erlang:get({Globals, unmappedInputProcessorArray})))
        end, allbinary_java:seq(0, Size4 - 1)),
        (erlang:get({This, '$class'})):processInput(This, AllbinaryLayerManager)
        catch throw:{'$return', ReturnValue} -> ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N70867'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
processInput(This, AllbinaryLayerManager) ->
        try
            (fun(Target_N72765) -> (erlang:get({Target_N72765, '$class'})):update(Target_N72765) end)(erlang:get({This, 'playerGameInput_pGDGameInputProcessor'}))
        catch Class_N72754:Exception_N72754:Stack_N72754 when Exception_N72754 =/= '$break', Exception_N72754 =/= '$continue', (not is_tuple(Exception_N72754) orelse (element(1, Exception_N72754) =/= '$return' andalso element(1, Exception_N72754) =/= '$break' andalso element(1, Exception_N72754) =/= '$continue')) ->
            case allbinary_java:catch_index(Exception_N72754, [['Exception']]) of
            1 -> E = Exception_N72754,
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N72850) -> (erlang:get({Target_N72850, '$class'})):putF(Target_N72850, allbinary_java:handout({CommonStrings, 'EXCEPTION'}), This, allbinary_java:handout({erlang:get({This, 'gameInputStrings_pGDGameInputProcessor'}), 'PROCESS_INPUT'})) end)(erlang:get({This, logUtil}));
            _ -> erlang:raise(Class_N72754, Exception_N72754, Stack_N72754) end
        end.

getPlayerGameInput(This) ->
        erlang:get({This, 'playerGameInput_pGDGameInputProcessor'}).

getGameKeyEventList(This) ->
        erlang:get({This, 'gameKeyEventList_pGDGameInputProcessor'}).

