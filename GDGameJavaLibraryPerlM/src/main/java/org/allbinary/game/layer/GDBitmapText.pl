# Generated Code Do Not Modify

# Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
package org::allbinary::game::layer::GDBitmapText;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDBitmapText'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{glyphs} = 'java::util::HashMap'->new();
    $self->{lineHeight} = 0 unless exists $self->{lineHeight};
    $self->{wrap} = 0 unless exists $self->{wrap};
    $self->{atlasWidth} = 0 unless exists $self->{atlasWidth};
    $self->{scale} = 0.0 unless exists $self->{scale};
    $self->{atlas} = [(0) x (0)];
    $self->{pixels} = [(0) x (0)];
    $self->{mask} = [(0) x (0)];
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{tint} = 0 unless exists $self->{tint};
    $self->{text} = "";
    $self->{recolor} = 1;
    $self->{outlined} = "";
    $self->{buttonThickness} = 0 unless exists $self->{buttonThickness};
    $self->{buttonColor} = 0 unless exists $self->{buttonColor};
    $self->{buttonPixels} = [(0) x (0)];
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new6($class, @arguments) if scalar(@arguments) == 6;
    die "No constructor of GDBitmapText takes " . scalar(@arguments) . " arguments";
}


sub buttonOutline {
    my ($self, $thickness, $color) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDBitmapText::EMPTY)
            ) {
            return;
        }
        my $edge = ($thickness > 0 && !((length($color) == 0)) ? ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($color) : 0);
        if ($self->{buttonThickness} == $thickness && $self->{buttonColor} == $edge) {
            return;
        }
        $self->{buttonThickness} = $thickness;
        $self->{buttonColor} = $edge;
        $self->{recolor} = 1;
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new6 {
    my ($class, $asset, $metrics, $scale, $wrap, $tint, $initial) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($asset);
        $self->{atlasWidth} = $image->getWidth();
        $self->{atlas} = [(0) x ((((((0 + $self->{atlasWidth}) * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($self->{atlas}, 0, $self->{atlasWidth}, 0, 0, $self->{atlasWidth}, $image->getHeight());
        $self->{scale} = $scale;
        $self->{wrap} = $wrap;
        $self->{tint} = $tint;
        my $fields = [split(",", $metrics)];
        $self->{lineHeight} = java::lang::Object::jparse_int($fields->[0]);
        for (my $i = 1; (((($i + 7) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$fields}); $i = (((($i + (8)) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $glyph = [(0) x (7)];
            for (my $k = 0; $k < 7; $k++) {
                $glyph->[$k] = java::lang::Object::jparse_int($fields->[$i + $k + 1]);
            }
            $self->{glyphs}->put(java::lang::Object::jparse_int($fields->[$i]), $glyph);
        }
        my $value = 'java::lang::StringBuilder'->new();
        if (!((length($initial) == 0))) {
            for my $code (@{java::lang::Object::jforeach([split(",", $initial)])}) {
                $value->append(chr((java::lang::Object::jparse_int($code)) & 65535));
            }
        }
        $self->setText(java::lang::Object::jstring($value));
    return $self;
}


sub text {
    my ($self) = @_;
        return $self->{text};
}


sub tint {
    my ($self) = @_;
        return $self->{tint};
}


sub width {
    my ($self) = @_;
        return $self->{width};
}


sub height {
    my ($self) = @_;
        return $self->{height};
}


sub setTint {
    my ($self, $color) = @_;
        if (!java::lang::Object::jsame($self, $org::allbinary::game::layer::GDBitmapText::EMPTY)
             && $self->{tint} != $color) {
            $self->{tint} = $color;
            $self->{recolor} = 1;
        }
}


sub wordWidth {
    my ($self, $start) = @_;
        my $length = 0;
        for (my $i = $start; $i < length($self->{text}) && !(((($i) >= 0 && ($i) < length($self->{text}) ? substr($self->{text}, $i, 1) : java::lang::Object::jsioobe($i, $self->{text})) =~ /^\s$/)); (++$i > 2147483647 && ($i = -2147483648))) {
            my $glyph = $self->{glyphs}->get(ord((($i) >= 0 && ($i) < length($self->{text}) ? substr($self->{text}, $i, 1) : java::lang::Object::jsioobe($i, $self->{text}))));
            if (defined($glyph)) {
                $length = (((($length + ($glyph->[6])) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        return $length;
}


sub colorGlyphs {
    my ($self, $symbols, $rgb) = @_;
        $self->{outlined} = (((((($rgb & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648)) == 0xffffff ? $symbols : "");
        for (my $i = 0; $i < length($symbols); $i++) {
            my $glyph = $self->{glyphs}->get(ord((($i) >= 0 && ($i) < length($symbols) ? substr($symbols, $i, 1) : java::lang::Object::jsioobe($i, $symbols))));
            if (!defined($glyph)) {
                next;
            }
            for (my $y = 0; $y < $glyph->[3]; $y++) {
                my $start = ((((((((((((($glyph->[1] + $y) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{atlasWidth}) & 4294967295) ^ 2147483648) - 2147483648) + $glyph->[0]) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $x = 0; $x < $glyph->[2]; $x++) {
                    $self->{atlas}->[$start + $x] = ((((((((($self->{atlas}->[$start + $x] & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($rgb & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
        }
}


sub setText {
    my ($self, $value) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDBitmapText::EMPTY)
             || ($self->{text} eq ($value // "\x{110000}"))) {
            return;
        }
        $self->{text} = $value;
        my $maxWidth = 0;
        for (my $pass = 0; $pass < 2; $pass++) {
            my $x = 0;
            my $y = 0;
            for (my $i = 0; $i < length($value); $i++) {
                my $letter = (($i) >= 0 && ($i) < length($value) ? substr($value, $i, 1) : java::lang::Object::jsioobe($i, $value));
                if ($letter eq "\n") {
                    $x = 0;
                    $y = (((($y + ($self->{lineHeight})) & 4294967295) ^ 2147483648) - 2147483648);
                    next;
                }
                my $glyph = $self->{glyphs}->get(ord($letter));
                if (!defined($glyph)) {
                    next;
                }
                if ($self->{wrap} > 0 && $x > 0 && $i > 0 && ((($i - 1) >= 0 && ($i - 1) < length($value) ? substr($value, $i - 1, 1) : java::lang::Object::jsioobe($i - 1, $value)) =~ /^\s$/) && ((((($x + $self->wordWidth($i)) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{scale} > $self->{wrap}) {
                    $x = 0;
                    $y = (((($y + ($self->{lineHeight})) & 4294967295) ^ 2147483648) - 2147483648);
                }
                if ($pass == 1) {
                    if (index($self->{outlined}, $letter) >= 0) {
                        $self->outline($glyph, (((($x + $glyph->[4]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $glyph->[5]) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                    $self->drawGlyph($glyph, (((($x + $glyph->[4]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $glyph->[5]) & 4294967295) ^ 2147483648) - 2147483648));
                }
                $maxWidth = List::Util::max($maxWidth, (((($x + $glyph->[4] + $glyph->[2]) & 4294967295) ^ 2147483648) - 2147483648));
                $x = (((($x + ($glyph->[6])) & 4294967295) ^ 2147483648) - 2147483648);
            }
            if ($pass == 0) {
                $self->{width} = List::Util::max(1, java::lang::Object::jd2i(POSIX::ceil($maxWidth * $self->{scale})));
                $self->{height} = List::Util::max(1, java::lang::Object::jd2i(POSIX::ceil(((((($y + $self->{lineHeight}) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{scale})));
                $self->{mask} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
                $self->{pixels} = [(0) x (scalar(@{$self->{mask}}))];
            }
        }
        $self->{recolor} = 1;
}


sub drawGlyph {
    my ($self, $glyph, $dx, $dy) = @_;
        my $left = int(java::lang::Object::jround_long($dx * $self->{scale}));
        my $top = int(java::lang::Object::jround_long($dy * $self->{scale}));
        for (my $y = 0; $y < $glyph->[3] * $self->{scale} && (((($top + $y) & 4294967295) ^ 2147483648) - 2147483648) < $self->{height}; (++$y > 2147483647 && ($y = -2147483648))) {
            if ((((($top + $y) & 4294967295) ^ 2147483648) - 2147483648) < 0) {
                next;
            }
            for (my $x = 0; $x < $glyph->[2] * $self->{scale} && (((($left + $x) & 4294967295) ^ 2147483648) - 2147483648) < $self->{width}; (++$x > 2147483647 && ($x = -2147483648))) {
                if ((((($left + $x) & 4294967295) ^ 2147483648) - 2147483648) < 0) {
                    next;
                }
                my $pixel = $self->{atlas}->[((((((((($glyph->[1] + java::lang::Object::jd2i((do { my $jl = $y; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{atlasWidth}) & 4294967295) ^ 2147483648) - 2147483648) + $glyph->[0] + java::lang::Object::jd2i((do { my $jl = $x; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))];
                if ((((($pixel) & 4294967295) >> 24)) != 0) {
                    $self->{mask}->[((((((((($top + $y) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $left + $x] = $pixel;
                }
            }
        }
}


sub outline {
    my ($self, $glyph, $dx, $dy) = @_;
        my $left = java::lang::Object::jd2i(($dx * $self->{scale}));
        my $top = java::lang::Object::jd2i(($dy * $self->{scale}));
        for (my $y = 0; $y < $glyph->[3] * $self->{scale}; $y++) {
            for (my $x = 0; $x < $glyph->[2] * $self->{scale}; $x++) {
                my $pixel = $self->{atlas}->[((((((((($glyph->[1] + java::lang::Object::jd2i((do { my $jl = $y; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{atlasWidth}) & 4294967295) ^ 2147483648) - 2147483648) + $glyph->[0] + java::lang::Object::jd2i((do { my $jl = $x; my $jr = $self->{scale}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }))];
                if ((((($pixel) & 4294967295) >> 24)) < 128) {
                    next;
                }
                for (my $row = List::Util::max(0, (((($top + $y - 1) & 4294967295) ^ 2147483648) - 2147483648)); $row <= List::Util::min((((($self->{height} - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $y + 1) & 4294967295) ^ 2147483648) - 2147483648)); $row++) {
                    for (my $col = List::Util::max(0, (((($left + $x - 1) & 4294967295) ^ 2147483648) - 2147483648)); $col <= List::Util::min((((($self->{width} - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($left + $x + 1) & 4294967295) ^ 2147483648) - 2147483648)); $col++) {
                        my $index = (((((((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $col) & 4294967295) ^ 2147483648) - 2147483648);
                        if ($self->{mask}->[$index] == 0) {
                            $self->{mask}->[$index] = ((((0xff202020) & 4294967295) ^ 2147483648) - 2147483648);
                        }
                    }
                }
            }
        }
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        if (scalar(@{$self->{pixels}}) == 0) {
            return;
        }
        if ($self->{recolor}) {
            if ($self->{buttonThickness} > 0 && scalar(@{$self->{buttonPixels}}) != scalar(@{$self->{mask}})) {
                $self->{buttonPixels} = [(0) x (scalar(@{$self->{mask}}))];
            }
            for (my $i = 0; $i < scalar(@{$self->{mask}}); $i++) {
                my $pixel = $self->{mask}->[$i];
                if ($self->{buttonThickness} > 0) {
                    $self->{buttonPixels}->[$i] = ((((((((($pixel & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($self->{buttonColor} & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                }
                my $red = int(((((((((($pixel) & 4294967295) >> 16)) & 255) * ((((($self->{tint}) & 4294967295) >> 16)) & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255);
                my $green = int(((((((((($pixel) & 4294967295) >> 8)) & 255) * ((((($self->{tint}) & 4294967295) >> 8)) & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255);
                my $blue = int(((((($pixel & 255) * ($self->{tint} & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255);
                $self->{pixels}->[$i] = ((((((((((((((((($pixel & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($red << 16) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | ((((($green << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | $blue) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $self->{recolor} = 0;
        }
        if ($self->{buttonThickness} > 0) {
            for (my $step = 0; $step < 16; $step++) {
                my $dx = int(java::lang::Object::jround_long($self->{buttonThickness} * cos($step * 3.141592653589793 / 8)));
                my $dy = int(java::lang::Object::jround_long($self->{buttonThickness} * sin($step * 3.141592653589793 / 8)));
                $graphics->drawRGB($self->{buttonPixels}, 0, $self->{width}, (((($x + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648), $self->{width}, $self->{height}, 1);
            }
        }
        $graphics->drawRGB($self->{pixels}, 0, $self->{width}, $x, $y, $self->{width}, $self->{height}, 1);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::lang::StringBuilder ();
use java::util::HashMap ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDRichText ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

