/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.licensing
// import org.allbinary.string.CommonSeps
// import org.allbinary.game.canvas.GDGameSoftwareInfo

@global export class GDGamePCClientInformation extends AbeClientInformation {

    jclassName(): string {
        return "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGamePCClientInformation.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGamePCClientInformation.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGamePCClientInformation.jclinitDone = true;
        GDGamePCClientInformation.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGamePCClientInformation | null = null;
    static get instance(): GDGamePCClientInformation | null {
        GDGamePCClientInformation.jclinit();
        return GDGamePCClientInformation.jv_instance;
    }
    static set instance(value: GDGamePCClientInformation | null) {
        GDGamePCClientInformation.jclinit();
        GDGamePCClientInformation.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGamePCClientInformation.jv_instance = new GDGamePCClientInformation().jinit_GDGamePCClientInformation_0();
    }
    @lazy static readonly PC_DESC: string | null = "PC";
    

    jinit_GDGamePCClientInformation_0(): GDGamePCClientInformation {
        if (JThrowable.pending !== null) return this;
        super.jinit_AbeClientInformation_4(jstr(jnp(GDGameSoftwareInfo.getInstance()).getName()) + jstr(GDGamePCClientInformation.PC_DESC), jnp(GDGameSoftwareInfo.getInstance()).getVersion(), jstr(jstr(jstr(jnp(GDGameSoftwareInfo.getInstance()).getName()) + jstr(GDGamePCClientInformation.PC_DESC)) + jstr(jnp(CommonSeps.getInstance()).SPACE)) + jstr(jnp(GDGameSoftwareInfo.getInstance()).getVersion()), jnp(GDGameSoftwareInfo.getInstance()).toShortString()); if (JThrowable.pending !== null) return this;
        return this;
    }
}

