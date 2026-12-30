# Generated Code Do Not Modify

# State transitions for built-in sprite button effects with a single idle frame. 
package org::allbinary::game::layer::GDButtonEffect;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDButtonEffect'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{mode} = "";
    $self->{state} = "";
    $self->{target} = "";
    $self->{easing} = "";
    $self->{start} = 0 unless exists $self->{start};
    $self->{duration} = 0 unless exists $self->{duration};
    $self->{from} = 0.0 unless exists $self->{from};
    $self->{to} = 0.0 unless exists $self->{to};
    $self->{value} = 0.0 unless exists $self->{value};
    $self->{color} = 0xffffff;
    $self->{fromColor} = 0 unless exists $self->{fromColor};
    $self->{toColor} = 0 unless exists $self->{toColor};
    $self->{source} = [(0) x (0)];
    $self->{output} = [(0) x (0)];
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{drawWidth} = 0 unless exists $self->{drawWidth};
    $self->{drawHeight} = 0 unless exists $self->{drawHeight};
    $self->{thickness} = 0 unless exists $self->{thickness};
    $self->{edge} = 0 unless exists $self->{edge};
    $self->{outlined} = 0 unless exists $self->{outlined};
    $self->{outline} = [(0) x (0)];
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    die "No constructor of GDButtonEffect takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new4 {
    my ($class, $mode, $asset, $thickness, $outline) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{mode} = $mode;
        $self->{thickness} = $thickness;
        if (!((length($outline) == 0))) {
            $self->{edge} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($outline);
        }
        if ((substr($mode, -length("ButtonAnimationName")) eq "ButtonAnimationName") || (substr($mode, -length("ButtonAngleTween")) eq "ButtonAngleTween")) {
            return;
        }
        my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($asset);
        $self->{width} = $image->getWidth();
        $self->{height} = $image->getHeight();
        $self->{source} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($self->{source}, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
    return $self;
}


sub target {
    my ($self) = @_;
        return $self->{target};
}


sub value {
    my ($self) = @_;
        return $self->{value};
}


sub color {
    my ($self) = @_;
        return $self->{color};
}


sub ease {
    my ($self, $t) = @_;
        if (("easeOutQuad" eq ($self->{easing} // "\x{110000}"))) {
            return $t * (2.0 - $t);
        }
        if (("easeInOutQuad" eq ($self->{easing} // "\x{110000}"))) {
            return ($t < 0.5 ? 2.0 * $t * $t : 1.0 - 2.0 * (1.0 - $t) * (1.0 - $t));
        }
        if (("easeOutBounce" eq ($self->{easing} // "\x{110000}"))) {
            if ($t < 1.0 / 2.75) {
                return 7.5625 * $t * $t;
            }
            my $shift = ($t < 2.0 / 2.75 ? 1.5 : ($t < 2.5 / 2.75 ? 2.25 : 2.625));
            my $bump = $t - $shift / 2.75;
            return 7.5625 * $bump * $bump + (($shift == 1.5 ? 0.75 : ($shift == 2.25 ? 0.9375 : 0.984375)));
        }
        return $t;
}


# throws Exception
sub update {
    my ($self, $layer, $next, $requested, $now, $easing, $millis) = @_;
        my $changed = !(($next eq ($self->{state} // "\x{110000}")));
        if ($changed) {
            $self->{duration} = ((length($self->{state}) == 0) ? 0 : $millis);
            $self->{state} = $next;
            $self->{start} = $now;
            $self->{easing} = $easing;
            $self->{target} = $requested;
            if ((substr($self->{mode}, -length("ButtonAnimationName")) eq "ButtonAnimationName")) {
                if (!((length($requested) == 0)) && $layer->{gdObject}->setAnimation($layer->{gdObject}->getAnimation($requested))) {
                    $layer->resetAnimation();
                }
                return;
            }
            if ((substr($self->{mode}, -length("ButtonColorTintTween")) eq "ButtonColorTintTween")) {
                $self->{fromColor} = $self->{color};
                $self->{toColor} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($requested);
            } elsif (!((substr($self->{mode}, -length("ButtonObjectEffects")) eq "ButtonObjectEffects"))) {
                $self->{from} = $self->{value};
                $self->{to} = ($requested + 0);
            }
        } elsif ($self->{duration} == 0) {
            return;
        }
        my $elapsed = List::Util::max(0, do { use integer; $now - $self->{start} });
        if ($elapsed >= $self->{duration}) {
            $self->{duration} = 0;
        }
        my $progress = ($self->{duration} == 0 ? 1 : $self->ease(do { my $jl = $elapsed; my $jr = $self->{duration}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        $self->{value} = $self->{from} + ($self->{to} - $self->{from}) * $progress;
        if ((substr($self->{mode}, -length("ButtonAngleTween")) eq "ButtonAngleTween")) {
            $layer->{gdObject}->setAngle(((int(java::lang::Object::jround_long($self->{value})) + 32768) % 65536 - 32768), $layer);
            return;
        }
        if ((substr($self->{mode}, -length("ButtonScaleTween")) eq "ButtonScaleTween")) {
            $layer->{gdObject}->{scaleX} = $self->{value};
            $layer->{gdObject}->{scaleY} = $self->{value};
        }
        if ((substr($self->{mode}, -length("ButtonColorTintTween")) eq "ButtonColorTintTween")) {
            $self->{color} = 0;
            for (my $shift = 0; $shift <= 16; $shift = (((($shift + (8)) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $a = ((((((($self->{fromColor}) & 4294967295) >> (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) & 255;
                my $b = ((((((($self->{toColor}) & 4294967295) >> (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) & 255;
                $self->{color} = (((($self->{color} | (((((int(java::lang::Object::jround_long($a + ((((($b - $a) & 4294967295) ^ 2147483648) - 2147483648)) * $progress)) << (($shift) & 31)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        $self->rasterize($layer);
}


sub rasterize {
    my ($self, $layer) = @_;
        if (scalar(@{$self->{source}}) == 0) {
            return;
        }
        my $scale = (substr($self->{mode}, -length("ButtonScaleTween")) eq "ButtonScaleTween");
        $self->{drawWidth} = List::Util::max(1, ($scale ? int(java::lang::Object::jround_long($self->{width} * $self->{value})) : $layer->{gdObject}->{width}));
        $self->{drawHeight} = List::Util::max(1, ($scale ? int(java::lang::Object::jround_long($self->{height} * $self->{value})) : $layer->{gdObject}->{height}));
        my $count = (((($self->{drawWidth} * $self->{drawHeight}) & 4294967295) ^ 2147483648) - 2147483648);
        if (scalar(@{$self->{output}}) < $count) {
            $self->{output} = [(0) x ($count)];
        }
        my $grey = ("BlackAndWhite" eq ($self->{target} // "\x{110000}"));
        my $brightness = ((substr($self->{mode}, -length("ButtonObjectEffectTween")) eq "ButtonObjectEffectTween") ? $self->{value} : 1);
        my $red = (do { use integer; $self->{color} >> 16 } & 255) * $brightness / 255.0;
        my $green = (do { use integer; $self->{color} >> 8 } & 255) * $brightness / 255.0;
        my $blue = ($self->{color} & 255) * $brightness / 255.0;
        for (my $y = 0; $y < $self->{drawHeight}; $y++) {
            my $row = (((((((((int((((($y * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{drawHeight})) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648);
            for (my $x = 0; $x < $self->{drawWidth}; $x++) {
                my $px = $self->{source}->[$row + ((((int((((($x * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{drawWidth})) & 4294967295) ^ 2147483648) - 2147483648)];
                my $r = List::Util::min(255, java::lang::Object::jd2i(((do { use integer; $px >> 16 } & 255) * $red)));
                my $g = List::Util::min(255, java::lang::Object::jd2i(((do { use integer; $px >> 8 } & 255) * $green)));
                my $b = List::Util::min(255, java::lang::Object::jd2i((($px & 255) * $blue)));
                my $rgb = ($grey ? (((((int(((((((((($r * 299) & 4294967295) ^ 2147483648) - 2147483648) + (((($g * 587) & 4294967295) ^ 2147483648) - 2147483648) + (((($b * 114) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) / 1000)) * 0x010101) & 4294967295) ^ 2147483648) - 2147483648) : (((((((((((($r << 16) & 4294967295) ^ 2147483648) - 2147483648) | (((($g << 8) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) | $b) & 4294967295) ^ 2147483648) - 2147483648));
                $self->{output}->[(((($y * $self->{drawWidth}) & 4294967295) ^ 2147483648) - 2147483648) + $x] = ((((((((($px & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | $rgb) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        $self->{outlined} = ("Outline" eq ($self->{target} // "\x{110000}"));
        if ($self->{outlined}) {
            if (scalar(@{$self->{outline}}) != $count) {
                $self->{outline} = [(0) x ($count)];
            }
            for (my $i = 0; $i < $count; $i++) {
                $self->{outline}->[$i] = ((((((((($self->{output}->[$i] & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | $self->{edge}) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        if (scalar(@{$self->{output}}) == 0) {
            return 0;
        }
        if ($self->{outlined}) {
            for (my $step = 0; $step < 16; $step++) {
                my $dx = int(java::lang::Object::jround_long($self->{thickness} * cos($step * 3.141592653589793 / 8)));
                my $dy = int(java::lang::Object::jround_long($self->{thickness} * sin($step * 3.141592653589793 / 8)));
                $graphics->drawRGB($self->{outline}, 0, $self->{drawWidth}, (((($x + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648), $self->{drawWidth}, $self->{drawHeight}, 1);
            }
        }
        $graphics->drawRGB($self->{output}, 0, $self->{drawWidth}, $x, $y, $self->{drawWidth}, $self->{drawHeight}, 1);
        return 1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDRichText ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

