// Generated Code Do Not Modify
module org_allbinary_game_layer_GDButtonEffect;

import jall;
static import javax_microedition_lcdui_Graphics;
static import javax_microedition_lcdui_Image;
static import org_allbinary_game_layer_GDRichText;
static import org_allbinary_game_layer_GDWorldImage;
static import org_allbinary_game_layer_GDGameLayer;

//State transitions for built-in sprite button effects with a single idle frame.
final class GDButtonEffect : JObjectBase
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias Image = javax_microedition_lcdui_Image.Image;
    alias GDRichText = org_allbinary_game_layer_GDRichText.GDRichText;
    alias GDWorldImage = org_allbinary_game_layer_GDWorldImage.GDWorldImage;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private string mode = ""; alias mode_jfield = mode;
    private string state = ""; alias state_jfield = state;
    private string target_jfield = "";
    private string easing = ""; alias easing_jfield = easing;
    private long start; alias start_jfield = start;
    private long duration; alias duration_jfield = duration;
    private double from = 0; alias from_jfield = from;
    private double to = 0; alias to_jfield = to;
    private double value_jfield = 0;
    private int color_jfield = 0xffffff;
    private int fromColor; alias fromColor_jfield = fromColor;
    private int toColor; alias toColor_jfield = toColor;
    private int[] source; alias source_jfield = source;
    private int[] output; alias output_jfield = output;
    private int width; alias width_jfield = width;
    private int height; alias height_jfield = height;
    private int drawWidth; alias drawWidth_jfield = drawWidth;
    private int drawHeight; alias drawHeight_jfield = drawHeight;
    private int thickness; alias thickness_jfield = thickness;
    private int edge; alias edge_jfield = edge;
    private bool outlined; alias outlined_jfield = outlined;
    private int[] outline; alias outline_jfield = outline;
    private static __gshared GDButtonEffect jcell_EMPTY;
    static ref GDButtonEffect EMPTY() { jclinit(); return jcell_EMPTY; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_EMPTY = new GDButtonEffect();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDButtonEffect()
{
    this.source = jnewArray!(int[])(0);
    this.output = jnewArray!(int[])(0);
    this.outline = jnewArray!(int[])(0);
}
    

    this()
    {
        this.jfields_GDButtonEffect();
    }
    

    this(string mode, string asset, int thickness, string outline)
    {
        this.jfields_GDButtonEffect();
        this.mode = mode;
        this.thickness = thickness;
        if (!jstring_isEmpty(outline)) {
            this.edge = GDRichText.rgb(outline);
        }
        if (jstring_endsWith(mode, "ButtonAnimationName") || jstring_endsWith(mode, "ButtonAngleTween")) {
            return;
        }
        Image image = GDWorldImage.load(asset);
        this.width_jfield = image.getWidth();
        this.height_jfield = image.getHeight();
        this.source = jnewArray!(int[])(this.width_jfield * this.height_jfield);
        image.getRGB(this.source, 0, this.width_jfield, 0, 0, this.width_jfield, this.height_jfield);
    }
    

    string target()
    {
        return this.target_jfield;
    }
    

    double value()
    {
        return this.value_jfield;
    }
    

    int color()
    {
        return this.color_jfield;
    }
    

    private double ease(double t)
    {
        if (jstring_equals("easeOutQuad", this.easing)) {
            return t * (2.0 - t);
        }
        if (jstring_equals("easeInOutQuad", this.easing)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        if (jstring_equals("easeOutBounce", this.easing)) {
            if (t < 1.0 / 2.75) {
                return 7.5625 * t * t;
            }
            double shift = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            double bump = t - shift / 2.75;
            return 7.5625 * bump * bump + ((shift == 1.5 ? 0.75 : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return t;
    }
    

    void update(GDGameLayer layer, string next, string requested, long now, string easing, long millis)
    {
        bool changed = !jstring_equals(next, this.state);
        if (changed) {
            this.duration = (jstring_isEmpty(this.state) ? 0 : millis);
            this.state = next;
            this.start = now;
            this.easing = easing;
            this.target_jfield = requested;
            if (jstring_endsWith(this.mode, "ButtonAnimationName")) {
                if (!jstring_isEmpty(requested) && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                return;
            }
            if (jstring_endsWith(this.mode, "ButtonColorTintTween")) {
                this.fromColor = this.color_jfield;
                this.toColor = GDRichText.rgb(requested);
            } else if (!jstring_endsWith(this.mode, "ButtonObjectEffects")) {
                this.from = this.value_jfield;
                this.to = Double.parseDouble(requested);
            }
        } else if (this.duration == 0L) {
            return;
        }
        long elapsed = Math.max(0, now - this.start);
        if (elapsed >= this.duration) {
            this.duration = 0L;
        }
        double progress = (this.duration == 0L ? 1 : this.ease(cast(double) (elapsed) / cast(double) (this.duration)));
        this.value_jfield = this.from + (this.to - this.from) * progress;
        if (jstring_endsWith(this.mode, "ButtonAngleTween")) {
            layer.gdObject.setAngle(jprim!(short)(Math.round(this.value_jfield)), layer);
            return;
        }
        if (jstring_endsWith(this.mode, "ButtonScaleTween")) {
            layer.gdObject.scaleX = cast(float) (this.value_jfield);
            layer.gdObject.scaleY = cast(float) (this.value_jfield);
        }
        if (jstring_endsWith(this.mode, "ButtonColorTintTween")) {
            this.color_jfield = 0;
            for (int shift = 0; shift <= 16; shift += 8) {
                int a = (jushr(this.fromColor, shift)) & 255;
                int b = (jushr(this.toColor, shift)) & 255;
                this.color_jfield |= jshl(jprim!(int)(Math.round(cast(double) (a) + cast(double) ((b - a)) * progress)), shift);
            }
        }
        this.rasterize(layer);
    }
    

    private void rasterize(GDGameLayer layer)
    {
        if (cast(int) this.source.length == 0) {
            return;
        }
        bool scale = jstring_endsWith(this.mode, "ButtonScaleTween");
        this.drawWidth = Math.max(1, (scale ? jprim!(int)(Math.round(cast(double) (this.width_jfield) * this.value_jfield)) : layer.gdObject.width_jfield));
        this.drawHeight = Math.max(1, (scale ? jprim!(int)(Math.round(cast(double) (this.height_jfield) * this.value_jfield)) : layer.gdObject.height_jfield));
        int count = this.drawWidth * this.drawHeight;
        if (cast(int) this.output.length < count) {
            this.output = jnewArray!(int[])(count);
        }
        bool grey = jstring_equals("BlackAndWhite", this.target_jfield);
        double brightness = (jstring_endsWith(this.mode, "ButtonObjectEffectTween") ? this.value_jfield : 1);
        double red = cast(double) ((this.color_jfield >> 16 & 255)) * brightness / 255.0;
        double green = cast(double) ((this.color_jfield >> 8 & 255)) * brightness / 255.0;
        double blue = cast(double) ((this.color_jfield & 255)) * brightness / 255.0;
        for (int y = 0; y < this.drawHeight; y++) {
            int row = (jdiv(y * this.height_jfield, this.drawHeight)) * this.width_jfield;
            for (int x = 0; x < this.drawWidth; x++) {
                int px = this.source[row + jdiv(x * this.width_jfield, this.drawWidth)];
                int r = Math.min(255, jdoubleToInt((cast(double) ((px >> 16 & 255)) * red)));
                int g = Math.min(255, jdoubleToInt((cast(double) ((px >> 8 & 255)) * green)));
                int b = Math.min(255, jdoubleToInt((cast(double) ((px & 255)) * blue)));
                int rgb = (grey ? ((r * 299 + g * 587 + b * 114) / 1000) * 0x010101 : r << 16 | g << 8 | b);
                this.output[y * this.drawWidth + x] = (px & cast(int) 0xff000000) | rgb;
            }
        }
        this.outlined = jstring_equals("Outline", this.target_jfield);
        if (this.outlined) {
            if (cast(int) this.outline.length != count) {
                this.outline = jnewArray!(int[])(count);
            }
            for (int i = 0; i < count; i++) {
                this.outline[i] = (this.output[i] & cast(int) 0xff000000) | this.edge;
            }
        }
    }
    

    bool paint(Graphics graphics, int x, int y)
    {
        if (cast(int) this.output.length == 0) {
            return false;
        }
        if (this.outlined) {
            for (int step = 0; step < 16; step++) {
                int dx = jprim!(int)(Math.round(cast(double) (this.thickness) * Math.cos(cast(double) (step) * Math.PI / 8.0)));
                int dy = jprim!(int)(Math.round(cast(double) (this.thickness) * Math.sin(cast(double) (step) * Math.PI / 8.0)));
                graphics.drawRGB(this.outline, 0, this.drawWidth, x + dx, y + dy, this.drawWidth, this.drawHeight, true);
            }
        }
        graphics.drawRGB(this.output, 0, this.drawWidth, x, y, this.drawWidth, this.drawHeight, true);
        return true;
    }
}

