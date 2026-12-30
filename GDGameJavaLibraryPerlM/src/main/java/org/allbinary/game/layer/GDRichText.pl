# Generated Code Do Not Modify

# Text properties used by BBText and label-effect events. 
package org::allbinary::game::layer::GDRichText;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDRichText'->new() };
tie our $renderer, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::Renderer'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{markup} = 0 unless exists $self->{markup};
    $self->{family} = "Arial";
    $self->{align} = "left";
    $self->{size} = 24;
    $self->{fontScale} = 1.0;
    $self->{fontPixels} = 24.0;
    $self->{naturalWrap} = 0.0 unless exists $self->{naturalWrap};
    $self->{wrap} = 0 unless exists $self->{wrap};
    $self->{color} = 0xffffff;
    $self->{outline} = 0 unless exists $self->{outline};
    $self->{outlineWidth} = 0 unless exists $self->{outlineWidth};
    $self->{shadow} = 0 unless exists $self->{shadow};
    $self->{shadowColor} = 0 unless exists $self->{shadowColor};
    $self->{distance} = 0 unless exists $self->{distance};
    $self->{direction} = 0.0 unless exists $self->{direction};
    $self->{drawnLines} = 0 unless exists $self->{drawnLines};
    $self->{drawnStyles} = 0 unless exists $self->{drawnStyles};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub install {
    my ($class, $renderer) = @_;
        $org::allbinary::game::layer::GDRichText::renderer = $renderer;
}


sub refreshDimensions {
    my ($self) = @_;
        $self->{size} = List::Util::max(1, int(java::lang::Object::jround_long($self->{fontPixels} * $self->{fontScale})));
        $self->{wrap} = List::Util::max(0, int(java::lang::Object::jround_long($self->{naturalWrap} * $self->{fontScale})));
}


sub configure {
    my ($self, $font, $alignment, $fontSize, $color, $width) = @_;
        $self->{markup} = 1;
        $self->{family} = $font;
        $self->{align} = $alignment;
        $self->{size} = $fontSize;
        $self->{fontPixels} = $fontSize;
        $self->{naturalWrap} = $width;
        $self->{color} = $color;
        $self->{wrap} = $width;
}


sub configureOutlined {
    my ($self, $alignment, $fontSize, $color, $width, $strokeColor, $strokeWidth) = @_;
        $self->configure($self->{family}, $alignment, $fontSize, $color, $width);
        $self->{markup} = 0;
        $self->{outline} = 'org::allbinary::game::layer::GDRichText'->rgb($strokeColor);
        $self->{outlineWidth} = $strokeWidth;
}


sub rgb {
    my ($class, $value) = @_;
        if ((index($value, "#") == 0)) {
            return ((((java::lang::Object::jparse_int((1 <= length($value) ? substr($value, 1) : java::lang::Object::jsubstring($value, 1)), 16)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $first = index($value, ";");
        my $last = rindex($value, ";");
        if ($first <= 0 || $first == $last) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $value);
        }
        return (((((java::lang::Object::jparse_int((($first) <= length($value) && ($first) >= 0 ? substr($value, 0, ($first)) : java::lang::Object::jsubstring($value, 0, ($first)))) << 16) | (java::lang::Object::jparse_int((($first + 1) >= 0 && ($last) <= length($value) && ($first + 1) <= ($last) ? substr($value, ($first + 1), ($last) - ($first + 1)) : java::lang::Object::jsubstring($value, ($first + 1), ($last)))) << 8) | java::lang::Object::jparse_int((($last + 1) >= 0 && ($last + 1) <= length($value) ? substr($value, ($last + 1)) : java::lang::Object::jsubstring($value, ($last + 1))))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub paint {
    my ($self, $graphics, $layer, $x, $y) = @_;
        return $org::allbinary::game::layer::GDRichText::renderer->paint($self, $graphics, $layer, $x, $y);
}
{
    package org::allbinary::game::layer::Renderer;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        return $self;
    }
    

    sub paint {
        my ($self, $style, $graphics, $layer, $x, $y) = @_;
            return 0;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();

1;

