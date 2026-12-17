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
% package org.allbinary.game.layer.special
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GDConditionWithGroupActions').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'}, 'GDConditionWithGroupActions':new()),
    ok.

init_fields(This) ->
    erlang:put({This, groupWithActionsList}, 'BasicArrayListD':new()),
    erlang:put({This, actionForGroupsList}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

append(This, StringBuilder) ->
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, "GDConditionWithGroupActions: "),
        Size = (fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):size(Target_N65910) end)(erlang:get({This, groupWithActionsList})),
        (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, Size),
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (fun(Target_N66047) -> (erlang:get({Target_N66047, '$class'})):toString(Target_N66047) end)((fun(Target_N66054) -> (erlang:get({Target_N66054, '$class'})):get(Target_N66054, Index) end)(erlang:get({This, groupWithActionsList}))))
        end, allbinary_java:seq(0, Size - 1)).

