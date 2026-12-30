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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer.special

defmodule GDCustomMaskCollidableBehavior do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CollidableBaseBehavior
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :rectangleCollisionUtil, nil)
    JR.put(this, :conditionWIthGroupActions, nil)
    JR.put(this, :COLLISION_MASK_COLOR, nil)
    JR.put(this, :basicColorUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :rectangleCollisionUtil, RectangleCollisionUtil.jm_getInstance())
        
        JR.rput(this, :COLLISION_MASK_COLOR, JR.get(BasicColorFactory.jm_getInstance(), :YELLOW))
        JR.rput(this, :basicColorUtil, BasicColorSetUtil.jm_getInstance())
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
        GDCustomMaskCollidableBehavior.jinitfields(this)
        JR.rput(this, :conditionWIthGroupActions, p_collidableBehavior)
    end)
  end


  def jm_update(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", JR.get(JR.get(this, :commonStrings), :NOT_IMPLEMENTED))})
    end)
  end


  def jm_isCollision(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_ownerLayer == p_collisionLayer) do
            throw({:jreturn, false})
        end
        l_gameGlobals = GDGameGlobals.jm_getInstance()
        l_customGameLayer = (p_collisionLayer)
        l_collisionMaskCustomGameLayer2 = p_ownerLayer
        l_frame = JR.call(JR.call(l_collisionMaskCustomGameLayer2, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
        l_ownerMaskRectangle = JR.aget(JR.aget(JR.get(l_collisionMaskCustomGameLayer2, :rectangleArrayOfArrays), JR.get(JR.get(l_collisionMaskCustomGameLayer2, :gdObject), :animation)), l_frame)
        l_ownerMaskPoint = JR.call(l_ownerMaskRectangle, :jm_getPoint, [])
        l_ownerViewPosition = JR.call(p_ownerLayer, :jm_getViewPosition, [])
        l_ownerViewX = JR.call(l_ownerViewPosition, :jm_getX, [])
        l_ownerViewY = JR.call(l_ownerViewPosition, :jm_getY, [])
        l_viewPosition = JR.call(l_customGameLayer, :jm_getViewPosition, [])
        l_viewX = JR.call(l_viewPosition, :jm_getX, [])
        l_viewY = JR.call(l_viewPosition, :jm_getY, [])
        if JR.call(l_customGameLayer, :jm_hasCollisionMask, []) do
            l_frame2 = JR.call(JR.call(l_customGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
            l_maskRectangle = JR.aget(JR.aget(JR.get(l_customGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_customGameLayer, :gdObject), :animation)), l_frame2)
            l_maskPoint = JR.call(l_maskRectangle, :jm_getPoint, [])
            throw({:jreturn, JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isCollision, [JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.add(JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.call(l_ownerMaskRectangle, :jm_getWidth, [])), JR.add(JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.call(l_ownerMaskRectangle, :jm_getHeight, [])), JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.add(JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.call(l_maskRectangle, :jm_getWidth, [])), JR.add(JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.call(l_maskRectangle, :jm_getHeight, []))])})
        else
            throw({:jreturn, JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isCollision, [JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.add(JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.call(l_ownerMaskRectangle, :jm_getWidth, [])), JR.add(JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.call(l_ownerMaskRectangle, :jm_getHeight, [])), l_viewX, l_viewY, JR.add(l_viewX, JR.call(l_customGameLayer, :jm_getWidth, [])), JR.add(l_viewY, JR.call(l_customGameLayer, :jm_getHeight, []))])})
        end
    end)
  end


  def jm_isCollision2(this, p_ownerLayer, p_collisionLayer) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        if (p_ownerLayer == p_collisionLayer) do
            throw({:jreturn, false})
        end
        l_customGameLayer = (p_collisionLayer)
        if (JR.call(JR.get(JR.get((JR.call(l_customGameLayer, :jm_getCollidableInferface, [])), :conditionWIthGroupActions), :groupWithActionsList), :jm_size, []) &gt; 0) do
            if (JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), 0) != JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), 0)) do
                l_collisionMackCustomGameLayer = p_ownerLayer
                l_frame = JR.call(JR.call(l_collisionMackCustomGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
                l_ownerMaskRectangle = JR.aget(JR.aget(JR.get(l_collisionMackCustomGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_collisionMackCustomGameLayer, :gdObject), :animation)), l_frame)
                l_ownerMaskPoint = JR.call(l_ownerMaskRectangle, :jm_getPoint, [])
                l_ownerViewPosition = JR.call(p_ownerLayer, :jm_getViewPosition, [])
                l_ownerViewX = JR.call(l_ownerViewPosition, :jm_getX, [])
                l_ownerViewY = JR.call(l_ownerViewPosition, :jm_getY, [])
                l_viewPosition = JR.call(l_customGameLayer, :jm_getViewPosition, [])
                l_viewX = JR.call(l_viewPosition, :jm_getX, [])
                l_viewY = JR.call(l_viewPosition, :jm_getY, [])
                if JR.call(l_customGameLayer, :jm_hasCollisionMask, []) do
                    l_frame2 = JR.call(JR.call(l_customGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
                    l_maskRectangle = JR.aget(JR.aget(JR.get(l_customGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_customGameLayer, :gdObject), :animation)), l_frame2)
                    l_maskPoint = JR.call(l_maskRectangle, :jm_getPoint, [])
                    throw({:jreturn, JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isCollision, [JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.add(JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.call(l_ownerMaskRectangle, :jm_getWidth, [])), JR.add(JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.call(l_ownerMaskRectangle, :jm_getHeight, [])), JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.add(JR.add(l_viewX, JR.call(l_maskPoint, :jm_getX, [])), JR.call(l_maskRectangle, :jm_getWidth, [])), JR.add(JR.add(l_viewY, JR.call(l_maskPoint, :jm_getY, [])), JR.call(l_maskRectangle, :jm_getHeight, []))])})
                else
                    throw({:jreturn, JR.call(JR.get(this, :rectangleCollisionUtil), :jm_isCollision, [JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.add(JR.add(l_ownerViewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.call(l_ownerMaskRectangle, :jm_getWidth, [])), JR.add(JR.add(l_ownerViewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.call(l_ownerMaskRectangle, :jm_getHeight, [])), l_viewX, l_viewY, JR.add(l_viewX, JR.call(l_customGameLayer, :jm_getWidth, [])), JR.add(l_viewY, JR.call(l_customGameLayer, :jm_getHeight, []))])})
                end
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
            (jloop_n83679 = fn jloop_n83679, l_index -&gt;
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
                jloop_n83679.(jloop_n83679, JR.int32(l_index + 1))
              end
            end
            jloop_n83679.(jloop_n83679, 0))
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


  def jm_paint(this, p_ownerLayer, p_graphics) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_customGameLayer = p_ownerLayer
            l_frame = JR.call(JR.call(l_customGameLayer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])
            l_ownerMaskRectangle = JR.aget(JR.aget(JR.get(l_customGameLayer, :rectangleArrayOfArrays), JR.get(JR.get(l_customGameLayer, :gdObject), :animation)), l_frame)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            l_ownerMaskPoint = JR.call(l_ownerMaskRectangle, :jm_getPoint, [])
            l_viewPosition = JR.call(p_ownerLayer, :jm_getViewPosition, [])
            l_viewX = JR.call(l_viewPosition, :jm_getX, [])
            l_viewY = JR.call(l_viewPosition, :jm_getY, [])
            JR.call(JR.get(this, :basicColorUtil), :jm_setBasicColorP, [p_graphics, JR.get(this, :COLLISION_MASK_COLOR)])
            JR.call(p_graphics, :jm_drawRect, [JR.add(l_viewX, JR.call(l_ownerMaskPoint, :jm_getX, [])), JR.add(l_viewY, JR.call(l_ownerMaskPoint, :jm_getY, [])), JR.call(l_ownerMaskRectangle, :jm_getWidth, []), JR.call(l_ownerMaskRectangle, :jm_getHeight, [])])
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.str(JR.get(JR.get(this, :commonStrings), :EXCEPTION)) &lt;&gt; JR.str(JR.call(p_ownerLayer, :jm_getName, [])), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR), JR.lget(f, :e)])
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_toString(this, p_ownerLayer, p_collisionLayer, p_stringBuilder) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :size, JR.alength(JR.call(p_ownerLayer, :jm_getGroupInterface, [])))
        (jloop_n85416 = fn jloop_n85416, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.aget(JR.call(p_ownerLayer, :jm_getGroupInterface, []), l_index)])])
            jloop_n85416.(jloop_n85416, JR.int32(l_index + 1))
          end
        end
        jloop_n85416.(jloop_n85416, 0))
        JR.call(p_stringBuilder, :jm_append, [" != "])
        JR.lset(f, :size, JR.alength(JR.call(p_collisionLayer, :jm_getGroupInterface, [])))
        (jloop_n85631 = fn jloop_n85631, l_index -&gt;
          if (l_index &lt; JR.lget(f, :size)) do
            JR.call(p_stringBuilder, :jm_append, [JR.call(JR.get(this, :stringUtil), :jm_toString, [JR.aget(JR.call(p_collisionLayer, :jm_getGroupInterface, []), l_index)])])
            jloop_n85631.(jloop_n85631, JR.int32(l_index + 1))
          end
        end
        jloop_n85631.(jloop_n85631, 0))
        throw({:jreturn, JR.call(p_stringBuilder, :jm_toString, [])})
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
