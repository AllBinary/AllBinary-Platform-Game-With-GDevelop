<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%instancesAsString=,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.canvas.GDGlobalSpecialAnimationResources
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.PlatformAssetManager
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.logic.NullUtil

-module('GDGlobalSpecialAnimationImageResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'imageCopyUtil_pGDGlobalSpecialAnimationImageResources'}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, 'imageScaleUtil_pGDGlobalSpecialAnimationImageResources'}, 'ImageScaleUtil':getInstance()),
    erlang:put({This, 'imageCache_pGDGlobalSpecialAnimationImageResources'}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, 'gdResources_pGDGlobalSpecialAnimationImageResources'}, 'GDResources':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGDGlobalSpecialAnimationImageResources'}, 'GDGlobalSpecialAnimationResources':getInstance()),
    erlang:put({This, 'platformAssetManager_pGDGlobalSpecialAnimationImageResources'}, 'PlatformAssetManager':getInstance()),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GDGlobalSpecialAnimationImageResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GDGlobalSpecialAnimationImageResources', instance), 'GDGlobalSpecialAnimationImageResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GDGlobalSpecialAnimationImageResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GDGlobalSpecialAnimationImageResources', instance)).

new() -&gt;
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) -&gt;
        'SpecialAnimation':'$init'(This, 'AnimationBehavior':getInstance()),
        init_fields(This),
        (fun(Target_N66833) -&gt; (erlang:get({Target_N66833, '$class'})):putF(Target_N66833, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        PointFactory = 'PointFactory':getInstance(),
        HashTable = (fun(Target_N66969) -&gt; (erlang:get({Target_N66969, '$class'})):getHashtableP(Target_N66969) end)(erlang:get({This, 'imageCache_pGDGlobalSpecialAnimationImageResources'})),
        Scale = (fun(Target_N67041) -&gt; (erlang:get({Target_N67041, '$class'})):getGameScale(Target_N67041, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        erlang:put({local, ?MODULE, 'N66798', size}, 0).

validateSprites(This, Name, ResourceArray, ImageArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(ResourceArray) orelse ResourceArray =:= undefined), (is_tuple(ImageArray) orelse ImageArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67152'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67152'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67152', image}]] end,
        try
        CommonSeps = 'CommonSeps':getInstance(),
        Size = array:size(ImageArray),
        erlang:put({local, ?MODULE, 'N67152', image}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67152', image}, array:get(Index, ImageArray)),
            case (((fun(Target_N67340) -&gt; (erlang:get({Target_N67340, '$class'})):getWidth(Target_N67340) end)(erlang:get({local, ?MODULE, 'N67152', image})) &gt; (fun(Target_N67356) -&gt; (erlang:get({Target_N67356, '$class'})):getHeight(Target_N67356) end)(erlang:get({local, ?MODULE, 'N67152', image}))) andalso (((fun(Target_N67381) -&gt; (erlang:get({Target_N67381, '$class'})):getWidth(Target_N67381) end)(erlang:get({local, ?MODULE, 'N67152', image})) rem (fun(Target_N67397) -&gt; (erlang:get({Target_N67397, '$class'})):getHeight(Target_N67397) end)(erlang:get({local, ?MODULE, 'N67152', image}))) =/= 0)) of
                true -&gt;
                (fun(Target_N67428) -&gt; (erlang:get({Target_N67428, '$class'})):put(Target_N67428, (fun(Target_N67448) -&gt; (erlang:get({Target_N67448, '$class'})):toString(Target_N67448) end)((fun(Target_N67455) -&gt; (erlang:get({Target_N67455, '$class'})):appendint(Target_N67455, trunc((fun(Target_N67568) -&gt; (erlang:get({Target_N67568, '$class'})):getHeight(Target_N67568) end)(erlang:get({local, ?MODULE, 'N67152', image})))) end)((fun(Target_N67462) -&gt; (erlang:get({Target_N67462, '$class'})):append(Target_N67462, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N67469) -&gt; (erlang:get({Target_N67469, '$class'})):appendint(Target_N67469, trunc((fun(Target_N67528) -&gt; (erlang:get({Target_N67528, '$class'})):getWidth(Target_N67528) end)(erlang:get({local, ?MODULE, 'N67152', image})))) end)((fun(Target_N67476) -&gt; (erlang:get({Target_N67476, '$class'})):append(Target_N67476, Name) end)((fun(Target_N67483) -&gt; (erlang:get({Target_N67483, '$class'})):appendint(Target_N67483, Index) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), {'Exception'}) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67152'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
validateSprites(This, Argument1, Argument2, Argument3) -&gt;
    'SpecialAnimation':validateSprites(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
