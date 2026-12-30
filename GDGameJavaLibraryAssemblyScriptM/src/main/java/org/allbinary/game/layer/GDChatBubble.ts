// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics

// Screen-space speech bubble with a multiline label and optional name tag. 
@global export class GDChatBubble extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDChatBubble";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDChatBubble.jclinitDone) return;
        const jsaved = JThrowable.take(); GDChatBubble.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDChatBubble.jclinitDone = true;
        GDChatBubble.jclinit_NONE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: GDChatBubble | null = null;
    static get NONE(): GDChatBubble | null {
        GDChatBubble.jclinit();
        return GDChatBubble.jv_NONE;
    }
    static set NONE(value: GDChatBubble | null) {
        GDChatBubble.jclinit();
        GDChatBubble.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDChatBubble.jv_NONE = new GDChatBubble().jinit_GDChatBubble_2("255;255;255", "");
    }
    background: i32 = 0;
    tag: i32 = 0;
    message: string | null = null;
    title: string | null = null;
    lines: StaticArray<string | null> | null = null;
    x: i32 = 0;
    y: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    style: GDRichText | null = null;
    nameStyle: GDRichText | null = null;
    nameLayers: StaticArray<GDGameLayer | null> | null = null;
    pixels: StaticArray<i32> | null = null;
    heading: StaticArray<i32> | null = null;

    jfields_GDChatBubble(): void {
    
    
    this.message = "";
    this.title = "";
    this.lines = new StaticArray<string | null>(0);
    this.x = 0;
    this.y = 0;
    this.width = 0;
    this.height = 0;
    this.style = new GDRichText().jinit_GDRichText_0();
    this.nameStyle = new GDRichText().jinit_GDRichText_0();
    this.nameLayers = new StaticArray<GDGameLayer | null>(0);
    this.pixels = new StaticArray<i32>(0);
    this.heading = new StaticArray<i32>(0);
    }
    

    jinit_GDChatBubble_2(background: string | null, tag: string | null): GDChatBubble {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDChatBubble();
        { const jt = GDRichText.rgb(background); if (JThrowable.pending !== null) return this; this.background = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = (JString.isEmpty0(tag) ? this.background : GDRichText.rgb(tag)); if (JThrowable.pending !== null) return this; this.tag = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    update(x: i32, y: i32, message: string | null, title: string | null): void {
        if (JThrowable.pending !== null) return;
        this.x = x;
        this.y = y;
        this.title = title;
        if (!JString.equals1(this.message, message)) { if (JThrowable.pending !== null) return;
            this.message = message;
            { const jt = JString.split2(message, "\n", -1); if (JThrowable.pending !== null) return; this.lines = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    nameLayer(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.nameLayers!.length == 0 || JArrays.get(this.nameLayers, 0) != layer) { if (JThrowable.pending !== null) return;
            this.nameLayers = StaticArray.fromArray<GDGameLayer | null>([layer]);
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        this.style!.size = (this.lines!.length > 4 ? 16 : 20);
        this.style!.color = 0;
        let w: i32 = JMath.max(100, layer!.gdObject!.width + 48); if (JThrowable.pending !== null) return;
        let h: i32 = JMath.max(60, layer!.gdObject!.height + 36); if (JThrowable.pending !== null) return;
        let px: i32 = this.x - 32;
        let py: i32 = this.y - 24 - h;
        if (w != this.width || h != this.height) {
            this.width = w;
            this.height = h;
            this.pixels = new StaticArray<i32>(w * (h + 24));
            for (let row: i32 = 0; row < h + 24; row++) {
                let radius: i32 = JMath.max(0, 10 - JMath.min(row, h - 1 - row)); if (JThrowable.pending !== null) return;
                let inset: i32 = (row < h ? 10 - JMath.toInt(JMath.sqrt(100 - radius * radius)) : 0); if (JThrowable.pending !== null) return;
                let start: i32 = (row < h ? inset : 32);
                let end: i32 = (row < h ? w - inset : 32 + h + 24 - row);
                for (let col: i32 = start; col < end; col++) {
                    JArrays.put(this.pixels, row * w + col, (<i32><u32>0xff000000) | this.background); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, w, px, py, w, h + 24, true); if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(this.title)) { if (JThrowable.pending !== null) return;
            let labelWidth: i32 = 15 + JString.length0(this.title) * 10; if (JThrowable.pending !== null) return;
            if (this.heading!.length != labelWidth * 24) {
                this.heading = new StaticArray<i32>(labelWidth * 24);
                for (let i: i32 = 0; i < this.heading!.length; i++) {
                    JArrays.put(this.heading, i, (<i32><u32>0xff000000) | this.tag); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            graphics!.drawRGB(this.heading, 0, labelWidth, px - 3, py - 15, labelWidth, 24, true); if (JThrowable.pending !== null) return;
            if (this.nameLayers!.length != 0) {
                this.nameStyle!.size = 15;
                this.nameStyle!.color = 0xffffff;
                this.nameStyle!.paint(graphics, JArrays.get(this.nameLayers, 0), px + 4, py - 12); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!this.style!.paint(graphics, layer, px + 24, py + 18)) { if (JThrowable.pending !== null) return;
            this.fallback(graphics); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    fallback(graphics: Graphics | null): void {
        if (JThrowable.pending !== null) return;
        let font: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        let row: i32 = font!.getHeight(); if (JThrowable.pending !== null) return;
        let longest: i32 = font!.stringWidth(this.title); if (JThrowable.pending !== null) return;
        const jiterable_1 = this.lines;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let line: string | null = jiterable_1![jindex_1];
            { const jt = JMath.max(longest, font!.stringWidth(line)); if (JThrowable.pending !== null) return; longest = jt; }; if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        let left: i32 = this.x - 32;
        let top: i32 = this.y - 24 - this.height;
        let previous: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        graphics!.setColor(this.background); if (JThrowable.pending !== null) return;
        graphics!.fillRoundRect(left, top, longest + 48, row * this.lines!.length + 36, 20, 20); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < 25; index++) {
            graphics!.drawLine(this.x, this.y - index, this.x + index, this.y - index); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.setColor(0); if (JThrowable.pending !== null) return;
        for (let index: i32 = 0; index < this.lines!.length; index++) {
            graphics!.drawString(JArrays.get(this.lines, index), left + 24, top + 18 + index * row, Graphics.LEFT | Graphics.TOP); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!JString.isEmpty0(this.title)) { if (JThrowable.pending !== null) return;
            graphics!.setColor(this.tag); if (JThrowable.pending !== null) return;
            graphics!.fillRoundRect(left - 3, top - row / 2, font!.stringWidth(this.title) + 16, row + 6, 10, 10); if (JThrowable.pending !== null) return;
            graphics!.setColor(0xffffff); if (JThrowable.pending !== null) return;
            graphics!.drawString(this.title, left + 4, top - row / 2 + 3, Graphics.LEFT | Graphics.TOP); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.setColor(previous); if (JThrowable.pending !== null) return;
    }
}

