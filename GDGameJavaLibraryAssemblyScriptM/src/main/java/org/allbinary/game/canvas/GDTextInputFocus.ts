// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.game.layer.GDGameLayer

// Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. 
@global export class GDTextInputFocus extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDTextInputFocus";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDTextInputFocus.jclinitDone) return;
        const jsaved = JThrowable.take(); GDTextInputFocus.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDTextInputFocus.jclinitDone = true;
        GDTextInputFocus.jclinit_service(); if (JThrowable.pending !== null) return;
    }
    static readonly KEY_NONE: i32 = 0;
    static readonly KEY_BACKSPACE: i32 = 1;
    static readonly KEY_DELETE: i32 = 2;
    static readonly KEY_LEFT: i32 = 3;
    static readonly KEY_RIGHT: i32 = 4;
    static readonly KEY_HOME: i32 = 5;
    static readonly KEY_END: i32 = 6;
    static readonly KEY_ENTER: i32 = 7;
    static readonly KEY_ESCAPE: i32 = 8;
    @lazy static jv_service: GDTextInputFocus | null = null;
    static get service(): GDTextInputFocus | null {
        GDTextInputFocus.jclinit();
        return GDTextInputFocus.jv_service;
    }
    static set service(value: GDTextInputFocus | null) {
        GDTextInputFocus.jclinit();
        GDTextInputFocus.jv_service = value;
    }
    static jclinit_service(): void {
        GDTextInputFocus.jv_service = new GDTextInputFocus().jinit_GDTextInputFocus_0();
    }

    jinit_GDTextInputFocus_0(): GDTextInputFocus {
        super.jinit_JObject_0();
        return this;
    }
    

    static install(service: GDTextInputFocus | null): void {
        if (JThrowable.pending !== null) return;
        GDTextInputFocus.service = service;
    }
    

    static getInstance(): GDTextInputFocus | null {
        return GDTextInputFocus.service;
    }
    

    focus(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        jnp<GDAnimationBehaviorBase | null>(jnp<GDTwodBehavior | null>(layer!.getDimensionalBehavior()).getAnimationBehavior()).setFocus(true); if (JThrowable.pending !== null) return;
    }
    

    click(layer: GDGameLayer | null, inside: bool): void {
        if (JThrowable.pending !== null) return;
        jnp<GDAnimationBehaviorBase | null>(jnp<GDTwodBehavior | null>(layer!.getDimensionalBehavior()).getAnimationBehavior()).setFocus(inside); if (JThrowable.pending !== null) return;
    }
    

    submissions(layer: GDGameLayer | null): i32 {
        return 0;
    }
    

    press(layer: GDGameLayer | null, x: i32): void {
    }
    

    key(key: i32, character: u16, isShift: bool, isControl: bool): bool {
        return false;
    }
    

    copy(isCut: bool): string | null {
        return "";
    }
    

    paste(text: string | null): bool {
        return false;
    }
}

