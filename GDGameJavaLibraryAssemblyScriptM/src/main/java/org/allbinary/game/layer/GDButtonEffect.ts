// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// State transitions for built-in sprite button effects with a single idle frame. 
@global export class GDButtonEffect extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDButtonEffect";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDButtonEffect.jclinitDone) return;
        const jsaved = JThrowable.take(); GDButtonEffect.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDButtonEffect.jclinitDone = true;
        GDButtonEffect.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDButtonEffect | null = null;
    static get EMPTY(): GDButtonEffect | null {
        GDButtonEffect.jclinit();
        return GDButtonEffect.jv_EMPTY;
    }
    static set EMPTY(value: GDButtonEffect | null) {
        GDButtonEffect.jclinit();
        GDButtonEffect.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDButtonEffect.jv_EMPTY = new GDButtonEffect().jinit_GDButtonEffect_0();
    }
    mode: string | null = null;
    state: string | null = null;
    target_f: string | null = null;
    easing: string | null = null;
    start: i64 = 0;
    duration: i64 = 0;
    from: f64 = 0.0;
    to: f64 = 0.0;
    value_f: f64 = 0.0;
    color_f: i32 = 0;
    fromColor: i32 = 0;
    toColor: i32 = 0;
    source: StaticArray<i32> | null = null;
    output: StaticArray<i32> | null = null;
    width: i32 = 0;
    height: i32 = 0;
    drawWidth: i32 = 0;
    drawHeight: i32 = 0;
    thickness: i32 = 0;
    edge: i32 = 0;
    outlined: bool = false;
    outline: StaticArray<i32> | null = null;

    jfields_GDButtonEffect(): void {
    this.mode = "";
    this.state = "";
    this.target_f = "";
    this.easing = "";
    this.start = 0;
    this.duration = 0;
    this.from = 0.0;
    this.to = 0.0;
    this.value_f = 0.0;
    this.color_f = 0xffffff;
    this.fromColor = 0;
    this.toColor = 0;
    this.source = new StaticArray<i32>(0);
    this.output = new StaticArray<i32>(0);
    
    
    this.drawWidth = 0;
    this.drawHeight = 0;
    
    this.edge = 0;
    this.outlined = false;
    this.outline = new StaticArray<i32>(0);
    }
    

    jinit_GDButtonEffect_0(): GDButtonEffect {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDButtonEffect();
        return this;
    }
    

    jinit_GDButtonEffect_4(mode: string | null, asset: string | null, thickness: i32, outline: string | null): GDButtonEffect {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDButtonEffect();
        this.mode = mode;
        this.thickness = thickness;
        if (!JString.isEmpty0(outline)) { if (JThrowable.pending !== null) return this;
            { const jt = GDRichText.rgb(outline); if (JThrowable.pending !== null) return this; this.edge = jt; }; if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        if (JString.endsWith1(mode, "ButtonAnimationName") || JString.endsWith1(mode, "ButtonAngleTween")) { if (JThrowable.pending !== null) return this;
            return this;
        } if (JThrowable.pending !== null) return this;
        let image: Image | null = GDWorldImage.load(asset); if (JThrowable.pending !== null) return this;
        { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = image!.getHeight(); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        this.source = new StaticArray<i32>(this.width * this.height);
        image!.getRGB(this.source, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    target(): string | null {
        return this.target_f;
    }
    

    value(): f64 {
        return this.value_f;
    }
    

    color(): i32 {
        return this.color_f;
    }
    

    ease(t: f64): f64 {
        if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("easeOutQuad", this.easing)) { if (JThrowable.pending !== null) return 0.0;
            return t * (2.0 - t);
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("easeInOutQuad", this.easing)) { if (JThrowable.pending !== null) return 0.0;
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } if (JThrowable.pending !== null) return 0.0;
        if (JString.equals1("easeOutBounce", this.easing)) { if (JThrowable.pending !== null) return 0.0;
            if (t < 1.0 / 2.75) { if (JThrowable.pending !== null) return 0.0;
                return 7.5625 * t * t;
            } if (JThrowable.pending !== null) return 0.0;
            let shift: f64 = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)); if (JThrowable.pending !== null) return 0.0;
            let bump: f64 = t - shift / 2.75; if (JThrowable.pending !== null) return 0.0;
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        } if (JThrowable.pending !== null) return 0.0;
        return t;
    }
    

    update(layer: GDGameLayer | null, next: string | null, requested: string | null, now: i64, easing: string | null, millis: i64): void {
        if (JThrowable.pending !== null) return;
        let changed: bool = !JString.equals1(next, this.state); if (JThrowable.pending !== null) return;
        if (changed) {
            { const jt = (JString.isEmpty0(this.state) ? 0 : millis); if (JThrowable.pending !== null) return; this.duration = jt; }; if (JThrowable.pending !== null) return;
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.target_f = requested;
            if (JString.endsWith1(this.mode, "ButtonAnimationName")) { if (JThrowable.pending !== null) return;
                if (!JString.isEmpty0(requested) && layer!.gdObject!.setAnimation(layer!.gdObject!.getAnimation(requested))) { if (JThrowable.pending !== null) return;
                    layer!.resetAnimation(); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                return;
            } if (JThrowable.pending !== null) return;
            if (JString.endsWith1(this.mode, "ButtonColorTintTween")) { if (JThrowable.pending !== null) return;
                this.fromColor = this.color_f;
                { const jt = GDRichText.rgb(requested); if (JThrowable.pending !== null) return; this.toColor = jt; }; if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (!JString.endsWith1(this.mode, "ButtonObjectEffects")) { if (JThrowable.pending !== null) return;
                this.from = this.value_f;
                { const jt = JDouble.parseDouble(requested); if (JThrowable.pending !== null) return; this.to = jt; }; if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } else if (this.duration == (<i64>0)) {
            return;
        } if (JThrowable.pending !== null) return;
        let elapsed: i64 = JMath.max(0, now - this.start); if (JThrowable.pending !== null) return;
        if (elapsed >= this.duration) {
            this.duration = (<i64>0);
        }
        let progress: f64 = (this.duration == (<i64>0) ? 1 : this.ease((<f64>(elapsed)) / (<f64>(this.duration)))); if (JThrowable.pending !== null) return;
        this.value_f = this.from + (this.to - this.from) * progress;
        if (JString.endsWith1(this.mode, "ButtonAngleTween")) { if (JThrowable.pending !== null) return;
            layer!.gdObject!.setAngle_2((<i16>(JMath.round(this.value_f))), layer); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (JString.endsWith1(this.mode, "ButtonScaleTween")) { if (JThrowable.pending !== null) return;
            layer!.gdObject!.scaleX = (<f32>(this.value_f));
            layer!.gdObject!.scaleY = (<f32>(this.value_f));
        } if (JThrowable.pending !== null) return;
        if (JString.endsWith1(this.mode, "ButtonColorTintTween")) { if (JThrowable.pending !== null) return;
            this.color_f = 0;
            for (let shift: i32 = 0; shift <= 16; shift += 8) {
                let a: i32 = (this.fromColor >>> shift) & 255;
                let b: i32 = (this.toColor >>> shift) & 255;
                { const jl = this.color_f; const jt = (<i32>(JMath.round((<f64>(a)) + (<f64>((b - a))) * progress))) << shift; if (JThrowable.pending !== null) return; this.color_f = jl | jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.rasterize(layer); if (JThrowable.pending !== null) return;
    }
    

    rasterize(layer: GDGameLayer | null): void {
        if (JThrowable.pending !== null) return;
        if (this.source!.length == 0) {
            return;
        }
        let scale: bool = JString.endsWith1(this.mode, "ButtonScaleTween"); if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, (scale ? (<i32>(JMath.round((<f64>(this.width)) * this.value_f))) : layer!.gdObject!.width)); if (JThrowable.pending !== null) return; this.drawWidth = jt; }; if (JThrowable.pending !== null) return;
        { const jt = JMath.max(1, (scale ? (<i32>(JMath.round((<f64>(this.height)) * this.value_f))) : layer!.gdObject!.height)); if (JThrowable.pending !== null) return; this.drawHeight = jt; }; if (JThrowable.pending !== null) return;
        let count: i32 = this.drawWidth * this.drawHeight;
        if (this.output!.length < count) {
            this.output = new StaticArray<i32>(count);
        }
        let grey: bool = JString.equals1("BlackAndWhite", this.target_f); if (JThrowable.pending !== null) return;
        let brightness: f64 = (JString.endsWith1(this.mode, "ButtonObjectEffectTween") ? this.value_f : 1); if (JThrowable.pending !== null) return;
        let red: f64 = (<f64>((this.color_f >> 16 & 255))) * brightness / 255.0; if (JThrowable.pending !== null) return;
        let green: f64 = (<f64>((this.color_f >> 8 & 255))) * brightness / 255.0; if (JThrowable.pending !== null) return;
        let blue: f64 = (<f64>((this.color_f & 255))) * brightness / 255.0; if (JThrowable.pending !== null) return;
        for (let y: i32 = 0; y < this.drawHeight; y++) {
            let row: i32 = (jidiv(<i32>(y * this.height), <i32>(this.drawHeight))) * this.width; if (JThrowable.pending !== null) return;
            for (let x: i32 = 0; x < this.drawWidth; x++) {
                let px: i32 = JArrays.get(this.source, row + jidiv(<i32>(x * this.width), <i32>(this.drawWidth))); if (JThrowable.pending !== null) return;
                let r: i32 = JMath.min(255, JMath.toInt(((<f64>((px >> 16 & 255))) * red))); if (JThrowable.pending !== null) return;
                let g: i32 = JMath.min(255, JMath.toInt(((<f64>((px >> 8 & 255))) * green))); if (JThrowable.pending !== null) return;
                let b: i32 = JMath.min(255, JMath.toInt(((<f64>((px & 255))) * blue))); if (JThrowable.pending !== null) return;
                let rgb: i32 = (grey ? ((r * 299 + g * 587 + b * 114) / 1000) * 0x010101 : r << 16 | g << 8 | b); if (JThrowable.pending !== null) return;
                JArrays.put(this.output, y * this.drawWidth + x, (px & (<i32><u32>0xff000000)) | rgb); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        { const jt = JString.equals1("Outline", this.target_f); if (JThrowable.pending !== null) return; this.outlined = jt; }; if (JThrowable.pending !== null) return;
        if (this.outlined) {
            if (this.outline!.length != count) {
                this.outline = new StaticArray<i32>(count);
            }
            for (let i: i32 = 0; i < count; i++) {
                JArrays.put(this.outline, i, (JArrays.get(this.output, i) & (<i32><u32>0xff000000)) | this.edge); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (this.output!.length == 0) {
            return false;
        }
        if (this.outlined) {
            for (let step: i32 = 0; step < 16; step++) {
                let dx: i32 = (<i32>(JMath.round((<f64>(this.thickness)) * JMath.cos((<f64>(step)) * JMath.PI / 8.0)))); if (JThrowable.pending !== null) return false;
                let dy: i32 = (<i32>(JMath.round((<f64>(this.thickness)) * JMath.sin((<f64>(step)) * JMath.PI / 8.0)))); if (JThrowable.pending !== null) return false;
                graphics!.drawRGB(this.outline, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        graphics!.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true); if (JThrowable.pending !== null) return false;
        return true;
    }
}

