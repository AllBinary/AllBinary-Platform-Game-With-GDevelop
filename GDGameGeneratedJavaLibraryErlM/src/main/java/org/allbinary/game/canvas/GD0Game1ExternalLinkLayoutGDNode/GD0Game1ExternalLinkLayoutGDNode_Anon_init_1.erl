%externalLayouts - externalLayoutsGDNodes
% Generated Code Do Not Modify
% package org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode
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
% import org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode
% import org.allbinary.game.canvas.GD0SpecialAnimationGDResources
% import org.allbinary.game.canvas.GD0GameExternal0CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal1CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal2CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal3CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal4CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal5CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal6CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal7CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal8CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal9CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal10CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal11CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal12CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal13CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal14CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal15CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal16CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal17CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal18CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal19CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal20CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal21CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal22CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal23CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal24CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal25CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal26CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal27CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal28CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal29CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal30CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal31CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal32CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal33CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal34CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal35CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal36CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal37CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal38CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal39CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal40CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal41CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal42CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal43CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal44CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal45CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal46CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal47CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal48CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal49CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal50CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal51CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal52CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal53CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal54CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal55CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal56CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal57CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal58CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal59CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal60CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal61CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal62CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal63CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal64CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal65CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal66CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal67CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal68CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal69CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal70CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal71CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal72CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal73CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal74CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal75CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal76CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal77CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal78CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal79CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal80CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal81CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal82CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal83CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal84CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal85CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal86CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal87CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal88CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal89CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal90CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal91CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal92CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal93CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal94CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal95CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal96CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal97CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal98CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal99CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal100CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal101CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal102CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal103CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal104CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal105CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal106CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal107CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal108CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal109CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal110CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal111CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal112CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal113CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal114CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal115CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal116CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal117CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal118CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal119CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal120CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal121CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal122CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal123CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal124CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal125CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal126CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal127CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal128CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal129CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal130CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal131CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal132CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal133CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal134CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal135CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal136CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal137CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal138CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal139CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal140CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal141CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal142CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal143CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal144CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal145CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal146CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal147CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal148CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal149CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal150CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal151CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal152CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal153CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal154CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal155CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal156CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal157CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal158CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal159CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal160CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal161CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal162CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal163CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal164CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal165CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal166CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal167CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal168CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal169CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal170CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal171CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal172CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal173CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal174CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal175CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal176CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal177CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal178CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal179CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal180CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal181CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal182CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal183CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal184CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal185CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal186CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal187CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal188CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal189CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal190CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal191CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal192CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal193CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal194CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal195CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal196CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal197CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal198CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal199CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal200CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal201CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal202CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal203CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal204CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal205CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal206CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal207CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal208CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal209CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal210CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal211CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal212CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal213CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal214CreateInstance
% import org.allbinary.game.canvas.GD0GameExternal215CreateInstance

-module('GD0Game1ExternalLinkLayoutGDNode_Anon_init_1').
-allbinary_package('org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GDNode']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GDNode', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1', undefined),
    allbinary_java:init_field(This, 'EVENT_AS_STRING_7074_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1', undefined),
    ok.


new(Jarg0) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jarg0),
    This.

'$init'(This, Jarg0) ->
        'GDNode':'$init'(This, Jarg0),
        init_fields(This),
        erlang:put({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}, 'GD0SpecialAnimationImageResources':getInstance()),
        erlang:put({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}, 'GD0SpecialAnimationGDResources':getInstance()),
        erlang:put({This, 'EVENT_AS_STRING_7074_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}, "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=").

% throws Exception
process(This) ->
        (fun(Target_N70756) -> (erlang:get({Target_N70756, '$class'})):putF(Target_N70756, allbinary_java:string_concat([erlang:get({This, 'EVENT_AS_STRING_7074_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), "PortraitBases"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal0CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal1CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal2CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal3CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal4CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal5CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal6CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal7CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal8CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal9CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal10CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal11CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal12CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal13CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal14CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal15CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal16CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal17CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal18CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal19CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal20CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal21CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal22CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal23CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal24CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal25CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal26CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal27CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal28CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal29CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal30CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal31CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal32CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal33CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal34CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal35CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal36CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal37CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal38CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal39CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal40CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal41CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal42CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal43CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal44CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal45CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal46CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal47CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal48CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal49CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal50CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal51CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal52CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal53CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal54CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal55CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal56CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal57CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal58CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal59CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal60CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal61CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal62CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal63CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal64CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal65CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal66CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal67CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal68CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal69CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal70CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal71CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal72CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal73CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal74CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal75CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal76CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal77CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal78CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal79CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal80CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal81CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal82CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal83CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal84CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal85CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal86CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal87CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal88CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal89CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal90CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal91CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal92CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal93CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal94CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal95CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal96CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal97CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal98CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal99CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal100CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal101CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal102CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal103CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal104CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal105CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal106CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal107CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal108CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal109CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal110CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal111CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal112CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal113CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal114CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal115CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal116CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal117CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal118CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal119CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal120CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal121CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal122CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal123CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal124CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal125CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal126CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal127CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal128CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal129CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal130CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal131CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal132CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal133CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal134CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal135CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal136CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal137CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal138CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal139CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal140CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal141CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal142CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal143CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal144CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal145CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal146CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal147CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal148CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal149CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal150CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal151CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal152CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal153CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal154CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal155CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal156CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal157CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal158CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal159CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal160CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal161CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal162CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal163CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal164CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal165CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal166CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal167CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal168CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal169CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal170CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal171CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal172CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal173CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal174CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal175CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal176CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal177CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal178CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal179CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal180CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal181CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal182CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal183CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal184CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal185CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal186CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal187CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal188CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal189CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal190CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal191CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal192CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal193CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal194CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal195CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal196CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal197CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal198CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal199CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal200CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal201CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal202CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal203CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal204CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal205CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal206CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal207CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal208CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal209CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal210CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal211CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal212CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal213CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal214CreateInstance':getInstance()),
        (fun(Target_N70824) -> (erlang:get({Target_N70824, '$class'})):init(Target_N70824, erlang:get({This, 'imageResources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'}), erlang:get({This, 'resources_pGD0Game1ExternalLinkLayoutGDNode_Anon_init_1'})) end)('GD0GameExternal215CreateInstance':getInstance()),
        true.

