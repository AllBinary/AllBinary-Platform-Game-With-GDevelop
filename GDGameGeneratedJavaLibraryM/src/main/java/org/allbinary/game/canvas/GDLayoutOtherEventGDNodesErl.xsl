<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:variable name="id0" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="id1" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="id2" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="id3" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="id4" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="id5" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="id6" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="id7" select="number(substring(generate-id($events[12]),2)) - 65536"/>
<xsl:variable name="id8" select="number(substring(generate-id($events[13]),2)) - 65536"/>
<xsl:variable name="id9" select="number(substring(generate-id($events[14]),2)) - 65536"/>
<xsl:variable name="id10" select="number(substring(generate-id($events[16]),2)) - 65536"/>
<xsl:variable name="id11" select="number(substring(generate-id($events[17]),2)) - 65536"/>
<xsl:variable name="id12" select="number(substring(generate-id($events[18]),2)) - 65536"/>
<xsl:variable name="id13" select="number(substring(generate-id($events[19]),2)) - 65536"/>
<xsl:variable name="id14" select="number(substring(generate-id($events[20]),2)) - 65536"/>
<xsl:variable name="id15" select="number(substring(generate-id($events[21]),2)) - 65536"/>
<xsl:variable name="id16" select="number(substring(generate-id($events[22]),2)) - 65536"/>
<xsl:variable name="id17" select="number(substring(generate-id($events[24]),2)) - 65536"/>
<xsl:variable name="id18" select="number(substring(generate-id($events[25]),2)) - 65536"/>
<xsl:variable name="id19" select="number(substring(generate-id($events[26]),2)) - 65536"/>
<xsl:variable name="id20" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="id21" select="number(substring(generate-id($events[28]),2)) - 65536"/>
<xsl:variable name="id22" select="number(substring(generate-id($events[29]),2)) - 65536"/>
<xsl:variable name="id23" select="number(substring(generate-id($events[30]),2)) - 65536"/>
<xsl:variable name="id24" select="number(substring(generate-id($events[31]),2)) - 65536"/>
<xsl:variable name="id25" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="id26" select="number(substring(generate-id($events[33]),2)) - 65536"/>
<xsl:variable name="id27" select="number(substring(generate-id($events[34]),2)) - 65536"/>
<xsl:variable name="id28" select="number(substring(generate-id($events[36]),2)) - 65536"/>
<xsl:variable name="id29" select="number(substring(generate-id($events[37]),2)) - 65536"/>
<xsl:variable name="id30" select="number(substring(generate-id($events[38]),2)) - 65536"/>
<xsl:variable name="id31" select="number(substring(generate-id($events[39]),2)) - 65536"/>
<xsl:variable name="id32" select="number(substring(generate-id($events[41]),2)) - 65536"/>
<xsl:variable name="id33" select="number(substring(generate-id($events[43]),2)) - 65536"/>
<xsl:variable name="id34" select="number(substring(generate-id($events[44]),2)) - 65536"/>
<xsl:variable name="id35" select="number(substring(generate-id($events[45]),2)) - 65536"/>
<xsl:variable name="id36" select="number(substring(generate-id($events[46]),2)) - 65536"/>
<xsl:variable name="id37" select="number(substring(generate-id($events[47]),2)) - 65536"/>
<xsl:variable name="id38" select="number(substring(generate-id($events[48]),2)) - 65536"/>
<xsl:variable name="id39" select="number(substring(generate-id($events[49]),2)) - 65536"/>
<xsl:variable name="id40" select="number(substring(generate-id($events[50]),2)) - 65536"/>
<xsl:variable name="id41" select="number(substring(generate-id($events[51]),2)) - 65536"/>
<xsl:variable name="id42" select="number(substring(generate-id($events[52]),2)) - 65536"/>
<xsl:variable name="id43" select="number(substring(generate-id($events[53]),2)) - 65536"/>
<xsl:variable name="id44" select="number(substring(generate-id($events[54]),2)) - 65536"/>
<xsl:variable name="id45" select="number(substring(generate-id($events[55]),2)) - 65536"/>
<xsl:variable name="id46" select="number(substring(generate-id($events[56]),2)) - 65536"/>
<xsl:variable name="id47" select="number(substring(generate-id($events[57]),2)) - 65536"/>
<xsl:variable name="id48" select="number(substring(generate-id($events[58]),2)) - 65536"/>
<xsl:variable name="id49" select="number(substring(generate-id($events[59]),2)) - 65536"/>
<xsl:variable name="id50" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:variable name="id51" select="number(substring(generate-id($events[61]),2)) - 65536"/>
<xsl:variable name="id52" select="number(substring(generate-id($events[62]),2)) - 65536"/>
<xsl:variable name="id53" select="number(substring(generate-id($events[63]),2)) - 65536"/>
<xsl:variable name="id54" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="id55" select="number(substring(generate-id($events[65]),2)) - 65536"/>
<xsl:variable name="id56" select="number(substring(generate-id($events[66]),2)) - 65536"/>
<xsl:variable name="id57" select="number(substring(generate-id($events[67]),2)) - 65536"/>
<xsl:variable name="id58" select="number(substring(generate-id($events[68]),2)) - 65536"/>
<xsl:variable name="id59" select="number(substring(generate-id($events[69]),2)) - 65536"/>
<xsl:variable name="id60" select="number(substring(generate-id($events[70]),2)) - 65536"/>
<xsl:variable name="id61" select="number(substring(generate-id($events[71]),2)) - 65536"/>
<xsl:variable name="id62" select="number(substring(generate-id($events[72]),2)) - 65536"/>
<xsl:variable name="id63" select="number(substring(generate-id($events[73]),2)) - 65536"/>
<xsl:variable name="id64" select="number(substring(generate-id($events[74]),2)) - 65536"/>
<xsl:variable name="id65" select="number(substring(generate-id($events[75]),2)) - 65536"/>
<xsl:variable name="id66" select="number(substring(generate-id($events[76]),2)) - 65536"/>
<xsl:variable name="id67" select="number(substring(generate-id($events[77]),2)) - 65536"/>
<xsl:variable name="id68" select="number(substring(generate-id($events[78]),2)) - 65536"/>
<xsl:variable name="id69" select="number(substring(generate-id($events[79]),2)) - 65536"/>
<xsl:variable name="id70" select="number(substring(generate-id($events[80]),2)) - 65536"/>
<xsl:variable name="id71" select="number(substring(generate-id($events[81]),2)) - 65536"/>
<xsl:variable name="id72" select="number(substring(generate-id($events[82]),2)) - 65536"/>
<xsl:variable name="id73" select="number(substring(generate-id($events[83]),2)) - 65536"/>
<xsl:variable name="id74" select="number(substring(generate-id($events[85]),2)) - 65536"/>
<xsl:variable name="id75" select="number(substring(generate-id($events[86]),2)) - 65536"/>
<xsl:variable name="id76" select="number(substring(generate-id($events[87]),2)) - 65536"/>
<xsl:variable name="id77" select="number(substring(generate-id($events[3]),2)) - 65536"/>
<xsl:variable name="id78" select="number(substring(generate-id($events[4]),2)) - 65536"/>
<xsl:template match="/game"><xsl:choose>
<xsl:when test="$index = 0"><xsl:call-template name="layout0part0"/></xsl:when>
<xsl:when test="$index = 1"><xsl:call-template name="layout1part0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported layout or partition</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="layout0part0">
<xsl:text>%objectsGroupsAsString=,Enemy,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

-module('GD0SpecialAnimationOtherEventGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD0SpecialAnimationOtherEventGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD0SpecialAnimationOtherEventGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD0SpecialAnimationOtherEventGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD0SpecialAnimationOtherEventGDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD0SpecialAnimationOtherEventGDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'objectStrings_pGD0SpecialAnimationOtherEventGDNodes'}, 'GDObjectStrings':getInstance()),
    erlang:put({This, 'gdUtil_pGD0SpecialAnimationOtherEventGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD0SpecialAnimationOtherEventGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD0SpecialAnimationOtherEventGDNodes'}, 'GD0SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD0SpecialAnimationOtherEventGDNodes'}, 'GD0GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD0SpecialAnimationOtherEventGDNodes'}, 'GD0SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD0SpecialAnimationOtherEventGDNodes'}, 'GD0SpecialAnimationGDResources':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD0SpecialAnimationOtherEventGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD0SpecialAnimationOtherEventGDNodes', instance), 'GD0SpecialAnimationOtherEventGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD0SpecialAnimationOtherEventGDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        try
            (fun(Target_N70638) -&gt; (erlang:get({Target_N70638, '$class'})):putF(Target_N70638, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD0LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = 1.0,
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id51"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id52"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id53"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id54"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id55"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id56"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id57"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id58"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id59"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id60"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id61"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id62"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id63"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id64"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id65"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id66"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id67"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id68"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id69"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id70"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id71"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id72"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id73"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id74"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id75"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({'GD0BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id76"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({'GD0BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD0SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            (fun(Target_N83386) -&gt; (erlang:get({Target_N83386, '$class'})):putF(Target_N83386, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N83469) -&gt; (erlang:get({Target_N83469, '$class'})):put(Target_N83469, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>%objectsGroupsAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectStrings
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.identification.GroupLayerManagerListener
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.io.file.FileSystem
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.NullUtil
% import org.allbinary.util.ArrayUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes
% import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

-module('GD1SpecialAnimationOtherEventGDNodes').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'stringUtil_pGD1SpecialAnimationOtherEventGDNodes'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD1SpecialAnimationOtherEventGDNodes'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD1SpecialAnimationOtherEventGDNodes'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'gameTickDisplayInfoSingleton_pGD1SpecialAnimationOtherEventGDNodes'}, 'GameTickDisplayInfoSingleton':getInstance()),
    erlang:put({This, 'smallIntegerSingletonFactory_pGD1SpecialAnimationOtherEventGDNodes'}, 'SmallIntegerSingletonFactory':getInstance()),
    erlang:put({This, 'objectStrings_pGD1SpecialAnimationOtherEventGDNodes'}, 'GDObjectStrings':getInstance()),
    erlang:put({This, 'gdUtil_pGD1SpecialAnimationOtherEventGDNodes'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'gdExtensionGDNodes_pGD1SpecialAnimationOtherEventGDNodes'}, 'GDExtensionGDNodes':getInstance()),
    erlang:put({This, 'globals_pGD1SpecialAnimationOtherEventGDNodes'}, 'GD1SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD1SpecialAnimationOtherEventGDNodes'}, 'GD1GDObjectsFactory':getInstance()),
    erlang:put({This, 'imageResources_pGD1SpecialAnimationOtherEventGDNodes'}, 'GD1SpecialAnimationImageResources':getInstance()),
    erlang:put({This, 'resources_pGD1SpecialAnimationOtherEventGDNodes'}, 'GD1SpecialAnimationGDResources':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD1SpecialAnimationOtherEventGDNodes', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD1SpecialAnimationOtherEventGDNodes', instance), 'GD1SpecialAnimationOtherEventGDNodes':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD1SpecialAnimationOtherEventGDNodes', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        try
            (fun(Target_N67678) -&gt; (erlang:get({Target_N67678, '$class'})):putF(Target_N67678, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            Scale = erlang:get({'GD1LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = (fun(Target_N67856) -&gt; (erlang:get({Target_N67856, '$class'})):getGameScale(Target_N67856, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({'GD1BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id77"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}), erlang:get({'GD1BuiltIn1GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            case (array:get(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray})) =/= undefined) of
                true -&gt;
                erlang:error({'RuntimeException', "</xsl:text><xsl:value-of select="$id78"/><xsl:text>"});
                false -&gt; ok
            end,
            erlang:put({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray}, array:set(erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({'GD1BuiltIn0GDNodes':getInstance(), 'NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>'}), erlang:get({erlang:get({This, 'gameGlobals_pGD1SpecialAnimationOtherEventGDNodes'}), nodeArray}))),
            (fun(Target_N68399) -&gt; (erlang:get({Target_N68399, '$class'})):putF(Target_N68399, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68482) -&gt; (erlang:get({Target_N68482, '$class'})):put(Target_N68482, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text>
</xsl:template>
</xsl:stylesheet>
