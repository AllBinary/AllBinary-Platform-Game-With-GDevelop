<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.layer.special
% import org.allbinary.game.canvas.GDGameGlobals
</xsl:text><xsl:for-each select="layouts"><xsl:text>% import org.allbinary.game.canvas.GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>SpecialAnimationGlobals
</xsl:text></xsl:for-each><xsl:text>% import org.allbinary.game.collision.CollidableBaseBehavior
% import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupInterface
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

-module('GDCustomCollidableBehavior').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableBaseBehavior']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('CollidableBaseBehavior', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGDCustomCollidableBehavior'}, 'StringUtil':getInstance()),
    allbinary_java:init_field(This, conditionWIthGroupActions, undefined),
    ok.


new(CollidableBehavior, Collidable) when is_boolean(Collidable) -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CollidableBehavior, Collidable),
    This.

'$init'(This, CollidableBehavior, Collidable) when is_boolean(Collidable) -&gt;
        'CollidableBaseBehavior':'$init'(This, Collidable),
        init_fields(This),
        erlang:put({This, conditionWIthGroupActions}, CollidableBehavior).

isCollision(This, OwnerLayer, CollisionLayer) -&gt;
        CollisionMaskCustomGameLayer = (CollisionLayer),
        'CollidableBaseBehavior':isCollision(This, OwnerLayer, CollisionLayer).

isCollision2(This, OwnerLayer, CollisionLayer) -&gt;
        try
        case ((fun(Target_N66715) -&gt; (erlang:get({Target_N66715, '$class'})):size(Target_N66715) end)(erlang:get({erlang:get({((erlang:get({CollisionLayer, '$class'})):getCollidableInferface(CollisionLayer)), conditionWIthGroupActions}), groupWithActionsList})) &gt; 0) of
            true -&gt;
            case (array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)) =/= array:get(0, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))) of
                true -&gt;
                throw({'$return', 'CollidableBaseBehavior':isCollision(This, OwnerLayer, CollisionLayer)});
                false -&gt; ok
            end;
            false -&gt;
            ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
collide(This, OwnerLayer, CollisionLayer) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66978'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66978'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N66978', indexOfGroup}, {local, ?MODULE, 'N66978', node}]] end,
        try
        try
        case (erlang:get({(CollisionLayer), '$class'})):isDestroyed((CollisionLayer)) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        case (erlang:get({(OwnerLayer), '$class'})):isDestroyed((OwnerLayer)) of
            true -&gt;
            throw({'$return', ok});
            false -&gt; ok
        end,
        case ((fun(Target_N67085) -&gt; (erlang:get({Target_N67085, '$class'})):size(Target_N67085) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), groupWithActionsList})) &gt; 0) of
            true -&gt;
            GroupInterfaceArray = (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer),
            Size = array:size(GroupInterfaceArray),
            erlang:put({local, ?MODULE, 'N66978', indexOfGroup}, 0),
            erlang:put({local, ?MODULE, 'N66978', node}, undefined),
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N66978', indexOfGroup}, (fun(Target_N67308) -&gt; (erlang:get({Target_N67308, '$class'})):indexOf(Target_N67308, array:get(Index, GroupInterfaceArray)) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), groupWithActionsList}))),
                case (erlang:get({local, ?MODULE, 'N66978', indexOfGroup}) &gt;= 0) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N66978', node}, ((fun(Target_N67406) -&gt; (erlang:get({Target_N67406, '$class'})):get(Target_N67406, erlang:get({local, ?MODULE, 'N66978', indexOfGroup})) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), actionForGroupsList})))),
                    case true of
                        true -&gt;
                        erlang:error({'RuntimeException'});
                        false -&gt; ok
                    end,
                    TempGameLayerUtil = 'TempGameLayerUtil':getInstance(),
                    (erlang:get({TempGameLayerUtil, '$class'})):clear(TempGameLayerUtil),
                    erlang:put({TempGameLayerUtil, gameLayerArray}, array:set(0, OwnerLayer, erlang:get({TempGameLayerUtil, gameLayerArray}))),
                    erlang:put({TempGameLayerUtil, gameLayerArray}, array:set(1, CollisionLayer, erlang:get({TempGameLayerUtil, gameLayerArray}))),
                    (erlang:get({TempGameLayerUtil, '$class'})):clear2(TempGameLayerUtil);
                    false -&gt; ok
                end
            end, allbinary_java:seq(0, Size - 1));
            false -&gt;
            ok
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66978'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

isCollisionInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) -&gt;
        'ForcedLogUtil':log("No Longer Used", This),
        false.

% throws Exception
collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) -&gt;
        'ForcedLogUtil':log("No Longer Used", This).

toString(This, OwnerLayer, CollisionLayer, StringBuilder) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N68084'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N68084'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N68084', size}]] end,
        try
        erlang:put({local, ?MODULE, 'N68084', size}, array:size((erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer))),
        lists:foreach(fun(Index) -&gt;
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (fun(Target_N68167) -&gt; (erlang:get({Target_N68167, '$class'})):toString(Target_N68167, array:get(Index, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer))) end)(erlang:get({This, 'stringUtil_pGDCustomCollidableBehavior'})))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68084', size}) - 1)),
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, " != "),
        erlang:put({local, ?MODULE, 'N68084', size}, array:size((erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))),
        lists:foreach(fun(Index) -&gt;
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (fun(Target_N68382) -&gt; (erlang:get({Target_N68382, '$class'})):toString(Target_N68382, array:get(Index, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))) end)(erlang:get({This, 'stringUtil_pGDCustomCollidableBehavior'})))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N68084', size}) - 1)),
        (erlang:get({StringBuilder, '$class'})):toString(StringBuilder)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N68084'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text>
</xsl:template></xsl:stylesheet>
