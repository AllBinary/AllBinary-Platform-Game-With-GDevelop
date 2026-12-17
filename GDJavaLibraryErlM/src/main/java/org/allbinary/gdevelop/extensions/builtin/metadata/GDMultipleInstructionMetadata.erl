% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.metadata

-module('GDMultipleInstructionMetadata').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.metadata').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, expression, undefined),
    allbinary_java:init_field(This, conditionInstructionMetadata, undefined),
    allbinary_java:init_field(This, actionInstructionMetadata, undefined),
    ok.


new(Expression, ConditionInstructionMetadata, ActionInstructionMetadata) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Expression, ConditionInstructionMetadata, ActionInstructionMetadata),
    This.

'$init'(This, Expression, ConditionInstructionMetadata, ActionInstructionMetadata) ->
    init_fields(This),
        erlang:put({This, expression}, Expression),
        erlang:put({This, conditionInstructionMetadata}, ConditionInstructionMetadata),
        erlang:put({This, actionInstructionMetadata}, ActionInstructionMetadata).

addParameter(This, Type, Label, OptionalObjectType, ParameterIsOptional) when (is_list(Type) orelse Type =:= undefined), (is_list(Label) orelse Label =:= undefined), (is_list(OptionalObjectType) orelse OptionalObjectType =:= undefined), is_boolean(ParameterIsOptional) ->
        (fun(Target_N65888) -> (erlang:get({Target_N65888, '$class'})):addParameter(Target_N65888, Type, Label, OptionalObjectType, ParameterIsOptional) end)(erlang:get({This, expression})),
        (fun(Target_N65950) -> (erlang:get({Target_N65950, '$class'})):addParameter(Target_N65950, Type, Label, OptionalObjectType, ParameterIsOptional) end)(erlang:get({This, conditionInstructionMetadata})),
        (fun(Target_N66012) -> (erlang:get({Target_N66012, '$class'})):addParameter(Target_N66012, Type, Label, OptionalObjectType, ParameterIsOptional) end)(erlang:get({This, actionInstructionMetadata})),
        This.

useStandardParameters(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):useStandardRelationalOperatorParameters(Target_N66210, Type) end)(erlang:get({This, conditionInstructionMetadata})),
        (fun(Target_N66248) -> (erlang:get({Target_N66248, '$class'})):useStandardOperatorParameters(Target_N66248, Type) end)(erlang:get({This, actionInstructionMetadata})),
        This.

