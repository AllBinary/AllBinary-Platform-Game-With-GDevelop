% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.graphics.GPoint

-module('GDRelativePointer').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

static_init() ->
    erlang:put({?MODULE, 'DEFAULT_TOUCH_SPEED'}, 2.0),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, 'active_pGDRelativePointer', false),
    allbinary_java:init_field(This, 'contact_pGDRelativePointer', false),
    allbinary_java:init_field(This, 'releaseWithContact_pGDRelativePointer', false),
    allbinary_java:init_field(This, 'contactId_pGDRelativePointer', 0),
    allbinary_java:init_field(This, 'x_pGDRelativePointer', 0),
    allbinary_java:init_field(This, 'y_pGDRelativePointer', 0),
    allbinary_java:init_field(This, 'sampled_pGDRelativePointer', false),
    allbinary_java:init_field(This, dx, 0.0),
    allbinary_java:init_field(This, dy, 0.0),
    allbinary_java:rput({This,touchSpeed}, erlang:get(allbinary_java:static_key('GDRelativePointer', 'DEFAULT_TOUCH_SPEED'))),
    ok.

'$fields'() -> ['active_pGDRelativePointer', 'contact_pGDRelativePointer', 'releaseWithContact_pGDRelativePointer', 'contactId_pGDRelativePointer', 'x_pGDRelativePointer', 'y_pGDRelativePointer', 'sampled_pGDRelativePointer', dx, dy, touchSpeed].

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


active(This) ->
        erlang:get({This, 'active_pGDRelativePointer'}).

request(This, MouseX, MouseY) when is_integer(MouseX), is_integer(MouseY) ->
        try
        case erlang:get({This, 'active_pGDRelativePointer'}) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'active_pGDRelativePointer'}, true),
        erlang:put({This, 'releaseWithContact_pGDRelativePointer'}, erlang:get({This, 'contact_pGDRelativePointer'})),
        case (not erlang:get({This, 'contact_pGDRelativePointer'})) of
            true ->
            erlang:put({This, 'x_pGDRelativePointer'}, MouseX),
            erlang:put({This, 'y_pGDRelativePointer'}, MouseY);
            false -> ok
        end,
        erlang:put({This, 'sampled_pGDRelativePointer'}, true),
        erlang:put({This, dx}, 0.0),
        erlang:put({This, dy}, 0.0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

exit(This) ->
        erlang:put({This, 'active_pGDRelativePointer'}, false),
        erlang:put({This, 'releaseWithContact_pGDRelativePointer'}, false),
        erlang:put({This, dx}, 0.0),
        erlang:put({This, dy}, 0.0).

reset(This) ->
        (erlang:get({This, '$class'})):exit(This),
        erlang:put({This, 'contact_pGDRelativePointer'}, false),
        erlang:put({This, 'sampled_pGDRelativePointer'}, false),
        erlang:put({This, touchSpeed}, erlang:get(allbinary_java:static_key('GDRelativePointer', 'DEFAULT_TOUCH_SPEED'))).

pressed(This, Id, Point) when is_integer(Id) ->
        try
        case (erlang:get({This, 'contact_pGDRelativePointer'}) andalso (erlang:get({This, 'contactId_pGDRelativePointer'}) =/= Id)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, 'contact_pGDRelativePointer'}, true),
        erlang:put({This, 'contactId_pGDRelativePointer'}, Id),
        erlang:put({This, 'x_pGDRelativePointer'}, (erlang:get({Point, '$class'})):getX(Point)),
        erlang:put({This, 'y_pGDRelativePointer'}, (erlang:get({Point, '$class'})):getY(Point)),
        erlang:put({This, 'sampled_pGDRelativePointer'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

moved(This, Id, Point, Ended) when is_integer(Id), is_boolean(Ended) ->
        try
        case ((not erlang:get({This, 'contact_pGDRelativePointer'})) orelse (Id =/= erlang:get({This, 'contactId_pGDRelativePointer'}))) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case erlang:get({This, 'active_pGDRelativePointer'}) of
            true ->
            erlang:put({This, dx}, (erlang:get({This, dx}) + ((((erlang:get({Point, '$class'})):getX(Point) - erlang:get({This, 'x_pGDRelativePointer'}))) * erlang:get({This, touchSpeed})))),
            erlang:put({This, dy}, (erlang:get({This, dy}) + ((((erlang:get({Point, '$class'})):getY(Point) - erlang:get({This, 'y_pGDRelativePointer'}))) * erlang:get({This, touchSpeed}))));
            false -> ok
        end,
        erlang:put({This, 'x_pGDRelativePointer'}, (erlang:get({Point, '$class'})):getX(Point)),
        erlang:put({This, 'y_pGDRelativePointer'}, (erlang:get({Point, '$class'})):getY(Point)),
        erlang:put({This, 'sampled_pGDRelativePointer'}, true),
        case Ended of
            true ->
            erlang:put({This, 'contact_pGDRelativePointer'}, false),
            case erlang:get({This, 'releaseWithContact_pGDRelativePointer'}) of
                true ->
                (erlang:get({This, '$class'})):exit(This);
                false -> ok
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

hover(This, MouseX, MouseY) when is_integer(MouseX), is_integer(MouseY) ->
        try
        case (((not erlang:get({This, 'active_pGDRelativePointer'})) orelse erlang:get({This, 'contact_pGDRelativePointer'})) orelse erlang:get({This, 'sampled_pGDRelativePointer'})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, dx}, (erlang:get({This, dx}) + float((((MouseX - erlang:get({This, 'x_pGDRelativePointer'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        erlang:put({This, dy}, (erlang:get({This, dy}) + float((((MouseY - erlang:get({This, 'y_pGDRelativePointer'})) + 16#80000000) band 16#FFFFFFFF - 16#80000000)))),
        erlang:put({This, 'x_pGDRelativePointer'}, MouseX),
        erlang:put({This, 'y_pGDRelativePointer'}, MouseY),
        erlang:put({This, 'sampled_pGDRelativePointer'}, true)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

finishFrame(This) ->
        erlang:put({This, 'sampled_pGDRelativePointer'}, false),
        erlang:put({This, dx}, 0.0),
        erlang:put({This, dy}, 0.0).

