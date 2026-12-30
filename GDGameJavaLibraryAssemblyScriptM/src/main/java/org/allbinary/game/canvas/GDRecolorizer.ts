// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.HashMap
// import javax.microedition.lcdui.Image
// import org.allbinary.game.layer.GDWorldImage

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
@global export class GDRecolorizer extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDRecolorizer";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRecolorizer.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRecolorizer.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRecolorizer.jclinitDone = true;
        GDRecolorizer.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDRecolorizer | null = null;
    static get EMPTY(): GDRecolorizer | null {
        GDRecolorizer.jclinit();
        return GDRecolorizer.jv_EMPTY;
    }
    static set EMPTY(value: GDRecolorizer | null) {
        GDRecolorizer.jclinit();
        GDRecolorizer.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDRecolorizer.jv_EMPTY = new GDRecolorizer().jinit_GDRecolorizer_0();
    }
    rules: StaticArray<Rule | null> | null = null;
    sources: StaticArray<StaticArray<GDWorldImage | null> | null> | null = null;
    rendered: JHashMap | null = null;

    jfields_GDRecolorizer(): void {
    
    
    this.rendered = new JHashMap().jinit_JHashMap_0();
    }
    

    jinit_GDRecolorizer_0(): GDRecolorizer {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDRecolorizer();
        this.rules = new StaticArray<Rule | null>(0);
        this.sources = JArrays.new2<GDWorldImage | null>(0, 0);
        return this;
    }
    

    jinit_GDRecolorizer_3(previous: GDRecolorizer | null, sources: StaticArray<StaticArray<GDWorldImage | null> | null> | null, rule: Rule | null): GDRecolorizer {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDRecolorizer();
        this.sources = sources;
        this.rules = new StaticArray<Rule | null>(previous!.rules!.length + 1);
        JSystem.arraycopy(previous!.rules, 0, this.rules, 0, previous!.rules!.length); if (JThrowable.pending !== null) return this;
        JArrays.put(this.rules, previous!.rules!.length, rule); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    static apply(pixels: StaticArray<i32> | null, rules: StaticArray<Rule | null> | null): void {
        if (JThrowable.pending !== null) return;
        let pixel: Hsl | null = new Hsl().jinit_Hsl_1(0); if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; i < pixels!.length; i++) {
            let color: i32 = JArrays.get(pixels, i); if (JThrowable.pending !== null) return;
            if ((color >>> 24) == 0) {
                continue;
            }
            pixel!.set(color); if (JThrowable.pending !== null) return;
            for (let j: i32 = rules!.length - 1; j >= 0; j--) {
                if (jnp(JArrays.get(rules, j)).matches(pixel)) { if (JThrowable.pending !== null) return;
                    JArrays.put(pixels, i, (color & (<i32><u32>0xff000000)) | jnp(JArrays.get(rules, j)).rgb(pixel)); if (JThrowable.pending !== null) return;
                    break;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    frame(animation: i32, frame: i32): GDWorldImage | null {
        if (JThrowable.pending !== null) return null;
        let frames: StaticArray<GDWorldImage | null> | null = JArrays.get(this.sources, JMath.max(0, JMath.min(animation, this.sources!.length - 1))); if (JThrowable.pending !== null) return null;
        let source: GDWorldImage | null = JArrays.get(frames, JMath.floorMod(frame, frames!.length)); if (JThrowable.pending !== null) return null;
        if (!this.rendered!.containsKey(source)) { if (JThrowable.pending !== null) return null;
            let image: Image | null = source!.getSource(); if (JThrowable.pending !== null) return null;
            let width: i32 = image!.getWidth(); if (JThrowable.pending !== null) return null;
            let height: i32 = image!.getHeight(); if (JThrowable.pending !== null) return null;
            let pixels: StaticArray<i32> | null = new StaticArray<i32>(width * height);
            image!.getRGB(pixels, 0, width, 0, 0, width, height); if (JThrowable.pending !== null) return null;
            GDRecolorizer.apply(pixels, this.rules); if (JThrowable.pending !== null) return null;
            let mapped: GDWorldImage | null = new GDWorldImage().jinit_GDWorldImage_1_Image(image); if (JThrowable.pending !== null) return null;
            mapped!.setFrame(pixels); if (JThrowable.pending !== null) return null;
            this.rendered!.put(source, mapped); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype<GDWorldImage | null>(this.rendered!.get(source));
    }
}

@global export class Hsl extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Hsl";
    }
    hue: f64 = 0.0;
    saturation: f64 = 0.0;
    lightness: f64 = 0.0;

    jfields_Hsl(): void {
        this.hue = 0.0;
        this.saturation = 0.0;
        this.lightness = 0.0;
    }
        

        jinit_Hsl_1(color: i32): Hsl {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Hsl();
            this.set(color); if (JThrowable.pending !== null) return this;
            return this;
        }
        

        set(color: i32): void {
            if (JThrowable.pending !== null) return;
            let r: f64 = (<f64>((color >> 16 & 255))) / 255.0; if (JThrowable.pending !== null) return;
            let g: f64 = (<f64>((color >> 8 & 255))) / 255.0; if (JThrowable.pending !== null) return;
            let b: f64 = (<f64>((color & 255))) / 255.0; if (JThrowable.pending !== null) return;
            let high: f64 = JMath.max(r, JMath.max(g, b)); if (JThrowable.pending !== null) return;
            let low: f64 = JMath.min(r, JMath.min(g, b)); if (JThrowable.pending !== null) return;
            let range: f64 = high - low;
            this.lightness = (high + low) / 2.0; if (JThrowable.pending !== null) return;
            if (range == 0.0) {
                this.hue = 0.0;
                this.saturation = 0.0;
            } else {
                { const jt = range / ((this.lightness > 0.5 ? 2.0 - high - low : high + low)); if (JThrowable.pending !== null) return; this.saturation = jt; }; if (JThrowable.pending !== null) return;
                if (high == r) {
                    { const jt = (g - b) / range + (<f64>(((g < b ? 6 : 0)))); if (JThrowable.pending !== null) return; this.hue = jt; }; if (JThrowable.pending !== null) return;
                } else if (high == g) {
                    { const jt = (b - r) / range + 2.0; if (JThrowable.pending !== null) return; this.hue = jt; }; if (JThrowable.pending !== null) return;
                } else {
                    { const jt = (r - g) / range + 4.0; if (JThrowable.pending !== null) return; this.hue = jt; }; if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                this.hue /= 6.0; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

@global export class Rule extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Rule";
    }
    from: Hsl | null = null;
    to: Hsl | null = null;
    hueScope: f64 = 0.0;
    saturationScope: f64 = 0.0;
    lightnessScope: f64 = 0.0;

    jfields_Rule(): void {
        
        
        
        
        
    }
        

        jinit_Rule_5(from: i32, to: i32, hue: f64, saturation: f64, lightness: f64): Rule {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Rule();
            { const jt = new Hsl().jinit_Hsl_1(from); if (JThrowable.pending !== null) return this; this.from = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = new Hsl().jinit_Hsl_1(to); if (JThrowable.pending !== null) return this; this.to = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.max(0, hue / 360.0); if (JThrowable.pending !== null) return this; this.hueScope = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.max(0, saturation / 100.0); if (JThrowable.pending !== null) return this; this.saturationScope = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.max(0, lightness / 100.0); if (JThrowable.pending !== null) return this; this.lightnessScope = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        static clamp(value: f64): f64 {
            if (JThrowable.pending !== null) return 0.0;
            return JMath.max(0, JMath.min(1, value));
        }
        

        static wrap(value: f64): f64 {
            if (JThrowable.pending !== null) return 0.0;
            return value - JMath.floor(value);
        }
        

        matches(pixel: Hsl | null): bool {
            if (JThrowable.pending !== null) return false;
            let difference: f64 = Rule.wrap(pixel!.hue - this.from!.hue + 0.5) - 0.5; if (JThrowable.pending !== null) return false;
            return (this.hueScope >= 0.5 || JMath.abs(difference) <= this.hueScope) && JMath.abs(pixel!.saturation - this.from!.saturation) <= this.saturationScope && JMath.abs(pixel!.lightness - this.from!.lightness) <= this.lightnessScope;
        }
        

        rgb(pixel: Hsl | null): i32 {
            if (JThrowable.pending !== null) return 0;
            let hue: f64 = 360 * ((pixel!.saturation == 0 ? this.to!.hue : Rule.wrap(pixel!.hue - this.from!.hue + this.to!.hue))); if (JThrowable.pending !== null) return 0;
            let saturation: f64 = (pixel!.lightness > 0.999 ? this.to!.saturation : Rule.clamp(pixel!.saturation + this.to!.saturation - this.from!.saturation)); if (JThrowable.pending !== null) return 0;
            let lightness: f64 = Rule.clamp(pixel!.lightness + this.to!.lightness - this.from!.lightness); if (JThrowable.pending !== null) return 0;
            return GDInstructionOperands.channel(hue, saturation, lightness, 0) << 16 | GDInstructionOperands.channel(hue, saturation, lightness, 8) << 8 | GDInstructionOperands.channel(hue, saturation, lightness, 4);
        }
}

