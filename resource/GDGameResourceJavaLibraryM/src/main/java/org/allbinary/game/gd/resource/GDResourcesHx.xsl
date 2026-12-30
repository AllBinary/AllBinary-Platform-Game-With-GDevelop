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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.gd.resource;


#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDResources {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDResources();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDResources;
    private static function get_instance() : GDResources { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDResources
    #else
    private static final instance : GDResources = new GDResources()
    #end
    ;
    public static function getInstance() : GDResources {
        return GDResources.instance;
    }

    public var currentLayoutRequiredTotal : Int = 0;
    public final BLANK : String = "blank.png";
    public final BASE : String = "base.png";
    public final LEFT : String = "left.png";
    public final RIGHT : String = "right.png";
    public final FIRE : String = "fire.png";
    public final BG_2 : String = "bg_2.png";
    public final SPACESTATION_002 : String = "spacestation_002.png";
    public final BALACTIC_BACKGROUND_H_01_VH : String = "balactic_background_h_01_vh.png";
    public final PLAYER_18_25_SPACE_SHIPS_46 : String = "player_18_25_space_ships_46.png";
    public final LASER : String = "laser.png";
    public final BOMB : String = "bomb.png";
    public final A18_25_SPACE_SHIPS_05 : String = "a18_25_space_ships_05.png";
    public final A18_25_SPACE_SHIPS_29 : String = "a18_25_space_ships_29.png";
    public final A18_25_SPACE_SHIPS_44 : String = "a18_25_space_ships_44.png";
    public final resourceStringArray : haxe.ds.Vector&lt;String&gt;;
    public function new() {
        this.resourceStringArray = haxe.ds.Vector.fromArrayCopy(([this.BLANK, this.BASE, this.LEFT, this.RIGHT, this.FIRE, this.BG_2, this.SPACESTATION_002, this.BALACTIC_BACKGROUND_H_01_VH, this.PLAYER_18_25_SPACE_SHIPS_46, this.LASER, this.BOMB, this.A18_25_SPACE_SHIPS_05, this.A18_25_SPACE_SHIPS_29, this.A18_25_SPACE_SHIPS_44] : Array&lt;String&gt;));
    }
}</xsl:text>
</xsl:template>
</xsl:stylesheet>
