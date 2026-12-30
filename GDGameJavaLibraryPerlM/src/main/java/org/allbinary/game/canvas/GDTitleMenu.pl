# Generated Code Do Not Modify

# Selection and hit areas for a sprite-backed GDevelop title menu. 
package org::allbinary::game::canvas::GDTitleMenu;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDTitleMenu'->new(0, 0, [(undef) x (0)], [(0) x (0)]) };

sub _init_fields {
    my ($self) = @_;
    $self->{horizontal} = 0 unless exists $self->{horizontal};
    $self->{keyboard} = 0 unless exists $self->{keyboard};
    $self->{names} = undef unless exists $self->{names};
    $self->{disabled} = undef unless exists $self->{disabled};
    $self->{bounds} = undef unless exists $self->{bounds};
    $self->{selected} = 0 unless exists $self->{selected};
    $self->{clicked} = "";
    $self->{lastFrame} = -1;
    $self->{focused} = 0 unless exists $self->{focused};
    $self->{initialized} = 0 unless exists $self->{initialized};
    $self->{initialVisibility} = 0 unless exists $self->{initialVisibility};
}


sub new {
    my ($class, $horizontal, $keyboard, $names, $bounds) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{horizontal} = $horizontal;
        $self->{keyboard} = $keyboard;
        $self->{names} = $names;
        $self->{disabled} = [(0) x (scalar(@{$names}))];
        $self->{bounds} = $bounds;
    return $self;
}


sub clicked {
    my ($self) = @_;
        return $self->{clicked};
}


sub move {
    my ($self, $step) = @_;
        for (my $i = 0; $i < scalar(@{$self->{names}}); $i++) {
            $self->{selected} = do { use integer; ((((($self->{selected} + $step + scalar(@{$self->{names}})) & 4294967295) ^ 2147483648) - 2147483648)) % scalar(@{$self->{names}}) };
            if (!($self->{disabled}->[$self->{selected}])) {
                last;
            }
        }
}


sub enable {
    my ($self, $name, $enabled) = @_;
        for (my $i = 0; $i < scalar(@{$self->{names}}); $i++) {
            if (java::lang::Object::jequals($self->{names}->[$i], $name)) {
                $self->{disabled}->[$i] = !($enabled);
                if (!($enabled) && $self->{selected} == $i) {
                    $self->move(1);
                }
            }
        }
}


sub show {
    my ($self, $layer, $visible) = @_;
        if (!($self->{initialized})) {
            $self->{initialVisibility} = $visible;
            $self->{initialized} = 1;
        }
        $layer->setVisible($visible);
        $self->{clicked} = "";
        $self->{focused} = 0;
        $self->{selected} = 0;
        if (scalar(@{$self->{disabled}}) > 0 && $self->{disabled}->[0]) {
            $self->move(1);
        }
}


sub reset {
    my ($self, $layer) = @_;
        $self->{lastFrame} = -1;
        for (my $i = 0; $i < scalar(@{$self->{disabled}}); $i++) {
            $self->{disabled}->[$i] = 0;
        }
        $self->show($layer, $self->{initialVisibility});
}


sub input {
    my ($self, $state, $layer) = @_;
        if (!($layer->isVisible()) || scalar(@{$self->{names}}) == 0) {
            return 0;
        }
        if ((0 + $self->{lastFrame}) == $state->frameIndex()) {
            return !((length($self->{clicked}) == 0));
        }
        $self->{lastFrame} = $state->frameIndex();
        $self->{clicked} = "";
        my $hit = $state->titleHit($layer, $self->{bounds});
        if ($hit >= 0 && !($self->{disabled}->[$hit])) {
            $self->{selected} = $hit;
            $self->{focused} = 1;
            $self->{clicked} = $self->{names}->[$hit];
        } elsif ($self->{keyboard}) {
            my $next = $state->justPressed(($self->{horizontal} ? "Right" : "Down")) || $state->justPressed(($self->{horizontal} ? "d" : "s"));
            my $previous = $state->justPressed(($self->{horizontal} ? "Left" : "Up")) || $state->justPressed(($self->{horizontal} ? "a" : "w"));
            if ($next || $previous) {
                $self->move(($next ? 1 : -1));
                $self->{focused} = 1;
            }
            if (!($self->{disabled}->[$self->{selected}]) && ($state->justPressed("Return") || $state->justPressed("Space"))) {
                $self->{clicked} = $self->{names}->[$self->{selected}];
            }
        }
        return !((length($self->{clicked}) == 0));
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        for (my $i = 0; $i < scalar(@{$self->{names}}); $i++) {
            my $index = ((((2 + ((((4 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            my $left = (((($x + $self->{bounds}->[$index]) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = (((($y + $self->{bounds}->[$index + 1]) & 4294967295) ^ 2147483648) - 2147483648);
            my $width = $self->{bounds}->[$index + 2];
            my $height = $self->{bounds}->[$index + 3];
            if ($self->{disabled}->[$i]) {
                $graphics->setColor(0x393939);
                for (my $row = 0; $row < $height; $row = (((($row + (3)) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $graphics->fillRect($left, (((($top + $row) & 4294967295) ^ 2147483648) - 2147483648), $width, 1);
                }
            } elsif ($self->{focused} && $i == $self->{selected}) {
                $graphics->setColor(0xffffff);
                $graphics->drawRect((((($left - 2) & 4294967295) ^ 2147483648) - 2147483648), (((($top - 2) & 4294967295) ^ 2147483648) - 2147483648), (((($width + 3) & 4294967295) ^ 2147483648) - 2147483648), (((($height + 3) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();

1;

