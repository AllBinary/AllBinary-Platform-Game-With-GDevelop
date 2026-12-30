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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDBombLaserretro003Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDBombLaserretro003Sound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDBombLaserretro003Sound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDBombLaserretro003Sound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDLaserretro004Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDLaserretro004Sound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDLaserretro004Sound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDLaserretro004Sound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDLowrandomSound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDLowrandomSound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDLowrandomSound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDLowrandomSound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDRetroExplosionShort07Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDRetroExplosionShort07Sound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDRetroExplosionShort07Sound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDRetroExplosionShort07Sound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDRetroExplosionShort08Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDRetroExplosionShort08Sound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDRetroExplosionShort08Sound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDRetroExplosionShort08Sound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDRetroExplosionShort10Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDRetroExplosionShort10Sound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDRetroExplosionShort10Sound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDRetroExplosionShort10Sound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDTwotone2Sound do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: CompositeSound
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_soundInterface(), do: JR.static_get(__MODULE__, :soundInterface, fn -&gt; nil end)
  def jstatic_set_soundInterface(value), do: JR.static_put(__MODULE__, :soundInterface, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :soundInterface, fn -&gt; jstatic_set_soundInterface(GDTwotone2Sound.jnew()) end)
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


  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end

  def jinit(this) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        CompositeSound.jinit(this, "resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav")
        GDTwotone2Sound.jinitfields(this)
    end)
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDTwotone2Sound.jstatic_soundInterface()
  end


  def jm_getDuration(this) do
    _ = this
    0
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
