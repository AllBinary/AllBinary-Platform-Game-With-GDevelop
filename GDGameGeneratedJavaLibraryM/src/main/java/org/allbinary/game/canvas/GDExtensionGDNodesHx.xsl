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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Graphics;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.BaseGDNodeStats;
import org.allbinary.game.layout.GDNodeStatsFactory;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.input.motion.gesture.MotionGestureInput;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.string.CommonStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.util.ArrayUtil;

//Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GDExtensionGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GDExtensionGDNodes();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GDExtensionGDNodes;
    private static function get_instance() : GDExtensionGDNodes { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GDExtensionGDNodes
    #else
    private static final instance : GDExtensionGDNodes = new GDExtensionGDNodes()
    #end
    ;
    public static function getInstance() : GDExtensionGDNodes {
        return GDExtensionGDNodes.instance;
    }

    private final stringUtil : StringUtil;
    private final nullUtil : NullUtil;
    private final arrayUtil : ArrayUtil;
    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdNodeStatsFactory : BaseGDNodeStats;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.stringUtil = StringUtil.getInstance();
        this.nullUtil = NullUtil.getInstance();
        this.arrayUtil = ArrayUtil.getInstance();
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

    public function mod(value : Int, mod : Int) : Int {
        return jre.lang.JavaMath.irem(value, mod);
    }

    public function round(...args : Dynamic) : Dynamic {
        if (args.length == 1 &amp;&amp; Std.isOfType(args[0], Int)) {
            return this.round_int(args[0]);
        }
        if (args.length == 1 &amp;&amp; jre.lang.JavaNumber.isLongArg(args[0])) {
            return this.round_long(args[0]);
        }
        if (args.length == 1) {
            return this.round_float(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: round");
    }

    public function round_int(value : Int) : Int {
        return value;
    }

    public function round_long(value : haxe.Int64) : haxe.Int64 {
        return value;
    }

    public function round_float(value : Float) : Float {
        return jre.lang.JavaMath.roundF(value);
    }

    public function GetArgumentAsNumber(value : Int) : Int {
        return value;
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
