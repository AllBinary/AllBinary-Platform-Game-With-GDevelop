% 
% GDevelop to AllBinary Core 
% Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
% reserved. This project is released under the MIT License.  
% Generated Code Do Not Modify
% package org.allbinary.gdevelop.extensions.builtin.metadata
% import org.allbinary.gdevelop.extensions.GDPlatformExtension
% import org.allbinary.gdevelop.project.GDProjectBehavior
% import org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.ABHashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDBehaviorMetadata').
-allbinary_package('org.allbinary.gdevelop.extensions.builtin.metadata').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'RETURN_'}, "Return "),
    erlang:put({?MODULE, 'COMPARE_'}, "Compare "),
    ok.

init_fields(This) ->
    erlang:put({This, 'commonSeps_pGDBehaviorMetadata'}, 'CommonSeps':getInstance()),
    erlang:put({This, 'parameterFactory_pGDBehaviorMetadata'}, 'GDParameterFactory':getInstance()),
    allbinary_java:init_field(This, extensionNamespace, undefined),
    allbinary_java:init_field(This, aname, undefined),
    allbinary_java:init_field(This, fullname, undefined),
    allbinary_java:init_field(This, defaultName, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, group, undefined),
    allbinary_java:init_field(This, icon24x24, undefined),
    allbinary_java:init_field(This, className, undefined),
    allbinary_java:init_field(This, behavior, undefined),
    allbinary_java:init_field(This, behaviorsSharedData, undefined),
    erlang:put({This, conditionInstructionMetadataList}, 'BasicArrayListD':new()),
    erlang:put({This, actionInstructionMetadataList}, 'BasicArrayListD':new()),
    erlang:put({This, 'nameToConditionInstructionMetadataMap_pGDBehaviorMetadata'}, 'ABHashMap':new()),
    erlang:put({This, 'nameToActionInstructionMetadataMap_pGDBehaviorMetadata'}, 'ABHashMap':new()),
    erlang:put({This, 'nameToExpressionMetadataMap_pGDBehaviorMetadata'}, 'ABHashMap':new()),
    erlang:put({This, 'nameToStrExpressionMetadataMap_pGDBehaviorMetadata'}, 'ABHashMap':new()),
    ok.


new(ExtensionNamespace, Name, Fullname, DefaultName, Description, Group, Icon24x24, ClassName, Behavior, BehaviorsSharedData) when (is_list(ExtensionNamespace) orelse ExtensionNamespace =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(DefaultName) orelse DefaultName =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon24x24) orelse Icon24x24 =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ExtensionNamespace, Name, Fullname, DefaultName, Description, Group, Icon24x24, ClassName, Behavior, BehaviorsSharedData),
    This.

'$init'(This, ExtensionNamespace, Name, Fullname, DefaultName, Description, Group, Icon24x24, ClassName, Behavior, BehaviorsSharedData) when (is_list(ExtensionNamespace) orelse ExtensionNamespace =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(DefaultName) orelse DefaultName =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon24x24) orelse Icon24x24 =:= undefined), (is_list(ClassName) orelse ClassName =:= undefined) ->
    init_fields(This),
        erlang:put({This, extensionNamespace}, ExtensionNamespace),
        erlang:put({This, aname}, Name),
        erlang:put({This, fullname}, Fullname),
        erlang:put({This, defaultName}, DefaultName),
        erlang:put({This, description}, Description),
        erlang:put({This, group}, Group),
        erlang:put({This, icon24x24}, Icon24x24),
        erlang:put({This, className}, ClassName),
        erlang:put({This, behavior}, Behavior),
        erlang:put({This, behaviorsSharedData}, BehaviorsSharedData).

addCondition(This, Name, Fullname, Description, Sentence, Group, Icon, Smallicon) when (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Sentence) orelse Sentence =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
        NameWithNamespace = case (erlang:get({This, extensionNamespace}) =:= "") of true -> Name; false -> allbinary_java:string_concat([erlang:get({This, extensionNamespace}), Name]) end,
        InstructionMetadata = 'GDInstructionMetadata':new(erlang:get({This, extensionNamespace}), NameWithNamespace, Fullname, Description, Sentence, Group, Icon, Smallicon),
        (fun(Target_N67500) -> (erlang:get({Target_N67500, '$class'})):add(Target_N67500, InstructionMetadata) end)(erlang:get({This, conditionInstructionMetadataList})),
        InstructionMetadata.

addAction(This, Name, Fullname, Description, Sentence, Group, Icon, Smallicon) when (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Sentence) orelse Sentence =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
        NameWithNamespace = case (erlang:get({This, extensionNamespace}) =:= "") of true -> Name; false -> allbinary_java:string_concat([erlang:get({This, extensionNamespace}), Name]) end,
        InstructionMetadata = 'GDInstructionMetadata':new(erlang:get({This, extensionNamespace}), NameWithNamespace, Fullname, Description, Sentence, Group, Icon, Smallicon),
        (fun(Target_N67956) -> (erlang:get({Target_N67956, '$class'})):add(Target_N67956, InstructionMetadata) end)(erlang:get({This, actionInstructionMetadataList})),
        InstructionMetadata.

addScopedCondition(This, Name, Fullname, Description, Sentence, Group, Icon, Smallicon) when (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Sentence) orelse Sentence =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
        NameWithNamespace = (fun(Target_N68222) -> (erlang:get({Target_N68222, '$class'})):toString(Target_N68222) end)((fun(Target_N68229) -> (erlang:get({Target_N68229, '$class'})):append(Target_N68229, Name) end)((fun(Target_N68236) -> (erlang:get({Target_N68236, '$class'})):append(Target_N68236, erlang:get({'GDPlatformExtension':getInstance(), 'NAMESPACE_SEP'})) end)((fun(Target_N68243) -> (erlang:get({Target_N68243, '$class'})):append(Target_N68243, (erlang:get({This, '$class'})):getName(This)) end)('StringBuilder':new())))),
        InstructionMetadata = 'GDInstructionMetadata':new(erlang:get({This, extensionNamespace}), NameWithNamespace, Fullname, Description, Sentence, Group, Icon, Smallicon),
        (fun(Target_N68453) -> (erlang:get({Target_N68453, '$class'})):put(Target_N68453, NameWithNamespace, InstructionMetadata) end)(erlang:get({This, 'nameToConditionInstructionMetadataMap_pGDBehaviorMetadata'})),
        InstructionMetadata.

addScopedAction(This, Name, Fullname, Description, Sentence, Group, Icon, Smallicon) when (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Sentence) orelse Sentence =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
        NameWithNamespace = (fun(Target_N68727) -> (erlang:get({Target_N68727, '$class'})):toString(Target_N68727) end)((fun(Target_N68734) -> (erlang:get({Target_N68734, '$class'})):append(Target_N68734, Name) end)((fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):append(Target_N68741, erlang:get({'GDPlatformExtension':getInstance(), 'NAMESPACE_SEP'})) end)((fun(Target_N68748) -> (erlang:get({Target_N68748, '$class'})):append(Target_N68748, (erlang:get({This, '$class'})):getName(This)) end)('StringBuilder':new())))),
        InstructionMetadata = 'GDInstructionMetadata':new(erlang:get({This, extensionNamespace}), NameWithNamespace, Fullname, Description, Sentence, Group, Icon, Smallicon),
        (fun(Target_N68958) -> (erlang:get({Target_N68958, '$class'})):put(Target_N68958, NameWithNamespace, InstructionMetadata) end)(erlang:get({This, 'nameToActionInstructionMetadataMap_pGDBehaviorMetadata'})),
        InstructionMetadata.

addExpression(This, Name, Fullname, Description, Group, Smallicon) when (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
        ExpressionMetadata = 'GDExpressionMetadata':new(erlang:get({erlang:get({This, 'parameterFactory_pGDBehaviorMetadata'}), 'NUMBER'}), erlang:get({This, extensionNamespace}), Name, Fullname, Description, Group, Smallicon),
        (fun(Target_N69336) -> (erlang:get({Target_N69336, '$class'})):put(Target_N69336, Name, ExpressionMetadata) end)(erlang:get({This, 'nameToExpressionMetadataMap_pGDBehaviorMetadata'})),
        ExpressionMetadata.

addStrExpression(This, Name, Fullname, Description, Group, Smallicon) when (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(Description) orelse Description =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Smallicon) orelse Smallicon =:= undefined) ->
        ExpressionMetadata = 'GDExpressionMetadata':new(erlang:get({erlang:get({This, 'parameterFactory_pGDBehaviorMetadata'}), 'STRING'}), erlang:get({This, extensionNamespace}), Name, Fullname, Description, Group, Smallicon),
        (fun(Target_N69666) -> (erlang:get({Target_N69666, '$class'})):put(Target_N69666, Name, ExpressionMetadata) end)(erlang:get({This, 'nameToStrExpressionMetadataMap_pGDBehaviorMetadata'})),
        ExpressionMetadata.

addExpressionAndConditionAndAction(This, Type, Name, Fullname, DescriptionSubject, SentenceName, Group, Icon) when (is_list(Type) orelse Type =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(Fullname) orelse Fullname =:= undefined), (is_list(DescriptionSubject) orelse DescriptionSubject =:= undefined), (is_list(SentenceName) orelse SentenceName =:= undefined), (is_list(Group) orelse Group =:= undefined), (is_list(Icon) orelse Icon =:= undefined) ->
        Expression = case ((Type =:= erlang:get({erlang:get({This, 'parameterFactory_pGDBehaviorMetadata'}), 'NUMBER'}))) of true -> (erlang:get({This, '$class'})):addExpression(This, Name, Fullname, (fun(Target_N70101) -> (erlang:get({Target_N70101, '$class'})):toString(Target_N70101) end)((fun(Target_N70108) -> (erlang:get({Target_N70108, '$class'})):append(Target_N70108, erlang:get({erlang:get({This, 'commonSeps_pGDBehaviorMetadata'}), 'PERIOD'})) end)((fun(Target_N70115) -> (erlang:get({Target_N70115, '$class'})):append(Target_N70115, DescriptionSubject) end)((fun(Target_N70122) -> (erlang:get({Target_N70122, '$class'})):append(Target_N70122, erlang:get(allbinary_java:static_key('GDBehaviorMetadata', 'RETURN_'))) end)('StringBuilder':new())))), Group, Icon); false -> (erlang:get({This, '$class'})):addStrExpression(This, Name, Fullname, (fun(Target_N69959) -> (erlang:get({Target_N69959, '$class'})):toString(Target_N69959) end)((fun(Target_N69966) -> (erlang:get({Target_N69966, '$class'})):append(Target_N69966, erlang:get({erlang:get({This, 'commonSeps_pGDBehaviorMetadata'}), 'PERIOD'})) end)((fun(Target_N69973) -> (erlang:get({Target_N69973, '$class'})):append(Target_N69973, DescriptionSubject) end)((fun(Target_N69980) -> (erlang:get({Target_N69980, '$class'})):append(Target_N69980, erlang:get(allbinary_java:static_key('GDBehaviorMetadata', 'RETURN_'))) end)('StringBuilder':new())))), Group, Icon) end,
        ConditionInstructionMetadata = (erlang:get({This, '$class'})):addScopedCondition(This, Name, Fullname, (fun(Target_N70278) -> (erlang:get({Target_N70278, '$class'})):toString(Target_N70278) end)((fun(Target_N70285) -> (erlang:get({Target_N70285, '$class'})):append(Target_N70285, erlang:get({erlang:get({This, 'commonSeps_pGDBehaviorMetadata'}), 'PERIOD'})) end)((fun(Target_N70292) -> (erlang:get({Target_N70292, '$class'})):append(Target_N70292, DescriptionSubject) end)((fun(Target_N70299) -> (erlang:get({Target_N70299, '$class'})):append(Target_N70299, erlang:get(allbinary_java:static_key('GDBehaviorMetadata', 'COMPARE_'))) end)('StringBuilder':new())))), SentenceName, Group, Icon, Icon),
        ActionInstructionMetadata = (erlang:get({This, '$class'})):addScopedAction(This, allbinary_java:string_concat(["Set", Name]), Fullname, (fun(Target_N70479) -> (erlang:get({Target_N70479, '$class'})):toString(Target_N70479) end)((fun(Target_N70486) -> (erlang:get({Target_N70486, '$class'})):append(Target_N70486, erlang:get({erlang:get({This, 'commonSeps_pGDBehaviorMetadata'}), 'PERIOD'})) end)((fun(Target_N70493) -> (erlang:get({Target_N70493, '$class'})):append(Target_N70493, DescriptionSubject) end)((fun(Target_N70500) -> (erlang:get({Target_N70500, '$class'})):append(Target_N70500, erlang:get(allbinary_java:static_key('GDBehaviorMetadata', 'COMPARE_'))) end)('StringBuilder':new())))), SentenceName, Group, Icon, Icon),
        'GDMultipleInstructionMetadata':new(Expression, ConditionInstructionMetadata, ActionInstructionMetadata).

getName(This) ->
        erlang:get({erlang:get({This, behavior}), type}).

