% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.metadata
% import org.allbinary.logic.string.StringUtil

-module('GDParameterMetadata').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.metadata').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, supplementaryInformation, undefined),
    allbinary_java:init_field(This, optional, false),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, codeOnly, false),
    erlang:put({This, 'longDescription_pGDParameterMetadata'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'defaultValue_pGDParameterMetadata'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'name_pGDParameterMetadata'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Type, SupplementaryInformation, Optional, Description, CodeOnly) when (is_list(Type) orelse Type =:= undefined), (is_list(SupplementaryInformation) orelse SupplementaryInformation =:= undefined), is_boolean(Optional), (is_list(Description) orelse Description =:= undefined), is_boolean(CodeOnly) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Type, SupplementaryInformation, Optional, Description, CodeOnly),
    This.

'$init'(This, Type, SupplementaryInformation, Optional, Description, CodeOnly) when (is_list(Type) orelse Type =:= undefined), (is_list(SupplementaryInformation) orelse SupplementaryInformation =:= undefined), is_boolean(Optional), (is_list(Description) orelse Description =:= undefined), is_boolean(CodeOnly) ->
    init_fields(This),
        erlang:put({This, type}, Type),
        erlang:put({This, supplementaryInformation}, SupplementaryInformation),
        erlang:put({This, optional}, Optional),
        erlang:put({This, description}, Description),
        erlang:put({This, codeOnly}, CodeOnly).

setLongDescription(This, LongDescription) when (is_list(LongDescription) orelse LongDescription =:= undefined) ->
        erlang:put({This, 'longDescription_pGDParameterMetadata'}, LongDescription),
        This.

setDefaultValue(This, DefaultValue) when (is_list(DefaultValue) orelse DefaultValue =:= undefined) ->
        erlang:put({This, 'defaultValue_pGDParameterMetadata'}, DefaultValue),
        This.

