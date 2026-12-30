// Generated Code Do Not Modify
// package org.allbinary.game.init
// import java.awt.BasicStroke
// import java.awt.Color
// import java.awt.Font
// import java.awt.Graphics2D
// import java.awt.RenderingHints
// import java.awt.Shape
// import java.awt.font.FontRenderContext
// import java.awt.font.LineBreakMeasurer
// import java.awt.font.TextAttribute
// import java.awt.font.TextLayout
// import java.awt.geom.AffineTransform
// import java.awt.image.BufferedImage
// import java.awt.image.DataBufferInt
// import java.text.AttributedString
// import java.util.ArrayList
// import java.util.Locale
// import java.util.Objects
// import java.util.WeakHashMap
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDRichText

// Lay out styled labels into transparent pixels for the existing game graphics surface. 
@global export class GDSwtRichText extends Renderer {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtRichText";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSwtRichText.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSwtRichText.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSwtRichText.jclinitDone = true;
        GDSwtRichText.jclinit_CONTEXT(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_CONTEXT: FontRenderContext | null = null;
    static get CONTEXT(): FontRenderContext | null {
        GDSwtRichText.jclinit();
        return GDSwtRichText.jv_CONTEXT;
    }
    static set CONTEXT(value: FontRenderContext | null) {
        GDSwtRichText.jclinit();
        GDSwtRichText.jv_CONTEXT = value;
    }
    static jclinit_CONTEXT(): void {
        GDSwtRichText.jv_CONTEXT = new FontRenderContext().jinit_FontRenderContext_3(new AffineTransform().jinit_AffineTransform_0(), true, true);
    }
    cache: JWeakHashMap | null = null;

    jfields_GDSwtRichText(): void {
    this.cache = new JWeakHashMap().jinit_JWeakHashMap_0();
    }

    jinit_GDSwtRichText_0(): GDSwtRichText {
        super.jinit_Renderer_0();
        this.jfields_GDSwtRichText();
        return this;
    }
    

    static parse(source: string | null, base: GDRichText | null, spans: JArrayList | null): string | null {
        if (JThrowable.pending !== null) return null;
        let stack: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return null;
        let plain: JStringBuilder | null = new JStringBuilder().jinit_JStringBuilder_0(); if (JThrowable.pending !== null) return null;
        let current: Span | null = new Span().jinit_Span_1_GDRichText(base); if (JThrowable.pending !== null) return null;
        for (let i: i32 = 0; (i < JString.length0(source)) && JThrowable.pending === null; i++) {
            let ch: u16 = JString.charAt1(source, i); if (JThrowable.pending !== null) return null;
            if (base!.markup && ch == (<u16>0x5B)) {
                let end: i32 = JString.indexOf2(source, (<u16>0x5D), i + 1); if (JThrowable.pending !== null) return null;
                if (end > i) {
                    let tag: string | null = JString.substring2(source, i + 1, end); if (JThrowable.pending !== null) return null;
                    let close: bool = JString.startsWith1(tag, "/") && !stack!.isEmpty(); if (JThrowable.pending !== null) return null;
                    let next: Span | null = (close ? new Span().jinit_Span_1_GDRichText(stack!.get(stack!.size() - 1)) : new Span().jinit_Span_1_Span(current)); if (JThrowable.pending !== null) return null;
                    if (close || next!.apply(tag)) { if (JThrowable.pending !== null) return null;
                        { const jo = current; const jt = plain!.length(); if (JThrowable.pending !== null) return null; jo!.end = jt; }; if (JThrowable.pending !== null) return null;
                        if (current!.end > current!.begin) {
                            spans!.add1(current); if (JThrowable.pending !== null) return null;
                        } if (JThrowable.pending !== null) return null;
                        if (close) {
                            stack!.remove1(stack!.size() - 1); if (JThrowable.pending !== null) return null;
                        } else {
                            stack!.add1(current); if (JThrowable.pending !== null) return null;
                        } if (JThrowable.pending !== null) return null;
                        current = next;
                        { const jo = current; const jt = plain!.length(); if (JThrowable.pending !== null) return null; jo!.begin = jt; }; if (JThrowable.pending !== null) return null;
                        i = end;
                        continue;
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            if (ch != (<u16>0x0D)) {
                plain!.append1(ch); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        { const jo = current; const jt = plain!.length(); if (JThrowable.pending !== null) return null; jo!.end = jt; }; if (JThrowable.pending !== null) return null;
        if (current!.end > current!.begin) {
            spans!.add1(current); if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JObject.jtoString(plain);
    }
    

    paint(style: GDRichText | null, graphics: Graphics | null, layer: GDGameLayer | null, x: i32, y: i32): bool {
        if (JThrowable.pending !== null) return false;
        let content: string | null = layer!.Text(); if (JThrowable.pending !== null) return false;
        let signature: i32 = Objects.hash(style!.family, style!.align, style!.size, style!.color, style!.wrap, style!.shadow, style!.shadowColor, style!.outline, style!.outlineWidth, style!.distance, style!.direction); if (JThrowable.pending !== null) return false;
        let frame: Frame | null = changetype<Frame | null>(this.cache!.get(style)); if (JThrowable.pending !== null) return false;
        if (frame == null || frame!.signature != signature || !JObject.jequals(frame!.source, content)) { if (JThrowable.pending !== null) return false;
            { const jt = new Frame().jinit_Frame_3(style, content, signature); if (JThrowable.pending !== null) return false; frame = jt; }; if (JThrowable.pending !== null) return false;
            this.cache!.put(style, frame); if (JThrowable.pending !== null) return false;
            layer!.setTextGeometry(frame!.width, frame!.height); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let alpha: i32 = JMath.min(255, JMath.max(0, (<i32>(layer!.gdObject!.opacity)))); if (JThrowable.pending !== null) return false;
        if (alpha > 0) {
            let pixels: StaticArray<i32> | null = null;
            if (alpha == 255) {
                pixels = frame!.pixels;
            } else {
                pixels = new StaticArray<i32>(frame!.pixels!.length);
                for (let i: i32 = 0; i < pixels!.length; i++) {
                    let rgba: i32 = JArrays.get(frame!.pixels, i); if (JThrowable.pending !== null) return false;
                    JArrays.put(pixels, i, ((((rgba >>> 24) * alpha) / 255) << 24) | (rgba & 0xffffff)); if (JThrowable.pending !== null) return false;
                } if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            graphics!.drawRGB(pixels, 0, frame!.width, x, y, frame!.width, frame!.height, true); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
}

@global export class Span extends JObject {

    jclassName(): string {
        return "org.allbinary.game.init.Span";
    }
    begin: i32 = 0;
    end: i32 = 0;
    style: i32 = 0;
    size: i32 = 0;
    color_f: i32 = 0;
    outline: i32 = 0;
    shadow: i32 = 0;
    spacing: f32 = 0.0;
    family: string | null = null;

    jfields_Span(): void {
        this.begin = 0;
        this.end = 0;
        
        
        
        
        
        
        
    }
        

        jinit_Span_1_GDRichText(base: GDRichText | null): Span {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Span();
            this.size = base!.size;
            this.color_f = base!.color;
            this.outline = (base!.outlineWidth > 0 ? base!.outline : -1);
            this.shadow = (base!.shadow ? base!.shadowColor : -1);
            this.family = base!.family;
            return this;
        }
        

        jinit_Span_1_Span(source: Span | null): Span {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Span();
            this.style = source!.style;
            this.size = source!.size;
            this.family = source!.family;
            this.color_f = source!.color;
            this.spacing = source!.spacing;
            this.outline = source!.outline;
            this.shadow = source!.shadow;
            return this;
        }
        

        static color(value: string | null): i32 {
            if (JThrowable.pending !== null) return 0;
            { const jsel = JString.toLowerCase1(value, JLocale.ROOT); if (JThrowable.pending !== null) return 0; switch (jsel) {
                case "red":
                    return 0xff0000;
                case "blue":
                    return 0x0000ff;
                case "green":
                    return 0x008000;
                case "yellow":
                    return 0xffff00;
                case "white":
                    return 0xffffff;
                case "black":
                    return 0;
                default:
                    return GDRichText.rgb(value);
            } } if (JThrowable.pending !== null) return 0;
            return 0;
        }
        

        apply(tag: string | null): bool {
            if (JThrowable.pending !== null) return false;
            let equal: i32 = JString.indexOf1(tag, (<u16>0x3D)); if (JThrowable.pending !== null) return false;
            let token: string | null = (equal < 0 ? tag : JString.substring2(tag, 0, equal)); if (JThrowable.pending !== null) return false;
            let value: string | null = JString.substring1(tag, equal + 1); if (JThrowable.pending !== null) return false;
            do {
                switch (token) {
                    case "b":
                        this.style |= Font.BOLD;
                        break;
                    case "i":
                        this.style |= Font.ITALIC;
                        break;
                    case "color":
                        { const jt = Span.color(value); if (JThrowable.pending !== null) break; this.color_f = jt; }; if (JThrowable.pending !== null) break;
                        break;
                    case "outline":
                        { const jt = Span.color(value); if (JThrowable.pending !== null) break; this.outline = jt; }; if (JThrowable.pending !== null) break;
                        break;
                    case "shadow":
                        { const jt = Span.color(value); if (JThrowable.pending !== null) break; this.shadow = jt; }; if (JThrowable.pending !== null) break;
                        break;
                    case "font":
                        { const jt = (JString.equalsIgnoreCase1("times", value) ? "Serif" : value); if (JThrowable.pending !== null) break; this.family = jt; }; if (JThrowable.pending !== null) break;
                        break;
                    case "size":
                        { const jt = JMath.min(512, JMath.max(1, JInteger.parseInt1(value))); if (JThrowable.pending !== null) break; this.size = jt; }; if (JThrowable.pending !== null) break;
                        break;
                    case "spacing":
                        { const jt = JFloat.parseFloat(value) / JMath.max(1, this.size); if (JThrowable.pending !== null) break; this.spacing = jt; }; if (JThrowable.pending !== null) break;
                        break;
                    default:
                        return false;
                } if (JThrowable.pending !== null) break;
                return true;
            } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JIllegalArgumentException) {
                let invalid: JIllegalArgumentException | null = changetype<JIllegalArgumentException | null>(JThrowable.take());
                return false;
            } if (JThrowable.pending !== null) return false;
            return false;
        }
        

        attribute(text: AttributedString | null): void {
            if (JThrowable.pending !== null) return;
            let font: Font | null = new Font().jinit_Font_3(this.family, this.style, this.size); if (JThrowable.pending !== null) return;
            text!.addAttribute(TextAttribute.FAMILY, font!.getFamily(), this.begin, this.end); if (JThrowable.pending !== null) return;
            text!.addAttribute(TextAttribute.SIZE, (<f32>(this.size)), this.begin, this.end); if (JThrowable.pending !== null) return;
            text!.addAttribute(TextAttribute.FOREGROUND, new Color().jinit_Color_1(this.color_f), this.begin, this.end); if (JThrowable.pending !== null) return;
            if (font!.isBold()) { if (JThrowable.pending !== null) return;
                text!.addAttribute(TextAttribute.WEIGHT, TextAttribute.WEIGHT_BOLD, this.begin, this.end); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (font!.isItalic()) { if (JThrowable.pending !== null) return;
                text!.addAttribute(TextAttribute.POSTURE, TextAttribute.POSTURE_OBLIQUE, this.begin, this.end); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.spacing != (<f32>0.0)) {
                text!.addAttribute(TextAttribute.TRACKING, this.spacing, this.begin, this.end); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        }
}

@global export class Line extends JObject {

    jclassName(): string {
        return "org.allbinary.game.init.Line";
    }
    layout: TextLayout | null = null;
    start: i32 = 0;
    baseline: i32 = 0;

    jfields_Line(): void {
        
        
        
    }
        

        jinit_Line_3(layout: TextLayout | null, start: i32, baseline: i32): Line {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Line();
            this.layout = layout;
            this.start = start;
            this.baseline = baseline;
            return this;
        }
}

@global export class Frame extends JObject {

    jclassName(): string {
        return "org.allbinary.game.init.Frame";
    }
    source: string | null = null;
    signature: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    pixels: StaticArray<i32> | null = null;

    jfields_Frame(): void {
        
        
        
        
        
    }
        

        jinit_Frame_3(style: GDRichText | null, source: string | null, signature: i32): Frame {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Frame();
            this.source = source;
            this.signature = signature;
            let spans: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return this;
            let plain: string | null = GDSwtRichText.parse(source, style, spans); if (JThrowable.pending !== null) return this;
            { const jo = style; const jt = spans!.size(); if (JThrowable.pending !== null) return this; jo!.drawnStyles = jt; }; if (JThrowable.pending !== null) return this;
            let text: AttributedString | null = new AttributedString().jinit_AttributedString_1((JString.isEmpty0(plain) ? " " : plain)); if (JThrowable.pending !== null) return this;
            const jiterable_1 = spans;
            const jiterator_1 = jiterable_1!.iterator()!;
            while (jiterator_1.hasNext()) {
                let span: Span | null = changetype<Span | null>(jiterator_1.next());
                span!.attribute(text); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            if (JString.isEmpty0(plain)) { if (JThrowable.pending !== null) return this;
                text!.addAttribute(TextAttribute.FONT, new Font().jinit_Font_3(style!.family, Font.PLAIN, style!.size)); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            let lines: JArrayList | null = new JArrayList().jinit_JArrayList_0(); if (JThrowable.pending !== null) return this;
            let measure: LineBreakMeasurer | null = new LineBreakMeasurer().jinit_LineBreakMeasurer_2(text!.getIterator(), GDSwtRichText.CONTEXT); if (JThrowable.pending !== null) return this;
            let top: i32 = 2;
            let widest: i32 = 1;
            let widthLimit: i32 = (style!.wrap > 0 ? JMath.min(style!.wrap, 4096) : 4096); if (JThrowable.pending !== null) return this;
            while ((measure!.getPosition() < JString.length0(plain) && top < 4096) && JThrowable.pending === null) {
                let first: i32 = measure!.getPosition(); if (JThrowable.pending !== null) return this;
                if (JString.charAt1(plain, first) == (<u16>0x0A)) { if (JThrowable.pending !== null) return this;
                    measure!.setPosition(first + 1); if (JThrowable.pending !== null) return this;
                    top += style!.size;
                    continue;
                } if (JThrowable.pending !== null) return this;
                let next: i32 = JString.indexOf2(plain, (<u16>0x0A), first); if (JThrowable.pending !== null) return this;
                let layout: TextLayout | null = measure!.nextLayout(widthLimit, (next < 0 ? JString.length0(plain) : next), false); if (JThrowable.pending !== null) return this;
                { const jt = JMath.toInt(JMath.ceil(layout!.getAscent())); if (JThrowable.pending !== null) return this; top += jt; }; if (JThrowable.pending !== null) return this;
                lines!.add1(new Line().jinit_Line_3(layout, first, top)); if (JThrowable.pending !== null) return this;
                { const jt = JMath.max(widest, JMath.toInt(JMath.ceil(layout!.getAdvance()))); if (JThrowable.pending !== null) return this; widest = jt; }; if (JThrowable.pending !== null) return this;
                { const jt = JMath.toInt(JMath.ceil(layout!.getDescent() + layout!.getLeading())); if (JThrowable.pending !== null) return this; top += jt; }; if (JThrowable.pending !== null) return this;
                if (next == measure!.getPosition()) { if (JThrowable.pending !== null) return this;
                    measure!.setPosition(next + 1); if (JThrowable.pending !== null) return this;
                } if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
            { const jo = style; const jt = lines!.size(); if (JThrowable.pending !== null) return this; jo!.drawnLines = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.min(4104, ((style!.wrap > 0 ? widthLimit : widest)) + 8); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JMath.min(4104, top + 6); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
            let image: BufferedImage | null = new BufferedImage().jinit_BufferedImage_3(this.width, this.height, BufferedImage.TYPE_INT_ARGB); if (JThrowable.pending !== null) return this;
            let g: Graphics2D | null = image!.createGraphics(); if (JThrowable.pending !== null) return this;
            { do {
                g!.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON); if (JThrowable.pending !== null) break;
                g!.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON); if (JThrowable.pending !== null) break;
                const jiterable_2 = lines;
                const jiterator_2 = jiterable_2!.iterator()!;
                while (jiterator_2.hasNext()) {
                    let line: Line | null = changetype<Line | null>(jiterator_2.next());
                    let layout: TextLayout | null = line!.layout;
                    let spare: f32 = this.width - 8 - layout!.getAdvance(); if (JThrowable.pending !== null) break;
                    let x: f32 = 2 + ((JString.equals1("center", style!.align) ? spare / (<f32>2.0) : (JString.equals1("right", style!.align) ? spare : 0))); if (JThrowable.pending !== null) break;
                    let position: AffineTransform | null = AffineTransform.getTranslateInstance(x, line!.baseline); if (JThrowable.pending !== null) break;
                    const jiterable_3 = spans;
                    const jiterator_3 = jiterable_3!.iterator()!;
                    while (jiterator_3.hasNext()) {
                        let span: Span | null = changetype<Span | null>(jiterator_3.next());
                        if (span!.shadow < 0 && span!.outline < 0) {
                            continue;
                        }
                        let start: i32 = JMath.max(0, span!.begin - line!.start); if (JThrowable.pending !== null) break;
                        let end: i32 = JMath.min(layout!.getCharacterCount(), span!.end - line!.start); if (JThrowable.pending !== null) break;
                        if (start >= end) {
                            continue;
                        }
                        let glyphs: Shape | null = layout!.getOutline(position); if (JThrowable.pending !== null) break;
                        let selection: Shape | null = position!.createTransformedShape(layout!.getLogicalHighlightShape(start, end)); if (JThrowable.pending !== null) break;
                        g!.setClip(selection); if (JThrowable.pending !== null) break;
                        if (span!.shadow >= 0) {
                            let distance: i32 = (style!.markup ? 2 : style!.distance);
                            let angle: f64 = (style!.markup ? JMath.PI / 4.0 : JMath.toRadians(style!.direction)); if (JThrowable.pending !== null) break;
                            let shadow: AffineTransform | null = AffineTransform.getTranslateInstance((<f64>(distance)) * JMath.cos(angle), (<f64>(distance)) * JMath.sin(angle)); if (JThrowable.pending !== null) break;
                            g!.setColor(new Color().jinit_Color_1(span!.shadow)); if (JThrowable.pending !== null) break;
                            g!.fill(shadow!.createTransformedShape(glyphs)); if (JThrowable.pending !== null) break;
                        } if (JThrowable.pending !== null) break;
                        if (span!.outline >= 0) {
                            g!.setColor(new Color().jinit_Color_1(span!.outline)); if (JThrowable.pending !== null) break;
                            g!.setStroke(new BasicStroke().jinit_BasicStroke_1(JMath.max(1, style!.outlineWidth) * (<f32>2.0))); if (JThrowable.pending !== null) break;
                            g!.draw(glyphs); if (JThrowable.pending !== null) break;
                        } if (JThrowable.pending !== null) break;
                        g!.setClip(null); if (JThrowable.pending !== null) break;
                    } if (JThrowable.pending !== null) break;
                    layout!.draw(g, x, line!.baseline); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
            } while (false);
            { const jfin_N89650 = JThrowable.take();
                g!.dispose(); if (JThrowable.pending !== null) return this; if (JThrowable.pending === null) JThrowable.pending = jfin_N89650;
            } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return this; } if (JThrowable.pending !== null) return this; }
            { const jt = jnp((changetype<DataBufferInt | null>(jnp(image!.getRaster()).getDataBuffer()))).getData(); if (JThrowable.pending !== null) return this; this.pixels = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
}

