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
% import org.allbinary.game.paint.GameScrollMenuPaintable
% import org.allbinary.game.paint.MainGameDemoStatePaintable
% import org.allbinary.game.paint.OwnershipPaintable
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.paint.Paintable

-module('GDGameMenuPaintable').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameScrollMenuPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameScrollMenuPaintable', Function, Arguments).

init_fields(This) ->
    ok.


new(Paintable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Paintable),
    This.

'$init'(This, Paintable) ->
        'GameScrollMenuPaintable':'$init'(This, 'MainGameDemoStatePaintable':new('OwnershipPaintable':getInstance(), Paintable), 'OwnershipPaintable':getInstance(), 'GDGameHelpPaintable':getInstance(), erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})),
        init_fields(This).

