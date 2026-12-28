package org.allbinary.game.init;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Build;
import java.util.HashMap;
import java.util.WeakHashMap;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.util.BasicArrayList;
import javax.microedition.lcdui.Image;
import org.allbinary.game.layer.GDCameraProjection;
import org.allbinary.game.layout.GDScreenshot;
import org.allbinary.game.layout.GDUtil;
import org.microemu.android.device.AndroidDisplayGraphicsBase;

/** Android's window canvas is write-only. Render lit or captured scenes at logical size. */
public final class GDAndroidCameraProjection extends GDCameraProjection {
    private final GDAndroidScreenshot screenshots = new GDAndroidScreenshot();

    public GDAndroidCameraProjection() {
        GDScreenshot.install(this.screenshots);
    }

    private final HashMap<String, GDWorldImage[]> backdrops = new HashMap<>();
    private int zoomSave;

    @Override
    public void transform(final Graphics graphics, final double zoom) {
        if (!(graphics instanceof AndroidDisplayGraphicsBase)) { return; }
        final Canvas canvas = ((AndroidDisplayGraphicsBase) graphics).getCanvas();
        if (this.zoomSave > 0) {
            canvas.restoreToCount(this.zoomSave);
            this.zoomSave = 0;
        }
        if (zoom != 1.0 && zoom > 0) {
            final GDUtil util = GDUtil.getInstance();
            this.zoomSave = canvas.save();
            final float centerX = (canvas.getWidth() - graphics.getClipWidth()) / 2 + util.SceneWindowWidth() * 0.5f;
            final float centerY = (canvas.getHeight() - graphics.getClipHeight()) / 2 + util.SceneWindowHeight() * 0.5f;
            canvas.scale((float) zoom, (float) zoom, centerX, centerY);
        }
    }

    @Override
    public int clipViewport(final Graphics graphics, final int x, final int y, final int width, final int height) {
        if (!(graphics instanceof AndroidDisplayGraphicsBase)) { return -1; }
        final Canvas canvas = ((AndroidDisplayGraphicsBase) graphics).getCanvas();
        final int saved = canvas.save();
        // The display adapter adds the physical border to each logical draw position.
        final int left = x + (canvas.getWidth() - graphics.getClipWidth()) / 2;
        final int top = y + (canvas.getHeight() - graphics.getClipHeight()) / 2;
        canvas.clipRect(left, top, left + width, top + height);
        return saved;
    }

    @Override
    public boolean viewport(final Graphics graphics, final int x, final int y, final float scaleX, final float scaleY) {
        if (!(graphics instanceof AndroidDisplayGraphicsBase)) { return false; }
        final Canvas canvas = ((AndroidDisplayGraphicsBase) graphics).getCanvas();
        canvas.translate(x, y);
        canvas.scale(scaleX, scaleY, (canvas.getWidth() - graphics.getClipWidth()) / 2,
                (canvas.getHeight() - graphics.getClipHeight()) / 2);
        return true;
    }

    @Override
    public void restoreViewport(final Graphics graphics, final int saved, final int x, final int y, final int width, final int height) {
        if (saved >= 0) {
            ((AndroidDisplayGraphicsBase) graphics).getCanvas().restoreToCount(saved);
        }
    }

    @Override
    public void textBackdrop(final GDGameLayer layer, final String resource) throws Exception {
        if (!this.backdrops.containsKey(resource)) {
            final Bitmap source = Image.createImage("/" + resource).getBitmap();
            final int width = source.getWidth();
            final int height = source.getHeight();
            final int fill = source.getPixel(width / 7, height / 2);
            // A uniform inset with a contrasting center glyph is a replacement button skin.
            if (Color.alpha(fill) == 255 && fill == source.getPixel(width * 6 / 7, height / 2)
                    && fill == source.getPixel(width / 2, height / 4)
                    && fill == source.getPixel(width / 2, height * 3 / 4)
                    && fill != source.getPixel(width / 2, height / 2)) {
                final Bitmap image = source.copy(Bitmap.Config.ARGB_8888, true);
                final Canvas canvas = new Canvas(image);
                final Paint paint = new Paint();
                paint.setColor(fill);
                canvas.drawRect(width / 7f, height / 4f, width * 6f / 7f, height * 3f / 4f, paint);
                this.backdrops.put(resource, new GDWorldImage[]{new GDWorldImage(Image.createImageBitmap(image))});
            } else {
                this.backdrops.put(resource, new GDWorldImage[0]);
            }
        }
        final GDWorldImage[] panel = this.backdrops.get(resource);
        if (panel.length != 0) { layer.worldImage = panel; }
    }

    private final WeakHashMap<GDWorldImage, HashMap<String, GDWorldImage[]>> captions = new WeakHashMap<>();

    private String buttonName(final GDGameLayer button) {
        return button.gdObject.getAnimationFromIndex(button.gdObject.animation);
    }

    private GDWorldImage[] caption(final Bitmap skin, final String label) {
        final Bitmap image = skin.copy(Bitmap.Config.ARGB_8888, true);
        final Canvas canvas = new Canvas(image);
        final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setTypeface(Typeface.DEFAULT_BOLD);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTextSize(image.getHeight() * 0.35f);
        final float fit = image.getWidth() * 0.9f / Math.max(1f, paint.measureText(label));
        paint.setTextSize(paint.getTextSize() * Math.min(1f, fit));
        final float x = image.getWidth() / 2f;
        final float y = (image.getHeight() - paint.ascent() - paint.descent()) / 2f;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1f, paint.getTextSize() / 7f));
        paint.setColor(Color.BLACK);
        canvas.drawText(label, x, y, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.WHITE);
        canvas.drawText(label, x, y, paint);
        return new GDWorldImage[]{new GDWorldImage(Image.createImageBitmap(image))};
    }

    @Override
    public void labelButtons(final BasicArrayList buttons) {
        if (Build.VERSION.SDK_INT < 12 || buttons.size() < 2) { return; }
        // Compare the original frames before replacing any of the selections.
        for (int i = 0; i < buttons.size(); i++) {
            final GDGameLayer button = (GDGameLayer) buttons.get(i);
            if (button.worldImage.length != 1) { continue; }
            final GDWorldImage frame = button.worldImage[0];
            final String label = this.buttonName(button);
            if (label.isEmpty()) { continue; }
            if (!this.captions.containsKey(frame)) { this.captions.put(frame, new HashMap<>()); }
            final HashMap<String, GDWorldImage[]> labels = this.captions.get(frame);
            if (labels.containsKey(label)) { continue; }
            final Bitmap skin = frame.getSource().getBitmap();
            for (int j = 0; j < buttons.size(); j++) {
                final GDGameLayer other = (GDGameLayer) buttons.get(j);
                if (other == button || other.worldImage.length != 1) { continue; }
                final String alternative = this.buttonName(other);
                if (!alternative.isEmpty() && !alternative.equals(label)
                        && skin.sameAs(other.worldImage[0].getSource().getBitmap())) {
                    labels.put(label, this.caption(skin, label));
                    break;
                }
            }
        }
        for (int i = 0; i < buttons.size(); i++) {
            final GDGameLayer button = (GDGameLayer) buttons.get(i);
            if (button.worldImage.length != 1) { continue; }
            final GDWorldImage frame = button.worldImage[0];
            if (!this.captions.containsKey(frame)) { continue; }
            final HashMap<String, GDWorldImage[]> labels = this.captions.get(frame);
            final String label = this.buttonName(button);
            if (labels.containsKey(label)) { button.worldImage = labels.get(label); }
        }
    }

    private Image frame = Image.createImageD();
    private int width;
    private int height;

    @Override
    public Graphics beginLighting(final Graphics graphics) {
        final GDUtil layout = GDUtil.getInstance();
        final int sceneWidth = layout.SceneWindowWidth();
        final int sceneHeight = layout.SceneWindowHeight();
        if (sceneWidth <= 0 || sceneHeight <= 0) { return graphics; }
        if (this.width != sceneWidth || this.height != sceneHeight) {
            this.frame = Image.createImageWH(sceneWidth, sceneHeight);
            this.width = sceneWidth;
            this.height = sceneHeight;
        }
        return this.frame.getGraphics();
    }

    @Override
    public boolean readFrame(final Graphics graphics, final int[] pixels, final int width, final int height) {
        if (graphics != this.frame.getGraphics() || width != this.width || height != this.height) { return false; }
        this.frame.getRGB(pixels, 0, width, 0, 0, width, height);
        return true;
    }

    @Override
    public void publishFrame(final Graphics scene) {
        if (this.width > 0 && this.height > 0 && scene == this.frame.getGraphics()) {
            this.frame = this.screenshots.publish(this.frame);
        }
    }

    @Override
    public void finishLighting(final Graphics screen, final Graphics scene) {
        if (screen == scene || scene != this.frame.getGraphics()) { return; }
        final int color = screen.getColor();
        try {
            screen.setColor(0xffffffff);
            screen.drawImage(this.frame, 0, 0, Graphics.TOP | Graphics.LEFT);
        } finally {
            screen.setColor(color);
        }
    }
}
