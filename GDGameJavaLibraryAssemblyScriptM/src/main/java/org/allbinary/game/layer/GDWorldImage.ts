// Generated Code Do Not Modify
// package org.allbinary.game.layer
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image

// Unscaled single-frame scene images, projected around the sprite center. 
@global export class GDWorldImage extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.GDWorldImage";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDWorldImage.jclinitDone) return;
        const jsaved = JThrowable.take(); GDWorldImage.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDWorldImage.jclinitDone = true;
        GDWorldImage.jclinit_loader(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_loader: Source | null = null;
    static get loader(): Source | null {
        GDWorldImage.jclinit();
        return GDWorldImage.jv_loader;
    }
    static set loader(value: Source | null) {
        GDWorldImage.jclinit();
        GDWorldImage.jv_loader = value;
    }
    static jclinit_loader(): void {
        GDWorldImage.jv_loader = new Source().jinit_Source_0();
    }
    source: Image | null = null;
    width: i32 = 0;
    height: i32 = 0;
    original: StaticArray<i32> | null = null;
    suppliedFrame: bool = false;
    rotated: StaticArray<i32> | null = null;
    lastWidth: i32 = 0;
    lastHeight: i32 = 0;
    lastAngle: i32 = 0;
    panelPixels: StaticArray<i32> | null = null;
    panelWidth: i32 = 0;
    panelHeight: i32 = 0;
    panelBorders: StaticArray<i32> | null = null;
    tiledPanel: bool = false;
    lastAlpha: i32 = 0;
    translucent: StaticArray<Image | null> | null = null;
    repeated: StaticArray<Image | null> | null = null;
    lastTint: i32 = 0;

    jfields_GDWorldImage(): void {
    
    
    
    this.original = new StaticArray<i32>(0);
    this.suppliedFrame = false;
    this.rotated = new StaticArray<i32>(0);
    this.lastWidth = 0;
    this.lastHeight = 0;
    this.lastAngle = -1;
    this.panelPixels = new StaticArray<i32>(0);
    this.panelWidth = 0;
    this.panelHeight = 0;
    this.panelBorders = new StaticArray<i32>(0);
    this.tiledPanel = false;
    this.lastAlpha = 255;
    this.translucent = new StaticArray<Image | null>(0);
    this.repeated = new StaticArray<Image | null>(0);
    this.lastTint = (<i32><u32>0xffffffff);
    }
    

    setFrame(pixels: StaticArray<i32> | null): void {
        if (JThrowable.pending !== null) return;
        if (pixels!.length != this.width * this.height) {
            { JThrowable.raise(new JIllegalArgumentException().jinit_JIllegalArgumentException_1("Incorrect frame dimensions")); return; }
        } if (JThrowable.pending !== null) return;
        if (this.original!.length != pixels!.length) {
            this.original = new StaticArray<i32>(pixels!.length);
        }
        JSystem.arraycopy(pixels, 0, this.original, 0, pixels!.length); if (JThrowable.pending !== null) return;
        this.suppliedFrame = true;
        this.lastAngle = -1;
    }
    

    static install(loader: Source | null): void {
        if (JThrowable.pending !== null) return;
        GDWorldImage.loader = loader;
    }
    

    static load(resource: string | null): Image | null {
        if (JThrowable.pending !== null) return null;
        return GDWorldImage.loader!.load(resource);
    }
    

    jinit_GDWorldImage_1_String(resource: string | null): GDWorldImage {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDWorldImage();
        { const jt = GDWorldImage.load(resource); if (JThrowable.pending !== null) return this; this.source = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.source!.getWidth(); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.source!.getHeight(); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    getSource(): Image | null {
        return this.source;
    }
    

    jinit_GDWorldImage_1_Image(image: Image | null): GDWorldImage {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDWorldImage();
        this.source = image;
        { const jt = image!.getWidth(); if (JThrowable.pending !== null) return this; this.width = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = image!.getHeight(); if (JThrowable.pending !== null) return this; this.height = jt; }; if (JThrowable.pending !== null) return this;
        return this;
    }
    

    filter(type: string | null, amount: i32, color: i32): GDWorldImage | null {
        if (JThrowable.pending !== null) return null;
        let pixels: StaticArray<i32> | null = new StaticArray<i32>(this.width * this.height);
        let result: StaticArray<i32> | null = new StaticArray<i32>(pixels!.length);
        this.source!.getRGB(pixels, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return null;
        let size: i32 = JMath.max(1, JMath.min(amount, JMath.max(this.width, this.height))); if (JThrowable.pending !== null) return null;
        let pixelate: bool = JString.equals1(type, "Pixelate"); if (JThrowable.pending !== null) return null;
        for (let y: i32 = 0; y < this.height; y++) {
            for (let x: i32 = 0; x < this.width; x++) {
                let index: i32 = y * this.width + x;
                if (pixelate) {
                    let sx: i32 = JMath.min(this.width - 1, jidiv(<i32>(x), <i32>(size)) * size + size / 2); if (JThrowable.pending !== null) return null;
                    let sy: i32 = JMath.min(this.height - 1, jidiv(<i32>(y), <i32>(size)) * size + size / 2); if (JThrowable.pending !== null) return null;
                    JArrays.put(result, index, JArrays.get(pixels, sy * this.width + sx)); if (JThrowable.pending !== null) return null;
                } else {
                    JArrays.put(result, index, JArrays.get(pixels, index)); if (JThrowable.pending !== null) return null;
                    if ((JArrays.get(pixels, index) >>> 24) > 0) { if (JThrowable.pending !== null) return null;
                        continue;
                    } if (JThrowable.pending !== null) return null;
                    for (let row: i32 = JMath.max(0, y - size); (row <= JMath.min(this.height - 1, y + size)) && JThrowable.pending === null; row++) {
                        for (let col: i32 = JMath.max(0, x - size); (col <= JMath.min(this.width - 1, x + size)) && JThrowable.pending === null; col++) {
                            if ((col - x) * (col - x) + (row - y) * (row - y) <= size * size && (JArrays.get(pixels, row * this.width + col) >>> 24) > 0) { if (JThrowable.pending !== null) return null;
                                JArrays.put(result, index, color); if (JThrowable.pending !== null) return null;
                                break;
                            } if (JThrowable.pending !== null) return null;
                        } if (JThrowable.pending !== null) return null;
                        if (JArrays.get(result, index) == color) { if (JThrowable.pending !== null) return null;
                            break;
                        } if (JThrowable.pending !== null) return null;
                    } if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return new GDWorldImage().jinit_GDWorldImage_1_Image(Image.createRGBImage(result, this.width, this.height, true));
    }
    

    static panelCoordinate(position: i32, span: i32, sourceSpan: i32, start: i32, end: i32, tiled: bool): i32 {
        if (JThrowable.pending !== null) return 0;
        let first: i32 = JMath.max(0, JMath.min(start, JMath.min(sourceSpan, span))); if (JThrowable.pending !== null) return 0;
        let last: i32 = JMath.max(0, JMath.min(end, JMath.min(sourceSpan, span) - first)); if (JThrowable.pending !== null) return 0;
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        let center: i32 = sourceSpan - first - last;
        if (center <= 0) {
            return JMath.min(first, sourceSpan - 1);
        } if (JThrowable.pending !== null) return 0;
        return first + ((tiled ? jirem(<i32>((position - first)), <i32>(center)) : jidiv(<i32>((position - first) * center), <i32>((span - first - last)))));
    }
    

    panel(graphics: Graphics | null, x: i32, y: i32, w: i32, h: i32, borders: StaticArray<i32> | null, tiled: bool): void {
        if (JThrowable.pending !== null) return;
        if (w <= 0 || h <= 0 || (<i64>(w)) * (<i64>(h)) > (<i64>4194304)) {
            return;
        }
        if (this.panelWidth != w || this.panelHeight != h || this.panelBorders != borders || this.tiledPanel != tiled) {
            if (this.original!.length == 0) {
                this.original = new StaticArray<i32>(this.width * this.height);
                this.source!.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            if (this.panelPixels!.length != w * h) {
                this.panelPixels = new StaticArray<i32>(w * h);
            }
            for (let row: i32 = 0; row < h; row++) {
                let sy: i32 = GDWorldImage.panelCoordinate(row, h, this.height, JArrays.get(borders, 1), JArrays.get(borders, 3), tiled); if (JThrowable.pending !== null) return;
                for (let col: i32 = 0; col < w; col++) {
                    let sx: i32 = GDWorldImage.panelCoordinate(col, w, this.width, JArrays.get(borders, 0), JArrays.get(borders, 2), tiled); if (JThrowable.pending !== null) return;
                    JArrays.put(this.panelPixels, row * w + col, JArrays.get(this.original, sy * this.width + sx)); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.panelWidth = w;
            this.panelHeight = h;
            this.panelBorders = borders;
            this.tiledPanel = tiled;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.panelPixels, 0, w, x, y, w, h, true); if (JThrowable.pending !== null) return;
    }
    

    tileImage(opacity: i32): Image | null {
        if (JThrowable.pending !== null) return null;
        if (opacity >= 255) {
            return this.source;
        }
        if (this.lastAlpha != opacity) {
            let tinted: StaticArray<i32> | null = new StaticArray<i32>(this.width * this.height);
            this.source!.getRGB(tinted, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return null;
            for (let i: i32 = 0; i < tinted!.length; i++) {
                let alpha: i32 = (JArrays.get(tinted, i) >>> 24) * opacity / 255; if (JThrowable.pending !== null) return null;
                JArrays.put(tinted, i, (JArrays.get(tinted, i) & 0xffffff) | (alpha << 24)); if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { const jt = StaticArray.fromArray<Image | null>([Image.createRGBImage(tinted, this.width, this.height, true)]); if (JThrowable.pending !== null) return null; this.translucent = jt; }; if (JThrowable.pending !== null) return null;
            this.lastAlpha = opacity;
        } if (JThrowable.pending !== null) return null;
        return JArrays.get(this.translucent, 0);
    }
    

    repeatedTile(): Image | null {
        if (JThrowable.pending !== null) return null;
        if (this.repeated!.length == 0) {
            let width: i32 = jidiv(<i32>(256), <i32>(this.width)) * this.width; if (JThrowable.pending !== null) return null;
            let height: i32 = jidiv(<i32>(256), <i32>(this.height)) * this.height; if (JThrowable.pending !== null) return null;
            let sourcePixels: StaticArray<i32> | null = new StaticArray<i32>(this.width * this.height);
            this.source!.getRGB(sourcePixels, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return null;
            let pixels: StaticArray<i32> | null = new StaticArray<i32>(width * height);
            for (let y: i32 = 0; y < height; y++) {
                for (let x: i32 = 0; x < width; x += this.width) {
                    JSystem.arraycopy(sourcePixels, (jirem(<i32>(y), <i32>(this.height))) * this.width, pixels, y * width + x, this.width); if (JThrowable.pending !== null) return null;
                } if (JThrowable.pending !== null) return null;
            } if (JThrowable.pending !== null) return null;
            { const jt = StaticArray.fromArray<Image | null>([Image.createRGBImage(pixels, width, height, true)]); if (JThrowable.pending !== null) return null; this.repeated = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return JArrays.get(this.repeated, 0);
    }
    

    tile(graphics: Graphics | null, x: i32, y: i32, w: i32, h: i32, offsetX: i32, offsetY: i32, opacity: i32): void {
        if (JThrowable.pending !== null) return;
        if (opacity <= 0) {
            return;
        }
        let repeat: bool = !this.suppliedFrame && opacity >= 255 && this.width > 0 && this.height > 0 && this.width <= 128 && this.height <= 128 && (<i64>(w)) * (<i64>(h)) > (<i64>256) * (<i64>256);
        let tile: Image | null = (this.suppliedFrame ? this.source : (repeat ? this.repeatedTile() : this.tileImage(opacity))); if (JThrowable.pending !== null) return;
        let tileWidth: i32 = tile!.getWidth(); if (JThrowable.pending !== null) return;
        let tileHeight: i32 = tile!.getHeight(); if (JThrowable.pending !== null) return;
        let left: i32 = JMath.max(x, graphics!.getClipX()); if (JThrowable.pending !== null) return;
        let top: i32 = JMath.max(y, graphics!.getClipY()); if (JThrowable.pending !== null) return;
        let right: i32 = JMath.min(x + w, graphics!.getClipX() + graphics!.getClipWidth()); if (JThrowable.pending !== null) return;
        let bottom: i32 = JMath.min(y + h, graphics!.getClipY() + graphics!.getClipHeight()); if (JThrowable.pending !== null) return;
        for (let row: i32 = top; row < bottom; ) {
            let sy: i32 = JMath.floorMod(row - y + offsetY, tileHeight); if (JThrowable.pending !== null) return;
            let rows: i32 = JMath.min(tileHeight - sy, bottom - row); if (JThrowable.pending !== null) return;
            for (let col: i32 = left; col < right; ) {
                let sx: i32 = JMath.floorMod(col - x + offsetX, tileWidth); if (JThrowable.pending !== null) return;
                let columns: i32 = JMath.min(tileWidth - sx, right - col); if (JThrowable.pending !== null) return;
                if (this.suppliedFrame) {
                    graphics!.drawRGB(this.original, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true); if (JThrowable.pending !== null) return;
                } else {
                    graphics!.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics.LEFT | Graphics.TOP); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
                col += columns;
            } if (JThrowable.pending !== null) return;
            row += rows;
        } if (JThrowable.pending !== null) return;
    }
    

    region(graphics: Graphics | null, x: i32, y: i32, maskX: i32, maskY: i32, maskWidth: i32, maskHeight: i32): void {
        if (JThrowable.pending !== null) return;
        let left: i32 = JMath.max(x, maskX); if (JThrowable.pending !== null) return;
        let top: i32 = JMath.max(y, maskY); if (JThrowable.pending !== null) return;
        let right: i32 = JMath.min(x + this.width, maskX + maskWidth); if (JThrowable.pending !== null) return;
        let bottom: i32 = JMath.min(y + this.height, maskY + maskHeight); if (JThrowable.pending !== null) return;
        if (left < right && top < bottom) {
            graphics!.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static tint(pixel: i32, tint: i32): i32 {
        if (tint == (<i32><u32>0xffffffff)) {
            return pixel;
        }
        let alpha: i32 = (pixel >>> 24) * (tint >>> 24) / 255; if (JThrowable.pending !== null) return 0;
        let red: i32 = (pixel >> 16 & 255) * (tint >> 16 & 255) / 255; if (JThrowable.pending !== null) return 0;
        let green: i32 = (pixel >> 8 & 255) * (tint >> 8 & 255) / 255; if (JThrowable.pending !== null) return 0;
        let blue: i32 = (pixel & 255) * (tint & 255) / 255; if (JThrowable.pending !== null) return 0;
        return alpha << 24 | red << 16 | green << 8 | blue;
    }
    

    draw_6(graphics: Graphics | null, x: i32, y: i32, angle: i32, w: i32, h: i32): void {
        if (JThrowable.pending !== null) return;
        this.draw_7(graphics, x, y, angle, w, h, (<i32><u32>0xffffffff)); if (JThrowable.pending !== null) return;
    }
    

    draw_7(graphics: Graphics | null, x: i32, y: i32, angle: i32, w: i32, h: i32, tint: i32): void {
        if (JThrowable.pending !== null) return;
        if (w <= 0 || h <= 0) {
            return;
        }
        let heading: i32 = JMath.floorMod(angle, 360); if (JThrowable.pending !== null) return;
        if (this.suppliedFrame && heading == 0 && w == this.width && h == this.height && tint == (<i32><u32>0xffffffff)) {
            graphics!.drawRGB(this.original, 0, w, x, y, w, h, true); if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (!this.suppliedFrame && ((tint == (<i32><u32>0xffffffff) && heading == 0 && w == this.width && h == this.height) || (<i64>(w)) * (<i64>(h)) > (<i64>1048576))) {
            let left: i32 = JMath.max(x, graphics!.getClipX()); if (JThrowable.pending !== null) return;
            let top: i32 = JMath.max(y, graphics!.getClipY()); if (JThrowable.pending !== null) return;
            let right: i32 = JMath.min(x + this.width, graphics!.getClipX() + graphics!.getClipWidth()); if (JThrowable.pending !== null) return;
            let bottom: i32 = JMath.min(y + this.height, graphics!.getClipY() + graphics!.getClipHeight()); if (JThrowable.pending !== null) return;
            if (left < right && top < bottom) {
                graphics!.drawRegion(this.source, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics.LEFT | Graphics.TOP); if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        let columns: i32 = (heading == 0 ? w : JMath.toInt(JMath.ceil(JMath.hypot(w, h)))); if (JThrowable.pending !== null) return;
        let rows: i32 = (heading == 0 ? h : columns);
        let drawX: i32 = x + (w - columns) / 2; if (JThrowable.pending !== null) return;
        let drawY: i32 = y + (h - rows) / 2; if (JThrowable.pending !== null) return;
        if (drawX + columns <= graphics!.getClipX() || drawY + rows <= graphics!.getClipY() || drawX >= graphics!.getClipX() + graphics!.getClipWidth() || drawY >= graphics!.getClipY() + graphics!.getClipHeight()) { if (JThrowable.pending !== null) return;
            return;
        } if (JThrowable.pending !== null) return;
        if (this.original!.length == 0) {
            this.original = new StaticArray<i32>(this.width * this.height);
            this.source!.getRGB(this.original, 0, this.width, 0, 0, this.width, this.height); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
        if (this.rotated!.length != columns * rows) {
            this.rotated = new StaticArray<i32>(columns * rows);
        }
        if (this.lastAngle != heading || this.lastWidth != w || this.lastHeight != h || this.lastTint != tint) {
            let cos: f64 = JMath.cos(JMath.toRadians(heading)); if (JThrowable.pending !== null) return;
            let sin: f64 = JMath.sin(JMath.toRadians(heading)); if (JThrowable.pending !== null) return;
            for (let row: i32 = 0; row < rows; row++) {
                let dy: f64 = (<f64>(row)) + 0.5 - (<f64>(rows)) * 0.5;
                for (let col: i32 = 0; col < columns; col++) {
                    let dx: f64 = (<f64>(col)) + 0.5 - (<f64>(columns)) * 0.5;
                    let sx: i32 = JMath.toInt(JMath.floor((<f64>(this.width)) * 0.5 + (cos * dx + sin * dy) * (<f64>(this.width)) / (<f64>(w)))); if (JThrowable.pending !== null) return;
                    let sy: i32 = JMath.toInt(JMath.floor((<f64>(this.height)) * 0.5 + (-sin * dx + cos * dy) * (<f64>(this.height)) / (<f64>(h)))); if (JThrowable.pending !== null) return;
                    JArrays.put(this.rotated, row * columns + col, (sx < 0 || sy < 0 || sx >= this.width || sy >= this.height ? 0 : GDWorldImage.tint(JArrays.get(this.original, sy * this.width + sx), tint))); if (JThrowable.pending !== null) return;
                } if (JThrowable.pending !== null) return;
            } if (JThrowable.pending !== null) return;
            this.lastWidth = w;
            this.lastHeight = h;
            this.lastAngle = heading;
            this.lastTint = tint;
        } if (JThrowable.pending !== null) return;
        graphics!.drawRGB(this.rotated, 0, columns, drawX, drawY, columns, rows, true); if (JThrowable.pending !== null) return;
    }
}

@global export class Source extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layer.Source";
    }

    jinit_Source_0(): Source {
        super.jinit_JObject_0();
        return this;
    }
        

        load(resource: string | null): Image | null {
            if (JThrowable.pending !== null) return null;
            return Image.createImage_1(jstr("/") + jstr(resource));
        }
}

