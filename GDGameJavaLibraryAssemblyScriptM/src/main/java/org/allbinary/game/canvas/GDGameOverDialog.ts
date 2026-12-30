// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer

// Score and retry controls for the GameOverDialog extension. 
@global export class GDGameOverDialog extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameOverDialog";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameOverDialog.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameOverDialog.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameOverDialog.jclinitDone = true;
        GDGameOverDialog.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDGameOverDialog | null = null;
    static get EMPTY(): GDGameOverDialog | null {
        GDGameOverDialog.jclinit();
        return GDGameOverDialog.jv_EMPTY;
    }
    static set EMPTY(value: GDGameOverDialog | null) {
        GDGameOverDialog.jclinit();
        GDGameOverDialog.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDGameOverDialog.jv_EMPTY = new GDGameOverDialog().jinit_GDGameOverDialog_5("", "", "", 0, new StaticArray<i32>(0));
    }
    header: string | null = null;
    highScore: string | null = null;
    retry: string | null = null;
    maximum: i32 = 0;
    bounds: StaticArray<i32> | null = null;
    ready: bool = false;
    scoreLabel: string | null = null;
    challenge: string | null = null;

    jfields_GDGameOverDialog(): void {
    
    
    
    
    
    this.ready = false;
    this.scoreLabel = "";
    this.challenge = "";
    }
    

    jinit_GDGameOverDialog_5(header: string | null, highScore: string | null, retry: string | null, maximum: i32, bounds: StaticArray<i32> | null): GDGameOverDialog {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameOverDialog();
        this.header = header;
        this.highScore = highScore;
        this.retry = retry;
        this.maximum = maximum;
        this.bounds = bounds;
        return this;
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.ready = false;
    }
    

    setScore(score: i32): void {
        if (JThrowable.pending !== null) return;
        this.scoreLabel = jstr(jstr("You got ") + jstr(score)) + jstr(" points!");
        this.challenge = (score < this.maximum ? jstr(jstr("Can you get ") + jstr(this.maximum)) + jstr(" points?") : this.highScore);
        this.ready = true;
    }
    

    retryClicked(state: GDInstructionState | null, layer: GDGameLayer | null): bool {
        if (JThrowable.pending !== null) return false;
        return this.ready && layer!.isVisible() && state!.titleHit(layer, this.bounds) == 0;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (!this.ready || width <= 0 || height <= 0 || JArrays.get(this.bounds, 0) <= 0 || JArrays.get(this.bounds, 1) <= 0) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let font: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        let color: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        { do {
            let center: i32 = x + width / 2; if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(graphics, x, y, width, height, 0x20213b); if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(12, height / 11))); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.header, center, y + height / 4); if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont_3(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(10, height / 16))); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.scoreLabel, center, y + height * 2 / 5); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.challenge, center, y + height * 3 / 5); if (JThrowable.pending !== null) break;
            let left: i32 = x + jidiv(<i32>(JArrays.get(this.bounds, 2) * width), <i32>(JArrays.get(this.bounds, 0))); if (JThrowable.pending !== null) break;
            let top: i32 = y + jidiv(<i32>(JArrays.get(this.bounds, 3) * height), <i32>(JArrays.get(this.bounds, 1))); if (JThrowable.pending !== null) break;
            let w: i32 = jidiv(<i32>(JArrays.get(this.bounds, 4) * width), <i32>(JArrays.get(this.bounds, 0))); if (JThrowable.pending !== null) break;
            let h: i32 = jidiv(<i32>(JArrays.get(this.bounds, 5) * height), <i32>(JArrays.get(this.bounds, 1))); if (JThrowable.pending !== null) break;
            GDSettingsDialog.box(graphics, left, top, w, h, 0x783ac2); if (JThrowable.pending !== null) break;
            GDSettingsDialog.center(graphics, this.retry, left + w / 2, top + h / 2); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N81774 = JThrowable.take();
            graphics!.setFont(font); if (JThrowable.pending !== null) return;
            graphics!.setColor(color); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N81774;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

