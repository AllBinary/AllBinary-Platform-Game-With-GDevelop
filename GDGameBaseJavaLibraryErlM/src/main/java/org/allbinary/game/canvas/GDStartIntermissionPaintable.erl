-module('GDStartIntermissionPaintable').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StartIntermissionPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StartIntermissionPaintable', Function, Arguments).

init_fields(This) ->
    ok.

        
new(CombatGameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CombatGameCanvas),
    This.

'$init'(This, CombatGameCanvas) ->
                'StartIntermissionPaintable':'$init'(This, CombatGameCanvas, array:from_list([erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})]), erlang:get({'BasicColorFactory':getInstance(), 'RED'}), 'MidpFont':getDefaultFont()),
                init_fields(This),
                erlang:put({This, lineYOffsetArray}, array:from_list([0])).
