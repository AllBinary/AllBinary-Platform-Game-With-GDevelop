% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GDDialogueBox
% import java.util.ArrayList
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.canvas.GDDialogueBox

-module('GDDialogueBox_Line').
-allbinary_package('org.allbinary.game.canvas.GDDialogueBox').
-allbinary_java_name('Line').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'speaker_pGDDialogueBox_Line', undefined),
    allbinary_java:init_field(This, 'body_pGDDialogueBox_Line', undefined),
    allbinary_java:init_field(This, 'portrait_pGDDialogueBox_Line', undefined),
    ok.

'$fields'() -> ['speaker_pGDDialogueBox_Line', 'body_pGDDialogueBox_Line', 'portrait_pGDDialogueBox_Line'].


new(Speaker, Body, Portrait) when (is_list(Speaker) orelse Speaker =:= undefined), (is_list(Body) orelse Body =:= undefined), (is_list(Portrait) orelse Portrait =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Speaker, Body, Portrait),
    This.

'$init'(This, Speaker, Body, Portrait) when (is_list(Speaker) orelse Speaker =:= undefined), (is_list(Body) orelse Body =:= undefined), (is_list(Portrait) orelse Portrait =:= undefined) ->
    init_fields(This),
        allbinary_java:rput({This, 'speaker_pGDDialogueBox_Line'}, Speaker),
        allbinary_java:rput({This, 'body_pGDDialogueBox_Line'}, Body),
        allbinary_java:rput({This, 'portrait_pGDDialogueBox_Line'}, Portrait).

