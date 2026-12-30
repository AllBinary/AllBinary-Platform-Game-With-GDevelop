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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutExternalEvent name=Phase1
defmodule GD0Game0ExternalLinkLayoutGDNode do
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
        if (GD0Game0ExternalLinkLayoutGDNode.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game0ExternalLinkLayoutGDNode.jstatic_set_instance(GD0Game0ExternalLinkLayoutGDNode.jnew())
        end
        throw({:jreturn, GD0Game0ExternalLinkLayoutGDNode.jstatic_instance()})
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
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_106)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "106")})
            end
            l_NODE_106 = GD0Game0ExternalLinkLayoutGDNode_Anon_init_1.jnew(106)
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_106), l_NODE_106)
            JR.rput(JR.get(this, :globals), :LandscapeBasesGDNode, l_NODE_106)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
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



#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode

defmodule GD0Game0ExternalLinkLayoutGDNode_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :EVENT_AS_STRING_106, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0Game0ExternalLinkLayoutGDNode_Anon_init_1.jinitfields(this)
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_106, "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EVENT_AS_STRING_106)) &lt;&gt; "LandscapeBases", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.call(GD0GameExternal0CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal1CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal2CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal3CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal4CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal5CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal6CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal7CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal8CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal9CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal10CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal11CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal12CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal13CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal14CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal15CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal16CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal17CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal18CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal19CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal20CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal21CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal22CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal23CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal24CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal25CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal26CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal27CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal28CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal29CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal30CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal31CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal32CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal33CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal34CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal35CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal36CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal37CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal38CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        JR.call(GD0GameExternal39CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal40CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal41CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal42CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal43CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal44CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal45CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal46CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal47CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal48CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal49CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal50CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal51CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal52CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal53CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal54CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal55CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal56CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal57CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal58CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal59CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal60CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal61CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal62CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal63CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal64CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal65CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal66CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal67CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal68CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal69CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal70CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal71CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal72CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal73CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal74CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal75CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal76CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal77CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal78CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal79CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal80CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal81CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal82CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal83CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal84CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal85CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal86CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal87CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal88CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal89CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal90CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal91CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal92CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal93CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal94CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal95CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal96CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal97CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal98CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal99CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal100CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal101CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal102CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal103CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal104CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal105CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal106CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal107CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal108CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal109CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal110CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal111CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal112CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal113CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal114CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal115CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal116CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal117CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal118CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal119CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal120CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        JR.call(GD0GameExternal121CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal122CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal123CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal124CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal125CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal126CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal127CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal128CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal129CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal130CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal131CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal132CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal133CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal134CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal135CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal136CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal137CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal138CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal139CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal140CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal141CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal142CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal143CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal144CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal145CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal146CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal147CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal148CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal149CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal150CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal151CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal152CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal153CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal154CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal155CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal156CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal157CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal158CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal159CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal160CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal161CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal162CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal163CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal164CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal165CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal166CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal167CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal168CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal169CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal170CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal171CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal172CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal173CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal174CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal175CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal176CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal177CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal178CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal179CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal180CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal181CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal182CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal183CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal184CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal185CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal186CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal187CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal188CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal189CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal190CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal191CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal192CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal193CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal194CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal195CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal196CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal197CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal198CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal199CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal200CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal201CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        JR.call(GD0GameExternal202CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal203CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal204CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal205CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal206CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal207CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal208CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal209CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal210CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal211CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal212CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal213CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal214CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal215CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        throw({:jreturn, true})
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas

#LayoutExternalEvent name=Phase1
defmodule GD0Game1ExternalLinkLayoutGDNode do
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
        if (GD0Game1ExternalLinkLayoutGDNode.jstatic_instance() == JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) do
            GD0Game1ExternalLinkLayoutGDNode.jstatic_set_instance(GD0Game1ExternalLinkLayoutGDNode.jnew())
        end
        throw({:jreturn, GD0Game1ExternalLinkLayoutGDNode.jstatic_instance()})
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
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
            l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
            l_scaleLayout = 1
            l_scaleTouchButtons = 1.0
            if (JR.aget(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_7074)) != nil) do
                throw({:jexception, JR.exception("RuntimeException", "7074")})
            end
            l_NODE_7074 = GD0Game1ExternalLinkLayoutGDNode_Anon_init_1.jnew(7074)
            JR.aset(JR.get(JR.get(this, :gameGlobals), :nodeArray), JR.get(JR.get(this, :gameGlobals), :NODE_7074), l_NODE_7074)
            JR.rput(JR.get(this, :globals), :PortraitBasesGDNode, l_NODE_7074)
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, JR.get(JR.get(this, :commonStrings), :CONSTRUCTOR)])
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



#externalLayouts - externalLayoutsGDNodes
# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode

defmodule GD0Game1ExternalLinkLayoutGDNode_Anon_init_1 do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDNode
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :imageResources, nil)
    JR.put(this, :resources, nil)
    JR.put(this, :EVENT_AS_STRING_7074, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
    nil
  end


  def jnew(p_jarg0) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_jarg0)
    this
  end

  def jinit(this, p_jarg0) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        GDNode.jinit(this, p_jarg0)
        GD0Game1ExternalLinkLayoutGDNode_Anon_init_1.jinitfields(this)
        JR.rput(this, :imageResources, GD0SpecialAnimationImageResources.jm_getInstance())
        JR.rput(this, :resources, GD0SpecialAnimationGDResources.jm_getInstance())
        JR.rput(this, :EVENT_AS_STRING_7074, "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=")
    end)
  end


  def jm_process(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.str(JR.get(this, :EVENT_AS_STRING_7074)) &lt;&gt; "PortraitBases", this, JR.get(JR.get(this, :commonStrings), :PROCESS)])
        JR.call(GD0GameExternal0CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal1CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal2CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal3CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal4CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal5CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal6CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal7CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal8CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal9CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal10CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal11CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal12CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal13CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal14CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal15CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal16CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal17CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal18CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal19CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal20CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal21CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal22CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal23CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal24CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal25CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal26CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal27CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal28CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal29CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal30CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal31CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal32CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal33CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal34CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal35CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal36CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal37CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        JR.call(GD0GameExternal38CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal39CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal40CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal41CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal42CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal43CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal44CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal45CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal46CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal47CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal48CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal49CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal50CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal51CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal52CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal53CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal54CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal55CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal56CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal57CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal58CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal59CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal60CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal61CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal62CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal63CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal64CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal65CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal66CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal67CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal68CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal69CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal70CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal71CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal72CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal73CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal74CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal75CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal76CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal77CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal78CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal79CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal80CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal81CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal82CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal83CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal84CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal85CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal86CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal87CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal88CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal89CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal90CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal91CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal92CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal93CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal94CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal95CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal96CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal97CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal98CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal99CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal100CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal101CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal102CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal103CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal104CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal105CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal106CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal107CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal108CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal109CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal110CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal111CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal112CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal113CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal114CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal115CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal116CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal117CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal118CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal119CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        JR.call(GD0GameExternal120CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal121CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal122CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal123CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal124CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal125CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal126CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal127CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal128CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal129CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal130CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal131CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal132CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal133CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal134CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal135CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal136CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal137CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal138CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal139CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal140CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal141CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal142CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal143CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal144CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal145CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal146CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal147CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal148CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal149CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal150CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal151CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal152CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal153CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal154CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal155CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal156CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal157CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal158CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal159CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal160CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal161CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal162CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal163CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal164CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal165CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal166CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal167CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal168CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal169CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal170CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal171CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal172CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal173CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal174CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal175CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal176CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal177CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal178CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal179CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal180CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal181CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal182CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal183CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal184CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal185CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal186CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal187CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal188CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal189CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal190CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal191CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal192CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal193CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal194CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal195CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal196CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal197CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal198CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal199CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal200CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        JR.call(GD0GameExternal201CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal202CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal203CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal204CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal205CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal206CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal207CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal208CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal209CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal210CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal211CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal212CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal213CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal214CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        JR.call(GD0GameExternal215CreateInstance.jm_getInstance(), :jm_init, [JR.get(this, :imageResources), JR.get(this, :resources)])
        throw({:jreturn, true})
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
