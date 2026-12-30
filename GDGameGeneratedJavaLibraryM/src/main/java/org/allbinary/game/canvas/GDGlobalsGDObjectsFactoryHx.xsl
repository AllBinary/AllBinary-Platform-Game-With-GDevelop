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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
@:allow(org.allbinary.game.canvas) class GDGlobalsGDObjectsFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDGlobalsGDObjectsFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDGlobalsGDObjectsFactory;
    private static function get_instance() : GDGlobalsGDObjectsFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDGlobalsGDObjectsFactory
    #else
    private static final instance : GDGlobalsGDObjectsFactory = new GDGlobalsGDObjectsFactory()
    #end
    ;
    public static function getInstanceOrCreate() : GDGlobalsGDObjectsFactory {
        return GDGlobalsGDObjectsFactory.instance;
    }

    public static function getInstance() : GDGlobalsGDObjectsFactory {
        return GDGlobalsGDObjectsFactory.instance;
    }

    public final logUtil : LogUtil = LogUtil.getInstance();
    private final stringUtil : StringUtil = StringUtil.getInstance();
    private final gdBehaviorUtil : GDBehaviorUtil = GDBehaviorUtil.getInstance();
    private final gdUtil : GDUtil = GDUtil.getInstance();
    private final gameGlobals : GDGameGlobals = GDGameGlobals.getInstance();
    private final gdExtensionGDNodes : GDExtensionGDNodes = GDExtensionGDNodes.getInstance();
    public function new() {
    }

}
// GD_MODULE GDGlobalsGDObjectsFactory_Enemy
/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.allbinary.AndroidUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;

//ObjectsGroups - GDObject
@:allow(org.allbinary.game.canvas) class GDGlobalsGDObjectsFactory_Enemy extends GDObject {
    public var jouter : GDGlobalsGDObjectsFactory;
    private final stringUtil : StringUtil;
    private final tsUtil : TsUtil;
    public function new(jouter : GDGlobalsGDObjectsFactory, width : Int, height : Int, name : String, type : String) {
        super(width, height, name, type);
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.jouter = jouter;
    }

    public override function reset() : Void {
        this.initialVariables.reset();
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
