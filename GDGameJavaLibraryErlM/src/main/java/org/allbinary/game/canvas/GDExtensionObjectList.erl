% Generated Code Do Not Modify
% package org.allbinary.game.canvas
% import org.allbinary.game.layer.GDGameLayer
% import org.allbinary.game.layer.GDGameLayerFactory
% import org.allbinary.game.layer.GDWorldImage
% import org.allbinary.game.layer.special.GDConditionWithGroupActions
% import org.allbinary.game.layout.GDObject
% import org.allbinary.game.layout.GDObjectFactory
% import org.allbinary.util.BasicArrayList

-module('GDExtensionObjectList').
-allbinary_package('org.allbinary.game.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_rc(1).

init_fields(This) ->
    allbinary_java:init_field(This, 'layout_pGDExtensionObjectList', 0),
    allbinary_java:init_field(This, 'name_pGDExtensionObjectList', undefined),
    allbinary_java:init_field(This, 'objects_pGDExtensionObjectList', undefined),
    allbinary_java:init_field(This, 'layers_pGDExtensionObjectList', undefined),
    allbinary_java:init_field(This, 'width_pGDExtensionObjectList', 0),
    allbinary_java:init_field(This, 'height_pGDExtensionObjectList', 0),
    allbinary_java:init_field(This, 'scale_pGDExtensionObjectList', 0.0),
    allbinary_java:init_field(This, instances, undefined),
    allbinary_java:init_field(This, 'sequence_pGDExtensionObjectList', 0),
    ok.

'$fields'() -> ['layout_pGDExtensionObjectList', 'name_pGDExtensionObjectList', 'objects_pGDExtensionObjectList', 'layers_pGDExtensionObjectList', 'width_pGDExtensionObjectList', 'height_pGDExtensionObjectList', 'scale_pGDExtensionObjectList', instances, 'sequence_pGDExtensionObjectList'].


new(Layout, Name, Objects, Layers, Instances, Width, Height, Scale) when is_integer(Layout), (is_list(Name) orelse Name =:= undefined), is_integer(Width), is_integer(Height), is_number(Scale) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Layout, Name, Objects, Layers, Instances, Width, Height, Scale),
    This.

'$init'(This, Layout, Name, Objects, Layers, Instances, Width, Height, Scale) when is_integer(Layout), (is_list(Name) orelse Name =:= undefined), is_integer(Width), is_integer(Height), is_number(Scale) ->
    init_fields(This),
        erlang:put({This, 'layout_pGDExtensionObjectList'}, Layout),
        allbinary_java:rput({This, 'name_pGDExtensionObjectList'}, Name),
        allbinary_java:rput({This, 'objects_pGDExtensionObjectList'}, Objects),
        allbinary_java:rput({This, 'layers_pGDExtensionObjectList'}, Layers),
        allbinary_java:rput({This, instances}, Instances),
        erlang:put({This, 'width_pGDExtensionObjectList'}, Width),
        erlang:put({This, 'height_pGDExtensionObjectList'}, Height),
        erlang:put({This, 'scale_pGDExtensionObjectList'}, Scale),
        erlang:put({This, 'sequence_pGDExtensionObjectList'}, (erlang:get({Instances, '$class'})):size(Instances)).

% throws Exception
createGrid(This, State, Rows, Columns, X, Y, RowSpacing, ColumnSpacing, Batch, Layer, Depth) when is_integer(Rows), is_integer(Columns), is_number(X), is_number(Y), is_number(RowSpacing), is_number(ColumnSpacing), (is_list(Batch) orelse Batch =:= undefined), (is_list(Layer) orelse Layer =:= undefined), is_integer(Depth) ->
        LocalsDepth = case erlang:get({'$locals_depth', ?MODULE, 'N66532'}) of undefined -> 0; LocalsDepthValue -> LocalsDepthValue end,
        erlang:put({'$locals_depth', ?MODULE, 'N66532'}, LocalsDepth + 1),
        LocalsSaved = case LocalsDepth of 0 -> []; _ -> [{LocalsKey, erlang:get(LocalsKey)} || LocalsKey <- [{local, ?MODULE, 'N66532', creation}]] end,
        try
        StepX = (float(erlang:get({This, 'width_pGDExtensionObjectList'})) + ColumnSpacing),
        StepY = (float(erlang:get({This, 'height_pGDExtensionObjectList'})) + RowSpacing),
        erlang:put({local, ?MODULE, 'N66532', creation}, 0),
        lists:foreach(fun(Row) ->
            lists:foreach(fun(Column) ->
                Item = (erlang:get({This, '$class'})):create(This, State, allbinary_java:d2i(((X + (float(Column) * StepX)))), allbinary_java:d2i(((Y + (float(Row) * StepY)))), Layer),
                (fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):set(Target_N66850, allbinary_java:handout({Item, gdObject}), "RowID", (((Row + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({State, variables})),
                (fun(Target_N66918) -> (erlang:get({Target_N66918, '$class'})):set(Target_N66918, allbinary_java:handout({Item, gdObject}), "ColumnID", (((Column + 1) + 16#80000000) band 16#FFFFFFFF - 16#80000000)) end)(erlang:get({State, variables})),
                (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):set(Target_N66986, allbinary_java:handout({Item, gdObject}), "CreationID", begin erlang:put({local, ?MODULE, 'N66532', creation}, ((erlang:get({local, ?MODULE, 'N66532', creation}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)), erlang:get({local, ?MODULE, 'N66532', creation}) end) end)(erlang:get({State, variables})),
                (fun(Target_N67050) -> (erlang:get({Target_N67050, '$class'})):set(Target_N67050, allbinary_java:handout({Item, gdObject}), "BatchID", Batch) end)(erlang:get({State, variables})),
                case (Depth =/= 0) of
                    true ->
                    allbinary_java:rput({erlang:get({Item, gdObject}), zOrder}, (erlang:get({erlang:get({Item, gdObject}), placementDepthBase}) + Depth)),
                    (erlang:get({Item, '$class'})):moveDXYZ(Item, 0, 0, (erlang:get({erlang:get({Item, gdObject}), zOrder}) - (erlang:get({Item, '$class'})):getZP(Item))),
                    (erlang:get({State, '$class'})):updateDepth(State, Item);
                    false -> ok
                end
            end, allbinary_java:seq(0, Columns - 1))
        end, allbinary_java:seq(0, Rows - 1))
        after
            erlang:put({'$locals_depth', ?MODULE, 'N66532'}, LocalsDepth),
            lists:foreach(fun({LocalsKey, LocalsValue}) -> erlang:put(LocalsKey, LocalsValue) end, LocalsSaved)
        end.

% throws Exception
fill(This, State, Target, RowSpacing, ColumnSpacing, Layer, Depth) when is_number(RowSpacing), is_number(ColumnSpacing), (is_list(Layer) orelse Layer =:= undefined), is_integer(Depth) ->
        try
        StepX = (float(erlang:get({This, 'width_pGDExtensionObjectList'})) + ColumnSpacing),
        StepY = (float(erlang:get({This, 'height_pGDExtensionObjectList'})) + RowSpacing),
        case ((StepX =< 0.0) orelse (StepY =< 0.0)) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        Columns = trunc(erlang:floor((erlang:get({Target, width}) / StepX))),
        Rows = trunc(erlang:floor((erlang:get({Target, height}) / StepY))),
        lists:foreach(fun(Row) ->
            lists:foreach(fun(Column) ->
                Item = (erlang:get({This, '$class'})):create(This, State, ((erlang:get({Target, '$class'})):'X'(Target) + allbinary_java:d2i(((float(Column) * StepX)))), ((erlang:get({Target, '$class'})):'Y'(Target) + allbinary_java:d2i(((float(Row) * StepY)))), Layer),
                allbinary_java:rput({erlang:get({Item, gdObject}), zOrder}, (erlang:get({erlang:get({Item, gdObject}), placementDepthBase}) + Depth)),
                (erlang:get({Item, '$class'})):moveDXYZ(Item, 0, 0, (erlang:get({erlang:get({Item, gdObject}), zOrder}) - (erlang:get({Item, '$class'})):getZP(Item))),
                (erlang:get({State, '$class'})):updateDepth(State, Item)
            end, allbinary_java:seq(0, Columns - 1))
        end, allbinary_java:seq(0, Rows - 1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
create(This, State, X, Y, Layer) when is_integer(X), is_integer(Y), (is_list(Layer) orelse Layer =:= undefined) ->
        (erlang:get({This, '$class'})):createSized(This, State, X, Y, Layer, erlang:get({This, 'width_pGDExtensionObjectList'}), erlang:get({This, 'height_pGDExtensionObjectList'}), allbinary_java:handout(allbinary_java:static_key('GDObject', 'NO_SHARED_FRAME'))).

% throws Exception
createSized(This, State, X, Y, Layer, Width, Height, Frame) when is_integer(X), is_integer(Y), (is_list(Layer) orelse Layer =:= undefined), is_integer(Width), is_integer(Height), (is_tuple(Frame) orelse Frame =:= undefined) ->
        AnyType = (fun(Target_N68923) -> (erlang:get({Target_N68923, '$class'})):get(Target_N68923, Width, Height, erlang:get({This, 'name_pGDExtensionObjectList'})) end)(erlang:get({This, 'objects_pGDExtensionObjectList'})),
        allbinary_java:took({AnyType, sharedFrame}, Frame),
        (erlang:get({AnyType, '$class'})):set(AnyType, "", X, Y, (erlang:get({State, '$class'})):creationDepth(State, Layer)),
        allbinary_java:rput({AnyType, gdLayerName}, Layer),
        allbinary_java:took({AnyType, placementDepthBase}, (erlang:get({State, '$class'})):layerDepthOffset(State, Layer)),
        Instance = (fun(Target_N69194) -> (erlang:get({Target_N69194, '$class'})):create(Target_N69194, erlang:get({This, 'layout_pGDExtensionObjectList'}), allbinary_java:string_concat([allbinary_java:string_concat([erlang:get({This, 'name_pGDExtensionObjectList'}), "_extension_"]), allbinary_java:first(erlang:get({This, 'sequence_pGDExtensionObjectList'}), erlang:put({This, 'sequence_pGDExtensionObjectList'}, ((erlang:get({This, 'sequence_pGDExtensionObjectList'}) + 1 + 16#80000000) band 16#FFFFFFFF - 16#80000000)))]), AnyType, erlang:get({This, 'scale_pGDExtensionObjectList'}), erlang:get({This, 'scale_pGDExtensionObjectList'}), allbinary_java:handout(allbinary_java:static_key('GDConditionWithGroupActions', 'NULL_GD_CONDITION_WITH_GROUP_ACTIONS'))) end)(erlang:get({This, 'layers_pGDExtensionObjectList'})),
        (erlang:get({Instance, '$class'})):setAllBinaryGameLayerManager(Instance, allbinary_java:handout({State, layerManager})),
        (erlang:get({Instance, '$class'})):updateGDObject(Instance, 0),
        (fun(Target_N69399) -> (erlang:get({Target_N69399, '$class'})):add(Target_N69399, Instance) end)(erlang:get({This, instances})),
        (fun(Target_N69433) -> (erlang:get({Target_N69433, '$class'})):insert(Target_N69433, Instance) end)(erlang:get({State, layerManager})),
        Instance.

