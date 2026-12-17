% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.metadata
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDInstructionMetadata').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.metadata').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, '_PARAM'}, "_PARAM"),
    erlang:put({?MODULE, '_OF_PARAM0_'}, " of _PARAM0_ "),
    ok.

init_fields(This) ->
    erlang:put({This, 'parameterFactory_pGDInstructionMetadata'}, 'GDParameterFactory':getInstance()),
    erlang:put({This, 'commonSeps_pGDInstructionMetadata'}, 'CommonSeps':getInstance()),
    erlang:put({This, 'stringUtil_pGDInstructionMetadata'}, 'StringUtil':getInstance()),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, fullname, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, sentence, undefined),
    allbinary_java:init_field(This, group, undefined),
    allbinary_java:init_field(This, icon, undefined),
    allbinary_java:init_field(This, smallIcon, undefined),
    allbinary_java:init_field(This, extensionNamespace, undefined),
    allbinary_java:init_field(This, helpPath, undefined),
    allbinary_java:init_field(This, canHaveSubInstructions, false),
    allbinary_java:init_field(This, isPrivate, false),
    allbinary_java:init_field(This, objectInstruction, false),
    allbinary_java:init_field(This, behaviorInstruction, false),
    erlang:put({This, codeExtraInformation}, 'GDExtraInformation':new()),
    erlang:put({This, parameterList}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, hidden, false),
    erlang:put({This, usageComplexity}, 5),
    ok.


new(ExtensionNamespace, Name, Fullname, Description, Sentence, Group, Icon, SmallIcon) when (is_list(ExtensionNamespace) orelse ExtensionNamespace =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Sentence) orelse Sentence =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(SmallIcon) orelse SmallIcon =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ExtensionNamespace, Name, Fullname, Description, Sentence, Group, Icon, SmallIcon),
    This.

'$init'(This, ExtensionNamespace, Name, Fullname, Description, Sentence, Group, Icon, SmallIcon) when (is_list(ExtensionNamespace) orelse ExtensionNamespace =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Sentence) orelse Sentence =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(SmallIcon) orelse SmallIcon =:= undefined) ->
    init_fields(This),
        erlang:put({This, extensionNamespace}, ExtensionNamespace),
        erlang:put({This, name}, Name),
        erlang:put({This, fullname}, Fullname),
        erlang:put({This, description}, Description),
        erlang:put({This, sentence}, Sentence),
        erlang:put({This, group}, Group),
        erlang:put({This, icon}, Icon),
        erlang:put({This, smallIcon}, SmallIcon),
        erlang:put({This, helpPath}, erlang:get({erlang:get({This, 'stringUtil_pGDInstructionMetadata'}), 'EMPTY_STRING'})),
        erlang:put({This, canHaveSubInstructions}, false),
        erlang:put({This, hidden}, false),
        erlang:put({This, isPrivate}, false),
        erlang:put({This, objectInstruction}, false),
        erlang:put({This, behaviorInstruction}, false).

addParameter(This, Type, Description, OptionalObjectType, ParameterIsOptional) when (is_list(Type) orelse Type =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(OptionalObjectType) orelse OptionalObjectType =:= undefined), is_boolean(ParameterIsOptional) ->
        SupplementaryInformation = case (((fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):isObject(Target_N67142, Type) end)(erlang:get({This, 'parameterFactory_pGDInstructionMetadata'})) orelse (fun(Target_N67172) -> (erlang:get({Target_N67172, '$class'})):isBehavior(Target_N67172, Type) end)(erlang:get({This, 'parameterFactory_pGDInstructionMetadata'})))) of true -> (case (OptionalObjectType =:= "") of true -> erlang:get({erlang:get({This, 'stringUtil_pGDInstructionMetadata'}), 'EMPTY_STRING'}); false -> allbinary_java:string_concat([erlang:get({This, extensionNamespace}), OptionalObjectType]) end); false -> OptionalObjectType end,
        ParameterMetadata = 'GDParameterMetadata':new(Type, SupplementaryInformation, ParameterIsOptional, Description, false),
        (fun(Target_N67384) -> (erlang:get({Target_N67384, '$class'})):add(Target_N67384, ParameterMetadata) end)(erlang:get({This, parameterList})),
        This.

addCodeOnlyParameter(This, Type, SupplementaryInformation) when (is_list(Type) orelse Type =:= undefined), (is_list(SupplementaryInformation) orelse SupplementaryInformation =:= undefined) ->
        ParameterMetadata = 'GDParameterMetadata':new(Type, SupplementaryInformation, false, erlang:get({erlang:get({This, 'stringUtil_pGDInstructionMetadata'}), 'EMPTY_STRING'}), false),
        (fun(Target_N67642) -> (erlang:get({Target_N67642, '$class'})):add(Target_N67642, ParameterMetadata) end)(erlang:get({This, parameterList})),
        This.

useStandardRelationalOperatorParameters(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        (fun(Target_N67764) -> (erlang:get({Target_N67764, '$class'})):setManipulatedType(Target_N67764, Type) end)(erlang:get({This, codeExtraInformation})),
        (erlang:get({This, '$class'})):addParameter(This, erlang:get({erlang:get({This, 'parameterFactory_pGDInstructionMetadata'}), 'RELATIONAL_OPERATOR'}), "Sign of the test", erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}), false),
        (erlang:get({This, '$class'})):addParameter(This, case (Type =:= erlang:get({erlang:get({This, 'parameterFactory_pGDInstructionMetadata'}), 'NUMBER'})) of true -> erlang:get({erlang:get({This, 'parameterFactory_pGDInstructionMetadata'}), 'EXPRESSION'}); false -> Type end, "Value to compare", erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}), false),
        OperatorParamIndex = ((fun(Target_N67999) -> (erlang:get({Target_N67999, '$class'})):size(Target_N67999) end)(erlang:get({This, parameterList})) - 2),
        ValueParamIndex = ((fun(Target_N68057) -> (erlang:get({Target_N68057, '$class'})):size(Target_N68057) end)(erlang:get({This, parameterList})) - 1),
        case (erlang:get({This, objectInstruction}) orelse erlang:get({This, behaviorInstruction})) of
            true ->
            erlang:put({local, ?MODULE, 'N67753', stringBuilder}, 'StringBuilder':new()),
            (fun(Target_N68608) -> (erlang:get({Target_N68608, '$class'})):append(Target_N68608, erlang:get({This, sentence})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68642) -> (erlang:get({Target_N68642, '$class'})):append(Target_N68642, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_OF_PARAM0_'))) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68681) -> (erlang:get({Target_N68681, '$class'})):append(Target_N68681, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68720) -> (erlang:get({Target_N68720, '$class'})):append(Target_N68720, OperatorParamIndex) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68751) -> (erlang:get({Target_N68751, '$class'})):append(Target_N68751, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68793) -> (erlang:get({Target_N68793, '$class'})):append(Target_N68793, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68835) -> (erlang:get({Target_N68835, '$class'})):append(Target_N68835, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68874) -> (erlang:get({Target_N68874, '$class'})):append(Target_N68874, ValueParamIndex) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68905) -> (erlang:get({Target_N68905, '$class'})):append(Target_N68905, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            erlang:put({This, sentence}, (fun(Target_N68962) -> (erlang:get({Target_N68962, '$class'})):toString(Target_N68962) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})));
            false ->
            erlang:put({local, ?MODULE, 'N67753', stringBuilder}, 'StringBuilder':new()),
            (fun(Target_N68177) -> (erlang:get({Target_N68177, '$class'})):append(Target_N68177, erlang:get({This, sentence})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):append(Target_N68211, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68253) -> (erlang:get({Target_N68253, '$class'})):append(Target_N68253, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68292) -> (erlang:get({Target_N68292, '$class'})):append(Target_N68292, OperatorParamIndex) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68323) -> (erlang:get({Target_N68323, '$class'})):append(Target_N68323, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68365) -> (erlang:get({Target_N68365, '$class'})):append(Target_N68365, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68407) -> (erlang:get({Target_N68407, '$class'})):append(Target_N68407, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68446) -> (erlang:get({Target_N68446, '$class'})):append(Target_N68446, ValueParamIndex) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            (fun(Target_N68477) -> (erlang:get({Target_N68477, '$class'})):append(Target_N68477, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})),
            erlang:put({This, sentence}, (fun(Target_N68534) -> (erlang:get({Target_N68534, '$class'})):toString(Target_N68534) end)(erlang:get({local, ?MODULE, 'N67753', stringBuilder})))
        end,
        This.

setParameterLongDescription(This, LongDescription) when (is_list(LongDescription) orelse LongDescription =:= undefined) ->
        case ((fun(Target_N69054) -> (erlang:get({Target_N69054, '$class'})):size(Target_N69054) end)(erlang:get({This, parameterList})) > 0) of
            true ->
            GdParameterMetadata = (fun(Target_N69104) -> (erlang:get({Target_N69104, '$class'})):get(Target_N69104, ((fun(Target_N69128) -> (erlang:get({Target_N69128, '$class'})):size(Target_N69128) end)(erlang:get({This, parameterList})) - 1)) end)(erlang:get({This, parameterList})),
            (erlang:get({GdParameterMetadata, '$class'})):setLongDescription(GdParameterMetadata, LongDescription);
            false -> ok
        end,
        This.

setDefaultValue(This, DefaultValue) when (is_list(DefaultValue) orelse DefaultValue =:= undefined) ->
        case ((fun(Target_N69284) -> (erlang:get({Target_N69284, '$class'})):size(Target_N69284) end)(erlang:get({This, parameterList})) > 0) of
            true ->
            GdParameterMetadata = (fun(Target_N69334) -> (erlang:get({Target_N69334, '$class'})):get(Target_N69334, ((fun(Target_N69358) -> (erlang:get({Target_N69358, '$class'})):size(Target_N69358) end)(erlang:get({This, parameterList})) - 1)) end)(erlang:get({This, parameterList})),
            (erlang:get({GdParameterMetadata, '$class'})):setDefaultValue(GdParameterMetadata, DefaultValue);
            false -> ok
        end,
        This.

setHidden(This) ->
        erlang:put({This, hidden}, true),
        This.

useStandardOperatorParameters(This, Type) when (is_list(Type) orelse Type =:= undefined) ->
        (fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):setManipulatedType(Target_N69571, Type) end)(erlang:get({This, codeExtraInformation})),
        (erlang:get({This, '$class'})):addParameter(This, erlang:get({erlang:get({This, 'parameterFactory_pGDInstructionMetadata'}), 'OPERATOR'}), "Modification's sign", erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}), false),
        (erlang:get({This, '$class'})):addParameter(This, case (Type =:= erlang:get({erlang:get({This, 'parameterFactory_pGDInstructionMetadata'}), 'NUMBER'})) of true -> erlang:get({erlang:get({This, 'parameterFactory_pGDInstructionMetadata'}), 'EXPRESSION'}); false -> Type end, "Value", erlang:get({'StringUtil':getInstance(), 'NULL_STRING'}), false),
        OperatorParamIndex = ((fun(Target_N69806) -> (erlang:get({Target_N69806, '$class'})):size(Target_N69806) end)(erlang:get({This, parameterList})) - 2),
        ValueParamIndex = ((fun(Target_N69864) -> (erlang:get({Target_N69864, '$class'})):size(Target_N69864) end)(erlang:get({This, parameterList})) - 1),
        case (erlang:get({This, objectInstruction}) orelse erlang:get({This, behaviorInstruction})) of
            true ->
            erlang:put({local, ?MODULE, 'N69560', stringBuilder}, 'StringBuilder':new()),
            (fun(Target_N70427) -> (erlang:get({Target_N70427, '$class'})):append(Target_N70427, "Change ") end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70454) -> (erlang:get({Target_N70454, '$class'})):append(Target_N70454, erlang:get({This, sentence})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70488) -> (erlang:get({Target_N70488, '$class'})):append(Target_N70488, " of _PARAM0_: ") end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70515) -> (erlang:get({Target_N70515, '$class'})):append(Target_N70515, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70554) -> (erlang:get({Target_N70554, '$class'})):append(Target_N70554, OperatorParamIndex) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70585) -> (erlang:get({Target_N70585, '$class'})):append(Target_N70585, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70627) -> (erlang:get({Target_N70627, '$class'})):append(Target_N70627, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70669) -> (erlang:get({Target_N70669, '$class'})):append(Target_N70669, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70708) -> (erlang:get({Target_N70708, '$class'})):append(Target_N70708, ValueParamIndex) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70739) -> (erlang:get({Target_N70739, '$class'})):append(Target_N70739, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            erlang:put({This, sentence}, (fun(Target_N70796) -> (erlang:get({Target_N70796, '$class'})):toString(Target_N70796) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})));
            false ->
            erlang:put({local, ?MODULE, 'N69560', stringBuilder}, 'StringBuilder':new()),
            (fun(Target_N69984) -> (erlang:get({Target_N69984, '$class'})):append(Target_N69984, "Change ") end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70011) -> (erlang:get({Target_N70011, '$class'})):append(Target_N70011, erlang:get({This, sentence})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70045) -> (erlang:get({Target_N70045, '$class'})):append(Target_N70045, ": ") end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70072) -> (erlang:get({Target_N70072, '$class'})):append(Target_N70072, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70111) -> (erlang:get({Target_N70111, '$class'})):append(Target_N70111, OperatorParamIndex) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70142) -> (erlang:get({Target_N70142, '$class'})):append(Target_N70142, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70184) -> (erlang:get({Target_N70184, '$class'})):append(Target_N70184, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'SPACE'})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70226) -> (erlang:get({Target_N70226, '$class'})):append(Target_N70226, erlang:get(allbinary_java:static_key('GDInstructionMetadata', '_PARAM'))) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70265) -> (erlang:get({Target_N70265, '$class'})):append(Target_N70265, ValueParamIndex) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            (fun(Target_N70296) -> (erlang:get({Target_N70296, '$class'})):append(Target_N70296, erlang:get({erlang:get({This, 'commonSeps_pGDInstructionMetadata'}), 'UNDERSCORE'})) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})),
            erlang:put({This, sentence}, (fun(Target_N70353) -> (erlang:get({Target_N70353, '$class'})):toString(Target_N70353) end)(erlang:get({local, ?MODULE, 'N69560', stringBuilder})))
        end,
        This.

markAsSimple(This) ->
        erlang:put({This, usageComplexity}, 2),
        This.

markAsAdvanced(This) ->
        erlang:put({This, usageComplexity}, 7),
        This.

markAsComplex(This) ->
        erlang:put({This, usageComplexity}, 9),
        This.

