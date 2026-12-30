/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import org.allbinary.game.layer.waypoint.FlagGameResources
// import org.allbinary.logic.NullUtil

@global export class GDFlagResources extends FlagGameResources {

    jclassName(): string {
        return "org.allbinary.game.layer.GDFlagResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDFlagResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GDFlagResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDFlagResources.jclinitDone = true;
        GDFlagResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GDFlagResources.jclinit();
        return GDFlagResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GDFlagResources.jclinit();
        GDFlagResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDFlagResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    

    static getInstance(): FlagGameResources | null {
        if (JThrowable.pending !== null) return null;
        if (GDFlagResources.instance == changetype<Object | null>(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GDFlagResources().jinit_GDFlagResources_0(); if (JThrowable.pending !== null) return null; GDFlagResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype<GDFlagResources | null>(GDFlagResources.instance);
    }
    

    jinit_GDFlagResources_0(): GDFlagResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_FlagGameResources_0();
        let ROOT: string | null = "/gd_flag";
        let SMALL: string | null = "_64_by_64.png";
        let MEDIUM: string | null = SMALL;
        let SIZE_FOUR: string | null = SMALL;
        let SIZE_FIVE: string | null = SMALL;
        let SIZE_SIX: string | null = SMALL;
        let SIZE: StaticArray<string | null> | null = StaticArray.fromArray<string | null>([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]);
        super.init(ROOT, SIZE); if (JThrowable.pending !== null) return this;
        this.NAME = "Player Waypoint";
        return this;
    }
}

