<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>%instancesAsString=,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name1"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name2"/><xsl:text>,Overlay:</xsl:text><xsl:value-of select="$name3"/><xsl:text>,:</xsl:text><xsl:value-of select="$name4"/><xsl:text>,:</xsl:text><xsl:value-of select="$name5"/><xsl:text>,:</xsl:text><xsl:value-of select="$name6"/><xsl:text>,:</xsl:text><xsl:value-of select="$name7"/><xsl:text>,Below:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.image.opengles.OpenGLImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.PlatformAssetManager
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.logic.NullUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, 'imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'ImageScaleUtil':getInstance()),
    erlang:put({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'GDResources':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':getInstance()),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance)).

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
        HashTable = (fun(Target_N66969) -&gt; (erlang:get({Target_N66969, '$class'})):getHashtableP(Target_N66969) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'})),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = 1.0,
        erlang:put({local, ?MODULE, 'N66798', size}, 0).

validateSprites(This, Name, ResourceArray, ImageArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(ResourceArray) orelse ResourceArray =:= undefined), (is_tuple(ImageArray) orelse ImageArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67209'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67209'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67209', image}]] end,
        try
        CommonSeps = 'CommonSeps':getInstance(),
        Size = array:size(ImageArray),
        erlang:put({local, ?MODULE, 'N67209', image}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67209', image}, array:get(Index, ImageArray)),
            case (((fun(Target_N67397) -&gt; (erlang:get({Target_N67397, '$class'})):getWidth(Target_N67397) end)(erlang:get({local, ?MODULE, 'N67209', image})) &gt; (fun(Target_N67413) -&gt; (erlang:get({Target_N67413, '$class'})):getHeight(Target_N67413) end)(erlang:get({local, ?MODULE, 'N67209', image}))) andalso (((fun(Target_N67438) -&gt; (erlang:get({Target_N67438, '$class'})):getWidth(Target_N67438) end)(erlang:get({local, ?MODULE, 'N67209', image})) rem (fun(Target_N67454) -&gt; (erlang:get({Target_N67454, '$class'})):getHeight(Target_N67454) end)(erlang:get({local, ?MODULE, 'N67209', image}))) =/= 0)) of
                true -&gt;
                (fun(Target_N67485) -&gt; (erlang:get({Target_N67485, '$class'})):put(Target_N67485, (fun(Target_N67505) -&gt; (erlang:get({Target_N67505, '$class'})):toString(Target_N67505) end)((fun(Target_N67512) -&gt; (erlang:get({Target_N67512, '$class'})):appendint(Target_N67512, trunc((fun(Target_N67625) -&gt; (erlang:get({Target_N67625, '$class'})):getHeight(Target_N67625) end)(erlang:get({local, ?MODULE, 'N67209', image})))) end)((fun(Target_N67519) -&gt; (erlang:get({Target_N67519, '$class'})):append(Target_N67519, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N67526) -&gt; (erlang:get({Target_N67526, '$class'})):appendint(Target_N67526, trunc((fun(Target_N67585) -&gt; (erlang:get({Target_N67585, '$class'})):getWidth(Target_N67585) end)(erlang:get({local, ?MODULE, 'N67209', image})))) end)((fun(Target_N67533) -&gt; (erlang:get({Target_N67533, '$class'})):append(Target_N67533, Name) end)((fun(Target_N67540) -&gt; (erlang:get({Target_N67540, '$class'})):appendint(Target_N67540, Index) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), {'Exception'}) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67209'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
validateSprites(This, Argument1, Argument2, Argument3) -&gt;
    'SpecialAnimation':validateSprites(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>%instancesAsString=,:</xsl:text><xsl:value-of select="$name9"/><xsl:text>,:</xsl:text><xsl:value-of select="$name0"/><xsl:text>,:</xsl:text><xsl:value-of select="$name10"/><xsl:text>,:</xsl:text><xsl:value-of select="$name11"/><xsl:text>,:</xsl:text><xsl:value-of select="$name8"/><xsl:text>,
% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.special.SpecialAnimation
% import org.allbinary.game.gd.resource.GDResources
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.ImageCache
% import org.allbinary.image.ImageCacheFactory
% import org.allbinary.image.opengles.OpenGLImageCacheFactory
% import org.allbinary.string.CommonStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.PlatformAssetManager
% import org.allbinary.media.image.ImageCopyUtil
% import org.allbinary.media.image.ImageScaleUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.ABHashtable
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.game.layout.GDConfig
% import org.allbinary.logic.NullUtil

-module('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) -&gt;
    apply('SpecialAnimation', Function, Arguments).

static_init() -&gt;
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) -&gt;
    erlang:put({This, 'imageCopyUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'ImageCopyUtil':getInstance()),
    erlang:put({This, 'imageScaleUtil_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'ImageScaleUtil':getInstance()),
    erlang:put({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'ImageCacheFactory':getInstance()),
    erlang:put({This, 'gdResources_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'GDResources':getInstance()),
    erlang:put({This, 'animationInterfaceFactoryInterfaceFactory_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'}, 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationResources':getInstance()),
    ok.


% throws Exception
getInstanceOrCreate() -&gt;
        case (erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true -&gt;
            erlang:put(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance), 'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources':new());
            false -&gt; ok
        end,
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance)).

getInstance() -&gt;
        erlang:get(allbinary_java:static_key('GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources', instance)).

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
        HashTable = (fun(Target_N66969) -&gt; (erlang:get({Target_N66969, '$class'})):getHashtableP(Target_N66969) end)(erlang:get({This, 'imageCache_pGD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationTouchImageResources'})),
        Scale = erlang:get({'GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil':getInstance(), scale}),
        ScaleLayout = 1,
        ScaleTouchButtons = (fun(Target_N67137) -&gt; (erlang:get({Target_N67137, '$class'})):getGameScale(Target_N67137, 1.0, 1.0, 1.0) end)('GDConfig':getInstance()),
        erlang:put({local, ?MODULE, 'N66798', size}, 0).

validateSprites(This, Name, ResourceArray, ImageArray) when (is_list(Name) orelse Name =:= undefined), (is_tuple(ResourceArray) orelse ResourceArray =:= undefined), (is_tuple(ImageArray) orelse ImageArray =:= undefined) -&gt;
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N67244'}) of undefined -&gt; 0; LocalsDepthValue -&gt; LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N67244'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -&gt; []; _ -&gt; [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey &lt;- [{local, ?MODULE, 'N67244', image}]] end,
        try
        CommonSeps = 'CommonSeps':getInstance(),
        Size = array:size(ImageArray),
        erlang:put({local, ?MODULE, 'N67244', image}, undefined),
        lists:foreach(fun(Index) -&gt;
            erlang:put({local, ?MODULE, 'N67244', image}, array:get(Index, ImageArray)),
            case (((fun(Target_N67432) -&gt; (erlang:get({Target_N67432, '$class'})):getWidth(Target_N67432) end)(erlang:get({local, ?MODULE, 'N67244', image})) &gt; (fun(Target_N67448) -&gt; (erlang:get({Target_N67448, '$class'})):getHeight(Target_N67448) end)(erlang:get({local, ?MODULE, 'N67244', image}))) andalso (((fun(Target_N67473) -&gt; (erlang:get({Target_N67473, '$class'})):getWidth(Target_N67473) end)(erlang:get({local, ?MODULE, 'N67244', image})) rem (fun(Target_N67489) -&gt; (erlang:get({Target_N67489, '$class'})):getHeight(Target_N67489) end)(erlang:get({local, ?MODULE, 'N67244', image}))) =/= 0)) of
                true -&gt;
                (fun(Target_N67520) -&gt; (erlang:get({Target_N67520, '$class'})):put(Target_N67520, (fun(Target_N67540) -&gt; (erlang:get({Target_N67540, '$class'})):toString(Target_N67540) end)((fun(Target_N67547) -&gt; (erlang:get({Target_N67547, '$class'})):appendint(Target_N67547, trunc((fun(Target_N67660) -&gt; (erlang:get({Target_N67660, '$class'})):getHeight(Target_N67660) end)(erlang:get({local, ?MODULE, 'N67244', image})))) end)((fun(Target_N67554) -&gt; (erlang:get({Target_N67554, '$class'})):append(Target_N67554, erlang:get({CommonSeps, 'COLON'})) end)((fun(Target_N67561) -&gt; (erlang:get({Target_N67561, '$class'})):appendint(Target_N67561, trunc((fun(Target_N67620) -&gt; (erlang:get({Target_N67620, '$class'})):getWidth(Target_N67620) end)(erlang:get({local, ?MODULE, 'N67244', image})))) end)((fun(Target_N67568) -&gt; (erlang:get({Target_N67568, '$class'})):append(Target_N67568, Name) end)((fun(Target_N67575) -&gt; (erlang:get({Target_N67575, '$class'})):appendint(Target_N67575, Index) end)('StringMaker':new())))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), {'Exception'}) end)(erlang:get({This, logUtil}));
                false -&gt; ok
            end
        end, allbinary_java:seq(0, Size - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N67244'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -&gt; erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end;
validateSprites(This, Argument1, Argument2, Argument3) -&gt;
    'SpecialAnimation':validateSprites(This, Argument1, Argument2, Argument3).

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[4]/name"/>
<xsl:variable name="name1" select="$scene/objects[7]/name"/>
<xsl:variable name="name2" select="$scene/objects[8]/name"/>
<xsl:variable name="name3" select="$scene/objects[9]/name"/>
<xsl:variable name="name4" select="$scene/objects[14]/name"/>
<xsl:variable name="name5" select="$scene/objects[11]/name"/>
<xsl:variable name="name6" select="$scene/objects[10]/name"/>
<xsl:variable name="name7" select="$scene/objects[15]/name"/>
<xsl:variable name="name8" select="$scene/objects[5]/name"/>
<xsl:variable name="name9" select="$scene/objects[2]/name"/>
<xsl:variable name="name10" select="$scene/objects[1]/name"/>
<xsl:variable name="name11" select="$scene/objects[3]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
