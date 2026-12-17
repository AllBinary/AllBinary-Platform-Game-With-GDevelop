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
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.gd.input.GDGameGameInputMappingFactory
% import org.allbinary.animation.AnimationInterface
% import org.allbinary.game.paint.help.HelpPaintable
% import org.allbinary.game.paint.help.InputMappingHelpPaintable
% import org.allbinary.graphics.color.BasicColorFactory

-module('GDGameInputMappingHelpPaintable').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AnimationInterface
-allbinary_super(['InputMappingHelpPaintable']).
-allbinary_implements(['AnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputMappingHelpPaintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'GDGameInputMappingHelpPaintable':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GDGameInputMappingHelpPaintable', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'InputMappingHelpPaintable':'$init'(This, (fun(Target_N65904) -> (erlang:get({Target_N65904, '$class'})):get(Target_N65904) end)('GDGameGameInputMappingFactory':getInstance()), erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})),
        init_fields(This).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
paintXY(This, Argument1, Argument2, Argument3) ->
    'InputMappingHelpPaintable':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        ok;
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'InputMappingHelpPaintable':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

% throws Exception
nextFrame(This) ->
        ok.

