# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# Creation bindings for an object-list parameter, including when the live list is empty. 
defmodule GDExtensionObjectList do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :layout, 0)
    JR.put(this, :name, nil)
    JR.put(this, :objects, nil)
    JR.put(this, :layers, nil)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :scale, 0.0)
    JR.put(this, :instances, nil)
    JR.put(this, :sequence, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        
        
        
        
        
    nil
  end


  def jnew(p_layout, p_name, p_objects, p_layers, p_instances, p_width, p_height, p_scale) when is_integer(p_layout) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_width) and is_integer(p_height) and is_number(p_scale) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layout, p_name, p_objects, p_layers, p_instances, p_width, p_height, p_scale)
    this
  end

  def jinit(this, p_layout, p_name, p_objects, p_layers, p_instances, p_width, p_height, p_scale) when is_integer(p_layout) and (is_binary(p_name) or is_nil(p_name)) and is_integer(p_width) and is_integer(p_height) and is_number(p_scale) do
    p_scale = JR.f32(p_scale)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.put(this, :layout, p_layout)
        JR.rput(this, :name, p_name)
        JR.rput(this, :objects, p_objects)
        JR.rput(this, :layers, p_layers)
        JR.rput(this, :instances, p_instances)
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :scale, p_scale)
        JR.put(this, :sequence, JR.call(p_instances, :jm_size, []))
    end)
  end


  def jm_createGrid(this, p_state, p_rows, p_columns, p_x, p_y, p_rowSpacing, p_columnSpacing, p_batch, p_layer, p_depth) when is_integer(p_rows) and is_integer(p_columns) and is_number(p_x) and is_number(p_y) and is_number(p_rowSpacing) and is_number(p_columnSpacing) and (is_binary(p_batch) or is_nil(p_batch)) and (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_depth) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_rowSpacing = p_rowSpacing * 1.0
    p_columnSpacing = p_columnSpacing * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_stepX = ((JR.get(this, :width) * 1.0) + p_columnSpacing)
        l_stepY = ((JR.get(this, :height) * 1.0) + p_rowSpacing)
        JR.lset(f, :creation, 0)
        (jloop_n79690 = fn jloop_n79690, l_row ->
          if (l_row < p_rows) do
            (jloop_n79698 = fn jloop_n79698, l_column ->
              if (l_column < p_columns) do
                l_item = __MODULE__.jm_create(this, p_state, JR.int32(JR.d2i(((p_x + ((l_column * 1.0) * l_stepX))))), JR.int32(JR.d2i(((p_y + ((l_row * 1.0) * l_stepY))))), p_layer)
                JR.call(JR.get(p_state, :variables), :jm_set, [JR.get(l_item, :gdObject), "RowID", JR.int32(l_row + 1)])
                JR.call(JR.get(p_state, :variables), :jm_set, [JR.get(l_item, :gdObject), "ColumnID", JR.int32(l_column + 1)])
                JR.call(JR.get(p_state, :variables), :jm_set, [JR.get(l_item, :gdObject), "CreationID", JR.lpreinc(f, :creation, 1, :int32)])
                JR.call(JR.get(p_state, :variables), :jm_set, [JR.get(l_item, :gdObject), "BatchID", p_batch])
                if (p_depth != 0) do
                    JR.put(JR.get(l_item, :gdObject), :zOrder, JR.int32(JR.get(JR.get(l_item, :gdObject), :placementDepthBase) + p_depth))
                    JR.call(l_item, :jm_moveDXYZ, [0, 0, (JR.get(JR.get(l_item, :gdObject), :zOrder) - JR.call(l_item, :jm_getZP, []))])
                    JR.call(p_state, :jm_updateDepth, [l_item])
                end
                jloop_n79698.(jloop_n79698, JR.int32(l_column + 1))
              end
            end
            jloop_n79698.(jloop_n79698, 0))
            jloop_n79690.(jloop_n79690, JR.int32(l_row + 1))
          end
        end
        jloop_n79690.(jloop_n79690, 0))
    end)
  end


  def jm_fill(this, p_state, p_target, p_rowSpacing, p_columnSpacing, p_layer, p_depth) when is_number(p_rowSpacing) and is_number(p_columnSpacing) and (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_depth) do
    p_rowSpacing = p_rowSpacing * 1.0
    p_columnSpacing = p_columnSpacing * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_stepX = ((JR.get(this, :width) * 1.0) + p_columnSpacing)
        l_stepY = ((JR.get(this, :height) * 1.0) + p_rowSpacing)
        if ((l_stepX <= 0.0) || (l_stepY <= 0.0)) do
            throw({:jreturn, nil})
        end
        l_columns = JR.int32(JR.d2i(:math.floor(JR.fdiv((JR.get(p_target, :width) * 1.0), l_stepX))))
        l_rows = JR.int32(JR.d2i(:math.floor(JR.fdiv((JR.get(p_target, :height) * 1.0), l_stepY))))
        (jloop_n81039 = fn jloop_n81039, l_row ->
          if (l_row < l_rows) do
            (jloop_n81047 = fn jloop_n81047, l_column ->
              if (l_column < l_columns) do
                l_item = __MODULE__.jm_create(this, p_state, JR.int32(JR.call(p_target, :jm_X, []) + JR.int32(JR.d2i((((l_column * 1.0) * l_stepX))))), JR.int32(JR.call(p_target, :jm_Y, []) + JR.int32(JR.d2i((((l_row * 1.0) * l_stepY))))), p_layer)
                JR.put(JR.get(l_item, :gdObject), :zOrder, JR.int32(JR.get(JR.get(l_item, :gdObject), :placementDepthBase) + p_depth))
                JR.call(l_item, :jm_moveDXYZ, [0, 0, (JR.get(JR.get(l_item, :gdObject), :zOrder) - JR.call(l_item, :jm_getZP, []))])
                JR.call(p_state, :jm_updateDepth, [l_item])
                jloop_n81047.(jloop_n81047, JR.int32(l_column + 1))
              end
            end
            jloop_n81047.(jloop_n81047, 0))
            jloop_n81039.(jloop_n81039, JR.int32(l_row + 1))
          end
        end
        jloop_n81039.(jloop_n81039, 0))
    end)
  end


  def jm_create(this, p_state, p_x, p_y, p_layer) when is_integer(p_x) and is_integer(p_y) and (is_binary(p_layer) or is_nil(p_layer)) do
    _ = this
    __MODULE__.jm_createSized(this, p_state, p_x, p_y, p_layer, JR.get(this, :width), JR.get(this, :height), GDObject.jstatic_NO_SHARED_FRAME())
  end


  def jm_createSized(this, p_state, p_x, p_y, p_layer, p_width, p_height, p_frame) when is_integer(p_x) and is_integer(p_y) and (is_binary(p_layer) or is_nil(p_layer)) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_anyType = JR.call(JR.get(this, :objects), :jm_get, [p_width, p_height, JR.get(this, :name)])
        JR.rput(l_anyType, :sharedFrame, p_frame)
        JR.call(l_anyType, :jm_set, ["", p_x, p_y, JR.call(p_state, :jm_creationDepth, [p_layer])])
        JR.rput(l_anyType, :gdLayerName, p_layer)
        JR.put(l_anyType, :placementDepthBase, JR.call(p_state, :jm_layerDepthOffset, [p_layer]))
        l_instance = JR.call(JR.get(this, :layers), :jm_create, [JR.get(this, :layout), JR.str(JR.get(this, :name)) <> "_extension_" <> JR.str(JR.postinc(this, :sequence, 1, :int32)), l_anyType, JR.get(this, :scale), JR.get(this, :scale), GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
        JR.call(l_instance, :jm_setAllBinaryGameLayerManager, [JR.get(p_state, :layerManager)])
        JR.call(l_instance, :jm_updateGDObject, [0])
        JR.call(JR.get(this, :instances), :jm_add, [l_instance])
        JR.call(JR.get(p_state, :layerManager), :jm_insert, [l_instance])
        throw({:jreturn, l_instance})
    end)
  end
end


