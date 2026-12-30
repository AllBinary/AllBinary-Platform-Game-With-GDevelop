// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics

// Text properties used by BBText and label-effect events. 
@global export class GDRichText extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDRichText";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRichText.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRichText.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRichText.jclinitDone = true;
        GDRichText.jclinit_NONE(); if (JThrowable.pending !== null) return;
        GDRichText.jclinit_renderer(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: GDRichText | null = null;
    static get NONE(): GDRichText | null {
        GDRichText.jclinit();
        return GDRichText.jv_NONE;
    }
    static set NONE(value: GDRichText | null) {
        GDRichText.jclinit();
        GDRichText.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDRichText.jv_NONE = new GDRichText().jinit_GDRichText_0();
    }
    @lazy static jv_renderer: Renderer | null = null;
    static get renderer(): Renderer | null {
        GDRichText.jclinit();
        return GDRichText.jv_renderer;
    }
    static set renderer(value: Renderer | null) {
        GDRichText.jclinit();
        GDRichText.jv_renderer = value;
    }
    static jclinit_renderer(): void {
        GDRichText.jv_renderer = new Renderer().jinit_Renderer_0();
    }
    markup: bool = false;
    family: string | null = null;
    align: string | null = null;
    size: i32 = 0;
    fontScale: f64 = 0.0;
    fontPixels: f64 = 0.0;
    naturalWrap: f64 = 0.0;
    wrap: i32 = 0;
    color: i32 = 0;
    outline: i32 = 0;
    outlineWidth: i32 = 0;
    shadow: bool = false;
    shadowColor: i32 = 0;
    distance: i32 = 0;
    direction: f64 = 0.0;
    drawnLines: i32 = 0;
    drawnStyles: i32 = 0;

    jfields_GDRichText(): void {
    this.markup = false;
    this.family = "Arial";
    this.align = "left";
    this.size = 24;
    this.fontScale = 1.0;
    this.fontPixels = 24.0;
    this.naturalWrap = 0.0;
    this.wrap = 0;
    this.color = 0xffffff;
    this.outline = 0;
    this.outlineWidth = 0;
    this.shadow = false;
    this.shadowColor = 0;
    this.distance = 0;
    this.direction = 0.0;
    this.drawnLines = 0;
    this.drawnStyles = 0;
    }

    jinit_GDRichText_0(): GDRichText {
        super.jinit_JObject_0();
        this.jfields_GDRichText();
        return this;
    }
    

    static install(renderer: Renderer | null): void {
        if (JThrowable.pending !== null) return;
        GDRichText.renderer = renderer;
    }
    

    refreshDimensions(): void {
        if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, (<i32>(JMath.round(this.fontPixels * this.fontScale)))); if (JThrowable.pending !== null) return; this.size = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(0, (<i32>(JMath.round(this.naturalWrap * this.fontScale)))); if (JThrowable.pending !== null) return; this.wrap = jt; }; if (JThrowable.pending !== null) return;
    }
    

    configure(font: string | null, alignment: string | null, fontSize: i32, color: i32, width: i32): void {
        if (JThrowable.pending !== null) return;
        this.markup = true;
        this.family = font;
        this.align = alignment;
        this.size = fontSize;
        this.fontPixels = (<f64>(fontSize));
        this.naturalWrap = (<f64>(width));
        this.color = color;
        this.wrap = width;
    }
    

    configureOutlined(alignment: string | null, fontSize: i32, color: i32, width: i32, strokeColor: string | null, strokeWidth: i32): void {
        if (JThrowable.pending !== null) return;
        this.configure(this.family, alignment, fontSize, color, width); if (JThrowable.pending !== null) return;
        this.markup = false;
        { const jt = GDRichText.rgb(strokeColor); if (JThrowable.pending !== null) return; this.outline = jt; }; if (JThrowable.pending !== null) return;
        this.outlineWidth = strokeWidth;
    }
    

    static rgb(value: string | null): i32 {
        if (JThrowable.pending !== null) return 0;
        if (JString.startsWith1(value, "#")) { if (JThrowable.pending !== null) return 0;
            return JInteger.parseInt2(JString.substring1(value, 1), 16);
        } if (JThrowable.pending !== null) return 0;
        let first: i32 = JString.indexOf1(value, (<u16>0x3B)); if (JThrowable.pending !== null) return 0;
        let last: i32 = JString.lastIndexOf1(value, (<u16>0x3B)); if (JThrowable.pending !== null) return 0;
        if (first <= 0 || first == last) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1(value)); return 0; }
        } if (JThrowable.pending !== null) return 0;
        return (JInteger.parseInt1(JString.substring2(value, 0, first)) << 16) | (JInteger.parseInt1(JString.substring2(value, first + 1, last)) << 8) | JInteger.parseInt1(JString.substring1(value, last + 1));
    }
    

    paint(graphics: Graphics | null, layer: GDGameLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        return GDRichText.renderer!.paint(this, graphics, layer, x, y);
    }
}

@global export class Renderer extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Renderer";
    }

    jinit_Renderer_0(): Renderer {
        super.jinit_JObject_0();
        return this;
    }
        

        paint(style: GDRichText | null, graphics: Graphics | null, layer: GDGameLayer | null, x: i32, y: i32): bool {
            return false;
        }
}

