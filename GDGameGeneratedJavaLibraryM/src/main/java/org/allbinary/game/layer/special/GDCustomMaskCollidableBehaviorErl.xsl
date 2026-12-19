<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>% Generated Code Do Not Modify
% package org.allbinary.game.layer.special
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.canvas.GDGameGlobals
% import org.allbinary.game.collision.CollidableBaseBehavior
% import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.identification.GroupInterface
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.GDCustomGameLayer
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layout.GDObject
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.BasicColorSetUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.media.graphics.geography.map.BasicGeographicMap
% import org.allbinary.media.graphics.geography.map.GeographicMapCellType
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

-module('GDCustomMaskCollidableBehavior').
-allbinary_package('org.allbinary.game.layer.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableBaseBehavior']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('CollidableBaseBehavior', Function, Arguments).

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGDCustomMaskCollidableBehavior'}, 'StringUtil':getInstance()),
    erlang:put({This, 'rectangleCollisionUtil_pGDCustomMaskCollidableBehavior'}, 'RectangleCollisionUtil':getInstance()),
    allbinary_java:init_field(This, conditionWIthGroupActions, undefined),
    erlang:put({This, 'COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior'}, erlang:get({'BasicColorFactory':getInstance(), 'YELLOW'})),
    erlang:put({This, basicColorUtil}, 'BasicColorSetUtil':getInstance()),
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

update(This) -&gt;
        erlang:error({'RuntimeException', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

isCollision(This, OwnerLayer, CollisionLayer) -&gt;
        try
        case (OwnerLayer =:= CollisionLayer) of
            true -&gt;
            throw({'$return', false});
            false -&gt; ok
        end,
        GameGlobals = 'GDGameGlobals':getInstance(),
        CustomGameLayer = (CollisionLayer),
        CollisionMaskCustomGameLayer2 = OwnerLayer,
        Frame = (fun(Target_N67032) -&gt; (erlang:get({Target_N67032, '$class'})):getFrame(Target_N67032) end)((erlang:get({CollisionMaskCustomGameLayer2, '$class'})):getIndexedAnimationInterface(CollisionMaskCustomGameLayer2)),
        OwnerMaskRectangle = array:get(Frame, array:get(erlang:get({erlang:get({CollisionMaskCustomGameLayer2, gdObject}), animation}), erlang:get({CollisionMaskCustomGameLayer2, rectangleArrayOfArrays}))),
        OwnerMaskPoint = (erlang:get({OwnerMaskRectangle, '$class'})):getPoint(OwnerMaskRectangle),
        OwnerViewPosition = (erlang:get({OwnerLayer, '$class'})):getViewPosition(OwnerLayer),
        OwnerViewX = (erlang:get({OwnerViewPosition, '$class'})):getX(OwnerViewPosition),
        OwnerViewY = (erlang:get({OwnerViewPosition, '$class'})):getY(OwnerViewPosition),
        ViewPosition = (erlang:get({CustomGameLayer, '$class'})):getViewPosition(CustomGameLayer),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        case (erlang:get({CustomGameLayer, '$class'})):hasCollisionMask(CustomGameLayer) of
            true -&gt;
            Frame2 = (fun(Target_N67808) -&gt; (erlang:get({Target_N67808, '$class'})):getFrame(Target_N67808) end)((erlang:get({CustomGameLayer, '$class'})):getIndexedAnimationInterface(CustomGameLayer)),
            MaskRectangle = array:get(Frame2, array:get(erlang:get({erlang:get({CustomGameLayer, gdObject}), animation}), erlang:get({CustomGameLayer, rectangleArrayOfArrays}))),
            MaskPoint = (erlang:get({MaskRectangle, '$class'})):getPoint(MaskRectangle),
            throw({'$return', (fun(Target_N67988) -&gt; (erlang:get({Target_N67988, '$class'})):isCollision(Target_N67988, (OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)), (OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)), ((OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getWidth(OwnerMaskRectangle)), ((OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getHeight(OwnerMaskRectangle)), (ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)), (ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)), ((ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getWidth(MaskRectangle)), ((ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getHeight(MaskRectangle))) end)(erlang:get({This, 'rectangleCollisionUtil_pGDCustomMaskCollidableBehavior'}))});
            false -&gt;
            throw({'$return', (fun(Target_N67524) -&gt; (erlang:get({Target_N67524, '$class'})):isCollision(Target_N67524, (OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)), (OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)), ((OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getWidth(OwnerMaskRectangle)), ((OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getHeight(OwnerMaskRectangle)), ViewX, ViewY, (ViewX + (erlang:get({CustomGameLayer, '$class'})):getWidth(CustomGameLayer)), (ViewY + (erlang:get({CustomGameLayer, '$class'})):getHeight(CustomGameLayer))) end)(erlang:get({This, 'rectangleCollisionUtil_pGDCustomMaskCollidableBehavior'}))})
        end
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

isCollision2(This, OwnerLayer, CollisionLayer) -&gt;
        try
        case (OwnerLayer =:= CollisionLayer) of
            true -&gt;
            throw({'$return', false});
            false -&gt; ok
        end,
        CustomGameLayer = (CollisionLayer),
        case ((fun(Target_N68539) -&gt; (erlang:get({Target_N68539, '$class'})):size(Target_N68539) end)(erlang:get({erlang:get({((erlang:get({CustomGameLayer, '$class'})):getCollidableInferface(CustomGameLayer)), conditionWIthGroupActions}), groupWithActionsList})) &gt; 0) of
            true -&gt;
            case (array:get(0, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer)) =/= array:get(0, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))) of
                true -&gt;
                CollisionMackCustomGameLayer = OwnerLayer,
                Frame = (fun(Target_N68745) -&gt; (erlang:get({Target_N68745, '$class'})):getFrame(Target_N68745) end)((erlang:get({CollisionMackCustomGameLayer, '$class'})):getIndexedAnimationInterface(CollisionMackCustomGameLayer)),
                OwnerMaskRectangle = array:get(Frame, array:get(erlang:get({erlang:get({CollisionMackCustomGameLayer, gdObject}), animation}), erlang:get({CollisionMackCustomGameLayer, rectangleArrayOfArrays}))),
                OwnerMaskPoint = (erlang:get({OwnerMaskRectangle, '$class'})):getPoint(OwnerMaskRectangle),
                OwnerViewPosition = (erlang:get({OwnerLayer, '$class'})):getViewPosition(OwnerLayer),
                OwnerViewX = (erlang:get({OwnerViewPosition, '$class'})):getX(OwnerViewPosition),
                OwnerViewY = (erlang:get({OwnerViewPosition, '$class'})):getY(OwnerViewPosition),
                ViewPosition = (erlang:get({CustomGameLayer, '$class'})):getViewPosition(CustomGameLayer),
                ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
                ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
                case (erlang:get({CustomGameLayer, '$class'})):hasCollisionMask(CustomGameLayer) of
                    true -&gt;
                    Frame2 = (fun(Target_N69521) -&gt; (erlang:get({Target_N69521, '$class'})):getFrame(Target_N69521) end)((erlang:get({CustomGameLayer, '$class'})):getIndexedAnimationInterface(CustomGameLayer)),
                    MaskRectangle = array:get(Frame2, array:get(erlang:get({erlang:get({CustomGameLayer, gdObject}), animation}), erlang:get({CustomGameLayer, rectangleArrayOfArrays}))),
                    MaskPoint = (erlang:get({MaskRectangle, '$class'})):getPoint(MaskRectangle),
                    throw({'$return', (fun(Target_N69701) -&gt; (erlang:get({Target_N69701, '$class'})):isCollision(Target_N69701, (OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)), (OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)), ((OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getWidth(OwnerMaskRectangle)), ((OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getHeight(OwnerMaskRectangle)), (ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)), (ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)), ((ViewX + (erlang:get({MaskPoint, '$class'})):getX(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getWidth(MaskRectangle)), ((ViewY + (erlang:get({MaskPoint, '$class'})):getY(MaskPoint)) + (erlang:get({MaskRectangle, '$class'})):getHeight(MaskRectangle))) end)(erlang:get({This, 'rectangleCollisionUtil_pGDCustomMaskCollidableBehavior'}))});
                    false -&gt;
                    throw({'$return', (fun(Target_N69237) -&gt; (erlang:get({Target_N69237, '$class'})):isCollision(Target_N69237, (OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)), (OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)), ((OwnerViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getWidth(OwnerMaskRectangle)), ((OwnerViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)) + (erlang:get({OwnerMaskRectangle, '$class'})):getHeight(OwnerMaskRectangle)), ViewX, ViewY, (ViewX + (erlang:get({CustomGameLayer, '$class'})):getWidth(CustomGameLayer)), (ViewY + (erlang:get({CustomGameLayer, '$class'})):getHeight(CustomGameLayer))) end)(erlang:get({This, 'rectangleCollisionUtil_pGDCustomMaskCollidableBehavior'}))})
                end;
                false -&gt; ok
            end;
            false -&gt;
            ok
        end,
        false
        catch throw:{'$return', ReturnValue} -&gt; ReturnValue end.

% throws Exception
collide(This, OwnerLayer, CollisionLayer) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N70142'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N70142'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N70142', indexOfGroup}, {local, ?MODULE, 'N70142', node}]] end,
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
        case ((fun(Target_N70249) -&gt; (erlang:get({Target_N70249, '$class'})):size(Target_N70249) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), groupWithActionsList})) &gt; 0) of
            true -&gt;
            GroupInterfaceArray = (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer),
            Size = array:size(GroupInterfaceArray),
            erlang:put({local, ?MODULE, 'N70142', indexOfGroup}, 0),
            erlang:put({local, ?MODULE, 'N70142', node}, undefined),
            lists:foreach(fun(Index) -&gt;
                erlang:put({local, ?MODULE, 'N70142', indexOfGroup}, (fun(Target_N70472) -&gt; (erlang:get({Target_N70472, '$class'})):indexOf(Target_N70472, array:get(Index, GroupInterfaceArray)) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), groupWithActionsList}))),
                case (erlang:get({local, ?MODULE, 'N70142', indexOfGroup}) &gt;= 0) of
                    true -&gt;
                    erlang:put({local, ?MODULE, 'N70142', node}, ((fun(Target_N70570) -&gt; (erlang:get({Target_N70570, '$class'})):get(Target_N70570, erlang:get({local, ?MODULE, 'N70142', indexOfGroup})) end)(erlang:get({erlang:get({This, conditionWIthGroupActions}), actionForGroupsList})))),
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
            erlang:put({'$locals_depth', ?MODULE, 'N70142'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

isCollisionInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) -&gt;
        'ForcedLogUtil':log("No Longer Used", This),
        false.

% throws Exception
collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) -&gt;
        'ForcedLogUtil':log("No Longer Used", This).

paint(This, OwnerLayer, Graphics) -&gt;
        try
            CustomGameLayer = OwnerLayer,
            Frame = (fun(Target_N71444) -&gt; (erlang:get({Target_N71444, '$class'})):getFrame(Target_N71444) end)((erlang:get({CustomGameLayer, '$class'})):getIndexedAnimationInterface(CustomGameLayer)),
            OwnerMaskRectangle = array:get(Frame, array:get(erlang:get({erlang:get({CustomGameLayer, gdObject}), animation}), erlang:get({CustomGameLayer, rectangleArrayOfArrays}))),
            OwnerMaskPoint = (erlang:get({OwnerMaskRectangle, '$class'})):getPoint(OwnerMaskRectangle),
            ViewPosition = (erlang:get({OwnerLayer, '$class'})):getViewPosition(OwnerLayer),
            ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
            ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
            (fun(Target_N71766) -&gt; (erlang:get({Target_N71766, '$class'})):setBasicColorP(Target_N71766, Graphics, erlang:get({This, 'COLLISION_MASK_COLOR_pGDCustomMaskCollidableBehavior'})) end)(erlang:get({This, basicColorUtil})),
            (erlang:get({Graphics, '$class'})):drawRect(Graphics, (ViewX + (erlang:get({OwnerMaskPoint, '$class'})):getX(OwnerMaskPoint)), (ViewY + (erlang:get({OwnerMaskPoint, '$class'})):getY(OwnerMaskPoint)), (erlang:get({OwnerMaskRectangle, '$class'})):getWidth(OwnerMaskRectangle), (erlang:get({OwnerMaskRectangle, '$class'})):getHeight(OwnerMaskRectangle))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N71937) -&gt; (erlang:get({Target_N71937, '$class'})):put(Target_N71937, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), (erlang:get({OwnerLayer, '$class'})):getName(OwnerLayer)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

toString(This, OwnerLayer, CollisionLayer, StringBuilder) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N72131'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N72131'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N72131', size}]] end,
        try
        erlang:put({local, ?MODULE, 'N72131', size}, array:size((erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer))),
        lists:foreach(fun(Index) -&gt;
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (fun(Target_N72214) -&gt; (erlang:get({Target_N72214, '$class'})):toString(Target_N72214, array:get(Index, (erlang:get({OwnerLayer, '$class'})):getGroupInterface(OwnerLayer))) end)(erlang:get({This, 'stringUtil_pGDCustomMaskCollidableBehavior'})))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N72131', size}) - 1)),
        (erlang:get({StringBuilder, '$class'})):append(StringBuilder, " != "),
        erlang:put({local, ?MODULE, 'N72131', size}, array:size((erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))),
        lists:foreach(fun(Index) -&gt;
            (erlang:get({StringBuilder, '$class'})):append(StringBuilder, (fun(Target_N72429) -&gt; (erlang:get({Target_N72429, '$class'})):toString(Target_N72429, array:get(Index, (erlang:get({CollisionLayer, '$class'})):getGroupInterface(CollisionLayer))) end)(erlang:get({This, 'stringUtil_pGDCustomMaskCollidableBehavior'})))
        end, allbinary_java:seq(0, erlang:get({local, ?MODULE, 'N72131', size}) - 1)),
        (erlang:get({StringBuilder, '$class'})):toString(StringBuilder)
        after
            erlang:put({'$locals_depth', ?MODULE, 'N72131'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

</xsl:text>
</xsl:template></xsl:stylesheet>
