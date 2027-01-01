// Generated Code Do Not Modify
// package org.allbinary.game.layer

// State transitions for built-in sprite button effects with a single idle frame. 
class GDButtonEffect : JObjectBase
{
    string mode_GDButtonEffect;
    string state_GDButtonEffect;
    string target_GDButtonEffect;
    string easing_GDButtonEffect;
    int64 start_GDButtonEffect;
    int64 duration_GDButtonEffect;
    double from_GDButtonEffect;
    double to_GDButtonEffect;
    double value_GDButtonEffect;
    int color_GDButtonEffect;
    int fromColor_GDButtonEffect;
    int toColor_GDButtonEffect;
    int[]@ source_GDButtonEffect;
    int[]@ output_GDButtonEffect;
    int width_GDButtonEffect;
    int height_GDButtonEffect;
    int drawWidth_GDButtonEffect;
    int drawHeight_GDButtonEffect;
    int thickness_GDButtonEffect;
    int edge_GDButtonEffect;
    bool outlined_GDButtonEffect;
    int[]@ outline_GDButtonEffect;

    // Java field initializers run after the super constructor
    void jfields_GDButtonEffect()
    {
    this.mode_GDButtonEffect = "";
    this.state_GDButtonEffect = "";
    this.target_GDButtonEffect = "";
    this.easing_GDButtonEffect = "";
    
    
    
    
    
    this.color_GDButtonEffect = int(0xffffff);
    
    
    @this.source_GDButtonEffect = array<int>(0);
    @this.output_GDButtonEffect = array<int>(0);
    
    
    
    
    
    
    
    @this.outline_GDButtonEffect = array<int>(0);
    }
    

    GDButtonEffect@ jinit_GDButtonEffect()
    {
        this.jfields_GDButtonEffect();
        return this;
    }
    

    GDButtonEffect@ jinit_GDButtonEffect(string mode, string asset, int thickness, string outline)
    {
        this.jfields_GDButtonEffect();
        this.mode_GDButtonEffect = mode;
        this.thickness_GDButtonEffect = thickness;
        if (!outline.isEmpty()) {
            this.edge_GDButtonEffect = GDRichText::rgb(outline);
        }
        if (String::endsWith(mode, "ButtonAnimationName") || String::endsWith(mode, "ButtonAngleTween")) {
            return this;
        }
        Image@ image = GDWorldImage::load(asset);
        this.width_GDButtonEffect = image.getWidth();
        this.height_GDButtonEffect = image.getHeight();
        @this.source_GDButtonEffect = array<int>(this.width_GDButtonEffect * this.height_GDButtonEffect);
        image.getRGB(this.source_GDButtonEffect, 0, this.width_GDButtonEffect, 0, 0, this.width_GDButtonEffect, this.height_GDButtonEffect);
        return this;
    }
    

    string target()
    {
        return this.target_GDButtonEffect;
    }
    

    double value()
    {
        return this.value_GDButtonEffect;
    }
    

    int color()
    {
        return this.color_GDButtonEffect;
    }
    

    double ease(double t)
    {
        if (("easeOutQuad" == this.easing_GDButtonEffect)) {
            return t * (2.0 - t);
        }
        if (("easeInOutQuad" == this.easing_GDButtonEffect)) {
            return (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        }
        if (("easeOutBounce" == this.easing_GDButtonEffect)) {
            if (t < 1.0 / 2.75) {
                return (8514618045497344.0 / 1125899906842624.0) * t * t;
            }
            double shift = (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625));
            double bump = t - shift / 2.75;
            return (8514618045497344.0 / 1125899906842624.0) * bump * bump + ((shift == 1.5 ? (6755399441055744.0 / 1125899906842624.0 / 8.0) : (shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return t;
    }
    

    void update(GDGameLayer@ layer, string next, string requested, int64 now, string easing, int64 millis)
    {
        bool changed = !(next == this.state_GDButtonEffect);
        if (changed) {
            this.duration_GDButtonEffect = (this.state_GDButtonEffect.isEmpty() ? 0 : millis);
            this.state_GDButtonEffect = next;
            this.start_GDButtonEffect = now;
            this.easing_GDButtonEffect = easing;
            this.target_GDButtonEffect = requested;
            if (String::endsWith(this.mode_GDButtonEffect, "ButtonAnimationName")) {
                if (!requested.isEmpty() && layer.gdObject.setAnimation(layer.gdObject.getAnimation(requested))) {
                    layer.resetAnimation();
                }
                return;
            }
            if (String::endsWith(this.mode_GDButtonEffect, "ButtonColorTintTween")) {
                this.fromColor_GDButtonEffect = this.color_GDButtonEffect;
                this.toColor_GDButtonEffect = GDRichText::rgb(requested);
            } else if (!String::endsWith(this.mode_GDButtonEffect, "ButtonObjectEffects")) {
                this.from_GDButtonEffect = this.value_GDButtonEffect;
                this.to_GDButtonEffect = Double::parseDouble(requested);
            }
        } else if (this.duration_GDButtonEffect == 0) {
            return;
        }
        int64 elapsed = Math::max(0, now - this.start_GDButtonEffect);
        if (elapsed >= this.duration_GDButtonEffect) {
            this.duration_GDButtonEffect = 0;
        }
        double progress = (this.duration_GDButtonEffect == 0 ? 1 : this.ease((double(this.duration_GDButtonEffect) == 0 ? jdiv(double(this.duration_GDButtonEffect), double(elapsed)) : double(elapsed) / double(this.duration_GDButtonEffect))));
        this.value_GDButtonEffect = this.from_GDButtonEffect + (this.to_GDButtonEffect - this.from_GDButtonEffect) * progress;
        if (String::endsWith(this.mode_GDButtonEffect, "ButtonAngleTween")) {
            layer.gdObject.setAngle(int16(Math::round(this.value_GDButtonEffect)), layer);
            return;
        }
        if (String::endsWith(this.mode_GDButtonEffect, "ButtonScaleTween")) {
            layer.gdObject.scaleX = float(this.value_GDButtonEffect);
            layer.gdObject.scaleY = float(this.value_GDButtonEffect);
        }
        if (String::endsWith(this.mode_GDButtonEffect, "ButtonColorTintTween")) {
            this.color_GDButtonEffect = 0;
            for (int shift = 0; shift <= 16; shift += 8) {
                int a = (this.fromColor_GDButtonEffect >> shift) & 255;
                int b = (this.toColor_GDButtonEffect >> shift) & 255;
                this.color_GDButtonEffect |= int(Math::round(double(a) + double((b - a)) * progress)) << shift;
            }
        }
        this.rasterize(layer);
    }
    

    void rasterize(GDGameLayer@ layer)
    {
        if (int(this.source_GDButtonEffect.length()) == 0) {
            return;
        }
        bool scale = String::endsWith(this.mode_GDButtonEffect, "ButtonScaleTween");
        this.drawWidth_GDButtonEffect = Math::max(1, (scale ? int(Math::round(double(this.width_GDButtonEffect) * this.value_GDButtonEffect)) : layer.gdObject.width_GDButtonEffect));
        this.drawHeight_GDButtonEffect = Math::max(1, (scale ? int(Math::round(double(this.height_GDButtonEffect) * this.value_GDButtonEffect)) : layer.gdObject.height_GDButtonEffect));
        int count = this.drawWidth_GDButtonEffect * this.drawHeight_GDButtonEffect;
        if (int(this.output_GDButtonEffect.length()) < count) {
            @this.output_GDButtonEffect = array<int>(count);
        }
        bool grey = ("BlackAndWhite" == this.target_GDButtonEffect);
        double brightness = (String::endsWith(this.mode_GDButtonEffect, "ButtonObjectEffectTween") ? this.value_GDButtonEffect : 1);
        double red = double((this.color_GDButtonEffect >>> 16 & 255)) * brightness / 255.0;
        double green = double((this.color_GDButtonEffect >>> 8 & 255)) * brightness / 255.0;
        double blue = double((this.color_GDButtonEffect & 255)) * brightness / 255.0;
        for (int y = 0; y < this.drawHeight_GDButtonEffect; y++) {
            int row = ((this.drawHeight_GDButtonEffect == -1 ? jdiv(this.drawHeight_GDButtonEffect, y * this.height_GDButtonEffect) : y * this.height_GDButtonEffect / this.drawHeight_GDButtonEffect)) * this.width_GDButtonEffect;
            for (int x = 0; x < this.drawWidth_GDButtonEffect; x++) {
                int px = this.source_GDButtonEffect[row + (this.drawWidth_GDButtonEffect == -1 ? jdiv(this.drawWidth_GDButtonEffect, x * this.width_GDButtonEffect) : x * this.width_GDButtonEffect / this.drawWidth_GDButtonEffect)];
                int r = Math::min(255, int(jdoubleToInt((double((px >>> 16 & 255)) * red))));
                int g = Math::min(255, int(jdoubleToInt((double((px >>> 8 & 255)) * green))));
                int b = Math::min(255, int(jdoubleToInt((double((px & 255)) * blue))));
                int rgb = (grey ? ((r * 299 + g * 587 + b * 114) / 1000) * int(0x010101) : r << 16 | g << 8 | b);
                this.output_GDButtonEffect[y * this.drawWidth_GDButtonEffect + x] = (px & int(0xff000000)) | rgb;
            }
        }
        this.outlined_GDButtonEffect = ("Outline" == this.target_GDButtonEffect);
        if (this.outlined_GDButtonEffect) {
            if (int(this.outline_GDButtonEffect.length()) != count) {
                @this.outline_GDButtonEffect = array<int>(count);
            }
            for (int i = 0; i < count; i++) {
                this.outline_GDButtonEffect[i] = (this.output_GDButtonEffect[i] & int(0xff000000)) | this.edge_GDButtonEffect;
            }
        }
    }
    

    bool paint(Graphics@ graphics, int x, int y)
    {
        if (int(this.output_GDButtonEffect.length()) == 0) {
            return false;
        }
        if (this.outlined_GDButtonEffect) {
            for (int step = 0; step < 16; step++) {
                int dx = int(Math::round(double(this.thickness_GDButtonEffect) * Math::cos(double(step) * Math::PI / 8.0)));
                int dy = int(Math::round(double(this.thickness_GDButtonEffect) * Math::sin(double(step) * Math::PI / 8.0)));
                graphics.drawRGB(this.outline_GDButtonEffect, 0, this.drawWidth_GDButtonEffect, x + dx, y + dy, this.drawWidth_GDButtonEffect, this.drawHeight_GDButtonEffect, true);
            }
        }
        graphics.drawRGB(this.output_GDButtonEffect, 0, this.drawWidth_GDButtonEffect, x, y, this.drawWidth_GDButtonEffect, this.drawHeight_GDButtonEffect, true);
        return true;
    }
}

namespace GDButtonEffect
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_EMPTY = GDButtonEffect().jinit_GDButtonEffect();
    }

    GDButtonEffect@ jcell_EMPTY;
    GDButtonEffect@ get_EMPTY() property { jclinit(); return jcell_EMPTY; }
    void set_EMPTY(GDButtonEffect@ value) property { jclinit(); @jcell_EMPTY = value; }
}

