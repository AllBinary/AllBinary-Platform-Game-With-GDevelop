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
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil

//Current exclusion list (Used by RPG) - TextInputVirtualKeyboard, TouchScreen, PanelSpriteSlider, MirrorFillBarExtension, SpriteMultitouchJoystick'
@global export class GDExtensionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDExtensionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDExtensionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GDExtensionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDExtensionGDNodes.jclinitDone = true;
        GDExtensionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDExtensionGDNodes | null = null;
    static get instance(): GDExtensionGDNodes | null {
        GDExtensionGDNodes.jclinit();
        return GDExtensionGDNodes.jv_instance;
    }
    static set instance(value: GDExtensionGDNodes | null) {
        GDExtensionGDNodes.jclinit();
        GDExtensionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDExtensionGDNodes.jv_instance = new GDExtensionGDNodes().jinit_GDExtensionGDNodes_0();
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdNodeStatsFactory: BaseGDNodeStats | null = null;

    jfields_GDExtensionGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdNodeStatsFactory = GDNodeStatsFactory.getInstance();
    }
    

    static getInstance(): GDExtensionGDNodes | null {
        return GDExtensionGDNodes.instance;
    }
    

    jinit_GDExtensionGDNodes_0(): GDExtensionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GDExtensionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
    

    mod(value: i32, mod: i32): i32 {
        return jirem(&lt;i32&gt;(value), &lt;i32&gt;(mod));
    }
    

    round_1_int(value: i32): i32 {
        return value;
    }
    

    round_1_long(value: i64): i64 {
        return value;
    }
    

    round_1_float(value: f32): f32 {
        if (JThrowable.pending !== null) return 0.0;
        return (&lt;f32&gt;(JMath.roundf(value)));
    }
    

    GetArgumentAsNumber(value: i32): i32 {
        return value;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
