// Generated Code Do Not Modify
// package org.allbinary.game.init
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.allbinary.game.layer.GDCameraProjection
// import org.allbinary.game.layout.GDUtil
// import org.eclipse.swt.graphics.Transform
// import org.eclipse.swt.graphics.ImageData
// import org.microemu.device.swt.SwtMutableImage
// import org.eclipse.swt.widgets.EclipseDisplay
// import org.microemu.device.swt.SwtDisplayGraphics

@global export class GDSwtCameraProjection extends GDCameraProjection {

    jclassName(): string {
        return "org.allbinary.game.init.GDSwtCameraProjection";
    }

    jinit_GDSwtCameraProjection_0(): GDSwtCameraProjection {
        super.jinit_GDCameraProjection_0();
        return this;
    }
    

    readFrame(graphics: Graphics | null, pixels: StaticArray<i32> | null, width: i32, height: i32): bool {
        if (JThrowable.pending !== null) return false;
        if (!((graphics instanceof SwtDisplayGraphics))) {
            return false;
        }
        let display: SwtDisplayGraphics | null = changetype<SwtDisplayGraphics | null>(graphics);
        if (!((display!.getImage() instanceof SwtMutableImage))) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let image: SwtMutableImage | null = changetype<SwtMutableImage | null>(display!.getImage()); if (JThrowable.pending !== null) return false;
        if (image!.getWidth() < width || image!.getHeight() < height) { if (JThrowable.pending !== null) return false;
            return false;
        } if (JThrowable.pending !== null) return false;
        let data: ImageData | null = jnp((changetype<Image | null>(image!.getImage()))).getImageData(); if (JThrowable.pending !== null) return false;
        if (!data!.palette!.isDirect) {
            return false;
        }
        for (let y: i32 = 0; y < height; y++) {
            data!.getPixels(0, y, width, pixels, y * width); if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        let red: i32 = data!.palette!.redMask;
        let green: i32 = data!.palette!.greenMask;
        let blue: i32 = data!.palette!.blueMask;
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            let r: i32 = JInteger.numberOfTrailingZeros(red); if (JThrowable.pending !== null) return false;
            let g: i32 = JInteger.numberOfTrailingZeros(green); if (JThrowable.pending !== null) return false;
            let b: i32 = JInteger.numberOfTrailingZeros(blue); if (JThrowable.pending !== null) return false;
            for (let i: i32 = 0; i < width * height; i++) {
                let pixel: i32 = JArrays.get(pixels, i); if (JThrowable.pending !== null) return false;
                JArrays.put(pixels, i, (((pixel & red) >>> r) << 16) | (((pixel & green) >>> g) << 8) | ((pixel & blue) >>> b)); if (JThrowable.pending !== null) return false;
            } if (JThrowable.pending !== null) return false;
        } if (JThrowable.pending !== null) return false;
        return true;
    }
    

    viewport(graphics: Graphics | null, x: i32, y: i32, scaleX: f32, scaleY: f32): bool {
        if (JThrowable.pending !== null) return false;
        if (!((graphics instanceof SwtDisplayGraphics))) {
            return false;
        }
        let transform: Transform | null = new Transform().jinit_Transform_1(EclipseDisplay.getDefault()); if (JThrowable.pending !== null) return false;
        { let jrv_N69204: bool = false;do {
            transform!.setElements(scaleX, 0, 0, scaleY, x, y); if (JThrowable.pending !== null) break;
            (changetype<SwtDisplayGraphics | null>(graphics))!.g!.setTransform(transform); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N69207 = JThrowable.take();
            transform!.dispose(); if (JThrowable.pending !== null) return false; if (JThrowable.pending === null) JThrowable.pending = jfin_N69207;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return jrv_N69204; } if (JThrowable.pending !== null) return false; }
        return true;
    }
    

    supportsSliderRotation(): bool {
        return true;
    }
    

    rotateSlider(graphics: Graphics | null, zoom: f64, angle: i32, centerX: i32, centerY: i32): void {
        if (JThrowable.pending !== null) return;
        if (!((graphics instanceof SwtDisplayGraphics))) {
            return;
        }
        let matrix: Transform | null = new Transform().jinit_Transform_1(EclipseDisplay.getDefault()); if (JThrowable.pending !== null) return;
        { do {
            let swt: SwtDisplayGraphics | null = changetype<SwtDisplayGraphics | null>(graphics);
            let util: GDUtil | null = GDUtil.getInstance(); if (JThrowable.pending !== null) break;
            let scale: f32 = (<f32>(zoom));
            matrix!.setElements(scale, 0, 0, scale, (<f32>((<f32>(util!.SceneWindowWidth())))) * ((<f32>1.0) - scale) / (<f32>2.0), (<f32>((<f32>(util!.SceneWindowHeight())))) * ((<f32>1.0) - scale) / (<f32>2.0)); if (JThrowable.pending !== null) break;
            matrix!.translate(centerX, centerY); if (JThrowable.pending !== null) break;
            matrix!.rotate(angle); if (JThrowable.pending !== null) break;
            matrix!.translate(-centerX, -centerY); if (JThrowable.pending !== null) break;
            swt!.g!.setTransform(matrix); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N69668 = JThrowable.take();
            matrix!.dispose(); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N69668;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    supportsWidthScale(): bool {
        return true;
    }
    

    scaleWidth(graphics: Graphics | null, widthScale: f32, originX: i32): Graphics | null {
        if (JThrowable.pending !== null) return null;
        if (!((graphics instanceof SwtDisplayGraphics))) {
            return graphics;
        }
        return new WidthGraphics().jinit_WidthGraphics_3(changetype<SwtDisplayGraphics | null>(graphics), widthScale, originX);
    }
    

    reflect(graphics: Graphics | null, zoom: f64, y: i32, height: i32): void {
        if (JThrowable.pending !== null) return;
        if (!((graphics instanceof SwtDisplayGraphics))) {
            return;
        }
        let matrix: Transform | null = new Transform().jinit_Transform_1(EclipseDisplay.getDefault()); if (JThrowable.pending !== null) return;
        { do {
            let util: GDUtil | null = GDUtil.getInstance(); if (JThrowable.pending !== null) break;
            let scale: f32 = (<f32>(zoom));
            matrix!.setElements(scale, 0, 0, -scale, (<f32>((<f32>(util!.SceneWindowWidth())))) * ((<f32>1.0) - scale) / (<f32>2.0), (<f32>((<f32>(util!.SceneWindowHeight())))) * ((<f32>1.0) - scale) / (<f32>2.0) + (<f32>((2 * y + height))) * scale); if (JThrowable.pending !== null) break;
            (changetype<SwtDisplayGraphics | null>(graphics))!.g!.setTransform(matrix); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N71852 = JThrowable.take();
            matrix!.dispose(); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N71852;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
    

    transform(graphics: Graphics | null, zoom: f64): void {
        if (JThrowable.pending !== null) return;
        if (!((graphics instanceof SwtDisplayGraphics))) {
            return;
        }
        let matrix: Transform | null = new Transform().jinit_Transform_1(EclipseDisplay.getDefault()); if (JThrowable.pending !== null) return;
        { do {
            let util: GDUtil | null = GDUtil.getInstance(); if (JThrowable.pending !== null) break;
            let scale: f32 = (<f32>(zoom));
            matrix!.setElements(scale, 0, 0, scale, (<f32>((<f32>(util!.SceneWindowWidth())))) * ((<f32>1.0) - scale) / (<f32>2.0), (<f32>((<f32>(util!.SceneWindowHeight())))) * ((<f32>1.0) - scale) / (<f32>2.0)); if (JThrowable.pending !== null) break;
            (changetype<SwtDisplayGraphics | null>(graphics))!.g!.setTransform(matrix); if (JThrowable.pending !== null) break;
        } while (false);
        { const jfin_N72478 = JThrowable.take();
            matrix!.dispose(); if (JThrowable.pending !== null) return; if (JThrowable.pending === null) JThrowable.pending = jfin_N72478;
        } if (JThrowable.pending === JThrowable.RETURN_SIGNAL) { JThrowable.pending = null; return; } if (JThrowable.pending !== null) return; }
    }
}

@global export class WidthGraphics extends SwtDisplayGraphics {

    jclassName(): string {
        return "org.allbinary.game.init.WidthGraphics";
    }
    scale: f32 = 0.0;
    origin: i32 = 0;

    jfields_WidthGraphics(): void {
        
        
    }
        

        jinit_WidthGraphics_3(graphics: SwtDisplayGraphics | null, scale: f32, origin: i32): WidthGraphics {
            if (JThrowable.pending !== null) return this;
            super.jinit_SwtDisplayGraphics_2(graphics!.g, graphics!.getImage());
            this.jfields_WidthGraphics(); if (JThrowable.pending !== null) return this;
            this.scale = scale;
            this.origin = origin;
            return this;
        }
        

        drawImage(image: Image | null, x: i32, y: i32, anchor: i32): void {
            if (JThrowable.pending !== null) return;
            let sourceWidth: i32 = image!.getWidth(); if (JThrowable.pending !== null) return;
            let height: i32 = image!.getHeight(); if (JThrowable.pending !== null) return;
            let width: i32 = JMath.roundf((<f32>(sourceWidth)) * this.scale); if (JThrowable.pending !== null) return;
            if (width <= 0) {
                return;
            }
            let left: i32 = this.origin + JMath.roundf((<f32>((x - this.origin))) * this.scale); if (JThrowable.pending !== null) return;
            let dx: i32 = ((anchor & Graphics.RIGHT) != 0 ? width : ((anchor & Graphics.HCENTER) != 0 ? width / 2 : 0)); if (JThrowable.pending !== null) return;
            let dy: i32 = ((anchor & Graphics.BOTTOM) != 0 ? height : ((anchor & Graphics.VCENTER) != 0 ? height / 2 : 0)); if (JThrowable.pending !== null) return;
            this.g!.drawImage(changetype<Image | null>(image!.getImage()), 0, 0, sourceWidth, height, left - dx, y - dy, width, height); if (JThrowable.pending !== null) return;
        }
}

