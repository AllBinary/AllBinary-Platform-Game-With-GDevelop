# Generated Code Do Not Modify

# Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
package org::allbinary::game::canvas::GDRecolorizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDRecolorizer'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{rules} = undef unless exists $self->{rules};
    $self->{sources} = undef unless exists $self->{sources};
    $self->{rendered} = 'java::util::HashMap'->new();
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of GDRecolorizer takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{rules} = [(undef) x (0)];
        $self->{sources} = [map { [(undef) x (0)] } 1 .. (0)];
    return $self;
}


sub _new3 {
    my ($class, $previous, $sources, $rule) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{sources} = $sources;
        $self->{rules} = [(undef) x (((((scalar(@{$previous->{rules}}) + 1) & 4294967295) ^ 2147483648) - 2147483648))];
        java::lang::System::arraycopy($previous->{rules}, 0, $self->{rules}, 0, scalar(@{$previous->{rules}}));
        $self->{rules}->[scalar(@{$previous->{rules}})] = $rule;
    return $self;
}


sub apply {
    my ($class, $pixels, $rules) = @_;
        my $pixel = 'org::allbinary::game::canvas::Hsl'->new(0);
        for (my $i = 0; $i < scalar(@{$pixels}); $i++) {
            my $color = $pixels->[$i];
            if ((((($color) & 4294967295) >> 24)) == 0) {
                next;
            }
            $pixel->set($color);
            for (my $j = ((((scalar(@{$rules}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $j >= 0; $j--) {
                if ($rules->[$j]->matches($pixel)) {
                    $pixels->[$i] = ((((($color & ((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) | $rules->[$j]->rgb($pixel);
                    last;
                }
            }
        }
}


sub frame {
    my ($self, $animation, $frame) = @_;
        my $frames = $self->{sources}->[List::Util::max(0, List::Util::min($animation, ((((scalar(@{$self->{sources}}) - 1) & 4294967295) ^ 2147483648) - 2147483648)))];
        my $source = $frames->['Math'->floorMod($frame, scalar(@{$frames}))];
        if (!($self->{rendered}->containsKey($source))) {
            my $image = $source->getSource();
            my $width = $image->getWidth();
            my $height = $image->getHeight();
            my $pixels = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
            $image->getRGB($pixels, 0, $width, 0, 0, $width, $height);
            'org::allbinary::game::canvas::GDRecolorizer'->apply($pixels, $self->{rules});
            my $mapped = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->_new1_2($image);
            $mapped->setFrame($pixels);
            $self->{rendered}->put($source, $mapped);
        }
        return $self->{rendered}->get($source);
}
{
    package org::allbinary::game::canvas::Hsl;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{hue} = 0.0 unless exists $self->{hue};
        $self->{saturation} = 0.0 unless exists $self->{saturation};
        $self->{lightness} = 0.0 unless exists $self->{lightness};
    }
    

    sub new {
        my ($class, $color) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->set($color);
        return $self;
    }
    

    sub set {
        my ($self, $color) = @_;
            my $r = (do { use integer; $color >> 16 } & 255) / 255.0;
            my $g = (do { use integer; $color >> 8 } & 255) / 255.0;
            my $b = ($color & 255) / 255.0;
            my $high = java::lang::Object::jfmax($r, java::lang::Object::jfmax($g, $b));
            my $low = java::lang::Object::jfmin($r, java::lang::Object::jfmin($g, $b));
            my $range = $high - $low;
            $self->{lightness} = ($high + $low) / 2.0;
            if ($range == 0.0) {
                $self->{hue} = 0.0;
                $self->{saturation} = 0.0;
            } else {
                $self->{saturation} = do { my $jl = $range; my $jr = (($self->{lightness} > 0.5 ? 2.0 - $high - $low : $high + $low)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                if ($high == $r) {
                    $self->{hue} = do { my $jl = ($g - $b); my $jr = $range; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + (($g < $b ? 6 : 0));
                } elsif ($high == $g) {
                    $self->{hue} = do { my $jl = ($b - $r); my $jr = $range; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + 2.0;
                } else {
                    $self->{hue} = do { my $jl = ($r - $g); my $jr = $range; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) } + 4.0;
                }
                $self->{hue} /= 6.0;
            }
    }
    }

{
    package org::allbinary::game::canvas::Rule;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{from} = undef unless exists $self->{from};
        $self->{to} = undef unless exists $self->{to};
        $self->{hueScope} = 0.0 unless exists $self->{hueScope};
        $self->{saturationScope} = 0.0 unless exists $self->{saturationScope};
        $self->{lightnessScope} = 0.0 unless exists $self->{lightnessScope};
    }
    

    sub new {
        my ($class, $from, $to, $hue, $saturation, $lightness) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{from} = 'org::allbinary::game::canvas::Hsl'->new($from);
            $self->{to} = 'org::allbinary::game::canvas::Hsl'->new($to);
            $self->{hueScope} = java::lang::Object::jfmax(0, $hue / 360.0);
            $self->{saturationScope} = java::lang::Object::jfmax(0, $saturation / 100.0);
            $self->{lightnessScope} = java::lang::Object::jfmax(0, $lightness / 100.0);
        return $self;
    }
    

    sub clamp {
        my ($class, $value) = @_;
            return java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, $value));
    }
    

    sub wrap {
        my ($class, $value) = @_;
            return $value - POSIX::floor($value);
    }
    

    sub matches {
        my ($self, $pixel) = @_;
            my $difference = 'org::allbinary::game::canvas::Rule'->wrap($pixel->{hue} - $self->{from}->{hue} + 0.5) - 0.5;
            return ($self->{hueScope} >= 0.5 || abs($difference) <= $self->{hueScope}) && abs($pixel->{saturation} - $self->{from}->{saturation}) <= $self->{saturationScope} && abs($pixel->{lightness} - $self->{from}->{lightness}) <= $self->{lightnessScope};
    }
    

    sub rgb {
        my ($self, $pixel) = @_;
            my $hue = 360.0 * (($pixel->{saturation} == 0.0 ? $self->{to}->{hue} : 'org::allbinary::game::canvas::Rule'->wrap($pixel->{hue} - $self->{from}->{hue} + $self->{to}->{hue})));
            my $saturation = ($pixel->{lightness} > 0.999 ? $self->{to}->{saturation} : 'org::allbinary::game::canvas::Rule'->clamp($pixel->{saturation} + $self->{to}->{saturation} - $self->{from}->{saturation}));
            my $lightness = 'org::allbinary::game::canvas::Rule'->clamp($pixel->{lightness} + $self->{to}->{lightness} - $self->{from}->{lightness});
            return ((((((((((((($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->channel($hue, $saturation, $lightness, 0) << 16) & 4294967295) ^ 2147483648) - 2147483648) | ((((($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->channel($hue, $saturation, $lightness, 8) << 8) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) | ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDInstructionOperands'} // java::lang::Object::jload('org::allbinary::game::canvas::GDInstructionOperands'))->channel($hue, $saturation, $lightness, 4)) & 4294967295) ^ 2147483648) - 2147483648);
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
use java::lang::System ();
# lazy: use org::allbinary::game::canvas::GDInstructionOperands ();

1;

