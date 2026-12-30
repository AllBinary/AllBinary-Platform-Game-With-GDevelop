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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.media.audio;

import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.game.gd.resource.GDLowrandomSound;
import org.allbinary.game.gd.resource.GDLaserretro004Sound;
import org.allbinary.game.gd.resource.GDBombLaserretro003Sound;
import org.allbinary.game.gd.resource.GDTwotone2Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort07Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort08Sound;
import org.allbinary.game.gd.resource.GDRetroExplosionShort10Sound;

//Layout name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0GameSoundsFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GD0GameSoundsFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GD0GameSoundsFactory;
    private static function get_instance() : GD0GameSoundsFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GD0GameSoundsFactory
    #else
    private static final instance : GD0GameSoundsFactory = new GD0GameSoundsFactory()
    #end
    ;
    public static function getInstance() : GD0GameSoundsFactory {
        return GD0GameSoundsFactory.instance;
    }

    private final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    public final soundList : BasicArrayList = new BasicArrayListD();
    public function new() {
        try {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
            this.soundList.add(GDLowrandomSound.getInstance());
            this.soundList.add(GDLaserretro004Sound.getInstance());
            this.soundList.add(GDBombLaserretro003Sound.getInstance());
            this.soundList.add(GDTwotone2Sound.getInstance());
            this.soundList.add(GDRetroExplosionShort07Sound.getInstance());
            this.soundList.add(GDRetroExplosionShort08Sound.getInstance());
            this.soundList.add(GDRetroExplosionShort10Sound.getInstance());
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package org.allbinary.media.audio;

import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

//Layout name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1GameSoundsFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GD1GameSoundsFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GD1GameSoundsFactory;
    private static function get_instance() : GD1GameSoundsFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GD1GameSoundsFactory
    #else
    private static final instance : GD1GameSoundsFactory = new GD1GameSoundsFactory()
    #end
    ;
    public static function getInstance() : GD1GameSoundsFactory {
        return GD1GameSoundsFactory.instance;
    }

    private final logUtil : LogUtil = LogUtil.getInstance();
    private final commonStrings : CommonStrings = CommonStrings.getInstance();
    public final soundList : BasicArrayList = new BasicArrayListD();
    public function new() {
        try {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
