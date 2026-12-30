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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game0CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game0CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game0CreateInstance.jstatic_set_instance(GD0Game0CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game0CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :ShipRectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :ShipRectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((469.0 * l_baseLayerScale))
                l_tempY = JR.f32((461.0 * l_baseLayerScale))
                l_ShipX = JR.int32(JR.d2i(l_tempX))
                l_ShipY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Ship = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :ShipGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :SHIP_OBJECT_NAME)])
                JR.call(l_Ship, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_ShipX, l_ShipY, 201])
                JR.put(l_Ship, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_ShipGDGameLayer = JR.call(JR.get(p_resources, :ShipGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :SHIP_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Ship, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_ShipGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :ShipGDGameLayerList), :jm_add, [l_ShipGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :ShipGDInstanceGDGameLayerList), :jm_add, [l_ShipGDGameLayer])
                JR.call(l_ShipGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_ShipGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game1CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game1CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game1CreateInstance.jstatic_set_instance(GD0Game1CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game1CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 128
                l_height = 128
                l_customScale = 1.0
                l_tempX = JR.f32((0.0 * l_baseLayerScale))
                l_tempY = JR.f32((403.0 * l_baseLayerScale))
                l_LeftX = JR.int32(JR.d2i(l_tempX))
                l_LeftY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Left = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :LeftGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :LEFT_OBJECT_NAME)])
                JR.call(l_Left, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_LeftX, l_LeftY, 604])
                JR.put(l_Left, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_LeftGDGameLayer = JR.call(JR.get(p_resources, :LeftGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :LEFT_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Left, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_LeftGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :LeftGDGameLayerList), :jm_add, [l_LeftGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :LeftGDInstanceGDGameLayerList), :jm_add, [l_LeftGDGameLayer])
                JR.call(l_LeftGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_LeftGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game2CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game2CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game2CreateInstance.jstatic_set_instance(GD0Game2CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game2CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 128
                l_height = 128
                l_customScale = 1.0
                l_tempX = JR.f32((131.0 * l_baseLayerScale))
                l_tempY = JR.f32((404.0 * l_baseLayerScale))
                l_RightX = JR.int32(JR.d2i(l_tempX))
                l_RightY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Right = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :RightGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :RIGHT_OBJECT_NAME)])
                JR.call(l_Right, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_RightX, l_RightY, 604])
                JR.put(l_Right, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_RightGDGameLayer = JR.call(JR.get(p_resources, :RightGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :RIGHT_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Right, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_RightGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :RightGDGameLayerList), :jm_add, [l_RightGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :RightGDInstanceGDGameLayerList), :jm_add, [l_RightGDGameLayer])
                JR.call(l_RightGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_RightGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game3CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game3CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game3CreateInstance.jstatic_set_instance(GD0Game3CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game3CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 128
                l_height = 128
                l_customScale = 1.0
                l_tempX = JR.f32((802.0 * l_baseLayerScale))
                l_tempY = JR.f32((402.0 * l_baseLayerScale))
                l_FireX = JR.int32(JR.d2i(l_tempX))
                l_FireY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Fire = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :FireGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :FIRE_OBJECT_NAME)])
                JR.call(l_Fire, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_FireX, l_FireY, 604])
                JR.put(l_Fire, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_FireGDGameLayer = JR.call(JR.get(p_resources, :FireGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :FIRE_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Fire, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_FireGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :FireGDGameLayerList), :jm_add, [l_FireGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :FireGDInstanceGDGameLayerList), :jm_add, [l_FireGDGameLayer])
                JR.call(l_FireGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_FireGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game4CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game4CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game4CreateInstance.jstatic_set_instance(GD0Game4CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game4CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :CountRectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :CountRectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((746.0 * l_baseLayerScale))
                l_tempY = JR.f32((642.0 * l_baseLayerScale))
                l_CountX = JR.int32(JR.d2i(l_tempX))
                l_CountY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Count = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :CountGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :COUNT_OBJECT_NAME)])
                JR.call(l_Count, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_CountX, l_CountY, 202])
                JR.put(l_Count, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_CountGDGameLayer = JR.call(JR.get(p_resources, :CountGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :COUNT_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Count, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_CountGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :CountGDGameLayerList), :jm_add, [l_CountGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :CountGDInstanceGDGameLayerList), :jm_add, [l_CountGDGameLayer])
                JR.call(l_CountGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_CountGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game5CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game5CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game5CreateInstance.jstatic_set_instance(GD0Game5CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game5CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 89
                l_height = 20
                l_customScale = 1.0
                l_tempX = JR.f32((142.0 * l_baseLayerScale))
                l_tempY = JR.f32((5.0 * l_baseLayerScale))
                l_ScoreNUMX = JR.int32(JR.d2i(l_tempX))
                l_ScoreNUMY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_ScoreNUM = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :ScoreNUMGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :SCORENUM_OBJECT_NAME)])
                JR.call(l_ScoreNUM, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_ScoreNUMX, l_ScoreNUMY, 202])
                JR.put(l_ScoreNUM, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_ScoreNUMGDGameLayer = JR.call(JR.get(p_resources, :ScoreNUMGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :SCORENUM_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_ScoreNUM, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_ScoreNUMGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDGameLayerList), :jm_add, [l_ScoreNUMGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :ScoreNUMGDInstanceGDGameLayerList), :jm_add, [l_ScoreNUMGDGameLayer])
                JR.call(l_ScoreNUMGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_ScoreNUMGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game6CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game6CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game6CreateInstance.jstatic_set_instance(GD0Game6CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game6CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :ScoreTEXTRectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :ScoreTEXTRectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((6.0 * l_baseLayerScale))
                l_tempY = JR.f32((5.0 * l_baseLayerScale))
                l_ScoreTEXTX = JR.int32(JR.d2i(l_tempX))
                l_ScoreTEXTY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_ScoreTEXT = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :ScoreTEXTGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :SCORETEXT_OBJECT_NAME)])
                JR.call(l_ScoreTEXT, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_ScoreTEXTX, l_ScoreTEXTY, 202])
                JR.put(l_ScoreTEXT, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_ScoreTEXTGDGameLayer = JR.call(JR.get(p_resources, :ScoreTEXTGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :SCORETEXT_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_ScoreTEXT, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_ScoreTEXTGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDGameLayerList), :jm_add, [l_ScoreTEXTGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :ScoreTEXTGDInstanceGDGameLayerList), :jm_add, [l_ScoreTEXTGDGameLayer])
                JR.call(l_ScoreTEXTGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_ScoreTEXTGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game7CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game7CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game7CreateInstance.jstatic_set_instance(GD0Game7CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game7CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :BombTextNUMRectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :BombTextNUMRectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((667.0 * l_baseLayerScale))
                l_tempY = JR.f32((644.0 * l_baseLayerScale))
                l_BombTextNUMX = JR.int32(JR.d2i(l_tempX))
                l_BombTextNUMY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_BombTextNUM = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :BombTextNUMGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :BOMBTEXTNUM_OBJECT_NAME)])
                JR.call(l_BombTextNUM, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_BombTextNUMX, l_BombTextNUMY, 202])
                JR.put(l_BombTextNUM, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_BombTextNUMGDGameLayer = JR.call(JR.get(p_resources, :BombTextNUMGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :BOMBTEXTNUM_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_BombTextNUM, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_BombTextNUMGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDGameLayerList), :jm_add, [l_BombTextNUMGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :BombTextNUMGDInstanceGDGameLayerList), :jm_add, [l_BombTextNUMGDGameLayer])
                JR.call(l_BombTextNUMGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_BombTextNUMGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>#layoutIndex=0
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Phase1
defmodule GD0Game8CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0Game8CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game8CreateInstance.jstatic_set_instance(GD0Game8CreateInstance.jnew())
        end
        throw({:jreturn, GD0Game8CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 1000
                l_height = 600
                l_customScale = 1.0
                l_tempX = JR.f32((JR.i2f(-35) * l_baseLayerScale))
                l_tempY = JR.f32((JR.i2f(-32) * l_baseLayerScale))
                l_BackgroundX = JR.int32(JR.d2i(l_tempX))
                l_BackgroundY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Background = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :BackgroundGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :BACKGROUND_OBJECT_NAME)])
                JR.call(l_Background, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_BackgroundX, l_BackgroundY, 0])
                JR.put(l_Background, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_BackgroundGDGameLayer = JR.call(JR.get(p_resources, :BackgroundGDGameLayerFactory), :jm_create, [0, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :BACKGROUND_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Background, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_BackgroundGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_add, [l_BackgroundGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList), :jm_add, [l_BackgroundGDGameLayer])
                JR.call(l_BackgroundGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_BackgroundGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Title
defmodule GD1Game0CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1Game0CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1Game0CreateInstance.jstatic_set_instance(GD1Game0CreateInstance.jnew())
        end
        throw({:jreturn, GD1Game0CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 339
                l_height = 40
                l_customScale = 1.0
                l_tempX = JR.f32((338.0 * l_baseLayerScale))
                l_tempY = JR.f32((58.0 * l_baseLayerScale))
                l_TitleX = JR.int32(JR.d2i(l_tempX))
                l_TitleY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Title = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :TitleGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :TITLE_OBJECT_NAME)])
                JR.call(l_Title, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_TitleX, l_TitleY, 201])
                JR.put(l_Title, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_TitleGDGameLayer = JR.call(JR.get(p_resources, :TitleGDGameLayerFactory), :jm_create, [1, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :TITLE_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Title, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_TitleGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :TitleGDGameLayerList), :jm_add, [l_TitleGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :TitleGDInstanceGDGameLayerList), :jm_add, [l_TitleGDGameLayer])
                JR.call(l_TitleGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_TitleGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Title
defmodule GD1Game1CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1Game1CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1Game1CreateInstance.jstatic_set_instance(GD1Game1CreateInstance.jnew())
        end
        throw({:jreturn, GD1Game1CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :Instruction2Rectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :Instruction2Rectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((313.0 * l_baseLayerScale))
                l_tempY = JR.f32((122.0 * l_baseLayerScale))
                l_Instruction2X = JR.int32(JR.d2i(l_tempX))
                l_Instruction2Y = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Instruction2 = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :Instruction2GDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :INSTRUCTION2_OBJECT_NAME)])
                JR.call(l_Instruction2, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_Instruction2X, l_Instruction2Y, 202])
                JR.put(l_Instruction2, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_Instruction2GDGameLayer = JR.call(JR.get(p_resources, :Instruction2GDGameLayerFactory), :jm_create, [1, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :INSTRUCTION2_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Instruction2, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_Instruction2GDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :Instruction2GDGameLayerList), :jm_add, [l_Instruction2GDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :Instruction2GDInstanceGDGameLayerList), :jm_add, [l_Instruction2GDGameLayer])
                JR.call(l_Instruction2GDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_Instruction2GDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Title
defmodule GD1Game2CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1Game2CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1Game2CreateInstance.jstatic_set_instance(GD1Game2CreateInstance.jnew())
        end
        throw({:jreturn, GD1Game2CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = 1077
                l_height = 557
                l_customScale = 1.0
                l_tempX = JR.f32((JR.i2f(-15) * l_baseLayerScale))
                l_tempY = JR.f32((JR.i2f(-14) * l_baseLayerScale))
                l_BackgroundX = JR.int32(JR.d2i(l_tempX))
                l_BackgroundY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Background = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :BackgroundGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :BACKGROUND_OBJECT_NAME)])
                JR.call(l_Background, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_BackgroundX, l_BackgroundY, 197])
                JR.put(l_Background, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_BackgroundGDGameLayer = JR.call(JR.get(p_resources, :BackgroundGDGameLayerFactory), :jm_create, [1, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :BACKGROUND_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Background, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_BackgroundGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :BackgroundGDGameLayerList), :jm_add, [l_BackgroundGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :BackgroundGDInstanceGDGameLayerList), :jm_add, [l_BackgroundGDGameLayer])
                JR.call(l_BackgroundGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_BackgroundGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Title
defmodule GD1Game3CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1Game3CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1Game3CreateInstance.jstatic_set_instance(GD1Game3CreateInstance.jnew())
        end
        throw({:jreturn, GD1Game3CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :Instruction1Rectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :Instruction1Rectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((255.0 * l_baseLayerScale))
                l_tempY = JR.f32((186.0 * l_baseLayerScale))
                l_Instruction1X = JR.int32(JR.d2i(l_tempX))
                l_Instruction1Y = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Instruction1 = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :Instruction1GDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :INSTRUCTION1_OBJECT_NAME)])
                JR.call(l_Instruction1, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_Instruction1X, l_Instruction1Y, 204])
                JR.put(l_Instruction1, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_Instruction1GDGameLayer = JR.call(JR.get(p_resources, :Instruction1GDGameLayerFactory), :jm_create, [1, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :INSTRUCTION1_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Instruction1, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_Instruction1GDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :Instruction1GDGameLayerList), :jm_add, [l_Instruction1GDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :Instruction1GDInstanceGDGameLayerList), :jm_add, [l_Instruction1GDGameLayer])
                JR.call(l_Instruction1GDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_Instruction1GDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>#layoutIndex=1
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#CreateInstance name=Title
defmodule GD1Game4CreateInstance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
    nil
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1Game4CreateInstance.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1Game4CreateInstance.jstatic_set_instance(GD1Game4CreateInstance.jnew())
        end
        throw({:jreturn, GD1Game4CreateInstance.jstatic_instance()})
    end)
  end


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        nil
    end)
  end


  def jm_init(this, p_imageResources, p_resources) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
            l_baseLayerScale = l_scale
            l_abToGBUtil = ABToGBUtil.jm_getInstance()
            l_allBinaryGameLayerManager = JR.get(l_abToGBUtil, :allBinaryGameLayerManager)
            if true do
                l_width = JR.int32(JR.call(JR.get(p_imageResources, :Instruction1bRectangle), :jm_getWidth, []))
                l_height = JR.int32(JR.call(JR.get(p_imageResources, :Instruction1bRectangle), :jm_getHeight, []))
                l_customScale = 1.0
                l_tempX = JR.f32((379.0 * l_baseLayerScale))
                l_tempY = JR.f32((237.0 * l_baseLayerScale))
                l_Instruction1bX = JR.int32(JR.d2i(l_tempX))
                l_Instruction1bY = JR.int32(JR.d2i(l_tempY))
                if (JR.get(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :objectArray) == JR.get(JR.get(this, :nullUtil), :NULL_OBJECT_ARRAY)) do
                    JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_ensureCapacity, [1])
                end
                l_Instruction1b = JR.call(JR.get(JR.get(this, :gdObjectsFactory), :Instruction1bGDObjectFactory), :jm_get, [l_width, l_height, JR.get(JR.get(this, :globals), :INSTRUCTION1B_OBJECT_NAME)])
                JR.call(l_Instruction1b, :jm_set, [JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING), l_Instruction1bX, l_Instruction1bY, 205])
                JR.put(l_Instruction1b, :customScale, l_customScale)
                l_index = JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_size, [])
                l_stringBuilder = StringMaker.jnew()
                l_Instruction1bGDGameLayer = JR.call(JR.get(p_resources, :Instruction1bGDGameLayerFactory), :jm_create, [1, JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(JR.get(this, :globals), :INSTRUCTION1B_OBJECT_NAME)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :UNDERSCORE)]), :jm_appendint, [l_index]), :jm_toString, []), l_Instruction1b, l_scale, l_scale, GDConditionWithGroupActions.jstatic_NULL_GD_CONDITION_WITH_GROUP_ACTIONS()])
                JR.call(l_Instruction1bGDGameLayer, :jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])
                JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDGameLayerList), :jm_add, [l_Instruction1bGDGameLayer])
                JR.call(JR.get(JR.get(this, :globals), :Instruction1bGDInstanceGDGameLayerList), :jm_add, [l_Instruction1bGDGameLayer])
                JR.call(l_Instruction1bGDGameLayer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :gdUtil), :globalsGameTickTimeDelayHelper), :timeDelta)])
                JR.call(l_allBinaryGameLayerManager, :jm_insert, [l_Instruction1bGDGameLayer])
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
