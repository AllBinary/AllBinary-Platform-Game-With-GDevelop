// Generated Code Do Not Modify
// package org.allbinary.game.canvas

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
@global export class GDDeviceVibration extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDDeviceVibration";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDDeviceVibration.jclinitDone) return;
        const jsaved = JThrowable.take(); GDDeviceVibration.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDDeviceVibration.jclinitDone = true;
        GDDeviceVibration.jclinit_output(); if (JThrowable.pending !== null) return;
        GDDeviceVibration.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_output: Output | null = null;
    static get output(): Output | null {
        GDDeviceVibration.jclinit();
        return GDDeviceVibration.jv_output;
    }
    static set output(value: Output | null) {
        GDDeviceVibration.jclinit();
        GDDeviceVibration.jv_output = value;
    }
    static jclinit_output(): void {
        GDDeviceVibration.jv_output = new Output().jinit_Output_0();
    }
    @lazy static jv_platformInstalled: bool = false;
    static get platformInstalled(): bool {
        GDDeviceVibration.jclinit();
        return GDDeviceVibration.jv_platformInstalled;
    }
    static set platformInstalled(value: bool) {
        GDDeviceVibration.jclinit();
        GDDeviceVibration.jv_platformInstalled = value;
    }
    @lazy static jv_EMPTY: StaticArray<i32> | null = null;
    static get EMPTY(): StaticArray<i32> | null {
        GDDeviceVibration.jclinit();
        return GDDeviceVibration.jv_EMPTY;
    }
    static set EMPTY(value: StaticArray<i32> | null) {
        GDDeviceVibration.jclinit();
        GDDeviceVibration.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDDeviceVibration.jv_EMPTY = new StaticArray<i32>(0);
    }
    pattern: StaticArray<i32> | null = null;
    index: i32 = 0;
    remaining: i32 = 0;
    pulseCount_f: i32 = 0;
    lastPulse_f: i32 = 0;

    jfields_GDDeviceVibration(): void {
    this.pattern = GDDeviceVibration.EMPTY;
    this.index = 0;
    this.remaining = 0;
    this.pulseCount_f = 0;
    this.lastPulse_f = 0;
    }

    jinit_GDDeviceVibration_0(): GDDeviceVibration {
        super.jinit_JObject_0();
        this.jfields_GDDeviceVibration();
        return this;
    }
    

    static installPlatform(output: Output | null): void {
        if (JThrowable.pending !== null) return;
        GDDeviceVibration.output = output;
        GDDeviceVibration.platformInstalled = true;
    }
    

    static installDisplay(output: Output | null): void {
        if (JThrowable.pending !== null) return;
        if (!GDDeviceVibration.platformInstalled) {
            GDDeviceVibration.output = output;
        }
    }
    

    pulseCount(): i32 {
        return this.pulseCount_f;
    }
    

    lastPulse(): i32 {
        return this.lastPulse_f;
    }
    

    active(): bool {
        return this.index < this.pattern!.length;
    }
    

    stop(): void {
        if (JThrowable.pending !== null) return;
        if (this.active()) { if (JThrowable.pending !== null) return;
            GDDeviceVibration.output!.vibrate(0); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.pattern = GDDeviceVibration.EMPTY;
        this.index = 0;
        this.remaining = 0;
    }
    

    start(duration: i32): void {
        if (JThrowable.pending !== null) return;
        this.stop(); if (JThrowable.pending !== null) return;
        if (duration > 0) {
            this.play(StaticArray.fromArray<i32>([duration])); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    startPattern(text: string | null): void {
        if (JThrowable.pending !== null) return;
        let parts: StaticArray<string | null> | null = JString.split2(text, ",", -1); if (JThrowable.pending !== null) return;
        let values: StaticArray<i32> | null = new StaticArray<i32>(parts!.length);
        for (let i: i32 = 0; i < parts!.length; i++) {
            do {
                JArrays.put(values, i, JMath.max(0, JInteger.parseInt1(JString.trim0(jsnp(JArrays.get(parts, i)))))); if (JThrowable.pending !== null) break;
            } while (false); if (JThrowable.pending != null && JThrowable.pending instanceof JNumberFormatException) {
                let invalid: JNumberFormatException | null = changetype<JNumberFormatException | null>(JThrowable.take());
                return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        this.stop(); if (JThrowable.pending !== null) return;
        this.play(values); if (JThrowable.pending !== null) return;
    }
    

    play(values: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        this.pattern = values;
        { const jt = JArrays.get(values, 0); if (JThrowable.pending !== null) return; this.remaining = jt; }; if (JThrowable.pending !== null) return;
        this.advance_2(0, true); if (JThrowable.pending !== null) return;
    }
    

    advance_1(elapsed: i64): void {
        if (JThrowable.pending !== null) return;
        if (elapsed > (<i64>0)) {
            this.advance_2(elapsed, false); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    advance_2(elapsed: i64, starting: bool): void {
        if (JThrowable.pending !== null) return;
        if (!this.active()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let previous: i32 = this.index;
        let delta: i64 = JMath.max((<i64>0), elapsed); if (JThrowable.pending !== null) return;
        while ((this.active() && delta >= (<i64>(this.remaining))) && JThrowable.pending === null) {
            delta -= (<i64>(this.remaining));
            this.index++;
            if (this.active()) { if (JThrowable.pending !== null) return;
                { const jt = JArrays.get(this.pattern, this.index); if (JThrowable.pending !== null) return; this.remaining = jt; }; if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (!this.active()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        this.remaining -= (<i32>(delta));
        if ((this.index & 1) == 0 && (previous != this.index || starting)) {
            this.pulseCount_f++;
            { const jt = JArrays.get(this.pattern, this.index); if (JThrowable.pending !== null) return; this.lastPulse_f = jt; }; if (JThrowable.pending !== null) return;
            GDDeviceVibration.output!.vibrate(this.remaining); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class Output extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Output";
    }

    jinit_Output_0(): Output {
        super.jinit_JObject_0();
        return this;
    }
        

        vibrate(milliseconds: i32): void {
        }
}

