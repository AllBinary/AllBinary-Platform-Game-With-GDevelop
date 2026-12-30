# Generated Code Do Not Modify

# Grid and map buttons use the authored tile order, including snake layouts. 
package org::allbinary::game::layer::GDLevelSelector;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDLevelSelector'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{positions} = undef unless exists $self->{positions};
    $self->{total} = 0 unless exists $self->{total};
    $self->{slots} = 0 unless exists $self->{slots};
    $self->{atlas} = undef unless exists $self->{atlas};
    $self->{showStars} = 0 unless exists $self->{showStars};
    $self->{stars} = [(undef) x (0)];
    $self->{unlocked} = 0 unless exists $self->{unlocked};
    $self->{chosen} = 0 unless exists $self->{chosen};
    $self->{page} = 0 unless exists $self->{page};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    die "No constructor of GDLevelSelector takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{positions} = [(0) x (0)];
        $self->{total} = 0;
        $self->{slots} = 0;
        $self->{atlas} = [(undef) x (0)];
        $self->{showStars} = 0;
    return $self;
}


sub _new5 {
    my ($class, $resource, $count, $available, $showStars, $positions) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{positions} = $positions;
        $self->{total} = $count;
        $self->{unlocked} = $available;
        $self->{slots} = ((((int(scalar(@{$positions}) / 2) - 3) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{showStars} = $showStars;
        $self->{atlas} = [($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($resource)];
    return $self;
}


sub setStars {
    my ($self, $values) = @_;
        $self->{stars} = $values;
}


sub goToLevel {
    my ($self, $level) = @_;
        if ($self->{slots} > 0) {
            $self->{page} = ((((int(List::Util::max(0, ((((List::Util::min($level, $self->{total}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) / $self->{slots})) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


sub click {
    my ($self, $x, $y) = @_;
        for (my $i = 0; $i < (((($self->{slots} + 2) & 4294967295) ^ 2147483648) - 2147483648); $i++) {
            my $dx = (((($x - $self->{positions}->[$i * 2]) & 4294967295) ^ 2147483648) - 2147483648);
            my $dy = (((($y - $self->{positions}->[(((($i * 2) & 4294967295) ^ 2147483648) - 2147483648) + 1]) & 4294967295) ^ 2147483648) - 2147483648);
            my $size = ($i < $self->{slots} ? 96 : 64);
            if ($dx < 0 || $dy < 0 || $dx >= $size || $dy >= $size) {
                next;
            }
            if ($i == $self->{slots}) {
                $self->{page} = List::Util::max(0, (((($self->{page} - 1) & 4294967295) ^ 2147483648) - 2147483648));
            } elsif ($i > $self->{slots}) {
                if (((((((((($self->{page} + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{slots}) & 4294967295) ^ 2147483648) - 2147483648) < $self->{total}) {
                    (++$self->{page} > 2147483647 && ($self->{page} = -2147483648));
                }
            } else {
                my $level = (((((((($self->{page} * $self->{slots}) & 4294967295) ^ 2147483648) - 2147483648) + $i + 1) & 4294967295) ^ 2147483648) - 2147483648);
                if ($level <= $self->{unlocked} && $level <= $self->{total}) {
                    $self->{chosen} = $level;
                }
            }
            return;
        }
}


sub region {
    my ($self, $graphics, $index, $width, $height, $x, $y) = @_;
        $graphics->drawRegion($self->{atlas}->[0], ((((do { use integer; $index % 10 } * 96) & 4294967295) ^ 2147483648) - 2147483648), ((((int($index / 10) * 96) & 4294967295) ^ 2147483648) - 2147483648), $width, $height, 0, $x, $y, ((((($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP')) | ($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT'))) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        for (my $i = 0; $i < $self->{slots}; $i++) {
            my $level = (((((((($self->{page} * $self->{slots}) & 4294967295) ^ 2147483648) - 2147483648) + $i + 1) & 4294967295) ^ 2147483648) - 2147483648);
            if ($level > $self->{total}) {
                last;
            }
            my $left = (((($x + $self->{positions}->[2 * $i]) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = (((($y + $self->{positions}->[((((2 * $i) & 4294967295) ^ 2147483648) - 2147483648) + 1]) & 4294967295) ^ 2147483648) - 2147483648);
            $self->region($graphics, ($level <= $self->{unlocked} ? $level : 0), 96, 96, $left, $top);
            if ($self->{showStars}) {
                my $score = ($level <= scalar(@{$self->{stars}}) && (Scalar::Util::blessed($self->{stars}->[$level - 1]) && $self->{stars}->[$level - 1]->isa('org::allbinary::game::layer::Number')) ? int(($self->{stars}->[$level - 1]) // java::lang::Object::jnpe()) : 0);
                $self->region($graphics, (((($self->{total} + 1 + List::Util::max(0, List::Util::min(3, $score))) & 4294967295) ^ 2147483648) - 2147483648), 91, 35, (((($left + 2) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 98) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
        if ($self->{total} > $self->{slots}) {
            $self->region($graphics, (((($self->{total} + 7 + $self->{page}) & 4294967295) ^ 2147483648) - 2147483648), 96, 40, (((($x + $self->{positions}->[scalar(@{$self->{positions}}) - 2]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{positions}->[scalar(@{$self->{positions}}) - 1]) & 4294967295) ^ 2147483648) - 2147483648));
            for (my $i = 0; $i < 2; $i++) {
                my $offset = ((((2 * ((((($self->{slots} + $i) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                $self->region($graphics, (((($self->{total} + 5 + $i) & 4294967295) ^ 2147483648) - 2147483648), 64, 64, (((($x + $self->{positions}->[$offset]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{positions}->[$offset + 1]) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

