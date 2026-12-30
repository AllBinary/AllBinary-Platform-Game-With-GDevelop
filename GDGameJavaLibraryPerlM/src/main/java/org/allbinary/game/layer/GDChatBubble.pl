# Generated Code Do Not Modify

# Screen-space speech bubble with a multiline label and optional name tag. 
package org::allbinary::game::layer::GDChatBubble;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDChatBubble'->new("255;255;255", "") };

sub _init_fields {
    my ($self) = @_;
    $self->{background} = 0 unless exists $self->{background};
    $self->{tag} = 0 unless exists $self->{tag};
    $self->{message} = "";
    $self->{title} = "";
    $self->{lines} = [(undef) x (0)];
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{style} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->new();
    $self->{nameStyle} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->new();
    $self->{nameLayers} = [(undef) x (0)];
    $self->{pixels} = [(0) x (0)];
    $self->{heading} = [(0) x (0)];
}


sub new {
    my ($class, $background, $tag) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{background} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($background);
        $self->{tag} = ((length($tag) == 0) ? $self->{background} : ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($tag));
    return $self;
}


sub update {
    my ($self, $x, $y, $message, $title) = @_;
        $self->{x} = $x;
        $self->{y} = $y;
        $self->{title} = $title;
        if (!(($self->{message} eq ($message // "\x{110000}")))) {
            $self->{message} = $message;
            $self->{lines} = [split("\n", $message, -1)];
        }
}


sub nameLayer {
    my ($self, $layer) = @_;
        if (scalar(@{$self->{nameLayers}}) == 0 || !java::lang::Object::jsame($self->{nameLayers}->[0], $layer)
            ) {
            $self->{nameLayers} = [$layer];
        }
}


sub paint {
    my ($self, $graphics, $layer) = @_;
        $self->{style}->{size} = (scalar(@{$self->{lines}}) > 4 ? 16 : 20);
        $self->{style}->{color} = 0;
        my $w = List::Util::max(100, (((($layer->{gdObject}->{width} + 48) & 4294967295) ^ 2147483648) - 2147483648));
        my $h = List::Util::max(60, (((($layer->{gdObject}->{height} + 36) & 4294967295) ^ 2147483648) - 2147483648));
        my $px = (((($self->{x} - 32) & 4294967295) ^ 2147483648) - 2147483648);
        my $py = (((($self->{y} - 24 - $h) & 4294967295) ^ 2147483648) - 2147483648);
        if ($w != $self->{width} || $h != $self->{height}) {
            $self->{width} = $w;
            $self->{height} = $h;
            $self->{pixels} = [(0) x ((((($w * ((((($h + 24) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))];
            for (my $row = 0; $row < (((($h + 24) & 4294967295) ^ 2147483648) - 2147483648); $row++) {
                my $radius = List::Util::max(0, ((((10 - List::Util::min($row, (((($h - 1 - $row) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648));
                my $inset = ($row < $h ? ((((10 - java::lang::Object::jd2i(sqrt(((((100 - (((($radius * $radius) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648) : 0);
                my $start = ($row < $h ? $inset : 32);
                my $end = ($row < $h ? (((($w - $inset) & 4294967295) ^ 2147483648) - 2147483648) : ((((32 + $h + 24 - $row) & 4294967295) ^ 2147483648) - 2147483648));
                for (my $col = $start; $col < $end; $col++) {
                    $self->{pixels}->[(((($row * $w) & 4294967295) ^ 2147483648) - 2147483648) + $col] = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{background}) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
        }
        $graphics->drawRGB($self->{pixels}, 0, $w, $px, $py, $w, (((($h + 24) & 4294967295) ^ 2147483648) - 2147483648), 1);
        if (!((length($self->{title}) == 0))) {
            my $labelWidth = ((((15 + ((((length($self->{title}) * 10) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            if (scalar(@{$self->{heading}}) != (((($labelWidth * 24) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->{heading} = [(0) x ((((($labelWidth * 24) & 4294967295) ^ 2147483648) - 2147483648))];
                for (my $i = 0; $i < scalar(@{$self->{heading}}); $i++) {
                    $self->{heading}->[$i] = ((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $self->{tag}) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
            $graphics->drawRGB($self->{heading}, 0, $labelWidth, (((($px - 3) & 4294967295) ^ 2147483648) - 2147483648), (((($py - 15) & 4294967295) ^ 2147483648) - 2147483648), $labelWidth, 24, 1);
            if (scalar(@{$self->{nameLayers}}) != 0) {
                $self->{nameStyle}->{size} = 15;
                $self->{nameStyle}->{color} = 0xffffff;
                $self->{nameStyle}->paint($graphics, $self->{nameLayers}->[0], (((($px + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($py - 12) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
        if (!($self->{style}->paint($graphics, $layer, (((($px + 24) & 4294967295) ^ 2147483648) - 2147483648), (((($py + 18) & 4294967295) ^ 2147483648) - 2147483648)))) {
            $self->fallback($graphics);
        }
}


sub fallback {
    my ($self, $graphics) = @_;
        my $font = $graphics->getFont();
        my $row = $font->getHeight();
        my $longest = $font->stringWidth($self->{title});
        for my $line (@{java::lang::Object::jforeach($self->{lines})}) {
            $longest = List::Util::max($longest, $font->stringWidth($line));
        }
        my $left = (((($self->{x} - 32) & 4294967295) ^ 2147483648) - 2147483648);
        my $top = (((($self->{y} - 24 - $self->{height}) & 4294967295) ^ 2147483648) - 2147483648);
        my $previous = $graphics->getColor();
        $graphics->setColor($self->{background});
        $graphics->fillRoundRect($left, $top, (((($longest + 48) & 4294967295) ^ 2147483648) - 2147483648), (((((((($row * scalar(@{$self->{lines}})) & 4294967295) ^ 2147483648) - 2147483648) + 36) & 4294967295) ^ 2147483648) - 2147483648), 20, 20);
        for (my $index = 0; $index < 25; $index++) {
            $graphics->drawLine($self->{x}, (((($self->{y} - $index) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{x} + $index) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{y} - $index) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $graphics->setColor(0);
        for (my $index = 0; $index < scalar(@{$self->{lines}}); $index++) {
            $graphics->drawString($self->{lines}->[$index], (((($left + 24) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 18 + (((($index * $row) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
        }
        if (!((length($self->{title}) == 0))) {
            $graphics->setColor($self->{tag});
            $graphics->fillRoundRect((((($left - 3) & 4294967295) ^ 2147483648) - 2147483648), (((($top - int($row / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($font->stringWidth($self->{title}) + 16) & 4294967295) ^ 2147483648) - 2147483648), (((($row + 6) & 4294967295) ^ 2147483648) - 2147483648), 10, 10);
            $graphics->setColor(0xffffff);
            $graphics->drawString($self->{title}, (((($left + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($top - int($row / 2) + 3) & 4294967295) ^ 2147483648) - 2147483648), ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
        }
        $graphics->setColor($previous);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDRichText ();

1;

