% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import java.util.IdentityHashMap
% import org.jbox2d.dynamics.Body
% import org.jbox2d.dynamics.contacts.ContactEdge

-module('GDPhysicsContacts').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:rput({This,'previous_pGDPhysicsContacts'}, 'IdentityHashMap':new()),
    allbinary_java:rput({This,'current_pGDPhysicsContacts'}, 'IdentityHashMap':new()),
    ok.

'$fields'() -> ['previous_pGDPhysicsContacts', 'current_pGDPhysicsContacts'].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


'begin'(This, Body) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N65826'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N65826'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N65826', edge}]] end,
        try
        (fun(Target_N65837) -> (erlang:get({Target_N65837, '$class'})):clear(Target_N65837) end)(erlang:get({This, 'previous_pGDPhysicsContacts'})),
        erlang:put({local, ?MODULE, 'N65826', edge}, (erlang:get({Body, '$class'})):getContactList(Body)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65826', edge}) =/= undefined) of true ->
            case (fun(Target_N65868) -> (erlang:get({Target_N65868, '$class'})):isTouching(Target_N65868) end)(erlang:get({erlang:get({local, ?MODULE, 'N65826', edge}), contact})) of
                true ->
                (fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):put(Target_N65900, erlang:get({erlang:get({local, ?MODULE, 'N65826', edge}), other}), true) end)(erlang:get({This, 'previous_pGDPhysicsContacts'}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N65826', edge}, allbinary_java:handout({erlang:get({local, ?MODULE, 'N65826', edge}), next})),
            Loop();
        false -> ok end end)(),
        (fun(Target_N66054) -> (erlang:get({Target_N66054, '$class'})):clear(Target_N66054) end)(erlang:get({This, 'current_pGDPhysicsContacts'}))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N65826'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

sample(This, Body) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66111'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66111'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66111', edge}]] end,
        try
        erlang:put({local, ?MODULE, 'N66111', edge}, (erlang:get({Body, '$class'})):getContactList(Body)),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66111', edge}) =/= undefined) of true ->
            case (fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):isTouching(Target_N66130) end)(erlang:get({erlang:get({local, ?MODULE, 'N66111', edge}), contact})) of
                true ->
                (fun(Target_N66162) -> (erlang:get({Target_N66162, '$class'})):put(Target_N66162, erlang:get({erlang:get({local, ?MODULE, 'N66111', edge}), other}), true) end)(erlang:get({This, 'current_pGDPhysicsContacts'}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N66111', edge}, allbinary_java:handout({erlang:get({local, ?MODULE, 'N66111', edge}), next})),
            Loop();
        false -> ok end end)()
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66111'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

touching(This, Other, Started) when is_boolean(Started) ->
        ((fun(Target_N66365) -> (erlang:get({Target_N66365, '$class'})):containsKey(Target_N66365, Other) end)(erlang:get({This, 'current_pGDPhysicsContacts'})) andalso (((not Started) orelse (not (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):containsKey(Target_N66419, Other) end)(erlang:get({This, 'previous_pGDPhysicsContacts'})))))).

