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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutGDObjects name=Phase1
defmodule GD0GDObjectsFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getEnemyIndex), do: String
  def jparam_type(:jm_getEnemyName), do: String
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
    JR.put(this, :pointFactory, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :Invader1GDObjectFactory, nil)
    JR.put(this, :Invader2GDObjectFactory, nil)
    JR.put(this, :Invader3GDObjectFactory, nil)
    JR.put(this, :ShipGDObjectFactory, nil)
    JR.put(this, :BackgroundGDObjectFactory, nil)
    JR.put(this, :BulletGDObjectFactory, nil)
    JR.put(this, :LeftGDObjectFactory, nil)
    JR.put(this, :RightGDObjectFactory, nil)
    JR.put(this, :FireGDObjectFactory, nil)
    JR.put(this, :ScoreTEXTGDObjectFactory, nil)
    JR.put(this, :ScoreNUMGDObjectFactory, nil)
    JR.put(this, :UFOGDObjectFactory, nil)
    JR.put(this, :BombGDObjectFactory, nil)
    JR.put(this, :CountGDObjectFactory, nil)
    JR.put(this, :BombTextNUMGDObjectFactory, nil)
    JR.put(this, :BaseGDObjectFactory, nil)
    JR.put(this, :EnemyGDObjectFactoryList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :Invader1GDObjectFactory, Invader1GDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :Invader2GDObjectFactory, Invader2GDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :Invader3GDObjectFactory, Invader3GDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :ShipGDObjectFactory, ShipGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :BackgroundGDObjectFactory, GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :BulletGDObjectFactory, BulletGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :LeftGDObjectFactory, LeftGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :RightGDObjectFactory, RightGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :FireGDObjectFactory, FireGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :ScoreTEXTGDObjectFactory, ScoreTEXTGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :ScoreNUMGDObjectFactory, ScoreNUMGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :UFOGDObjectFactory, UFOGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :BombGDObjectFactory, BombGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :CountGDObjectFactory, CountGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :BombTextNUMGDObjectFactory, BombTextNUMGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :BaseGDObjectFactory, BaseGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :EnemyGDObjectFactoryList, BasicArrayListD.jnew())
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD0GDObjectsFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0GDObjectsFactory.jstatic_set_instance(GD0GDObjectsFactory.jnew())
        end
        throw({:jreturn, GD0GDObjectsFactory.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD0GDObjectsFactory.jstatic_instance()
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.call(JR.get(this, :EnemyGDObjectFactoryList), :jm_add, [JR.get(this, :Invader1GDObjectFactory)])
        JR.call(JR.get(this, :EnemyGDObjectFactoryList), :jm_add, [JR.get(this, :Invader2GDObjectFactory)])
        JR.call(JR.get(this, :EnemyGDObjectFactoryList), :jm_add, [JR.get(this, :Invader3GDObjectFactory)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end


  def jm_getEnemyIndex(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_name == JR.get(JR.get(this, :globals), :INVADER1_OBJECT_NAME)) do
            throw({:jreturn, 0})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER2_OBJECT_NAME)) do
            throw({:jreturn, 1})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER3_OBJECT_NAME)) do
            throw({:jreturn, 2})
        end
        end
        end
        throw({:jexception, JR.exception("RuntimeException", "Missing index for Name: " &lt;&gt; JR.str(p_name))})
    end)
  end


  def jm_getEnemyName(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_name == JR.get(JR.get(this, :globals), :INVADER1_OBJECT_NAME)) do
            throw({:jreturn, JR.get(JR.get(this, :globals), :INVADER1_OBJECT_NAME)})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER2_OBJECT_NAME)) do
            throw({:jreturn, JR.get(JR.get(this, :globals), :INVADER2_OBJECT_NAME)})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER3_OBJECT_NAME)) do
            throw({:jreturn, JR.get(JR.get(this, :globals), :INVADER3_OBJECT_NAME)})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER1_OBJECT_NAME)) do
            throw({:jreturn, JR.get(JR.get(this, :globals), :INVADER1_OBJECT_NAME)})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER2_OBJECT_NAME)) do
            throw({:jreturn, JR.get(JR.get(this, :globals), :INVADER2_OBJECT_NAME)})
        else
            if (p_name == JR.get(JR.get(this, :globals), :INVADER3_OBJECT_NAME)) do
            throw({:jreturn, JR.get(JR.get(this, :globals), :INVADER3_OBJECT_NAME)})
        end
        end
        end
        end
        end
        end
        throw({:jexception, JR.exception("RuntimeException", "Missing Name: " &lt;&gt; JR.str(p_name))})
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule GD0GDObjectsFactory_Background do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        GD0GDObjectsFactory_Background.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83451 = fn jloop_n83451, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83451.(jloop_n83451, JR.int32(l_index + 1))
          end
        end
        jloop_n83451.(jloop_n83451, 0))
        (jloop_n83603 = fn jloop_n83603, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83603.(jloop_n83603, JR.int32(l_index + 1))
          end
        end
        jloop_n83603.(jloop_n83603, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83929 = fn jloop_n83929, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83929.(jloop_n83929, JR.int32(l_index + 1))
          end
        end
        jloop_n83929.(jloop_n83929, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule GD0GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    GD0GDObjectsFactory_Background.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule GD0GDObjectsFactory_Base do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        GD0GDObjectsFactory_Base.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83451 = fn jloop_n83451, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83451.(jloop_n83451, JR.int32(l_index + 1))
          end
        end
        jloop_n83451.(jloop_n83451, 0))
        (jloop_n83603 = fn jloop_n83603, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83603.(jloop_n83603, JR.int32(l_index + 1))
          end
        end
        jloop_n83603.(jloop_n83603, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83929 = fn jloop_n83929, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83929.(jloop_n83929, JR.int32(l_index + 1))
          end
        end
        jloop_n83929.(jloop_n83929, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule BaseGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    GD0GDObjectsFactory_Base.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Bomb do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Bomb.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83450 = fn jloop_n83450, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            end
            jloop_n83450.(jloop_n83450, JR.int32(l_index + 1))
          end
        end
        jloop_n83450.(jloop_n83450, 0))
        (jloop_n83602 = fn jloop_n83602, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83602.(jloop_n83602, JR.int32(l_index + 1))
          end
        end
        jloop_n83602.(jloop_n83602, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83928 = fn jloop_n83928, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83928.(jloop_n83928, JR.int32(l_index + 1))
          end
        end
        jloop_n83928.(jloop_n83928, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule BombGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Bomb.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule BombTextNUM do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        BombTextNUM.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule BombTextNUMGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    BombTextNUM.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule GD0GDObjectsFactory_Bullet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        GD0GDObjectsFactory_Bullet.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83451 = fn jloop_n83451, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83451.(jloop_n83451, JR.int32(l_index + 1))
          end
        end
        jloop_n83451.(jloop_n83451, 0))
        (jloop_n83603 = fn jloop_n83603, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83603.(jloop_n83603, JR.int32(l_index + 1))
          end
        end
        jloop_n83603.(jloop_n83603, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83929 = fn jloop_n83929, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83929.(jloop_n83929, JR.int32(l_index + 1))
          end
        end
        jloop_n83929.(jloop_n83929, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule BulletGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    GD0GDObjectsFactory_Bullet.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Count do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        Count.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule CountGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Count.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#ObjectsGroups - GDObject
defmodule GD0GDObjectsFactory_Enemy do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jnew(p_jouter, p_width, p_height, p_name, p_type) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name, p_type)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name, p_type) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, p_type)
        GD0GDObjectsFactory_Enemy.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Fire do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Fire.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83450 = fn jloop_n83450, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83450.(jloop_n83450, JR.int32(l_index + 1))
          end
        end
        jloop_n83450.(jloop_n83450, 0))
        (jloop_n83602 = fn jloop_n83602, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83602.(jloop_n83602, JR.int32(l_index + 1))
          end
        end
        jloop_n83602.(jloop_n83602, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83928 = fn jloop_n83928, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83928.(jloop_n83928, JR.int32(l_index + 1))
          end
        end
        jloop_n83928.(jloop_n83928, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule FireGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Fire.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#Generic GDObject
defmodule Invader1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GD0GDObjectsFactory_Enemy
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([JR.get(JR.get(this, :globals), :INVADER)]))
    nil
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GD0GDObjectsFactory_Enemy.jinit(this, p_jouter, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Invader1.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(this, :ANIMATION_NAMES), p_index)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83465 = fn jloop_n83465, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83465.(jloop_n83465, JR.int32(l_index + 1))
          end
        end
        jloop_n83465.(jloop_n83465, 0))
        (jloop_n83617 = fn jloop_n83617, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83617.(jloop_n83617, JR.int32(l_index + 1))
          end
        end
        jloop_n83617.(jloop_n83617, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83943 = fn jloop_n83943, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83943.(jloop_n83943, JR.int32(l_index + 1))
          end
        end
        jloop_n83943.(jloop_n83943, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule Invader1GDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Invader1.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Invader2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GD0GDObjectsFactory_Enemy
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GD0GDObjectsFactory_Enemy.jinit(this, p_jouter, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Invader2.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83438 = fn jloop_n83438, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83438.(jloop_n83438, JR.int32(l_index + 1))
          end
        end
        jloop_n83438.(jloop_n83438, 0))
        (jloop_n83590 = fn jloop_n83590, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83590.(jloop_n83590, JR.int32(l_index + 1))
          end
        end
        jloop_n83590.(jloop_n83590, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83916 = fn jloop_n83916, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83916.(jloop_n83916, JR.int32(l_index + 1))
          end
        end
        jloop_n83916.(jloop_n83916, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule Invader2GDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Invader2.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Invader3 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GD0GDObjectsFactory_Enemy
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GD0GDObjectsFactory_Enemy.jinit(this, p_jouter, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Invader3.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83438 = fn jloop_n83438, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83438.(jloop_n83438, JR.int32(l_index + 1))
          end
        end
        jloop_n83438.(jloop_n83438, 0))
        (jloop_n83590 = fn jloop_n83590, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83590.(jloop_n83590, JR.int32(l_index + 1))
          end
        end
        jloop_n83590.(jloop_n83590, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83916 = fn jloop_n83916, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83916.(jloop_n83916, JR.int32(l_index + 1))
          end
        end
        jloop_n83916.(jloop_n83916, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GD0GDObjectsFactory_Enemy, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule Invader3GDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Invader3.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Left do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Left.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83450 = fn jloop_n83450, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83450.(jloop_n83450, JR.int32(l_index + 1))
          end
        end
        jloop_n83450.(jloop_n83450, 0))
        (jloop_n83602 = fn jloop_n83602, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83602.(jloop_n83602, JR.int32(l_index + 1))
          end
        end
        jloop_n83602.(jloop_n83602, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83928 = fn jloop_n83928, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83928.(jloop_n83928, JR.int32(l_index + 1))
          end
        end
        jloop_n83928.(jloop_n83928, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule LeftGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Left.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Right do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Right.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83450 = fn jloop_n83450, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83450.(jloop_n83450, JR.int32(l_index + 1))
          end
        end
        jloop_n83450.(jloop_n83450, 0))
        (jloop_n83602 = fn jloop_n83602, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83602.(jloop_n83602, JR.int32(l_index + 1))
          end
        end
        jloop_n83602.(jloop_n83602, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83928 = fn jloop_n83928, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83928.(jloop_n83928, JR.int32(l_index + 1))
          end
        end
        jloop_n83928.(jloop_n83928, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule RightGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Right.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule ScoreNUM do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        ScoreNUM.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule ScoreNUMGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    ScoreNUM.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule ScoreTEXT do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        ScoreTEXT.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule ScoreTEXTGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>

  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    ScoreTEXT.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule Ship do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([JR.get(JR.get(this, :globals), :SHIP)]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        Ship.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(this, :ANIMATION_NAMES), p_index)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83477 = fn jloop_n83477, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83477.(jloop_n83477, JR.int32(l_index + 1))
          end
        end
        jloop_n83477.(jloop_n83477, 0))
        (jloop_n83629 = fn jloop_n83629, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83629.(jloop_n83629, JR.int32(l_index + 1))
          end
        end
        jloop_n83629.(jloop_n83629, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83955 = fn jloop_n83955, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83955.(jloop_n83955, JR.int32(l_index + 1))
          end
        end
        jloop_n83955.(jloop_n83955, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule ShipGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Ship.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,Enemy,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

#Generic GDObject
defmodule UFO do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD0SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD0SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        UFO.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83450 = fn jloop_n83450, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83450.(jloop_n83450, JR.int32(l_index + 1))
          end
        end
        jloop_n83450.(jloop_n83450, 0))
        (jloop_n83602 = fn jloop_n83602, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83602.(jloop_n83602, JR.int32(l_index + 1))
          end
        end
        jloop_n83602.(jloop_n83602, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83928 = fn jloop_n83928, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n83928.(jloop_n83928, JR.int32(l_index + 1))
          end
        end
        jloop_n83928.(jloop_n83928, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,Enemy,
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0GDObjectsFactory

defmodule UFOGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    UFO.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutGDObjects name=Title
defmodule GD1GDObjectsFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstanceOrCreate, 0), do: true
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
    JR.put(this, :pointFactory, nil)
    JR.put(this, :basicColorUtil, nil)
    JR.put(this, :gdBehaviorUtil, nil)
    JR.put(this, :gdUtil, nil)
    JR.put(this, :gameGlobals, nil)
    JR.put(this, :gdExtensionGDNodes, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :BackgroundGDObjectFactory, nil)
    JR.put(this, :TitleGDObjectFactory, nil)
    JR.put(this, :Instruction1GDObjectFactory, nil)
    JR.put(this, :Instruction2GDObjectFactory, nil)
    JR.put(this, :Instruction1bGDObjectFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :pointFactory, PointFactory.jm_getInstance())
        JR.rput(this, :basicColorUtil, BasicColorUtil.jm_getInstance())
        JR.rput(this, :gdBehaviorUtil, GDBehaviorUtil.jm_getInstance())
        JR.rput(this, :gdUtil, GDUtil.jm_getInstance())
        JR.rput(this, :gameGlobals, GDGameGlobals.jm_getInstance())
        JR.rput(this, :gdExtensionGDNodes, GDExtensionGDNodes.jm_getInstance())
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :BackgroundGDObjectFactory, GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :TitleGDObjectFactory, TitleGDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :Instruction1GDObjectFactory, Instruction1GDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :Instruction2GDObjectFactory, Instruction2GDObjectClassGDObjectFactory.jnew(this))
        JR.rput(this, :Instruction1bGDObjectFactory, Instruction1bGDObjectClassGDObjectFactory.jnew(this))
    nil
  end


  def jm_getInstanceOrCreate() do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        if (GD1GDObjectsFactory.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD1GDObjectsFactory.jstatic_set_instance(GD1GDObjectsFactory.jnew())
        end
        throw({:jreturn, GD1GDObjectsFactory.jstatic_instance()})
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GD1GDObjectsFactory.jstatic_instance()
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
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

#Generic GDObject
defmodule GD1GDObjectsFactory_Background do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    JR.put(this, :ANIMATION_NAMES, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
        JR.rput(this, :ANIMATION_NAMES, JR.afrom([]))
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(GD1SpecialAnimationGlobals.jm_getInstance(), :SPRITE))
        GD1GDObjectsFactory_Background.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(JR.get(this, :stringUtil), :EMPTY_STRING)
  end

  def jm_getAnimationFromIndex(this, a1), do: JR.scall(GDObject, :jm_getAnimationFromIndex, [this, a1])


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n83780 = fn jloop_n83780, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83780.(jloop_n83780, JR.int32(l_index + 1))
          end
        end
        jloop_n83780.(jloop_n83780, 0))
        (jloop_n83932 = fn jloop_n83932, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.call(JR.get(this, :tsUtil), :jm_compareTo, [JR.aget(JR.get(this, :ANIMATION_NAMES), l_index), p_animationName]) == 0) do
                throw({:jreturn, JR.aget(JR.get(this, :ANIMATION_NAMES), l_index)})
            end
            jloop_n83932.(jloop_n83932, JR.int32(l_index + 1))
          end
        end
        jloop_n83932.(jloop_n83932, 0))
        throw({:jexception, JR.exception("RuntimeException", p_animationName)})
    end)
  end

  def jm_getAnimation(this, a1), do: JR.scall(GDObject, :jm_getAnimation, [this, a1])


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_size = JR.alength(JR.get(this, :ANIMATION_NAMES))
        (jloop_n84258 = fn jloop_n84258, l_index -&gt;
          if (l_index &lt; l_size) do
            if (JR.aget(JR.get(this, :ANIMATION_NAMES), l_index) == p_animationName) do
                if (JR.get(this, :animation) != l_index) do
                    JR.rput(this, :animation, l_index)
                    throw({:jreturn, true})
                else
                    if (JR.alength(JR.get(this, :ANIMATION_NAMES)) == 1) do
                    throw({:jreturn, true})
                else
                    throw({:jreturn, false})
                end
                end
            end
            jloop_n84258.(jloop_n84258, JR.int32(l_index + 1))
          end
        end
        jloop_n84258.(jloop_n84258, 0))
        throw({:jreturn, false})
    end)
  end

  def jm_setAnimation(this, a1), do: JR.scall(GDObject, :jm_setAnimation, [this, a1])
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

defmodule GD1GDObjectsFactory_BackgroundGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    GD1GDObjectsFactory_Background.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

#ObjectsGroups - GDObject
defmodule GD1GDObjectsFactory_Enemy do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jnew(p_jouter, p_width, p_height, p_name, p_type) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name, p_type)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name, p_type) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn -&gt;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, p_type)
        GD1GDObjectsFactory_Enemy.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

#Generic GDObject
defmodule Instruction1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        Instruction1.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

#Generic GDObject
defmodule Instruction1b do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        Instruction1b.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

defmodule Instruction1bGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Instruction1b.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

defmodule Instruction1GDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Instruction1.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

#Generic GDObject
defmodule Instruction2 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        Instruction2.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

defmodule Instruction2GDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Instruction2.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

#Generic GDObject
defmodule Title do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    JR.put(this, :globals, nil)
    JR.put(this, :stringUtil, nil)
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :globals, GD1SpecialAnimationGlobals.jm_getInstance())
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jm_reset(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :initialVariables), :jm_reset, [])
    end)
  end


  def jnew(p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter, p_width, p_height, p_name)
    this
  end

  def jinit(this, p_jouter, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDObject.jinit(this, p_width, p_height, p_name, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))
        Title.jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end



#objectsGroupsAsString=,
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD1GDObjectsFactory

defmodule TitleGDObjectClassGDObjectFactory do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDObjectFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>

  def jdefaults(this) do
    _ = this
    JR.put(this, :jouter, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
    nil
  end


  def jm_get(this, p_width, p_height, p_name) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    Title.jnew(JR.get(this, :jouter), p_width, p_height, p_name)
  end

  def jm_get(this, a1, a2, a3), do: JR.scall(GDObjectFactory, :jm_get, [this, a1, a2, a3])


  def jnew(p_jouter) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jouter)
    this
  end

  def jinit(this, p_jouter) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      GDObjectFactory.jinit(this)
      jinitfields(this)
        JR.rput(this, :jouter, p_jouter)
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
