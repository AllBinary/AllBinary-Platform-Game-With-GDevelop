// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.canvas.GDProjectEditor

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
@global export class GDRenderView extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDRenderView";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDRenderView.jclinitDone) return;
        const jsaved = JThrowable.take(); GDRenderView.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDRenderView.jclinitDone = true;
        GDRenderView.jclinit_EMPTY(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_EMPTY: GDRenderView | null = null;
    static get EMPTY(): GDRenderView | null {
        GDRenderView.jclinit();
        return GDRenderView.jv_EMPTY;
    }
    static set EMPTY(value: GDRenderView | null) {
        GDRenderView.jclinit();
        GDRenderView.jv_EMPTY = value;
    }
    static jclinit_EMPTY(): void {
        GDRenderView.jv_EMPTY = new GDRenderView().jinit_GDRenderView_0();
    }
    layers: AllBinaryGameLayerManager | null = null;
    left: i32 = 0;
    top: i32 = 0;
    width: i32 = 0;
    height: i32 = 0;
    excluded: string | null = null;
    projectPart: string | null = null;

    jfields_GDRenderView(): void {
    this.layers = AllBinaryGameLayerManager.getNullInstance();
    this.left = 0;
    this.top = 0;
    this.width = 0;
    this.height = 0;
    this.excluded = "";
    this.projectPart = "";
    }

    jinit_GDRenderView_0(): GDRenderView {
        super.jinit_JObject_0();
        this.jfields_GDRenderView();
        return this;
    }
    

    showProject(part: string | null, width: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        this.width = width;
        this.height = height;
        this.projectPart = part;
    }
    

    capture(layers: AllBinaryGameLayerManager | null, left: i32, top: i32, width: i32, height: i32, excluded: string | null): void {
        if (JThrowable.pending !== null) return;
        this.layers = layers;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.excluded = excluded;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32, width: i32, height: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (JString.length0(this.projectPart) > 0) { if (JThrowable.pending !== null) return false;
            let color: i32 = graphics!.getColor(); if (JThrowable.pending !== null) return false;
            jnp<GDProjectEditor | null>(GDProjectEditor.getInstance()).paintPart(graphics, this.projectPart, x, y, this.width, this.height); if (JThrowable.pending !== null) return false;
            graphics!.setColor(color); if (JThrowable.pending !== null) return false;
            return true;
        } if (JThrowable.pending !== null) return false;
        if (this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0) {
            return false;
        }
        let clipX: i32 = graphics!.getClipX(); if (JThrowable.pending !== null) return false;
        let clipY: i32 = graphics!.getClipY(); if (JThrowable.pending !== null) return false;
        let clipW: i32 = graphics!.getClipWidth(); if (JThrowable.pending !== null) return false;
        let clipH: i32 = graphics!.getClipHeight(); if (JThrowable.pending !== null) return false;
        if (x >= clipX + clipW || y >= clipY + clipH || x + width <= clipX || y + height <= clipY) {
            return true;
        }
        let projection: GDCameraProjection | null = GDCameraProjection.getInstance(); if (JThrowable.pending !== null) return false;
        let saved: i32 = projection!.clipViewport(graphics, x, y, width, height); if (JThrowable.pending !== null) return false;
        let mapped: bool = false;
        { let jrv_N99277: bool = false;do {
            { const jt = projection!.viewport(graphics, x, y, (<f32>(width)) / (<f32>(this.width)), (<f32>(height)) / (<f32>(this.height))); if (JThrowable.pending !== null) break; mapped = jt; }; if (JThrowable.pending !== null) break;
            if (!mapped) {
                { jrv_N99277 = false; if (JThrowable.pending === null) JThrowable.pending = JThrowable.RETURN_SIGNAL; break; }
            } if (JThrowable.pending !== null) break;
            for (let i: i32 = this.layers!.getSize() - 1; (i >= 0) && JThrowable.pending === null; i--) {
                if (!((this.layers!.getLayerAt(i) instanceof GDGameLayer))) { if (JThrowable.pending !== null) break;
                    continue;
                } if (JThrowable.pending !== null) break;
                let item: GDGameLayer | null = changetype<GDGameLayer | null>(this.layers!.getLayerAt(i)); if (JThrowable.pending !== null) break;
                if (!item!.isVisible() || item!.isDestroyed() || item!.renderView != GDRenderView.EMPTY || JString.equals1(this.excluded, item!.gdObject!.name)) { if (JThrowable.pending !== null) break;
                    continue;
                } if (JThrowable.pending !== null) break;
                item!.paintView(graphics, this.left, this.top, true); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N99280 = JThrowable.take();
            if (mapped) {
                projection!.transform(graphics, 1.0); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
            projection!.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH); if (JThrowable.pending !== null) return false; if (JThrowable.pending === null) JThrowable.pending = jfin_N99280;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return jrv_N99277; } if (JThrowable.pending !== null) return false; }
        return true;
    }
}

