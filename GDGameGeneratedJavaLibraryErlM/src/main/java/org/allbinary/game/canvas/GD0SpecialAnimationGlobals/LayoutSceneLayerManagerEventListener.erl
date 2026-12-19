-module('LayoutSceneLayerManagerEventListener').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerManagerEventListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LayerManagerEventListener', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'gdGameGlobals_pLayoutSceneLayerManagerEventListener', undefined),
    ok.

        
new(GdGameGlobals) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GdGameGlobals),
    This.

'$init'(This, GdGameGlobals) ->
    'LayerManagerEventListener':'$init'(This),
    init_fields(This),
                erlang:put({This, 'gdGameGlobals_pLayoutSceneLayerManagerEventListener'}, GdGameGlobals).
        
% throws Exception
onDeleteLayerManagerEvent(This, LayerManagerEvent) ->
                LayerInterface = (erlang:get({LayerManagerEvent, '$class'})):getLayerInterface(LayerManagerEvent),
                (fun(Target_N71858) -> (erlang:get({Target_N71858, '$class'})):layerManagerEventListenerRemove(Target_N71858, LayerInterface) end)(erlang:get({This, 'gdGameGlobals_pLayoutSceneLayerManagerEventListener'})).

