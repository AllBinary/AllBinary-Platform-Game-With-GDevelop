<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:template match="/game">
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="instance" select="number($GD_CREATE_INSTANCE_INDEX)"/>
<xsl:variable name="external" select="number($GD_EXTERNAL_LAYOUT_INDEX)"/>
<xsl:variable name="scene" select="layouts[position()=$index+1]"/>
<xsl:variable name="externals" select="externalLayouts[associatedLayout=$scene/name]"/>
<xsl:for-each select="$externals[last()]/instances[position()=$instance+1]">
<xsl:variable name="z"><xsl:choose>
<xsl:when test="contains(layer,'Below') or contains(layer,'touch')"><xsl:value-of select="zOrder"/></xsl:when>
<xsl:when test="not(string(layer)) or contains(layer,'Base Layer')"><xsl:value-of select="zOrder+200"/></xsl:when>
<xsl:when test="contains(layer,'Above')"><xsl:value-of select="zOrder+400"/></xsl:when>
<xsl:when test="contains(layer,'Overlay') or contains(layer,'UI') or contains(layer,'gui')"><xsl:value-of select="zOrder+600"/></xsl:when>
<xsl:when test="contains(layer,'Top')"><xsl:value-of select="zOrder+800"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unknown instance layer</xsl:message></xsl:otherwise>
</xsl:choose></xsl:variable>
<xsl:text>%externalLayouts - externalLayoutsGDNodes
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.Graphics
% import org.json.me.JSONArray
% import org.json.me.JSONObject
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.game.layout.GDUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDExtensionGDNodes
% import org.allbinary.game.configuration.persistance.JSONPersistance
% import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layer.AllBinaryGameLayerManager
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layout.BaseGDNodeStats
% import org.allbinary.game.layout.GDNodeStatsFactory
% import org.allbinary.game.layout.GDNode
% import org.allbinary.game.layer.special.TempGameLayerUtil
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.ArrayUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.TsUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'CommonStrings':getInstance()),
    erlang:put({This, 'stringUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'StringUtil':getInstance()),
    erlang:put({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'NullUtil':getInstance()),
    erlang:put({This, 'arrayUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'ArrayUtil':getInstance()),
    erlang:put({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'GDUtil':getInstance()),
    erlang:put({This, 'gameGlobals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'GDGameGlobals':getInstance()),
    erlang:put({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals':getInstance()),
    erlang:put({This, 'gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory':getInstance()),
    ok.


getInstance() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
    init_fields(This),
        ok.

init(This, ImageResources, Resources) -&gt;
        try
            Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
            ScaleLayout = 1,
            ScaleTouchButtons = </xsl:text><xsl:choose><xsl:when test="$index=1"><xsl:text>(fun(Target_N67262) -&gt; (erlang:get({Target_N67262, '$class'})):getGameScale(Target_N67262, </xsl:text><xsl:value-of select="translate(/game/properties/scale/android,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/html,'fF','')"/><xsl:text>, </xsl:text><xsl:value-of select="translate(/game/properties/scale/j2se,'fF','')"/><xsl:text>) end)('GDConfig':getInstance())</xsl:text></xsl:when><xsl:otherwise>1.0</xsl:otherwise></xsl:choose><xsl:text>,
            BaseLayerScale = Scale,
            AbToGBUtil = 'ABToGBUtil':getInstance(),
            AllBinaryGameLayerManager = erlang:get({AbToGBUtil, allBinaryGameLayerManager}),
            case true of
                true -&gt;
</xsl:text><xsl:choose><xsl:when test="number(width)!=0 and number(height)!=0"><xsl:text>                Width = </xsl:text><xsl:value-of select="width"/><xsl:text>,
                Height = </xsl:text><xsl:value-of select="height"/><xsl:text>,
</xsl:text></xsl:when><xsl:otherwise><xsl:text>                Width = trunc((fun(Target_N67453) -&gt; (erlang:get({Target_N67453, '$class'})):getWidth(Target_N67453) end)(erlang:get({ImageResources, '</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle'}))),
                Height = trunc((fun(Target_N67519) -&gt; (erlang:get({Target_N67519, '$class'})):getHeight(Target_N67519) end)(erlang:get({ImageResources, '</xsl:text><xsl:value-of select="name"/><xsl:text>Rectangle'}))),
</xsl:text></xsl:otherwise></xsl:choose><xsl:text>                CustomScale = 1.0,
                TempX = (</xsl:text><xsl:choose><xsl:when test="x &lt; 0 and floor(x)=x"><xsl:text>float((</xsl:text><xsl:value-of select="x"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(x,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * BaseLayerScale),
                TempY = (</xsl:text><xsl:choose><xsl:when test="y &lt; 0 and floor(y)=y"><xsl:text>float((</xsl:text><xsl:value-of select="y"/><xsl:text>))</xsl:text></xsl:when><xsl:otherwise><xsl:text></xsl:text><xsl:value-of select="format-number(y,'0.0######')"/><xsl:text></xsl:text></xsl:otherwise></xsl:choose><xsl:text> * BaseLayerScale),
                </xsl:text><xsl:value-of select="name"/><xsl:text>X = trunc(TempX),
                </xsl:text><xsl:value-of select="name"/><xsl:text>Y = trunc(TempY),
                case (erlang:get({erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList'}), objectArray}) =:= erlang:get({erlang:get({This, 'nullUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), 'NULL_OBJECT_ARRAY'})) of
                    true -&gt;
                    (fun(Target_N67842) -&gt; (erlang:get({Target_N67842, '$class'})):ensureCapacity(Target_N67842, 1) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList'}));
                    false -&gt; ok
                end,
                </xsl:text><xsl:value-of select="name"/><xsl:text> = (fun(Target_N67901) -&gt; (erlang:get({Target_N67901, '$class'})):get(Target_N67901, Width, Height, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME'})) end)(erlang:get({erlang:get({This, 'gdObjectsFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDObjectFactory'})),
                (erlang:get({</xsl:text><xsl:value-of select="name"/><xsl:text>, '$class'})):set(</xsl:text><xsl:value-of select="name"/><xsl:text>, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), </xsl:text><xsl:value-of select="name"/><xsl:text>X, </xsl:text><xsl:value-of select="name"/><xsl:text>Y, </xsl:text><xsl:value-of select="$z"/><xsl:text>),
                erlang:put({</xsl:text><xsl:value-of select="name"/><xsl:text>, customScale}, CustomScale),
                Index = (fun(Target_N68134) -&gt; (erlang:get({Target_N68134, '$class'})):size(Target_N68134) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList'})),
                StringBuilder = 'StringMaker':new(),
                </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer = (fun(Target_N68237) -&gt; (erlang:get({Target_N68237, '$class'})):create(Target_N68237, </xsl:text><xsl:value-of select="$index"/><xsl:text>, (fun(Target_N68266) -&gt; (erlang:get({Target_N68266, '$class'})):toString(Target_N68266) end)((fun(Target_N68273) -&gt; (erlang:get({Target_N68273, '$class'})):appendint(Target_N68273, Index) end)((fun(Target_N68280) -&gt; (erlang:get({Target_N68280, '$class'})):append(Target_N68280, erlang:get({'CommonSeps':getInstance(), 'UNDERSCORE'})) end)((erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="translate(name,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/><xsl:text>_OBJECT_NAME'}))))), </xsl:text><xsl:value-of select="name"/><xsl:text>, Scale, Scale, erlang:get(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({Resources, '</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerFactory'})),
                (erlang:get({</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer, '$class'})):setAllBinaryGameLayerManager(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer, AllBinaryGameLayerManager),
                (fun(Target_N68466) -&gt; (erlang:get({Target_N68466, '$class'})):add(Target_N68466, </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayerList'})),
                (fun(Target_N68512) -&gt; (erlang:get({Target_N68512, '$class'})):add(Target_N68512, </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer) end)(erlang:get({erlang:get({This, 'globals_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), '</xsl:text><xsl:value-of select="name"/><xsl:text>GDInstanceGDGameLayerList'})),
                (erlang:get({</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer, '$class'})):updateGDObject(</xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer, erlang:get({erlang:get({erlang:get({This, 'gdUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), globalsGameTickTimeDelayHelper}), timeDelta})),
                (erlang:get({AllBinaryGameLayerManager, '$class'})):insert(AllBinaryGameLayerManager, </xsl:text><xsl:value-of select="name"/><xsl:text>GDGameLayer);
                false -&gt; ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') -&gt;
            (fun(Target_N68662) -&gt; (erlang:get({Target_N68662, '$class'})):put(Target_N68662, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, 'commonStrings_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>GameExternal</xsl:text><xsl:value-of select="$instance"/><xsl:text>CreateInstance'}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end.

</xsl:text></xsl:for-each>
</xsl:template>
</xsl:stylesheet>
