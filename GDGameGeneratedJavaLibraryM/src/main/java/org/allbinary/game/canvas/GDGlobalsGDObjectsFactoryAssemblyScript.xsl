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
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.allbinary.AndroidUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

@global export class GDGlobalsGDObjectsFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobalsGDObjectsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGlobalsGDObjectsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGlobalsGDObjectsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGlobalsGDObjectsFactory.jclinitDone = true;
        GDGlobalsGDObjectsFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGlobalsGDObjectsFactory | null = null;
    static get instance(): GDGlobalsGDObjectsFactory | null {
        GDGlobalsGDObjectsFactory.jclinit();
        return GDGlobalsGDObjectsFactory.jv_instance;
    }
    static set instance(value: GDGlobalsGDObjectsFactory | null) {
        GDGlobalsGDObjectsFactory.jclinit();
        GDGlobalsGDObjectsFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGlobalsGDObjectsFactory.jv_instance = new GDGlobalsGDObjectsFactory().jinit_GDGlobalsGDObjectsFactory_0();
    }
    logUtil: LogUtil | null = null;
    stringUtil: StringUtil | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;

    jfields_GDGlobalsGDObjectsFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    }
    

    static getInstanceOrCreate(): GDGlobalsGDObjectsFactory | null {
        return GDGlobalsGDObjectsFactory.instance;
    }
    

    static getInstance(): GDGlobalsGDObjectsFactory | null {
        return GDGlobalsGDObjectsFactory.instance;
    }
    

    jinit_GDGlobalsGDObjectsFactory_0(): GDGlobalsGDObjectsFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGlobalsGDObjectsFactory();
        return this;
    }
}

//ObjectsGroups - GDObject
@global export class Enemy extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Enemy";
    }
    jouter_Enemy: GDGlobalsGDObjectsFactory | null = null;
    jwithOuter_Enemy(outer: GDGlobalsGDObjectsFactory | null): Enemy {
        this.jouter_Enemy = outer;
        return this;
    }
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_Enemy(): void {
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        jinit_Enemy_4(width: i32, height: i32, name: string | null, type: string | null): Enemy {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, type);
            this.jfields_Enemy();
            return this;
        }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
