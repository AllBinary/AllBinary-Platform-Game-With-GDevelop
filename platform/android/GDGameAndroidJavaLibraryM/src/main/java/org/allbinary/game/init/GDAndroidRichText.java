package org.allbinary.game.init;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.os.Build;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.CharacterStyle;
import android.text.style.ForegroundColorSpan;
import android.text.style.MetricAffectingSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Locale;
import java.util.WeakHashMap;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDRichText;

/** Draw formatted text using Android's span and line-breaking implementation. */
public final class GDAndroidRichText extends GDRichText.Renderer {
    private final WeakHashMap<GDRichText, Frame> frames = new WeakHashMap<>();

    private static final class Spacing extends MetricAffectingSpan {
        private static final Method[] SET_SPACING = Spacing.spacingMethod();
        private final int pixels;
        Spacing(final int pixels) { this.pixels = pixels; }

        // The Android 4.1 compile API predates Paint.setLetterSpacing. Resolve it once where available.
        private static Method[] spacingMethod() {
            if (Build.VERSION.SDK_INT >= 21) {
                try {
                    return new Method[]{Paint.class.getMethod("setLetterSpacing", Float.TYPE)};
                } catch (final NoSuchMethodException ignored) {
                    // Older vendor implementations retain the font's native spacing.
                }
            }
            return new Method[0];
        }
        @Override
        public void updateDrawState(final TextPaint paint) {
            if (Spacing.SET_SPACING.length == 0) { return; }
            try {
                Spacing.SET_SPACING[0].invoke(paint, this.pixels / Math.max(1f, paint.getTextSize()));
            } catch (final IllegalAccessException | InvocationTargetException ignored) {
                // Preserve native spacing if a device cannot apply the optional span.
            }
        }
        @Override
        public void updateMeasureState(final TextPaint paint) { this.updateDrawState(paint); }
    }

    private static final class Glow extends CharacterStyle {
        private final int color;
        private final int offset;
        Glow(final int color, final int offset) {
            this.color = color;
            this.offset = offset;
        }
        @Override
        public void updateDrawState(final TextPaint paint) {
            paint.setShadowLayer(2f, this.offset, this.offset, this.color);
        }
    }

    private static String font(final String family) {
        if ("times".equalsIgnoreCase(family) || "times new roman".equalsIgnoreCase(family)) { return "serif"; }
        if ("courier".equalsIgnoreCase(family)) { return "monospace"; }
        return family;
    }

    private static final class Tag {
        private final String name;
        private final int start;
        private final CharacterStyle style;

        Tag(final String text, final int start) {
            final int split = text.indexOf('=');
            this.name = (split < 0 ? text : text.substring(0, split)).toLowerCase(Locale.ROOT);
            this.start = start;
            final String value = split < 0 ? "" : text.substring(split+1).trim();
            switch (this.name) {
                case "b": this.style = new StyleSpan(Typeface.BOLD); break;
                case "i": this.style = new StyleSpan(Typeface.ITALIC); break;
                case "s": this.style = new StrikethroughSpan(); break;
                case "u": this.style = new UnderlineSpan(); break;
                case "size": this.style = new AbsoluteSizeSpan(Math.max(1, Math.min(512, Integer.parseInt(value)))); break;
                case "spacing": this.style = new Spacing(Integer.parseInt(value)); break;
                case "font": this.style = new TypefaceSpan(GDAndroidRichText.font(value)); break;
                case "color": this.style = new ForegroundColorSpan(Color.parseColor(value)); break;
                case "outline": this.style = new Glow(Color.parseColor(value), 0); break;
                case "shadow": this.style = new Glow(Color.parseColor(value), 2); break;
                default: throw new IllegalArgumentException(text);
            }
        }

        void apply(final SpannableStringBuilder target) {
            if (target.length() > this.start) {
                target.setSpan(this.style, this.start, target.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }
    }

    private static SpannableStringBuilder parse(final String source, final boolean markup) {
        if (!markup) { return new SpannableStringBuilder(source); }
        final SpannableStringBuilder result = new SpannableStringBuilder();
        final ArrayList<Tag> open = new ArrayList<>();
        for (int i=0; i<source.length(); i++) {
            if (source.charAt(i)=='[') {
                final int close = source.indexOf(']', i+1);
                if (close>i+1) {
                    final String tag = source.substring(i+1, close);
                    if (tag.startsWith("/")) {
                        final String name = tag.substring(1);
                        if (!open.isEmpty() && open.get(open.size()-1).name.equalsIgnoreCase(name)) {
                            open.remove(open.size()-1).apply(result);
                            i=close;
                            continue;
                        }
                    } else {
                        try {
                            open.add(new Tag(tag,result.length()));
                            i=close;
                            continue;
                        } catch (final IllegalArgumentException ignored) {
                            // Preserve unsupported or malformed markup as literal text.
                        }
                    }
                }
            }
            result.append(source.charAt(i));
        }
        for (final Tag tag:open) { tag.apply(result); }
        return result;
    }

    private static final class Frame {
        private String source = "";
        private String family = "";
        private String alignment = "";
        private int size;
        private int wrap;
        private int color;
        private int outline;
        private int outlineWidth;
        private boolean markup;
        private int width;
        private int height;
        private int opacity = -1;
        private int[] pixels = new int[0];
        private int[] output = new int[0];

        void prepare(final String text, final GDRichText style, final GDGameLayer layer) {
            if (this.width>0 && this.source.equals(text) && this.size==style.size && this.wrap==style.wrap
                    && this.color==style.color && this.family.equals(style.family) && this.alignment.equals(style.align)
                    && this.markup==style.markup && this.outline==style.outline && this.outlineWidth==style.outlineWidth) { return; }
            this.source=text;
            this.family=style.family;
            this.alignment=style.align;
            this.color=style.color;
            this.outline=style.outline;
            this.outlineWidth=style.outlineWidth;
            this.size=style.size;
            this.markup=style.markup;
            this.wrap=style.wrap;
            final SpannableStringBuilder parsed=GDAndroidRichText.parse(text,this.markup);
            final TextPaint paint=new TextPaint(Paint.ANTI_ALIAS_FLAG);
            paint.setTypeface(Typeface.create(GDAndroidRichText.font(this.family),Typeface.NORMAL));
            paint.setTextSize(Math.max(1,this.size));
            paint.setColor(0xff000000 | this.color);
            final Layout.Alignment align="center".equals(this.alignment) ? Layout.Alignment.ALIGN_CENTER
                    : "right".equals(this.alignment) ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
            final int desired=this.wrap>0 ? this.wrap : (int)Math.ceil(Layout.getDesiredWidth(parsed,paint));
            this.width=Math.min(4096,Math.max(1,desired));
            final StaticLayout layout=new StaticLayout(parsed,paint,this.width,align,1f,0f,false);
            this.height=Math.min(Math.min(4096,2097152/this.width),Math.max(1,layout.getHeight()));
            final Bitmap bitmap=Bitmap.createBitmap(this.width,this.height,Bitmap.Config.ARGB_8888);
            try {
                final Canvas canvas = new Canvas(bitmap);
                if (!this.markup && this.outlineWidth > 0) {
                    paint.setColor(0xff000000 | this.outline);
                    paint.setStrokeJoin(Paint.Join.ROUND);
                    paint.setStrokeWidth(this.outlineWidth * 2f);
                    paint.setStyle(Paint.Style.STROKE);
                    layout.draw(canvas);
                    paint.setStyle(Paint.Style.FILL);
                    paint.setColor(0xff000000 | this.color);
                }
                layout.draw(canvas);
                if (this.pixels.length != this.width*this.height) {
                    this.pixels=new int[this.width*this.height];
                    this.output=new int[this.pixels.length];
                }
                bitmap.getPixels(this.pixels,0,this.width,0,0,this.width,this.height);
            } finally {
                bitmap.recycle();
            }
            this.opacity=-1;
            style.drawnLines=layout.getLineCount();
            style.drawnStyles=parsed.getSpans(0,parsed.length(),CharacterStyle.class).length;
            layer.setTextGeometry(this.width,this.height);
        }
    }

    @Override
    public boolean paint(final GDRichText style, final Graphics graphics, final GDGameLayer layer, final int x, final int y) {
        Frame frame=this.frames.get(style);
        if (frame==null) {
            frame=new Frame();
            this.frames.put(style,frame);
        }
        frame.prepare(layer.Text(),style,layer);
        final int alpha=Math.min(255,Math.max(0,(int)layer.gdObject.opacity));
        if (alpha==0) { return true; }
        if (frame.opacity!=alpha && alpha<255) {
            for (int i=0; i<frame.pixels.length; i++) {
                final int pixel=frame.pixels[i];
                frame.output[i]=((pixel>>>24)*alpha/255<<24) | (pixel&0xffffff);
            }
        }
        frame.opacity=alpha;
        graphics.drawRGB(alpha==255?frame.pixels:frame.output,0,frame.width,x,y,frame.width,frame.height,true);
        return true;
    }
}