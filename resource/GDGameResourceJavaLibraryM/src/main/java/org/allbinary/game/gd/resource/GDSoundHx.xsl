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
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDBombLaserretro003Sound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDBombLaserretro003Sound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDBombLaserretro003Sound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDBombLaserretro003Sound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDLaserretro004Sound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDLaserretro004Sound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDLaserretro004Sound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDLaserretro004Sound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDLowrandomSound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDLowrandomSound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDLowrandomSound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDLowrandomSound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDRetroExplosionShort07Sound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDRetroExplosionShort07Sound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDRetroExplosionShort07Sound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDRetroExplosionShort07Sound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDRetroExplosionShort08Sound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDRetroExplosionShort08Sound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDRetroExplosionShort08Sound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDRetroExplosionShort08Sound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDRetroExplosionShort10Sound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDRetroExplosionShort10Sound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDRetroExplosionShort10Sound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDRetroExplosionShort10Sound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;

import org.allbinary.media.audio.Sound;
import org.allbinary.media.audio.CompositeSound;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDTwotone2Sound extends CompositeSound {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_soundInterface = new GDTwotone2Sound();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_soundInterface : Sound;
    private static function get_soundInterface() : Sound { ensureJavaStaticFields(); return jvalue_soundInterface; }
    private static function set_soundInterface(v : Sound) : Sound { ensureJavaStaticFields(); return jvalue_soundInterface = v; }
    private static var soundInterface(get, set) : Sound
    #else
    private static var soundInterface : Sound = new GDTwotone2Sound()
    #end
    ;
    public function new() {
        super("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav");
    }

    public static function getInstance() : Sound {
        return GDTwotone2Sound.soundInterface;
    }

    public override function getDuration() : Int {
        return 0;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
