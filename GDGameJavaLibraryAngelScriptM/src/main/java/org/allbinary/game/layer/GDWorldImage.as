// Generated Code Do Not Modify
// package org.allbinary.game.layer

// Unscaled single-frame scene images, projected around the sprite center. 
class GDWorldImage : JObjectBase
{
    Image@ source_GDWorldImage;
    int width_GDWorldImage;
    int height_GDWorldImage;
    int[]@ original_GDWorldImage;
    bool suppliedFrame_GDWorldImage;
    int[]@ rotated_GDWorldImage;
    int lastWidth_GDWorldImage;
    int lastHeight_GDWorldImage;
    int lastAngle_GDWorldImage;
    int[]@ panelPixels_GDWorldImage;
    int panelWidth_GDWorldImage;
    int panelHeight_GDWorldImage;
    int[]@ panelBorders_GDWorldImage;
    bool tiledPanel_GDWorldImage;
    int lastAlpha_GDWorldImage;
    Image@[]@ translucent_GDWorldImage;
    Image@[]@ repeated_GDWorldImage;
    int lastTint_GDWorldImage;

    // Java field initializers run after the super constructor
    void jfields_GDWorldImage()
    {
    
    
    
    @this.original_GDWorldImage = array<int>(0);
    
    @this.rotated_GDWorldImage = array<int>(0);
    
    
    this.lastAngle_GDWorldImage = -1;
    @this.panelPixels_GDWorldImage = array<int>(0);
    
    
    @this.panelBorders_GDWorldImage = array<int>(0);
    
    this.lastAlpha_GDWorldImage = 255;
    @this.translucent_GDWorldImage = array<Image@>(0);
    @this.repeated_GDWorldImage = array<Image@>(0);
    this.lastTint_GDWorldImage = int(0xffffffff);
    }
    

    void setFrame(int[]@ pixels)
    {
        if (int(pixels.length()) != this.width_GDWorldImage * this.height_GDWorldImage) {
            jthrow(IllegalArgumentException().jinit_IllegalArgumentException("Incorrect frame dimensions"));
        }
        if (int(this.original_GDWorldImage.length()) != int(pixels.length())) {
            @this.original_GDWorldImage = array<int>(int(pixels.length()));
        }
        System::arraycopy(@pixels, 0, @this.original_GDWorldImage, 0, int(pixels.length()));
        this.suppliedFrame_GDWorldImage = true;
        this.lastAngle_GDWorldImage = -1;
    }
    

    GDWorldImage@ jinit_GDWorldImage(string resource)
    {
        this.jfields_GDWorldImage();
        @this.source_GDWorldImage = GDWorldImage::load(resource);
        this.width_GDWorldImage = this.source_GDWorldImage.getWidth();
        this.height_GDWorldImage = this.source_GDWorldImage.getHeight();
        return this;
    }
    

    Image@ getSource()
    {
        return this.source_GDWorldImage;
    }
    

    GDWorldImage@ jinit_GDWorldImage(Image@ image)
    {
        this.jfields_GDWorldImage();
        @this.source_GDWorldImage = image;
        this.width_GDWorldImage = image.getWidth();
        this.height_GDWorldImage = image.getHeight();
        return this;
    }
    

    GDWorldImage@ filter(string type, int amount, int color)
    {
        int[]@ pixels = array<int>(this.width_GDWorldImage * this.height_GDWorldImage);
        int[]@ result = array<int>(int(pixels.length()));
        this.source_GDWorldImage.getRGB(pixels, 0, this.width_GDWorldImage, 0, 0, this.width_GDWorldImage, this.height_GDWorldImage);
        int size = Math::max(1, Math::min(amount, Math::max(this.width_GDWorldImage, this.height_GDWorldImage)));
        bool pixelate = (type == "Pixelate");
        for (int y = 0; y < this.height_GDWorldImage; y++) {
            for (int x = 0; x < this.width_GDWorldImage; x++) {
                int index = y * this.width_GDWorldImage + x;
                if (pixelate) {
                    int sx = Math::min(this.width_GDWorldImage - 1, (size == -1 ? jdiv(size, x) : x / size) * size + size / 2);
                    int sy = Math::min(this.height_GDWorldImage - 1, (size == -1 ? jdiv(size, y) : y / size) * size + size / 2);
                    result[index] = pixels[sy * this.width_GDWorldImage + sx];
                } else {
                    result[index] = pixels[index];
                    if ((pixels[index] >> 24) > 0) {
                        continue;
                    }
                    for (int row = Math::max(0, y - size); row <= Math::min(this.height_GDWorldImage - 1, y + size); row++) {
                        for (int col = Math::max(0, x - size); col <= Math::min(this.width_GDWorldImage - 1, x + size); col++) {
                            if ((col - x) * (col - x) + (row - y) * (row - y) <= size * size && (pixels[row * this.width_GDWorldImage + col] >> 24) > 0) {
                                result[index] = color;
                                break;
                            }
                        }
                        if (result[index] == color) {
                            break;
                        }
                    }
                }
            }
        }
        return GDWorldImage().jinit_GDWorldImage(Image::createRGBImage(result, this.width_GDWorldImage, this.height_GDWorldImage, true));
    }
    

    void panel(Graphics@ graphics, int x, int y, int w, int h, int[]@ borders, bool tiled)
    {
        if (w <= 0 || h <= 0 || int64(w) * int64(h) > int64(4194304)) {
            return;
        }
        if (this.panelWidth_GDWorldImage != w || this.panelHeight_GDWorldImage != h || this.panelBorders_GDWorldImage !is borders || this.tiledPanel_GDWorldImage != tiled) {
            if (int(this.original_GDWorldImage.length()) == 0) {
                @this.original_GDWorldImage = array<int>(this.width_GDWorldImage * this.height_GDWorldImage);
                this.source_GDWorldImage.getRGB(this.original_GDWorldImage, 0, this.width_GDWorldImage, 0, 0, this.width_GDWorldImage, this.height_GDWorldImage);
            }
            if (int(this.panelPixels_GDWorldImage.length()) != w * h) {
                @this.panelPixels_GDWorldImage = array<int>(w * h);
            }
            for (int row = 0; row < h; row++) {
                int sy = GDWorldImage::panelCoordinate(row, h, this.height_GDWorldImage, borders[1], borders[3], tiled);
                for (int col = 0; col < w; col++) {
                    int sx = GDWorldImage::panelCoordinate(col, w, this.width_GDWorldImage, borders[0], borders[2], tiled);
                    this.panelPixels_GDWorldImage[row * w + col] = this.original_GDWorldImage[sy * this.width_GDWorldImage + sx];
                }
            }
            this.panelWidth_GDWorldImage = w;
            this.panelHeight_GDWorldImage = h;
            @this.panelBorders_GDWorldImage = borders;
            this.tiledPanel_GDWorldImage = tiled;
        }
        graphics.drawRGB(this.panelPixels_GDWorldImage, 0, w, x, y, w, h, true);
    }
    

    Image@ tileImage(int opacity)
    {
        if (opacity >= 255) {
            return this.source_GDWorldImage;
        }
        if (this.lastAlpha_GDWorldImage != opacity) {
            int[]@ tinted = array<int>(this.width_GDWorldImage * this.height_GDWorldImage);
            this.source_GDWorldImage.getRGB(tinted, 0, this.width_GDWorldImage, 0, 0, this.width_GDWorldImage, this.height_GDWorldImage);
            for (int i = 0; i < int(tinted.length()); i++) {
                int alpha = (tinted[i] >> 24) * opacity / 255;
                tinted[i] = (tinted[i] & int(0xffffff)) | (alpha << 24);
            }
            @this.translucent_GDWorldImage = array<Image@> = {Image::createRGBImage(tinted, this.width_GDWorldImage, this.height_GDWorldImage, true)};
            this.lastAlpha_GDWorldImage = opacity;
        }
        return this.translucent_GDWorldImage[0];
    }
    

    Image@ repeatedTile()
    {
        if (int(this.repeated_GDWorldImage.length()) == 0) {
            int width = (this.width_GDWorldImage == -1 ? jdiv(this.width_GDWorldImage, 256) : 256 / this.width_GDWorldImage) * this.width_GDWorldImage;
            int height = (this.height_GDWorldImage == -1 ? jdiv(this.height_GDWorldImage, 256) : 256 / this.height_GDWorldImage) * this.height_GDWorldImage;
            int[]@ sourcePixels = array<int>(this.width_GDWorldImage * this.height_GDWorldImage);
            this.source_GDWorldImage.getRGB(sourcePixels, 0, this.width_GDWorldImage, 0, 0, this.width_GDWorldImage, this.height_GDWorldImage);
            int[]@ pixels = array<int>(width * height);
            for (int y = 0; y < height; y++) {
                for (int x = 0; x < width; x += this.width_GDWorldImage) {
                    System::arraycopy(@sourcePixels, ((this.height_GDWorldImage == -1 ? jrem(this.height_GDWorldImage, y) : y % this.height_GDWorldImage)) * this.width_GDWorldImage, @pixels, y * width + x, this.width_GDWorldImage);
                }
            }
            @this.repeated_GDWorldImage = array<Image@> = {Image::createRGBImage(pixels, width, height, true)};
        }
        return this.repeated_GDWorldImage[0];
    }
    

    void tile(Graphics@ graphics, int x, int y, int w, int h, int offsetX, int offsetY, int opacity)
    {
        if (opacity <= 0) {
            return;
        }
        bool repeat = !this.suppliedFrame_GDWorldImage && opacity >= 255 && this.width_GDWorldImage > 0 && this.height_GDWorldImage > 0 && this.width_GDWorldImage <= 128 && this.height_GDWorldImage <= 128 && int64(w) * int64(h) > int64(256) * 256;
        Image@ tile = (this.suppliedFrame_GDWorldImage ? this.source_GDWorldImage : (repeat ? this.repeatedTile() : this.tileImage(opacity)));
        int tileWidth = tile.getWidth();
        int tileHeight = tile.getHeight();
        int left = Math::max(x, graphics.getClipX());
        int top = Math::max(y, graphics.getClipY());
        int right = Math::min(x + w, graphics.getClipX() + graphics.getClipWidth());
        int bottom = Math::min(y + h, graphics.getClipY() + graphics.getClipHeight());
        for (int row = top; row < bottom; ) {
            int sy = Math::floorMod(row - y + offsetY, tileHeight);
            int rows = Math::min(tileHeight - sy, bottom - row);
            for (int col = left; col < right; ) {
                int sx = Math::floorMod(col - x + offsetX, tileWidth);
                int columns = Math::min(tileWidth - sx, right - col);
                if (this.suppliedFrame_GDWorldImage) {
                    graphics.drawRGB(this.original_GDWorldImage, sy * tileWidth + sx, tileWidth, col, row, columns, rows, true);
                } else {
                    graphics.drawRegion(tile, sx, sy, columns, rows, 0, col, row, Graphics::LEFT | Graphics::TOP);
                }
                col += columns;
            }
            row += rows;
        }
    }
    

    void region(Graphics@ graphics, int x, int y, int maskX, int maskY, int maskWidth, int maskHeight)
    {
        int left = Math::max(x, maskX);
        int top = Math::max(y, maskY);
        int right = Math::min(x + this.width_GDWorldImage, maskX + maskWidth);
        int bottom = Math::min(y + this.height_GDWorldImage, maskY + maskHeight);
        if (left < right && top < bottom) {
            graphics.drawRegion(this.source_GDWorldImage, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics::LEFT | Graphics::TOP);
        }
    }
    

    void draw(Graphics@ graphics, int x, int y, int angle, int w, int h)
    {
        this.draw(graphics, x, y, angle, w, h, int(0xffffffff));
    }
    

    void draw(Graphics@ graphics, int x, int y, int angle, int w, int h, int tint)
    {
        if (w <= 0 || h <= 0) {
            return;
        }
        int heading = Math::floorMod(angle, 360);
        if (this.suppliedFrame_GDWorldImage && heading == 0 && w == this.width_GDWorldImage && h == this.height_GDWorldImage && tint == int(0xffffffff)) {
            graphics.drawRGB(this.original_GDWorldImage, 0, w, x, y, w, h, true);
            return;
        }
        if (!this.suppliedFrame_GDWorldImage && ((tint == int(0xffffffff) && heading == 0 && w == this.width_GDWorldImage && h == this.height_GDWorldImage) || int64(w) * int64(h) > 1048576)) {
            int left = Math::max(x, graphics.getClipX());
            int top = Math::max(y, graphics.getClipY());
            auto jo1 = x + this.width_GDWorldImage; int right = Math::min(jo1, graphics.getClipX() + graphics.getClipWidth());
            auto jo2 = y + this.height_GDWorldImage; int bottom = Math::min(jo2, graphics.getClipY() + graphics.getClipHeight());
            if (left < right && top < bottom) {
                graphics.drawRegion(this.source_GDWorldImage, left - x, top - y, right - left, bottom - top, 0, left, top, Graphics::LEFT | Graphics::TOP);
            }
            return;
        }
        int columns = (heading == 0 ? w : int(jdoubleToInt(Math::ceil(Math::hypot(w, h)))));
        int rows = (heading == 0 ? h : columns);
        int drawX = x + (w - columns) / 2;
        int drawY = y + (h - rows) / 2;
        if (drawX + columns <= graphics.getClipX() || drawY + rows <= graphics.getClipY() || drawX >= graphics.getClipX() + graphics.getClipWidth() || drawY >= graphics.getClipY() + graphics.getClipHeight()) {
            return;
        }
        if (int(this.original_GDWorldImage.length()) == 0) {
            @this.original_GDWorldImage = array<int>(this.width_GDWorldImage * this.height_GDWorldImage);
            this.source_GDWorldImage.getRGB(this.original_GDWorldImage, 0, this.width_GDWorldImage, 0, 0, this.width_GDWorldImage, this.height_GDWorldImage);
        }
        if (int(this.rotated_GDWorldImage.length()) != columns * rows) {
            @this.rotated_GDWorldImage = array<int>(columns * rows);
        }
        if (this.lastAngle_GDWorldImage != heading || this.lastWidth_GDWorldImage != w || this.lastHeight_GDWorldImage != h || this.lastTint_GDWorldImage != tint) {
            double cos = Math::cos(Math::toRadians(heading));
            double sin = Math::sin(Math::toRadians(heading));
            for (int row = 0; row < rows; row++) {
                double dy = double(row) + 0.5 - double(rows) * 0.5;
                for (int col = 0; col < columns; col++) {
                    double dx = double(col) + 0.5 - double(columns) * 0.5;
                    int sx = int(jdoubleToInt(Math::floor(double(this.width_GDWorldImage) * 0.5 + (double(w) == 0 ? jdiv(double(w), (cos * dx + sin * dy) * double(this.width_GDWorldImage)) : (cos * dx + sin * dy) * double(this.width_GDWorldImage) / double(w)))));
                    int sy = int(jdoubleToInt(Math::floor(double(this.height_GDWorldImage) * 0.5 + (double(h) == 0 ? jdiv(double(h), (-sin * dx + cos * dy) * double(this.height_GDWorldImage)) : (-sin * dx + cos * dy) * double(this.height_GDWorldImage) / double(h)))));
                    this.rotated_GDWorldImage[row * columns + col] = (sx < 0 || sy < 0 || sx >= this.width_GDWorldImage || sy >= this.height_GDWorldImage ? 0 : GDWorldImage::tint(this.original_GDWorldImage[sy * this.width_GDWorldImage + sx], tint));
                }
            }
            this.lastWidth_GDWorldImage = w;
            this.lastHeight_GDWorldImage = h;
            this.lastAngle_GDWorldImage = heading;
            this.lastTint_GDWorldImage = tint;
        }
        graphics.drawRGB(this.rotated_GDWorldImage, 0, columns, drawX, drawY, columns, rows, true);
    }
}

namespace GDWorldImage
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_loader = GDWorldImage_Source().jinit_GDWorldImage_Source();
    }

    GDWorldImage_Source@ jcell_loader;
    GDWorldImage_Source@ get_loader() property { jclinit(); return jcell_loader; }
    void set_loader(GDWorldImage_Source@ value) property { jclinit(); @jcell_loader = value; }
    

    void install(GDWorldImage_Source@ loader)
    {
        @GDWorldImage::loader = loader;
    }
    

    Image@ load(string resource)
    {
        return GDWorldImage::loader.load(resource);
    }
    

    int panelCoordinate(int position, int span, int sourceSpan, int start, int end, bool tiled)
    {
        int first = Math::max(0, Math::min(start, Math::min(sourceSpan, span)));
        int last = Math::max(0, Math::min(end, Math::min(sourceSpan, span) - first));
        if (position < first) {
            return position;
        }
        if (position >= span - last) {
            return sourceSpan - (span - position);
        }
        int center = sourceSpan - first - last;
        if (center <= 0) {
            return Math::min(first, sourceSpan - 1);
        }
        return first + ((tiled ? (center == -1 ? jrem(center, (position - first)) : (position - first) % center) : jdiv((span - first - last), (position - first) * center)));
    }
    

    int tint(int pixel, int tint)
    {
        if (tint == int(0xffffffff)) {
            return pixel;
        }
        int alpha = (pixel >> 24) * (tint >> 24) / 255;
        int red = (pixel >>> 16 & 255) * (tint >>> 16 & 255) / 255;
        int green = (pixel >>> 8 & 255) * (tint >>> 8 & 255) / 255;
        int blue = (pixel & 255) * (tint & 255) / 255;
        return alpha << 24 | red << 16 | green << 8 | blue;
    }
}

class GDWorldImage_Source : JObjectBase
{

    GDWorldImage_Source@ jinit_GDWorldImage_Source()
    {
        return this;
    }
        

        Image@ load(string resource)
        {
            return Image::createImage("/" + resource);
        }
}

