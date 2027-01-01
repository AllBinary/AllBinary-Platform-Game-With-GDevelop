// Generated Code Do Not Modify
// package org.allbinary.game.layout

@global export class GDPointer extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDPointer";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDPointer.jclinitDone) return;
        const jsaved = JThrowable.take(); GDPointer.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDPointer.jclinitDone = true;
        GDPointer.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDPointer | null = null;
    static get instance(): GDPointer | null {
        GDPointer.jclinit();
        return GDPointer.jv_instance;
    }
    static set instance(value: GDPointer | null) {
        GDPointer.jclinit();
        GDPointer.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDPointer.jv_instance = new GDPointer().jinit_GDPointer_0();
    }
    visible: bool = false;
    latestButton_f: i32 = 0;
    rightPresses_f: i32 = 0;

    jfields_GDPointer(): void {
    this.visible = true;
    this.latestButton_f = 1;
    this.rightPresses_f = 0;
    }

    jinit_GDPointer_0(): GDPointer {
        super.jinit_JObject_0();
        this.jfields_GDPointer();
        return this;
    }
    

    watchButtons(): void {
    }
    

    recordButton(button: i32): void {
        if (JThrowable.pending !== null) return;
        if (button == 3) {
            this.rightPresses_f = this.rightPresses_f + 1;
        }
        this.latestButton_f = button;
    }
    

    rightPresses(): i32 {
        return this.rightPresses_f;
    }
    

    latestButton(): i32 {
        return this.latestButton_f;
    }
    

    static getInstance(): GDPointer | null {
        return GDPointer.instance;
    }
    

    static install(pointer: GDPointer | null): void {
        if (JThrowable.pending !== null) return;
        GDPointer.instance = pointer;
    }
    

    setVisible(show: bool): void {
        if (JThrowable.pending !== null) return;
        if (this.visible != show) {
            this.visible = show;
            this.updateCursor(show); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    updateCursor(show: bool): void {
    }
}

