% Generated Code Do Not Modify
% package org.allbinary.game.canvas

-module('GDVoiceRecognition').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    erlang:put({This,'status_pGDVoiceRecognition'}, ""),
    erlang:put({This,'error_pGDVoiceRecognition'}, ""),
    erlang:put({This,'result_pGDVoiceRecognition'}, ""),
    allbinary_java:init_field(This, 'success_pGDVoiceRecognition', false),
    allbinary_java:init_field(This, 'failed_pGDVoiceRecognition', false),
    ok.

'$fields'() -> ['status_pGDVoiceRecognition', 'error_pGDVoiceRecognition', 'result_pGDVoiceRecognition', 'success_pGDVoiceRecognition', 'failed_pGDVoiceRecognition'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


listen(This, Language) when (is_list(Language) orelse Language =:= undefined) ->
        (erlang:get({This, '$class'})):reject(This, "Speech recognition unavailable").

'begin'(This, Message) when (is_list(Message) orelse Message =:= undefined) ->
        erlang:put({This, 'success_pGDVoiceRecognition'}, false),
        erlang:put({This, 'failed_pGDVoiceRecognition'}, false),
        erlang:put({This, 'error_pGDVoiceRecognition'}, ""),
        erlang:put({This, 'result_pGDVoiceRecognition'}, ""),
        allbinary_java:rput({This, 'status_pGDVoiceRecognition'}, Message).

reject(This, Message) when (is_list(Message) orelse Message =:= undefined) ->
        (erlang:get({This, '$class'})):'begin'(This, Message),
        allbinary_java:rput({This, 'error_pGDVoiceRecognition'}, Message),
        erlang:put({This, 'failed_pGDVoiceRecognition'}, true).

recognized(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        (erlang:get({This, '$class'})):'begin'(This, "Recognized"),
        allbinary_java:rput({This, 'result_pGDVoiceRecognition'}, Text),
        erlang:put({This, 'success_pGDVoiceRecognition'}, true).

success(This) ->
        erlang:get({This, 'success_pGDVoiceRecognition'}).

failed(This) ->
        erlang:get({This, 'failed_pGDVoiceRecognition'}).

status(This) ->
        erlang:get({This, 'status_pGDVoiceRecognition'}).

error(This) ->
        erlang:get({This, 'error_pGDVoiceRecognition'}).

result(This) ->
        erlang:get({This, 'result_pGDVoiceRecognition'}).

