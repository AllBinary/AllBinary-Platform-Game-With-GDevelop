// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import java.util.HashMap
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
@global export class GDBitmapText extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDBitmapText";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDBitmapText.jclinitDone) return;
        const jsaved = JThrowable.take(); GDBitmapText.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDBitmapText.jclinitDone = true;
        GDBitmapText.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDBitmapText | null = null;
    static get EMPTY(): GDBitmapText | null {
        GDBitmapText.jclinit();
        return GDBitmapText.jv_EMPTY;
    }
    static set EMPTY(value: GDBitmapText | null) {
        GDBitmapText.jclinit();
        GDBitmapText.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDBitmapText.jv_EMPTY = new GDBitmapText().jinit_GDBitmapText_0();
    }
    glyphs: JHashMap | null = null;
    lineHeight: i32 = 0;
    wrap: i32 = 0;
    atlasWidth: i32 = 0;
    scale: f64 = 0.0;
    atlas: StaticArray<i32> | null = null;
    pixels: StaticArray<i32> | null = null;
    mask: StaticArray<i32> | null = null;
    width_f: i32 = 0;
    height_f: i32 = 0;
    tint_f: i32 = 0;
    text_f: string | null = null;
    recolor: bool = false;
    outlined: string | null = null;
    buttonThickness: i32 = 0;
    buttonColor: i32 = 0;
    buttonPixels: StaticArray<i32> | null = null;

    jfields_GDBitmapText(): void {
    this.glyphs = new JHashMap().jinit_JHashMap_0();
    
    
    
    
    this.atlas = new StaticArray<i32>(0);
    this.pixels = new StaticArray<i32>(0);
    this.mask = new StaticArray<i32>(0);
    this.width_f = 0;
    this.height_f = 0;
    
    this.text_f = "";
    this.recolor = true;
    this.outlined = "";
    this.buttonThickness = 0;
    this.buttonColor = 0;
    this.buttonPixels = new StaticArray<i32>(0);
    }
    

    buttonOutline(thickness: i32, color: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this == GDBitmapText.EMPTY) {
            return;
        }
        let edge: i32 = (thickness > 0 && !JString.isEmpty0(color) ? GDRichText.rgb(color) : 0); if (JThrowable.pending !== null) return;
        if (this.buttonThickness == thickness && this.buttonColor == edge) {
            return;
        }
        this.buttonThickness = thickness;
        this.buttonColor = edge;
        this.recolor = true;
    }
    

    jinit_GDBitmapText_0(): GDBitmapText {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDBitmapText();
        return this;
    }
    

    jinit_GDBitmapText_6(asset: string | null, metrics: string | null, scale: f64, wrap: i32, tint: i32, initial: string | null): GDBitmapText {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDBitmapText();
        let image: Image | null = GDWorldImage.load(asset); if (JThrowable.pending !== null) return this;
        { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; this.atlasWidth = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = new StaticArray<i32>(this.atlasWidth * image!.getHeight()); if (JThrowable.pending !== null) return this; this.atlas = jt; }; if (JThrowable.pending !== null) return this;
        image!.getRGB(this.atlas, 0, this.atlasWidth, 0, 0, this.atlasWidth, image!.getHeight()); if (JThrowable.pending !== null) return this;
        this.scale = scale;
        this.wrap = wrap;
        this.tint_f = tint;
        let fields: StaticArray<string | null> | null = JString.split1(metrics, ","); if (JThrowable.pending !== null) return this;
        { const jt = JInteger.parseInt1(JArrays.get(fields, 0)); if (JThrowable.pending !== null) return this; this.lineHeight = jt; }; if (JThrowable.pending !== null) return this;
        for (let i: i32 = 1; i + 7 < fields!.length; i += 8) {
            let glyph: StaticArray<i32> | null = new StaticArray<i32>(7);
            for (let k: i32 = 0; k < 7; k++) {
                JArrays.put(glyph, k, JInteger.parseInt1(JArrays.get(fields, i + k + 1))); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            this.glyphs!.put(JInteger.parseInt1(JArrays.get(fields, i)), glyph); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        let value: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return this;
        if (!JString.isEmpty0(initial)) { if (JThrowable.pending !== null) return this;
            const jiterable_1 = JString.split1(initial, ","); if (JThrowable.pending !== null) return this;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let code: string | null = changetype<string | null>(jiterator_1.next());
                value!.append1((<u16>(JInteger.parseInt1(code)))); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        this.setText(JObject.jtoString(value)); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    text(): string | null {
        return this.text_f;
    }
    

    tint(): i32 {
        return this.tint_f;
    }
    

    width(): i32 {
        return this.width_f;
    }
    

    height(): i32 {
        return this.height_f;
    }
    

    setTint(color: i32): void {
        if (JThrowable.pending !== null) return;
        if (this != GDBitmapText.EMPTY && this.tint_f != color) {
            this.tint_f = color;
            this.recolor = true;
        }
    }
    

    wordWidth(start: i32): i32 {
        if (JThrowable.pending !== null) return 0;
        let length: i32 = 0;
        for (let i: i32 = start; (i < JString.length0(this.text_f) && !JCharacter.isWhitespace(JString.charAt1(this.text_f, i))) && JThrowable.pending === null; i++) {
            let glyph: StaticArray<i32> | null = this.glyphs!.get(jbox((<i32>(JString.charAt1(this.text_f, i))))); if (JThrowable.pending !== null) return 0;
            if (glyph != null) {
                length += JArrays.get(glyph, 6); if (JThrowable.pending !== null) return 0;
            } if (JThrowable.pending !== null) return 0;
        } if (JThrowable.pending !== null) return 0;
        return length;
    }
    

    colorGlyphs(symbols: string | null, rgb: i32): void {
        if (JThrowable.pending !== null) return;
        this.outlined = ((rgb & 0xffffff) == 0xffffff ? symbols : "");
        for (let i: i32 = 0; (i < JString.length0(symbols)) && JThrowable.pending === null; i++) {
            let glyph: StaticArray<i32> | null = this.glyphs!.get(jbox((<i32>(JString.charAt1(symbols, i))))); if (JThrowable.pending !== null) return;
            if (glyph == null) {
                continue;
            }
            for (let y: i32 = 0; (y < +JArrays.get(glyph, 3)) && JThrowable.pending === null; y++) {
                let start: i32 = (JArrays.get(glyph, 1) + y) * this.atlasWidth + JArrays.get(glyph, 0); if (JThrowable.pending !== null) return;
                for (let x: i32 = 0; (x < +JArrays.get(glyph, 2)) && JThrowable.pending === null; x++) {
                    JArrays.put(this.atlas, start + x, (JArrays.get(this.atlas, start + x) & (<i32><u32>0xff000000)) | (rgb & 0xffffff)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    setText(value: string | null): void {
        if (JThrowable.pending !== null) return;
        if (this == GDBitmapText.EMPTY || JString.equals1(this.text_f, value)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.text_f = value;
        let maxWidth: i32 = 0;
        for (let pass: i32 = 0; pass < 2; pass++) {
            let x: i32 = 0;
            let y: i32 = 0;
            for (let i: i32 = 0; (i < JString.length0(value)) && JThrowable.pending === null; i++) {
                let letter: u16 = JString.charAt1(value, i); if (JThrowable.pending !== null) return;
                if (letter == (<u16>0x0A)) {
                    x = 0;
                    y += this.lineHeight;
                    continue;
                }
                let glyph: StaticArray<i32> | null = this.glyphs!.get(jbox((<i32>(letter)))); if (JThrowable.pending !== null) return;
                if (glyph == null) {
                    continue;
                }
                if (this.wrap > 0 && x > 0 && i > 0 && JCharacter.isWhitespace(JString.charAt1(value, i - 1)) && (<f64>((x + this.wordWidth(i)))) * this.scale > (<f64>(this.wrap))) { if (JThrowable.pending !== null) return;
                    x = 0;
                    y += this.lineHeight;
                } if (JThrowable.pending !== null) return;
                if (pass == 1) {
                    if (JString.indexOf1(this.outlined, letter) >= 0) { if (JThrowable.pending !== null) return;
                        this.outline(glyph, x + JArrays.get(glyph, 4), y + JArrays.get(glyph, 5)); if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                    this.drawGlyph(glyph, x + JArrays.get(glyph, 4), y + JArrays.get(glyph, 5)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                { const jt = JMath.max(maxWidth, x + JArrays.get(glyph, 4) + JArrays.get(glyph, 2)); if (JThrowable.pending !== null) return; maxWidth = jt; }; if (JThrowable.pending !== null) return;
                x += JArrays.get(glyph, 6); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (pass == 0) {
                { const jt = JMath.max(1, JMath.toInt(JMath.ceil((<f64>(maxWidth)) * this.scale))); if (JThrowable.pending !== null) return; this.width_f = jt; }; if (JThrowable.pending !== null) return;
                { const jt = JMath.max(1, JMath.toInt(JMath.ceil((<f64>((y + this.lineHeight))) * this.scale))); if (JThrowable.pending !== null) return; this.height_f = jt; }; if (JThrowable.pending !== null) return;
                this.mask = new StaticArray<i32>(this.width_f * this.height_f);
                this.pixels = new StaticArray<i32>(this.mask!.length);
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.recolor = true;
    }
    

    drawGlyph(glyph: StaticArray<i32> | null, dx: i32, dy: i32): void {
        if (JThrowable.pending !== null) return;
        let left: i32 = (<i32>(JMath.round((<f64>(dx)) * this.scale))); if (JThrowable.pending !== null) return;
        let top: i32 = (<i32>(JMath.round((<f64>(dy)) * this.scale))); if (JThrowable.pending !== null) return;
        for (let y: i32 = 0; ((<f64>(y)) < (<f64>((JArrays.get(glyph, 3)))) * this.scale && top + y < this.height_f) && JThrowable.pending === null; y++) {
            if (top + y < 0) {
                continue;
            }
            for (let x: i32 = 0; ((<f64>(x)) < (<f64>((JArrays.get(glyph, 2)))) * this.scale && left + x < this.width_f) && JThrowable.pending === null; x++) {
                if (left + x < 0) {
                    continue;
                }
                let pixel: i32 = JArrays.get(this.atlas, (JArrays.get(glyph, 1) + JMath.toInt(((<f64>(y)) / this.scale))) * this.atlasWidth + JArrays.get(glyph, 0) + JMath.toInt(((<f64>(x)) / this.scale))); if (JThrowable.pending !== null) return;
                if ((pixel >>> 24) != 0) {
                    JArrays.put(this.mask, (top + y) * this.width_f + left + x, pixel); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    outline(glyph: StaticArray<i32> | null, dx: i32, dy: i32): void {
        if (JThrowable.pending !== null) return;
        let left: i32 = JMath.toInt(((<f64>(dx)) * this.scale));
        let top: i32 = JMath.toInt(((<f64>(dy)) * this.scale));
        for (let y: i32 = 0; ((<f64>(y)) < (<f64>((JArrays.get(glyph, 3)))) * this.scale) && JThrowable.pending === null; y++) {
            for (let x: i32 = 0; ((<f64>(x)) < (<f64>((JArrays.get(glyph, 2)))) * this.scale) && JThrowable.pending === null; x++) {
                let pixel: i32 = JArrays.get(this.atlas, (JArrays.get(glyph, 1) + JMath.toInt(((<f64>(y)) / this.scale))) * this.atlasWidth + JArrays.get(glyph, 0) + JMath.toInt(((<f64>(x)) / this.scale))); if (JThrowable.pending !== null) return;
                if ((pixel >>> 24) < 128) {
                    continue;
                }
                for (let row: i32 = JMath.max(0, top + y - 1); (row <= JMath.min(this.height_f - 1, top + y + 1)) && JThrowable.pending === null; row++) {
                    for (let col: i32 = JMath.max(0, left + x - 1); (col <= JMath.min(this.width_f - 1, left + x + 1)) && JThrowable.pending === null; col++) {
                        let index: i32 = row * this.width_f + col;
                        if (JArrays.get(this.mask, index) == 0) { if (JThrowable.pending !== null) return;
                            JArrays.put(this.mask, index, (<i32><u32>0xff202020)); if (JThrowable.pending !== null) return;
                        } if (JThrowable.pending !== null) return;
                    } if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        if (this.pixels!.length == 0) {
            return;
        }
        if (this.recolor) {
            if (this.buttonThickness > 0 && this.buttonPixels!.length != this.mask!.length) {
                this.buttonPixels = new StaticArray<i32>(this.mask!.length);
            }
            for (let i: i32 = 0; i < this.mask!.length; i++) {
                let pixel: i32 = JArrays.get(this.mask, i); if (JThrowable.pending !== null) return;
                if (this.buttonThickness > 0) {
                    JArrays.put(this.buttonPixels, i, (pixel & (<i32><u32>0xff000000)) | (this.buttonColor & 0xffffff)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                let red: i32 = ((pixel >>> 16) & 255) * ((this.tint_f >>> 16) & 255) / 255; if (JThrowable.pending !== null) return;
                let green: i32 = ((pixel >>> 8) & 255) * ((this.tint_f >>> 8) & 255) / 255; if (JThrowable.pending !== null) return;
                let blue: i32 = (pixel & 255) * (this.tint_f & 255) / 255; if (JThrowable.pending !== null) return;
                JArrays.put(this.pixels, i, (pixel & (<i32><u32>0xff000000)) | (red << 16) | (green << 8) | blue); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.recolor = false;
        } if (JThrowable.pending !== null) return;
        if (this.buttonThickness > 0) {
            for (let step: i32 = 0; step < 16; step++) {
                let dx: i32 = (<i32>(JMath.round((<f64>(this.buttonThickness)) * JMath.cos((<f64>(step)) * JMath.PI / 8.0)))); if (JThrowable.pending !== null) return;
                let dy: i32 = (<i32>(JMath.round((<f64>(this.buttonThickness)) * JMath.sin((<f64>(step)) * JMath.PI / 8.0)))); if (JThrowable.pending !== null) return;
                graphics!.drawRGB(this.buttonPixels, 0, this.width_f, x + dx, y + dy, this.width_f, this.height_f, true); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.pixels, 0, this.width_f, x, y, this.width_f, this.height_f, true); if (JThrowable.pending !== null) return;
    }
}

