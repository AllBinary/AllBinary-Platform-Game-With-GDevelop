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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.allbinary.AndroidUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.layer.SoftJoystickInterface
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.logic.NullUtil

//LayoutGDObjects name=Phase1
@global export class GD0GDObjectsFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0GDObjectsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0GDObjectsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0GDObjectsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0GDObjectsFactory.jclinitDone = true;
        GD0GDObjectsFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0GDObjectsFactory.jclinit();
        return GD0GDObjectsFactory.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0GDObjectsFactory.jclinit();
        GD0GDObjectsFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0GDObjectsFactory.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    pointFactory: PointFactory | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    Invader1GDObjectFactory: GDObjectFactory | null = null;
    Invader2GDObjectFactory: GDObjectFactory | null = null;
    Invader3GDObjectFactory: GDObjectFactory | null = null;
    ShipGDObjectFactory: GDObjectFactory | null = null;
    BackgroundGDObjectFactory: GDObjectFactory | null = null;
    BulletGDObjectFactory: GDObjectFactory | null = null;
    LeftGDObjectFactory: GDObjectFactory | null = null;
    RightGDObjectFactory: GDObjectFactory | null = null;
    FireGDObjectFactory: GDObjectFactory | null = null;
    ScoreTEXTGDObjectFactory: GDObjectFactory | null = null;
    ScoreNUMGDObjectFactory: GDObjectFactory | null = null;
    UFOGDObjectFactory: GDObjectFactory | null = null;
    BombGDObjectFactory: GDObjectFactory | null = null;
    CountGDObjectFactory: GDObjectFactory | null = null;
    BombTextNUMGDObjectFactory: GDObjectFactory | null = null;
    BaseGDObjectFactory: GDObjectFactory | null = null;
    EnemyGDObjectFactoryList: BasicArrayList | null = null;

    jfields_GD0GDObjectsFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.Invader1GDObjectFactory = new Invader1GDObjectClassGDObjectFactory().jwithOuter_Invader1GDObjectClassGDObjectFactory(this).jinit_Invader1GDObjectClassGDObjectFactory_0();
    this.Invader2GDObjectFactory = new Invader2GDObjectClassGDObjectFactory().jwithOuter_Invader2GDObjectClassGDObjectFactory(this).jinit_Invader2GDObjectClassGDObjectFactory_0();
    this.Invader3GDObjectFactory = new Invader3GDObjectClassGDObjectFactory().jwithOuter_Invader3GDObjectClassGDObjectFactory(this).jinit_Invader3GDObjectClassGDObjectFactory_0();
    this.ShipGDObjectFactory = new ShipGDObjectClassGDObjectFactory().jwithOuter_ShipGDObjectClassGDObjectFactory(this).jinit_ShipGDObjectClassGDObjectFactory_0();
    this.BackgroundGDObjectFactory = new BackgroundGDObjectClassGDObjectFactory().jwithOuter_BackgroundGDObjectClassGDObjectFactory(this).jinit_BackgroundGDObjectClassGDObjectFactory_0();
    this.BulletGDObjectFactory = new BulletGDObjectClassGDObjectFactory().jwithOuter_BulletGDObjectClassGDObjectFactory(this).jinit_BulletGDObjectClassGDObjectFactory_0();
    this.LeftGDObjectFactory = new LeftGDObjectClassGDObjectFactory().jwithOuter_LeftGDObjectClassGDObjectFactory(this).jinit_LeftGDObjectClassGDObjectFactory_0();
    this.RightGDObjectFactory = new RightGDObjectClassGDObjectFactory().jwithOuter_RightGDObjectClassGDObjectFactory(this).jinit_RightGDObjectClassGDObjectFactory_0();
    this.FireGDObjectFactory = new FireGDObjectClassGDObjectFactory().jwithOuter_FireGDObjectClassGDObjectFactory(this).jinit_FireGDObjectClassGDObjectFactory_0();
    this.ScoreTEXTGDObjectFactory = new ScoreTEXTGDObjectClassGDObjectFactory().jwithOuter_ScoreTEXTGDObjectClassGDObjectFactory(this).jinit_ScoreTEXTGDObjectClassGDObjectFactory_0();
    this.ScoreNUMGDObjectFactory = new ScoreNUMGDObjectClassGDObjectFactory().jwithOuter_ScoreNUMGDObjectClassGDObjectFactory(this).jinit_ScoreNUMGDObjectClassGDObjectFactory_0();
    this.UFOGDObjectFactory = new UFOGDObjectClassGDObjectFactory().jwithOuter_UFOGDObjectClassGDObjectFactory(this).jinit_UFOGDObjectClassGDObjectFactory_0();
    this.BombGDObjectFactory = new BombGDObjectClassGDObjectFactory().jwithOuter_BombGDObjectClassGDObjectFactory(this).jinit_BombGDObjectClassGDObjectFactory_0();
    this.CountGDObjectFactory = new CountGDObjectClassGDObjectFactory().jwithOuter_CountGDObjectClassGDObjectFactory(this).jinit_CountGDObjectClassGDObjectFactory_0();
    this.BombTextNUMGDObjectFactory = new BombTextNUMGDObjectClassGDObjectFactory().jwithOuter_BombTextNUMGDObjectClassGDObjectFactory(this).jinit_BombTextNUMGDObjectClassGDObjectFactory_0();
    this.BaseGDObjectFactory = new BaseGDObjectClassGDObjectFactory().jwithOuter_BaseGDObjectClassGDObjectFactory(this).jinit_BaseGDObjectClassGDObjectFactory_0();
    this.EnemyGDObjectFactoryList = new BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    static getInstanceOrCreate(): GD0GDObjectsFactory | null {
        if (JThrowable.pending !== null) return null;
        if (GD0GDObjectsFactory.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0GDObjectsFactory().jinit_GD0GDObjectsFactory_0(); if (JThrowable.pending !== null) return null; GD0GDObjectsFactory.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0GDObjectsFactory | null&gt;(GD0GDObjectsFactory.instance);
    }
    

    static getInstance(): GD0GDObjectsFactory | null {
        return changetype&lt;GD0GDObjectsFactory | null&gt;(GD0GDObjectsFactory.instance);
    }
    

    jinit_GD0GDObjectsFactory_0(): GD0GDObjectsFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0GDObjectsFactory();
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        this.EnemyGDObjectFactoryList!.add(this.Invader1GDObjectFactory); if (JThrowable.pending !== null) return this;
        this.EnemyGDObjectFactoryList!.add(this.Invader2GDObjectFactory); if (JThrowable.pending !== null) return this;
        this.EnemyGDObjectFactoryList!.add(this.Invader3GDObjectFactory); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    getEnemyIndex(name: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (name == this.globals!.INVADER1_OBJECT_NAME) {
            return 0;
        } else if (name == this.globals!.INVADER2_OBJECT_NAME) {
            return 1;
        } else if (name == this.globals!.INVADER3_OBJECT_NAME) {
            return 2;
        }
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(jstr("Missing index for Name: ") + jstr(name))); return 0; }
        return 0;
    }
    

    getEnemyName(name: string | null): string | null {
        if (JThrowable.pending !== null) return null;
        if (name == this.globals!.INVADER1_OBJECT_NAME) {
            return this.globals!.INVADER1_OBJECT_NAME;
        } else if (name == this.globals!.INVADER2_OBJECT_NAME) {
            return this.globals!.INVADER2_OBJECT_NAME;
        } else if (name == this.globals!.INVADER3_OBJECT_NAME) {
            return this.globals!.INVADER3_OBJECT_NAME;
        } else if (JString.equals1(name, this.globals!.INVADER1_OBJECT_NAME)) { if (JThrowable.pending !== null) return null;
            return this.globals!.INVADER1_OBJECT_NAME;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1(name, this.globals!.INVADER2_OBJECT_NAME)) { if (JThrowable.pending !== null) return null;
            return this.globals!.INVADER2_OBJECT_NAME;
        } else { if (JThrowable.pending !== null) return null; if (JString.equals1(name, this.globals!.INVADER3_OBJECT_NAME)) { if (JThrowable.pending !== null) return null;
            return this.globals!.INVADER3_OBJECT_NAME;
        } } } if (JThrowable.pending !== null) return null;
        { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(jstr("Missing Name: ") + jstr(name))); return null; }
        return null;
    }
}

//ObjectsGroups - GDObject
@global export class Enemy extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Enemy";
    }
    jouter_Enemy: GD0GDObjectsFactory | null = null;
    jwithOuter_Enemy(outer: GD0GDObjectsFactory | null): Enemy {
        this.jouter_Enemy = outer;
        return this;
    }
    stringUtil: StringUtil | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    tsUtil: TsUtil | null = null;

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

//Generic GDObject
@global export class Invader1 extends Enemy {

    jclassName(): string {
        return "org.allbinary.game.canvas.Invader1";
    }
    jouter_Invader1: GD0GDObjectsFactory | null = null;
    jwithOuter_Invader1(outer: GD0GDObjectsFactory | null): Invader1 {
        this.jouter_Invader1 = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil_Invader1: StringUtil | null = null;
    tsUtil_Invader1: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Invader1(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil_Invader1 = StringUtil.getInstance();
        this.tsUtil_Invader1 = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([this.globals!.INVADER]);
    }
        

        jinit_Invader1_3(width: i32, height: i32, name: string | null): Invader1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_Enemy_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Invader1(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return JArrays.get(this.ANIMATION_NAMES, index);
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil_Invader1!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class Invader1GDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.Invader1GDObjectClassGDObjectFactory";
    }
    jouter_Invader1GDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_Invader1GDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): Invader1GDObjectClassGDObjectFactory {
        this.jouter_Invader1GDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_Invader1GDObjectClassGDObjectFactory_0(): Invader1GDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Invader1().jwithOuter_Invader1(this.jouter_Invader1GDObjectClassGDObjectFactory).jinit_Invader1_3(width, height, name);
        }
}

//Generic GDObject
@global export class Invader2 extends Enemy {

    jclassName(): string {
        return "org.allbinary.game.canvas.Invader2";
    }
    jouter_Invader2: GD0GDObjectsFactory | null = null;
    jwithOuter_Invader2(outer: GD0GDObjectsFactory | null): Invader2 {
        this.jouter_Invader2 = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil_Invader2: StringUtil | null = null;
    tsUtil_Invader2: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Invader2(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil_Invader2 = StringUtil.getInstance();
        this.tsUtil_Invader2 = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        jinit_Invader2_3(width: i32, height: i32, name: string | null): Invader2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_Enemy_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Invader2(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil_Invader2!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil_Invader2!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class Invader2GDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.Invader2GDObjectClassGDObjectFactory";
    }
    jouter_Invader2GDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_Invader2GDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): Invader2GDObjectClassGDObjectFactory {
        this.jouter_Invader2GDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_Invader2GDObjectClassGDObjectFactory_0(): Invader2GDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Invader2().jwithOuter_Invader2(this.jouter_Invader2GDObjectClassGDObjectFactory).jinit_Invader2_3(width, height, name);
        }
}

//Generic GDObject
@global export class Invader3 extends Enemy {

    jclassName(): string {
        return "org.allbinary.game.canvas.Invader3";
    }
    jouter_Invader3: GD0GDObjectsFactory | null = null;
    jwithOuter_Invader3(outer: GD0GDObjectsFactory | null): Invader3 {
        this.jouter_Invader3 = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil_Invader3: StringUtil | null = null;
    tsUtil_Invader3: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Invader3(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil_Invader3 = StringUtil.getInstance();
        this.tsUtil_Invader3 = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        jinit_Invader3_3(width: i32, height: i32, name: string | null): Invader3 {
            if (JThrowable.pending !== null) return this;
            super.jinit_Enemy_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Invader3(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil_Invader3!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil_Invader3!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class Invader3GDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.Invader3GDObjectClassGDObjectFactory";
    }
    jouter_Invader3GDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_Invader3GDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): Invader3GDObjectClassGDObjectFactory {
        this.jouter_Invader3GDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_Invader3GDObjectClassGDObjectFactory_0(): Invader3GDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Invader3().jwithOuter_Invader3(this.jouter_Invader3GDObjectClassGDObjectFactory).jinit_Invader3_3(width, height, name);
        }
}

//Generic GDObject
@global export class Ship extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Ship";
    }
    jouter_Ship: GD0GDObjectsFactory | null = null;
    jwithOuter_Ship(outer: GD0GDObjectsFactory | null): Ship {
        this.jouter_Ship = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Ship(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([this.globals!.SHIP]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Ship_3(width: i32, height: i32, name: string | null): Ship {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Ship(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return JArrays.get(this.ANIMATION_NAMES, index);
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class ShipGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.ShipGDObjectClassGDObjectFactory";
    }
    jouter_ShipGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_ShipGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): ShipGDObjectClassGDObjectFactory {
        this.jouter_ShipGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_ShipGDObjectClassGDObjectFactory_0(): ShipGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Ship().jwithOuter_Ship(this.jouter_ShipGDObjectClassGDObjectFactory).jinit_Ship_3(width, height, name);
        }
}

//Generic GDObject
@global export class Background extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Background";
    }
    jouter_Background: GD0GDObjectsFactory | null = null;
    jwithOuter_Background(outer: GD0GDObjectsFactory | null): Background {
        this.jouter_Background = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Background(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Background_3(width: i32, height: i32, name: string | null): Background {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Background(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class BackgroundGDObjectClassGDObjectFactory extends GDObjectFactory {
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>
    jclassName(): string {
        return "org.allbinary.game.canvas.BackgroundGDObjectClassGDObjectFactory";
    }
    jouter_BackgroundGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_BackgroundGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): BackgroundGDObjectClassGDObjectFactory {
        this.jouter_BackgroundGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_BackgroundGDObjectClassGDObjectFactory_0(): BackgroundGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Background().jwithOuter_Background(this.jouter_BackgroundGDObjectClassGDObjectFactory).jinit_Background_3(width, height, name);
        }
}

//Generic GDObject
@global export class Bullet extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Bullet";
    }
    jouter_Bullet: GD0GDObjectsFactory | null = null;
    jwithOuter_Bullet(outer: GD0GDObjectsFactory | null): Bullet {
        this.jouter_Bullet = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Bullet(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Bullet_3(width: i32, height: i32, name: string | null): Bullet {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Bullet(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class BulletGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.BulletGDObjectClassGDObjectFactory";
    }
    jouter_BulletGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_BulletGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): BulletGDObjectClassGDObjectFactory {
        this.jouter_BulletGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_BulletGDObjectClassGDObjectFactory_0(): BulletGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Bullet().jwithOuter_Bullet(this.jouter_BulletGDObjectClassGDObjectFactory).jinit_Bullet_3(width, height, name);
        }
}

//Generic GDObject
@global export class Left extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Left";
    }
    jouter_Left: GD0GDObjectsFactory | null = null;
    jwithOuter_Left(outer: GD0GDObjectsFactory | null): Left {
        this.jouter_Left = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Left(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Left_3(width: i32, height: i32, name: string | null): Left {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Left(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class LeftGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.LeftGDObjectClassGDObjectFactory";
    }
    jouter_LeftGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_LeftGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): LeftGDObjectClassGDObjectFactory {
        this.jouter_LeftGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_LeftGDObjectClassGDObjectFactory_0(): LeftGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Left().jwithOuter_Left(this.jouter_LeftGDObjectClassGDObjectFactory).jinit_Left_3(width, height, name);
        }
}

//Generic GDObject
@global export class Right extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Right";
    }
    jouter_Right: GD0GDObjectsFactory | null = null;
    jwithOuter_Right(outer: GD0GDObjectsFactory | null): Right {
        this.jouter_Right = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Right(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Right_3(width: i32, height: i32, name: string | null): Right {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            this.jfields_Right(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class RightGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.RightGDObjectClassGDObjectFactory";
    }
    jouter_RightGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_RightGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): RightGDObjectClassGDObjectFactory {
        this.jouter_RightGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_RightGDObjectClassGDObjectFactory_0(): RightGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Right().jwithOuter_Right(this.jouter_RightGDObjectClassGDObjectFactory).jinit_Right_3(width, height, name);
        }
}

//Generic GDObject
@global export class Fire extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Fire";
    }
    jouter_Fire: GD0GDObjectsFactory | null = null;
    jwithOuter_Fire(outer: GD0GDObjectsFactory | null): Fire {
        this.jouter_Fire = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Fire(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Fire_3(width: i32, height: i32, name: string | null): Fire {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Fire(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class FireGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.FireGDObjectClassGDObjectFactory";
    }
    jouter_FireGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_FireGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): FireGDObjectClassGDObjectFactory {
        this.jouter_FireGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_FireGDObjectClassGDObjectFactory_0(): FireGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Fire().jwithOuter_Fire(this.jouter_FireGDObjectClassGDObjectFactory).jinit_Fire_3(width, height, name);
        }
}

//Generic GDObject
@global export class ScoreTEXT extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.ScoreTEXT";
    }
    jouter_ScoreTEXT: GD0GDObjectsFactory | null = null;
    jwithOuter_ScoreTEXT(outer: GD0GDObjectsFactory | null): ScoreTEXT {
        this.jouter_ScoreTEXT = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_ScoreTEXT(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_ScoreTEXT_3(width: i32, height: i32, name: string | null): ScoreTEXT {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_ScoreTEXT(); if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class ScoreTEXTGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.ScoreTEXTGDObjectClassGDObjectFactory";
    }
    jouter_ScoreTEXTGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_ScoreTEXTGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): ScoreTEXTGDObjectClassGDObjectFactory {
        this.jouter_ScoreTEXTGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_ScoreTEXTGDObjectClassGDObjectFactory_0(): ScoreTEXTGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new ScoreTEXT().jwithOuter_ScoreTEXT(this.jouter_ScoreTEXTGDObjectClassGDObjectFactory).jinit_ScoreTEXT_3(width, height, name);
        }
}

//Generic GDObject
@global export class ScoreNUM extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.ScoreNUM";
    }
    jouter_ScoreNUM: GD0GDObjectsFactory | null = null;
    jwithOuter_ScoreNUM(outer: GD0GDObjectsFactory | null): ScoreNUM {
        this.jouter_ScoreNUM = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_ScoreNUM(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_ScoreNUM_3(width: i32, height: i32, name: string | null): ScoreNUM {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_ScoreNUM(); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            return this;
        }
}

@global export class ScoreNUMGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.ScoreNUMGDObjectClassGDObjectFactory";
    }
    jouter_ScoreNUMGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_ScoreNUMGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): ScoreNUMGDObjectClassGDObjectFactory {
        this.jouter_ScoreNUMGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_ScoreNUMGDObjectClassGDObjectFactory_0(): ScoreNUMGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new ScoreNUM().jwithOuter_ScoreNUM(this.jouter_ScoreNUMGDObjectClassGDObjectFactory).jinit_ScoreNUM_3(width, height, name);
        }
}

//Generic GDObject
@global export class UFO extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.UFO";
    }
    jouter_UFO: GD0GDObjectsFactory | null = null;
    jwithOuter_UFO(outer: GD0GDObjectsFactory | null): UFO {
        this.jouter_UFO = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_UFO(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_UFO_3(width: i32, height: i32, name: string | null): UFO {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_UFO(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class UFOGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.UFOGDObjectClassGDObjectFactory";
    }
    jouter_UFOGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_UFOGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): UFOGDObjectClassGDObjectFactory {
        this.jouter_UFOGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_UFOGDObjectClassGDObjectFactory_0(): UFOGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new UFO().jwithOuter_UFO(this.jouter_UFOGDObjectClassGDObjectFactory).jinit_UFO_3(width, height, name);
        }
}

//Generic GDObject
@global export class Bomb extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Bomb";
    }
    jouter_Bomb: GD0GDObjectsFactory | null = null;
    jwithOuter_Bomb(outer: GD0GDObjectsFactory | null): Bomb {
        this.jouter_Bomb = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Bomb(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Bomb_3(width: i32, height: i32, name: string | null): Bomb {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Bomb(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class BombGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.BombGDObjectClassGDObjectFactory";
    }
    jouter_BombGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_BombGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): BombGDObjectClassGDObjectFactory {
        this.jouter_BombGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_BombGDObjectClassGDObjectFactory_0(): BombGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Bomb().jwithOuter_Bomb(this.jouter_BombGDObjectClassGDObjectFactory).jinit_Bomb_3(width, height, name);
        }
}

//Generic GDObject
@global export class Count extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Count";
    }
    jouter_Count: GD0GDObjectsFactory | null = null;
    jwithOuter_Count(outer: GD0GDObjectsFactory | null): Count {
        this.jouter_Count = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_Count(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Count_3(width: i32, height: i32, name: string | null): Count {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_Count(); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            return this;
        }
}

@global export class CountGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.CountGDObjectClassGDObjectFactory";
    }
    jouter_CountGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_CountGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): CountGDObjectClassGDObjectFactory {
        this.jouter_CountGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_CountGDObjectClassGDObjectFactory_0(): CountGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Count().jwithOuter_Count(this.jouter_CountGDObjectClassGDObjectFactory).jinit_Count_3(width, height, name);
        }
}

//Generic GDObject
@global export class BombTextNUM extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.BombTextNUM";
    }
    jouter_BombTextNUM: GD0GDObjectsFactory | null = null;
    jwithOuter_BombTextNUM(outer: GD0GDObjectsFactory | null): BombTextNUM {
        this.jouter_BombTextNUM = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_BombTextNUM(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_BombTextNUM_3(width: i32, height: i32, name: string | null): BombTextNUM {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_BombTextNUM(); if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class BombTextNUMGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.BombTextNUMGDObjectClassGDObjectFactory";
    }
    jouter_BombTextNUMGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_BombTextNUMGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): BombTextNUMGDObjectClassGDObjectFactory {
        this.jouter_BombTextNUMGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_BombTextNUMGDObjectClassGDObjectFactory_0(): BombTextNUMGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new BombTextNUM().jwithOuter_BombTextNUM(this.jouter_BombTextNUMGDObjectClassGDObjectFactory).jinit_BombTextNUM_3(width, height, name);
        }
}

//Generic GDObject
@global export class Base extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Base";
    }
    jouter_Base: GD0GDObjectsFactory | null = null;
    jwithOuter_Base(outer: GD0GDObjectsFactory | null): Base {
        this.jouter_Base = outer;
        return this;
    }
    globals: GD0SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Base(): void {
        this.globals = GD0SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Base_3(width: i32, height: i32, name: string | null): Base {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD0SpecialAnimationGlobals | null&gt;(GD0SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Base(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class BaseGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.BaseGDObjectClassGDObjectFactory";
    }
    jouter_BaseGDObjectClassGDObjectFactory: GD0GDObjectsFactory | null = null;
    jwithOuter_BaseGDObjectClassGDObjectFactory(outer: GD0GDObjectsFactory | null): BaseGDObjectClassGDObjectFactory {
        this.jouter_BaseGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_BaseGDObjectClassGDObjectFactory_0(): BaseGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Base().jwithOuter_Base(this.jouter_BaseGDObjectClassGDObjectFactory).jinit_Base_3(width, height, name);
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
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
// import org.allbinary.game.layer.SoftJoystickInterface
// import org.allbinary.game.layer.SWTUtil
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.logic.NullUtil

//LayoutGDObjects name=Title
@global export class GD1GDObjectsFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1GDObjectsFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1GDObjectsFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1GDObjectsFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1GDObjectsFactory.jclinitDone = true;
        GD1GDObjectsFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1GDObjectsFactory.jclinit();
        return GD1GDObjectsFactory.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1GDObjectsFactory.jclinit();
        GD1GDObjectsFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1GDObjectsFactory.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    pointFactory: PointFactory | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    gdBehaviorUtil: GDBehaviorUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    BackgroundGDObjectFactory: GDObjectFactory | null = null;
    TitleGDObjectFactory: GDObjectFactory | null = null;
    Instruction1GDObjectFactory: GDObjectFactory | null = null;
    Instruction2GDObjectFactory: GDObjectFactory | null = null;
    Instruction1bGDObjectFactory: GDObjectFactory | null = null;

    jfields_GD1GDObjectsFactory(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.gdBehaviorUtil = GDBehaviorUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.BackgroundGDObjectFactory = new BackgroundGDObjectClassGDObjectFactory().jwithOuter_BackgroundGDObjectClassGDObjectFactory(this).jinit_BackgroundGDObjectClassGDObjectFactory_0();
    this.TitleGDObjectFactory = new TitleGDObjectClassGDObjectFactory().jwithOuter_TitleGDObjectClassGDObjectFactory(this).jinit_TitleGDObjectClassGDObjectFactory_0();
    this.Instruction1GDObjectFactory = new Instruction1GDObjectClassGDObjectFactory().jwithOuter_Instruction1GDObjectClassGDObjectFactory(this).jinit_Instruction1GDObjectClassGDObjectFactory_0();
    this.Instruction2GDObjectFactory = new Instruction2GDObjectClassGDObjectFactory().jwithOuter_Instruction2GDObjectClassGDObjectFactory(this).jinit_Instruction2GDObjectClassGDObjectFactory_0();
    this.Instruction1bGDObjectFactory = new Instruction1bGDObjectClassGDObjectFactory().jwithOuter_Instruction1bGDObjectClassGDObjectFactory(this).jinit_Instruction1bGDObjectClassGDObjectFactory_0();
    }
    

    static getInstanceOrCreate(): GD1GDObjectsFactory | null {
        if (JThrowable.pending !== null) return null;
        if (GD1GDObjectsFactory.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1GDObjectsFactory().jinit_GD1GDObjectsFactory_0(); if (JThrowable.pending !== null) return null; GD1GDObjectsFactory.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1GDObjectsFactory | null&gt;(GD1GDObjectsFactory.instance);
    }
    

    static getInstance(): GD1GDObjectsFactory | null {
        return changetype&lt;GD1GDObjectsFactory | null&gt;(GD1GDObjectsFactory.instance);
    }
    

    jinit_GD1GDObjectsFactory_0(): GD1GDObjectsFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1GDObjectsFactory();
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
}

//ObjectsGroups - GDObject
@global export class Enemy extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Enemy";
    }
    jouter_Enemy: GD1GDObjectsFactory | null = null;
    jwithOuter_Enemy(outer: GD1GDObjectsFactory | null): Enemy {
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

//Generic GDObject
@global export class Background extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Background";
    }
    jouter_Background: GD1GDObjectsFactory | null = null;
    jwithOuter_Background(outer: GD1GDObjectsFactory | null): Background {
        this.jouter_Background = outer;
        return this;
    }
    globals: GD1SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;
    ANIMATION_NAMES: StaticArray&lt;string | null&gt; | null = null;

    jfields_Background(): void {
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
        this.ANIMATION_NAMES = StaticArray.fromArray&lt;string | null&gt;([]);
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Background_3(width: i32, height: i32, name: string | null): Background {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp&lt;GD1SpecialAnimationGlobals | null&gt;(GD1SpecialAnimationGlobals.getInstance()).SPRITE);
            this.jfields_Background(); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        getAnimationFromIndex(index: i32): string | null {
            return this.stringUtil!.EMPTY_STRING;
        }
        

        getAnimation(animationName: string | null): string | null {
            if (JThrowable.pending !== null) return null;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (this.tsUtil!.compareTo(JArrays.get(this.ANIMATION_NAMES, index), animationName) == 0) { if (JThrowable.pending !== null) return null;
                    return JArrays.get(this.ANIMATION_NAMES, index);
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1(animationName)); return null; }
            return null;
        }
        

        setAnimation(animationName: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let size: i32 = this.ANIMATION_NAMES!.length;
            for (let index: i32 = 0; index &lt; size; index++) {
                if (JArrays.get(this.ANIMATION_NAMES, index) == animationName) { if (JThrowable.pending !== null) return false;
                    if (this.animation != index) {
                        this.animation = index;
                        return true;
                    } else if (this.ANIMATION_NAMES!.length == 1) {
                        return true;
                    } else {
                        return false;
                    }
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
}

@global export class BackgroundGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.BackgroundGDObjectClassGDObjectFactory";
    }
    jouter_BackgroundGDObjectClassGDObjectFactory: GD1GDObjectsFactory | null = null;
    jwithOuter_BackgroundGDObjectClassGDObjectFactory(outer: GD1GDObjectsFactory | null): BackgroundGDObjectClassGDObjectFactory {
        this.jouter_BackgroundGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_BackgroundGDObjectClassGDObjectFactory_0(): BackgroundGDObjectClassGDObjectFactory {
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Background().jwithOuter_Background(this.jouter_BackgroundGDObjectClassGDObjectFactory).jinit_Background_3(width, height, name);
        }
}

//Generic GDObject
@global export class Title extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Title";
    }
    jouter_Title: GD1GDObjectsFactory | null = null;
    jwithOuter_Title(outer: GD1GDObjectsFactory | null): Title {
        this.jouter_Title = outer;
        return this;
    }
    globals: GD1SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_Title(): void {
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Title_3(width: i32, height: i32, name: string | null): Title {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_Title(); if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class TitleGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.TitleGDObjectClassGDObjectFactory";
    }
    jouter_TitleGDObjectClassGDObjectFactory: GD1GDObjectsFactory | null = null;
    jwithOuter_TitleGDObjectClassGDObjectFactory(outer: GD1GDObjectsFactory | null): TitleGDObjectClassGDObjectFactory {
        this.jouter_TitleGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_TitleGDObjectClassGDObjectFactory_0(): TitleGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Title().jwithOuter_Title(this.jouter_TitleGDObjectClassGDObjectFactory).jinit_Title_3(width, height, name);
        }
}

//Generic GDObject
@global export class Instruction1 extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Instruction1";
    }
    jouter_Instruction1: GD1GDObjectsFactory | null = null;
    jwithOuter_Instruction1(outer: GD1GDObjectsFactory | null): Instruction1 {
        this.jouter_Instruction1 = outer;
        return this;
    }
    globals: GD1SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_Instruction1(): void {
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Instruction1_3(width: i32, height: i32, name: string | null): Instruction1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_Instruction1(); if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class Instruction1GDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.Instruction1GDObjectClassGDObjectFactory";
    }
    jouter_Instruction1GDObjectClassGDObjectFactory: GD1GDObjectsFactory | null = null;
    jwithOuter_Instruction1GDObjectClassGDObjectFactory(outer: GD1GDObjectsFactory | null): Instruction1GDObjectClassGDObjectFactory {
        this.jouter_Instruction1GDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_Instruction1GDObjectClassGDObjectFactory_0(): Instruction1GDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Instruction1().jwithOuter_Instruction1(this.jouter_Instruction1GDObjectClassGDObjectFactory).jinit_Instruction1_3(width, height, name);
        }
}

//Generic GDObject
@global export class Instruction2 extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Instruction2";
    }
    jouter_Instruction2: GD1GDObjectsFactory | null = null;
    jwithOuter_Instruction2(outer: GD1GDObjectsFactory | null): Instruction2 {
        this.jouter_Instruction2 = outer;
        return this;
    }
    globals: GD1SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_Instruction2(): void {
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Instruction2_3(width: i32, height: i32, name: string | null): Instruction2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_Instruction2(); if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class Instruction2GDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.Instruction2GDObjectClassGDObjectFactory";
    }
    jouter_Instruction2GDObjectClassGDObjectFactory: GD1GDObjectsFactory | null = null;
    jwithOuter_Instruction2GDObjectClassGDObjectFactory(outer: GD1GDObjectsFactory | null): Instruction2GDObjectClassGDObjectFactory {
        this.jouter_Instruction2GDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_Instruction2GDObjectClassGDObjectFactory_0(): Instruction2GDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Instruction2().jwithOuter_Instruction2(this.jouter_Instruction2GDObjectClassGDObjectFactory).jinit_Instruction2_3(width, height, name);
        }
}

//Generic GDObject
@global export class Instruction1b extends GDObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Instruction1b";
    }
    jouter_Instruction1b: GD1GDObjectsFactory | null = null;
    jwithOuter_Instruction1b(outer: GD1GDObjectsFactory | null): Instruction1b {
        this.jouter_Instruction1b = outer;
        return this;
    }
    globals: GD1SpecialAnimationGlobals | null = null;
    stringUtil: StringUtil | null = null;
    tsUtil: TsUtil | null = null;

    jfields_Instruction1b(): void {
        this.globals = GD1SpecialAnimationGlobals.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.tsUtil = TsUtil.getInstance();
    }
        

        reset(): void {
            if (JThrowable.pending !== null) return;
            this.initialVariables!.reset(); if (JThrowable.pending !== null) return;
        }
        

        jinit_Instruction1b_3(width: i32, height: i32, name: string | null): Instruction1b {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDObject_4(width, height, name, jnp(StringUtil.getInstance()).EMPTY_STRING);
            this.jfields_Instruction1b(); if (JThrowable.pending !== null) return this;
            return this;
        }
}

@global export class Instruction1bGDObjectClassGDObjectFactory extends GDObjectFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.Instruction1bGDObjectClassGDObjectFactory";
    }
    jouter_Instruction1bGDObjectClassGDObjectFactory: GD1GDObjectsFactory | null = null;
    jwithOuter_Instruction1bGDObjectClassGDObjectFactory(outer: GD1GDObjectsFactory | null): Instruction1bGDObjectClassGDObjectFactory {
        this.jouter_Instruction1bGDObjectClassGDObjectFactory = outer;
        return this;
    }

    jinit_Instruction1bGDObjectClassGDObjectFactory_0(): Instruction1bGDObjectClassGDObjectFactory {
        super.jinit_GDObjectFactory_0();
        return this;
    }
        

        get(width: i32, height: i32, name: string | null): GDObject | null {
            if (JThrowable.pending !== null) return null;
            return new Instruction1b().jwithOuter_Instruction1b(this.jouter_Instruction1bGDObjectClassGDObjectFactory).jinit_Instruction1b_3(width, height, name);
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
