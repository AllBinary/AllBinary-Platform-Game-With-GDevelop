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
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $partition=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $partition=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1 and $partition=0"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1 and $partition=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutNExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

#LayoutExternalAction name=Phase1
defmodule GD0ExternalAction0GDNodes do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :abeClientInformation, GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION())
        JR.put(this, :scale, JR.get(GD0LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, 1.0)
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0ExternalAction0GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0ExternalAction0GDNodes.jstatic_set_instance(GD0ExternalAction0GDNodes.jnew())
        end
        throw({:jreturn, GD0ExternalAction0GDNodes.jstatic_instance()})
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>#objectsGroupsAsString=,,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

#LayoutExternalAction name=Phase1
defmodule GD0ExternalAction1GDNodes do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD0GDObjectsFactory.jm_getInstance())
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :abeClientInformation, GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION())
        JR.put(this, :scale, JR.get(GD0LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, 1.0)
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0ExternalAction1GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0ExternalAction1GDNodes.jstatic_set_instance(GD0ExternalAction1GDNodes.jnew())
        end
        throw({:jreturn, GD0ExternalAction1GDNodes.jstatic_instance()})
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

#LayoutExternalAction name=Title
defmodule GD1ExternalAction0GDNodes do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
        JR.rput(this, :imageResources, GD1SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD1SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :abeClientInformation, GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION())
        JR.put(this, :scale, JR.get(GD1LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0]))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1ExternalAction0GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1ExternalAction0GDNodes.jstatic_set_instance(GD1ExternalAction0GDNodes.jnew())
        end
        throw({:jreturn, GD1ExternalAction0GDNodes.jstatic_instance()})
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>#objectsGroupsAsString=,,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.node.action

#LayoutExternalAction name=Title
defmodule GD1ExternalAction1GDNodes do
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
    JR.put(this, :stringUtil, nil)
    JR.put(this, :EMPTY_STRING, nil)
    JR.put(this, :nullUtil, nil)
    JR.put(this, :arrayUtil, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :smallBasicColorCacheFactory, nil)
    JR.put(this, :pointFactory, nil)
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameTickDisplayInfoSingleton, nil)
    JR.put(this, :smallIntegerSingletonFactory, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :gdObjectsFactory, nil)
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :abeClientInformation, nil)
    JR.put(this, :scale, 0.0)
    JR.put(this, :halfScale, 0.0)
    JR.put(this, :scaleTouchButtons, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :EMPTY_STRING, JR.get(JR.get(this, :stringUtil), :EMPTY_STRING))
        JR.rput(this, :nullUtil, NullUtil.jm_getInstance())
        JR.rput(this, :arrayUtil, ArrayUtil.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :smallBasicColorCacheFactory, SmallBasicColorCacheFactory.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameTickDisplayInfoSingleton, GameTickDisplayInfoSingleton.jm_getInstance())
        JR.rput(this, :smallIntegerSingletonFactory, SmallIntegerSingletonFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :gdObjectsFactory, GD1GDObjectsFactory.jm_getInstance())
        JR.rput(this, :imageResources, GD1SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD1SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :abeClientInformation, GDGameSoftwareInfo.jstatic_TEMP_HACK_CLIENT_INFORMATION())
        JR.put(this, :scale, JR.get(GD1LayoutUtil.jm_getInstance(), :scale))
        JR.put(this, :halfScale, JR.f32(((JR.get(this, :scale)) / 2.0)))
        JR.put(this, :scaleTouchButtons, JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0]))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1ExternalAction1GDNodes.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1ExternalAction1GDNodes.jstatic_set_instance(GD1ExternalAction1GDNodes.jnew())
        end
        throw({:jreturn, GD1ExternalAction1GDNodes.jstatic_instance()})
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
