% Generated Code Do Not Modify
% package org.allbinary.game.layer.GDSkeletalSprite
% import java.util.HashMap
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.game.layer.GDSkeletalSprite
% import org.allbinary.game.layer.GDWorldImage

-module('GDSkeletalSprite_Texture').
-allbinary_package('org.allbinary.game.layer.GDSkeletalSprite').
-allbinary_java_name('Texture').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    allbinary_java:init_field(This, pixels, undefined),
    ok.

'$fields'() -> [width, height, pixels].


new(Asset) when (is_list(Asset) orelse Asset =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Asset),
    This.

'$init'(This, Asset) when (is_list(Asset) orelse Asset =:= undefined) ->
    init_fields(This),
        Source = 'GDWorldImage':load(Asset),
        erlang:put({This, width}, (erlang:get({Source, '$class'})):getWidth(Source)),
        erlang:put({This, height}, (erlang:get({Source, '$class'})):getHeight(Source)),
        erlang:put({This, pixels}, array:new((((erlang:get({This, width}) * erlang:get({This, height})) + 16#80000000) band 16#FFFFFFFF - 16#80000000), {default, 0})),
        begin erlang:erase({'$out_array', 'getRGB', 7, 1}), erlang:put({'$out_array_taking', 'getRGB', 7, 1}, true), OutArrayCall_N65962 = (erlang:get({Source, '$class'})):getRGB(Source, allbinary_java:handout({This, pixels}), 0, erlang:get({This, width}), 0, 0, erlang:get({This, width}), erlang:get({This, height})), erlang:erase({'$out_array_taking', 'getRGB', 7, 1}), case erlang:erase({'$out_array', 'getRGB', 7, 1}) of undefined -> ok; OutArray_N65979 -> allbinary_java:out_array_back({This, pixels}, OutArray_N65979) end, OutArrayCall_N65962 end.

