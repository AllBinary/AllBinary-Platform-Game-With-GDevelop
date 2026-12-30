// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import java.util.WeakHashMap
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.util.BasicArrayList

// Translate panel slider limits and steps to the native 0..100 thumb position. 
@global export class GDPanelControls extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDPanelControls";
    }
    values: JWeakHashMap | null = null;
    pending: JWeakHashMap | null = null;

    jfields_GDPanelControls(): void {
    this.values = new JWeakHashMap().jinit_JWeakHashMap_0();
    this.pending = new JWeakHashMap().jinit_JWeakHashMap_0();
    }

    jinit_GDPanelControls_0(): GDPanelControls {
        super.jinit_JObject_0();
        this.jfields_GDPanelControls();
        return this;
    }
    

    update(state: GDInstructionState | null, sliders: BasicArrayList | null, min_: f64, max_: f64, step: f64, initial: f64): void {
        if (JThrowable.pending !== null) return;
        for (let i: i32 = 0; (i < sliders!.size()) && JThrowable.pending === null; i++) {
            let slider: GDGameLayer | null = changetype<GDGameLayer | null>(sliders!.get(i)); if (JThrowable.pending !== null) return;
            if (!this.values!.containsKey(slider)) { if (JThrowable.pending !== null) return;
                let range: Range | null = new Range().jinit_Range_3(min_, max_, step); if (JThrowable.pending !== null) return;
                this.values!.put(slider, range); if (JThrowable.pending !== null) return;
                range!.assign(slider, (this.pending!.containsKey(slider) ? this.pending!.remove1(slider) : initial)); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            let range: Range | null = changetype<Range | null>(this.values!.get(slider)); if (JThrowable.pending !== null) return;
            if (!state!.enabled(slider, "PanelSpriteSlider")) { if (JThrowable.pending !== null) return;
                if (slider!.Value() != range!.percent) { if (JThrowable.pending !== null) return;
                    slider!.setValue(range!.percent); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                continue;
            } if (JThrowable.pending !== null) return;
            if (state!.pressing(slider)) { if (JThrowable.pending !== null) return;
                let x: i32 = state!.pressingX(slider); if (JThrowable.pending !== null) return;
                let width: i32 = JMath.max(1, slider!.getX2() - slider!.getXP()); if (JThrowable.pending !== null) return;
                range!.assign(slider, min_ + (max_ - min_) * (x - slider!.getXP()) / width); if (JThrowable.pending !== null) return;
            } else { if (JThrowable.pending !== null) return; if (slider!.Value() != range!.percent) { if (JThrowable.pending !== null) return;
                range!.assign(slider, min_ + (max_ - min_) * (<f64>((<f64>(slider!.Value())))) / 100.0); if (JThrowable.pending !== null) return;
            } } if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    set(layer: GDGameLayer | null, value: f64): void {
        if (JThrowable.pending !== null) return;
        if (this.values!.containsKey(layer)) { if (JThrowable.pending !== null) return;
            jnp(this.values!.get(layer)).assign(layer, value); if (JThrowable.pending !== null) return;
        } else { if (JThrowable.pending !== null) return;
            this.pending!.put(layer, jbox(value)); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    get(layer: GDGameLayer | null): f64 {
        if (JThrowable.pending !== null) return 0.0;
        return (this.values!.containsKey(layer) ? jnp(this.values!.get(layer)).value : layer!.Value());
    }
    

    reset(): void {
        if (JThrowable.pending !== null) return;
        this.values!.clear(); if (JThrowable.pending !== null) return;
        this.pending!.clear(); if (JThrowable.pending !== null) return;
    }
}

@global export class Range extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.Range";
    }
    min: f64 = 0.0;
    max: f64 = 0.0;
    step: f64 = 0.0;
    value: f64 = 0.0;
    percent: i32 = 0;

    jfields_Range(): void {
        
        
        
        this.value = 0.0;
        this.percent = 0;
    }
        

        jinit_Range_3(min_: f64, max_: f64, step: f64): Range {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_Range();
            this.min = min_;
            this.max = max_;
            this.step = step;
            return this;
        }
        

        assign(layer: GDGameLayer | null, input: f64): void {
            if (JThrowable.pending !== null) return;
            let normalized: f64 = (this.step > 0.0 ? this.min + JMath.round((input - this.min) / this.step) * this.step : input); if (JThrowable.pending !== null) return;
            { const jt = JMath.max(this.min, JMath.min(this.max, normalized)); if (JThrowable.pending !== null) return; this.value = jt; }; if (JThrowable.pending !== null) return;
            { const jt = (this.max > this.min ? (<i32>(JMath.round((this.value - this.min) * 100.0 / (this.max - this.min)))) : 0); if (JThrowable.pending !== null) return; this.percent = jt; }; if (JThrowable.pending !== null) return;
            layer!.setValue(this.percent); if (JThrowable.pending !== null) return;
        }
}

