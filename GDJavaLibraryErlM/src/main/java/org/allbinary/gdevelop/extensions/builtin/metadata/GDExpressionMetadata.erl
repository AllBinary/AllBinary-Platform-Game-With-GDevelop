% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.metadata
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDExpressionMetadata').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.metadata').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, 'stringUtil_pGDExpressionMetadata'}, 'StringUtil':getInstance()),
    erlang:put({This, 'parameterFactory_pGDExpressionMetadata'}, 'GDParameterFactory':getInstance()),
    allbinary_java:init_field(This, returnType, undefined),
    allbinary_java:init_field(This, fullname, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, group, undefined),
    allbinary_java:init_field(This, smallIconFilename, undefined),
    allbinary_java:init_field(This, extensionNamespace, undefined),
    allbinary_java:init_field(This, isPrivate, false),
    erlang:put({This, parameterMetadataList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, shown, false),
    erlang:put({This, helpPath}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(ReturnType, ExtensionNamespace, Name, Fullname, Description, Group, Smallicon) when (is_list(ReturnType) orelse ReturnType =:= undefined), (is_list(ExtensionNamespace) orelse ExtensionNamespace =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ReturnType, ExtensionNamespace, Name, Fullname, Description, Group, Smallicon),
    This.

'$init'(This, ReturnType, ExtensionNamespace, Name, Fullname, Description, Group, Smallicon) when (is_list(ReturnType) orelse ReturnType =:= undefined), (is_list(ExtensionNamespace) orelse ExtensionNamespace =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
    init_fields(This),
        erlang:put({This, returnType}, ReturnType),
        erlang:put({This, extensionNamespace}, ExtensionNamespace),
        erlang:put({This, fullname}, Fullname),
        erlang:put({This, description}, Description),
        erlang:put({This, group}, Group),
        erlang:put({This, shown}, true),
        erlang:put({This, smallIconFilename}, Smallicon),
        erlang:put({This, isPrivate}, false).

addParameter(This, Type, Description, OptionalObjectType, ParameterIsOptional) when (is_list(Type) orelse Type =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(OptionalObjectType) orelse OptionalObjectType =:= undefined), is_boolean(ParameterIsOptional) ->
        SupplementaryInformation = case (((fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):isObject(Target_N66586, Type) end)(erlang:get({This, 'parameterFactory_pGDExpressionMetadata'})) orelse (fun(Target_N66616) -> (erlang:get({Target_N66616, '$class'})):isBehavior(Target_N66616, Type) end)(erlang:get({This, 'parameterFactory_pGDExpressionMetadata'})))) of true -> (case (OptionalObjectType =:= "") of true -> erlang:get({erlang:get({This, 'stringUtil_pGDExpressionMetadata'}), 'EMPTY_STRING'}); false -> allbinary_java:string_concat([erlang:get({This, extensionNamespace}), OptionalObjectType]) end); false -> OptionalObjectType end,
        ParameterMetadata = 'GDParameterMetadata':new(Type, SupplementaryInformation, ParameterIsOptional, Description, false),
        (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):add(Target_N66828, ParameterMetadata) end)(erlang:get({This, parameterMetadataList})),
        This.

addCodeOnlyParameter(This, Type, SupplementaryInformation) when (is_list(Type) orelse Type =:= undefined), (is_list(SupplementaryInformation) orelse SupplementaryInformation =:= undefined) ->
        ParameterMetadata = 'GDParameterMetadata':new(Type, SupplementaryInformation, false, erlang:get({erlang:get({This, 'stringUtil_pGDExpressionMetadata'}), 'EMPTY_STRING'}), true),
        (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):add(Target_N67086, ParameterMetadata) end)(erlang:get({This, parameterMetadataList})),
        This.

setHidden(This) ->
        erlang:put({This, shown}, false),
        This.

