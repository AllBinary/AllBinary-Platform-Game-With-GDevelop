// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.ArrayList
// import javax.microedition.lcdui.Font
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDWorldImage

// Passive GamepadTester row. Only the local input adapter updates controller state. 
@global export class GDGamepadTester extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGamepadTester";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGamepadTester.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGamepadTester.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGamepadTester.jclinitDone = true;
        GDGamepadTester.jclinit_NONE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_NONE: StaticArray<GDGamepadTester | null> | null = null;
    static get NONE(): StaticArray<GDGamepadTester | null> | null {
        GDGamepadTester.jclinit();
        return GDGamepadTester.jv_NONE;
    }
    static set NONE(value: StaticArray<GDGamepadTester | null> | null) {
        GDGamepadTester.jclinit();
        GDGamepadTester.jv_NONE = value;
    }
    static jclinit_NONE(): void {
        GDGamepadTester.jv_NONE = new StaticArray<GDGamepadTester | null>(0);
    }
    static readonly CELL: i32 = 100;
    static readonly MARKER: i32 = 16;
    static readonly TRAVEL: i32 = 34;
    static readonly WHITE: i32 = 0xffffff;
    state: GDInstructionState | null = null;
    controls: JArrayList | null = null;
    sceneWidth: i32 = 0;
    sceneHeight: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    player: i32 = 0;

    jfields_GDGamepadTester(): void {
    
    this.controls = new JArrayList().jinit_JArrayList_0();
    
    
    
    
    
    }
    

    jinit_GDGamepadTester_7(state: GDInstructionState | null, player: i32, specs: StaticArray<StaticArray<string | null> | null> | null, width: i32, height: i32, sceneWidth: i32, sceneHeight: i32): GDGamepadTester {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGamepadTester();
        this.state = state;
        this.player = player;
        this.width = width;
        this.height = height;
        this.sceneWidth = sceneWidth;
        this.sceneHeight = sceneHeight;
        const jiterable_1 = specs;
        for (let jindex_1: i32 = 0; jindex_1 < jiterable_1!.length; jindex_1++) {
            let spec: StaticArray<string | null> | null = jiterable_1![jindex_1];
            if (spec!.length == 5 && !JString.isEmpty0(jsnp(JArrays.get(spec, 2)))) { if (JThrowable.pending !== null) return this;
                this.controls!.add1(new Control().jinit_Control_2(state, spec)); if (JThrowable.pending !== null) return this;
            } if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
    

    connected(): bool {
        if (JThrowable.pending !== null) return false;
        return !JString.isEmpty0(jsnp(this.state!.gamepadType(this.player)));
    }
    

    direction(): string | null {
        if (JThrowable.pending !== null) return null;
        if (this.state!.buttonHeld(this.player, "Right")) { if (JThrowable.pending !== null) return null;
            return "Right";
        } if (JThrowable.pending !== null) return null;
        if (this.state!.buttonHeld(this.player, "Left")) { if (JThrowable.pending !== null) return null;
            return "Left";
        } if (JThrowable.pending !== null) return null;
        if (this.state!.buttonHeld(this.player, "Down")) { if (JThrowable.pending !== null) return null;
            return "Down";
        } if (JThrowable.pending !== null) return null;
        if (this.state!.buttonHeld(this.player, "Up")) { if (JThrowable.pending !== null) return null;
            return "Up";
        } if (JThrowable.pending !== null) return null;
        return "Default";
    }
    

    offset(right: bool, vertical: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        return JMath.roundf((<f32>(GDGamepadTester.TRAVEL)) * this.state!.axisValue(this.player, (right ? "Right" : "Left"), (vertical ? "Vertical" : "Horizontal")));
    }
    

    draw(graphics: Graphics | null, control: Control | null, left: i32, top: i32, scale: f64, alpha: i32, direction: string | null): void {
        if (JThrowable.pending !== null) return;
        if (JString.equals1("Dpad", control!.name) && !JString.equals1(direction, control!.frame)) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let down: bool = this.state!.buttonHeld(this.player, control!.button); if (JThrowable.pending !== null) return;
        let x: i32 = control!.x;
        let y: i32 = control!.y;
        let w: i32 = GDGamepadTester.CELL;
        let h: i32 = GDGamepadTester.CELL;
        if (JString.equals1("Cursor", control!.frame)) { if (JThrowable.pending !== null) return;
            let right: bool = JString.equals1("RightStick", control!.name); if (JThrowable.pending !== null) return;
            w = GDGamepadTester.MARKER;
            h = GDGamepadTester.MARKER;
            { const jt = (GDGamepadTester.CELL - w) / 2 + this.offset(right, false); if (JThrowable.pending !== null) return; x += jt; }; if (JThrowable.pending !== null) return;
            { const jt = (GDGamepadTester.CELL - h) / 2 + this.offset(right, true); if (JThrowable.pending !== null) return; y += jt; }; if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return; if (JString.equals1("Bar", control!.frame)) { if (JThrowable.pending !== null) return;
            if (!down) {
                return;
            }
            x += 14;
            y += 90;
            w = 72;
            h = 6;
        } } if (JThrowable.pending !== null) return;
        let screenX: i32 = left + (<i32>(JMath.round((<f64>(x)) * scale))); if (JThrowable.pending !== null) return;
        let screenY: i32 = top + (<i32>(JMath.round((<f64>(y)) * scale))); if (JThrowable.pending !== null) return;
        let screenW: i32 = (<i32>(JMath.round((<f64>(w)) * scale))); if (JThrowable.pending !== null) return;
        let screenH: i32 = (<i32>(JMath.round((<f64>(h)) * scale))); if (JThrowable.pending !== null) return;
        if (down && !JString.equals1("Bar", control!.frame)) { if (JThrowable.pending !== null) return;
            graphics!.setColor((<i32><u32>0xfff7bd53)); if (JThrowable.pending !== null) return;
            graphics!.fillRect(screenX, screenY, screenW, screenH); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (alpha == 255 && screenW == jnp(control!.image!.getSource()).getWidth() && screenH == jnp(control!.image!.getSource()).getHeight()) { if (JThrowable.pending !== null) return;
            graphics!.drawImage(control!.image!.getSource(), screenX, screenY, Graphics.LEFT | Graphics.TOP); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            control!.image!.draw_7(graphics, screenX, screenY, 0, screenW, screenH, alpha << 24 | GDGamepadTester.WHITE); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, layer: GDGameLayer | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let alpha: i32 = (<i32>(layer!.gdObject!.opacity));
        if (alpha <= 0) {
            return;
        }
        let availableWidth: i32 = graphics!.getClipWidth(); if (JThrowable.pending !== null) return;
        let availableHeight: i32 = graphics!.getClipHeight(); if (JThrowable.pending !== null) return;
        let scale: f64 = (this.sceneWidth > 0 && this.sceneHeight > 0 && availableWidth > 0 && availableHeight > 0 ? JMath.min(1.0, JMath.min((<f64>(availableWidth)) / (<f64>(this.sceneWidth)), (<f64>(availableHeight)) / (<f64>(this.sceneHeight)))) : 1); if (JThrowable.pending !== null) return;
        let left: i32 = (<i32>(JMath.round((<f64>(x)) * scale))); if (JThrowable.pending !== null) return;
        let top: i32 = (<i32>(JMath.round((<f64>(y)) * scale))); if (JThrowable.pending !== null) return;
        let oldColor: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return;
        let oldFont: Font | null = graphics!.getFont(); if (JThrowable.pending !== null) return;
        { do {
            let online: bool = this.connected(); if (JThrowable.pending !== null) break;
            graphics!.setColor((online ? (<i32><u32>0xff404040) : (<i32><u32>0xff292929))); if (JThrowable.pending !== null) break;
            graphics!.fillRect(left, top, (<i32>(JMath.round((<f64>(this.width)) * scale))), (<i32>(JMath.round((<f64>(this.height)) * scale)))); if (JThrowable.pending !== null) break;
            let direction: string | null = this.direction(); if (JThrowable.pending !== null) break;
            const jiterable_2 = this.controls;
            const jiterator_2 = jiterable_2!.iterator()!;
            while (jiterator_2.hasNext()) {
                let control: Control | null = changetype<Control | null>(jiterator_2.next());
                this.draw(graphics, control, left, top, scale, alpha, direction); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
            let center: i32 = left + (<i32>(JMath.round(65.0 * scale))); if (JThrowable.pending !== null) break;
            graphics!.setColor((online ? (<i32><u32>0xffe4e4e4) : (<i32><u32>0xff989898))); if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_BOLD, JMath.max(12, JMath.toInt((46.0 * scale))))); if (JThrowable.pending !== null) break;
            graphics!.drawString(jstr("P") + jstr(this.player), center, top + JMath.toInt((53.0 * scale)), Graphics.HCENTER | Graphics.TOP); if (JThrowable.pending !== null) break;
            graphics!.setFont(Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, JMath.max(9, JMath.toInt((16.0 * scale))))); if (JThrowable.pending !== null) break;
            graphics!.drawString((online ? "Connected" : "Disconnected"), center, top + JMath.toInt((123.0 * scale)), Graphics.HCENTER | Graphics.TOP); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N85410 = JThrowable.take();
            graphics!.setFont(oldFont); if (JThrowable.pending !== null) return;
            graphics!.setColor(oldColor); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N85410;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

@global export class Control extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Control";
    }
    name: string | null = null;
    frame: string | null = null;
    button: string | null = null;
    x: i32 = 0;
    y: i32 = 0;
    image: GDWorldImage | null = null;

    jfields_Control(): void {
        
        
        this.button = null;
        
        
        
    }
        

        jinit_Control_2(state: GDInstructionState | null, spec: StaticArray<string | null> | null): Control {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Control();
            { const jt = JArrays.get(spec, 0); if (JThrowable.pending !== null) return this; this.name = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JArrays.get(spec, 1); if (JThrowable.pending !== null) return this; this.frame = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = JArrays.get(state!.worldImage(JArrays.get(spec, 2)), 0); if (JThrowable.pending !== null) return this; this.image = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<i32>(JDouble.parseDouble(JArrays.get(spec, 3)))); if (JThrowable.pending !== null) return this; this.x = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = (<i32>(JDouble.parseDouble(JArrays.get(spec, 4)))); if (JThrowable.pending !== null) return this; this.y = jt; }; if (JThrowable.pending !== null) return this;
            if (JString.endsWith1(this.name, "_Button")) { if (JThrowable.pending !== null) return this;
                { const jt = JString.substring2(this.name, 0, JString.length0(this.name) - 7); if (JThrowable.pending !== null) return this; this.button = jt; }; if (JThrowable.pending !== null) return this;
            } else { if (JThrowable.pending !== null) return this; if (JString.equals1("LeftTrigger", this.name)) { if (JThrowable.pending !== null) return this;
                this.button = "LT";
            } else { if (JThrowable.pending !== null) return this; if (JString.equals1("RightTrigger", this.name)) { if (JThrowable.pending !== null) return this;
                this.button = "RT";
            } else { if (JThrowable.pending !== null) return this;
                this.button = this.name;
            } } } if (JThrowable.pending !== null) return this;
            return this;
        }
}

