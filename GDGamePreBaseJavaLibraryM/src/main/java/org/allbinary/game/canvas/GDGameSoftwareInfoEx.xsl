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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.canvas

defmodule GDGameSoftwareInfo do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_setTempClientInformation, 1), do: true
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_USES_RIGHT_MOUSE_BUTTON(), do: false
  def jstatic_set_USES_RIGHT_MOUSE_BUTTON(value), do: JR.static_put(__MODULE__, :USES_RIGHT_MOUSE_BUTTON, value)
def jstatic_TEMP_HACK_CLIENT_INFORMATION(), do: JR.static_get(__MODULE__, :TEMP_HACK_CLIENT_INFORMATION, fn -&gt; nil end)
  def jstatic_set_TEMP_HACK_CLIENT_INFORMATION(value), do: JR.static_put(__MODULE__, :TEMP_HACK_CLIENT_INFORMATION, value)
def jstatic_SINGLETON(), do: JR.static_get(__MODULE__, :SINGLETON, fn -&gt; nil end)
  def jstatic_set_SINGLETON(value), do: JR.static_put(__MODULE__, :SINGLETON, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :TEMP_HACK_CLIENT_INFORMATION, fn -&gt; jstatic_set_TEMP_HACK_CLIENT_INFORMATION(JR.get(NullUtil.jm_getInstance(), :NULL_OBJECT)) end)
    end)
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SINGLETON, fn -&gt; jstatic_set_SINGLETON(SoftwareInformation.jnew("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders")) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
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


  def jm_setTempClientInformation(p_clientInformation) do
    JR.method(fn -&gt;
      JR.class_init(__MODULE__)
      _ = nil
        GDGameSoftwareInfo.jstatic_set_TEMP_HACK_CLIENT_INFORMATION(p_clientInformation)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDGameSoftwareInfo.jstatic_SINGLETON()
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
