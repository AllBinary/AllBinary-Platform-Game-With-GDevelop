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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special

defmodule GDCustomCollidableBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableBaseBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :conditionWIthGroupActions, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        
    nil
  end


  def jnew(p_collidableBehavior, p_collidable) when is_boolean(p_collidable) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_collidableBehavior, p_collidable)
    this
  end

  def jinit(this, p_collidableBehavior, p_collidable) when is_boolean(p_collidable) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CollidableBaseBehavior.jinit(this, p_collidable)
        GDCustomCollidableBehavior.jinitfields(this)
        JR.rput(this, :conditionWIthGroupActions, p_collidableBehavior)
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_collisionMaskCustomGameLayer = (p_collisionLayer)
        throw({:jreturn, JR.scall(CollidableBaseBehavior, :jm_isCollision, [this, p_ownerLayer, p_collisionLayer])})
    end)
  end


  def jm_isCollision2(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (JR.call(JR.get(JR.get((JR.call(p_collisionLayer, :jm_getCollidableInferface, [])), :conditionWIthGroupActions), :groupWithActionsList), :jm_size, []) &gt; 0) do
            if (JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), 0)) do
                throw({:jreturn, JR.scall(CollidableBaseBehavior, :jm_isCollision, [this, p_ownerLayer, p_collisionLayer])})
            end
        else
            nil
        end
        throw({:jreturn, false})
    end)
  end


  def jm_collide(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        if JR.call((p_collisionLayer), :jm_isDestroyed, []) do
            throw({:jreturn, nil})
        end
        if JR.call((p_ownerLayer), :jm_isDestroyed, []) do
            throw({:jreturn, nil})
        end
        if (JR.call(JR.get(JR.get(this, :conditionWIthGroupActions), :groupWithActionsList), :jm_size, []) &gt; 0) do
            l_groupInterfaceArray = JR.call(p_collisionLayer, :jm_getGroupInterface, [])
            l_size = JR.alength(l_groupInterfaceArray)
            JR.lset(f, :indexOfGroup, 0)
            JR.lset(f, :node, nil)
            (jloop_n84167 = fn jloop_n84167, l_index -&gt;
              if (l_index &lt; l_size) do
                JR.lset(f, :indexOfGroup, JR.call(JR.get(JR.get(this, :conditionWIthGroupActions), :groupWithActionsList), :jm_indexOf, [JR.aget(l_groupInterfaceArray, l_index)]))
                if (JR.lget(f, :indexOfGroup) &gt;= 0) do
                    JR.lset(f, :node, (JR.call(JR.get(JR.get(this, :conditionWIthGroupActions), :actionForGroupsList), :jm_get, [JR.lget(f, :indexOfGroup)])))
                    if true do
                        throw({:jexception, JR.exception("RuntimeException", "")})
                    end
                    l_tempGameLayerUtil = TempGameLayerUtil.jm_getInstance()
                    JR.call(l_tempGameLayerUtil, :jm_clear, [])
                    JR.aset(JR.get(l_tempGameLayerUtil, :gameLayerArray), 0, p_ownerLayer)
                    JR.aset(JR.get(l_tempGameLayerUtil, :gameLayerArray), 1, p_collisionLayer)
                    JR.call(l_tempGameLayerUtil, :jm_clear2, [])
                end
                jloop_n84167.(jloop_n84167, JR.int32(l_index + 1))
              end
            end
            jloop_n84167.(jloop_n84167, 0))
        else
            nil
        end
    end)
  end


  def jm_isCollisionInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        ForcedLogUtil.jm_log("No Longer Used", this)
        throw({:jreturn, false})
    end)
  end


  def jm_collideInterface(this, p_ownerLayer, p_collidableInterfaceCompositeInterface) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        ForcedLogUtil.jm_log("No Longer Used", this)
    end)
  end


  def jm_toString(this, p_ownerLayer, p_collisionLayer, p_stringBuilder) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :size, JR.alength(JR.call(p_ownerLayer, :jm_getGroupInterface, [])))
        (jloop_n85021 = fn jloop_n85021, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), l_index)])])
            jloop_n85021.(jloop_n85021, JR.int32(l_index + 1))
          end
        end
        jloop_n85021.(jloop_n85021, 0))
        JR.call(p_stringBuilder, :jm_append, [" != "])
        JR.lset(f, :size, JR.alength(JR.call(p_collisionLayer, :jm_getGroupInterface, [])))
        (jloop_n85236 = fn jloop_n85236, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), l_index)])])
            jloop_n85236.(jloop_n85236, JR.int32(l_index + 1))
          end
        end
        jloop_n85236.(jloop_n85236, 0))
        throw({:jreturn, JR.call(p_stringBuilder, :jm_toString, [])})
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
