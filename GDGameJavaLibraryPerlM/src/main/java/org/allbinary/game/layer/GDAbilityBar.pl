# Generated Code Do Not Modify

# Runtime for the standard AbilityBar slot list. Times are measured on the scene clock. 
package org::allbinary::game::layer::GDAbilityBar;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDAbilityBar'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{slots} = 'java::util::ArrayList'->new();
    $self->{icons} = 'java::util::ArrayList'->new();
    $self->{startX} = 0 unless exists $self->{startX};
    $self->{startY} = 0 unless exists $self->{startY};
    $self->{stepX} = 0 unless exists $self->{stepX};
    $self->{stepY} = 0 unless exists $self->{stepY};
    $self->{size} = 0 unless exists $self->{size};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{stride} = 0 unless exists $self->{stride};
    $self->{pixels} = [(0) x (0)];
    $self->{useKeys} = 0 unless exists $self->{useKeys};
    $self->{time} = 0 unless exists $self->{time};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new10($class, @arguments) if scalar(@arguments) == 10;
    die "No constructor of GDAbilityBar takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new10 {
    my ($class, $atlas, $names, $width, $height, $x, $y, $size, $spacing, $vertical, $keys) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{startX} = $x;
        $self->{startY} = $y;
        $self->{size} = $size;
        $self->{stepX} = ($vertical ? 0 : (((($size + $spacing) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{stepY} = ($vertical ? (((($size + $spacing) & 4294967295) ^ 2147483648) - 2147483648) : 0);
        $self->{useKeys} = $keys;
        for my $icon (@{java::lang::Object::jforeach([split(",", $names)])}) {
            $self->{icons}->add($icon);
        }
        my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($atlas);
        $self->{stride} = $image->getWidth();
        $self->{pixels} = [(0) x ((((((0 + $self->{stride}) * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($self->{pixels}, 0, $self->{stride}, 0, 0, $self->{stride}, $image->getHeight());
    return $self;
}


sub slot {
    my ($self, $id) = @_;
        for my $slot (@{java::lang::Object::jforeach($self->{slots})}) {
            if (($slot->{id} eq ($id // "\x{110000}"))) {
                return $slot;
            }
        }
        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unknown ability " . ($id // 'null'));
}


sub add {
    my ($self, $id, $name, $icon, $key, $seconds, $maximum) = @_;
        if (java::lang::Object::jsame($self, $org::allbinary::game::layer::GDAbilityBar::EMPTY)
            ) {
            die java::lang::Throwable::jnew('java::lang::IllegalStateException', "Uninitialized ability bar");
        }
        my $found = 0;
        for my $existing (@{java::lang::Object::jforeach($self->{slots})}) {
            if (($existing->{id} eq ($id // "\x{110000}"))) {
                $found = 1;
                last;
            }
        }
        my $slot = ($found ? $self->slot($id) : 'org::allbinary::game::layer::Slot'->new());
        $slot->{id} = $id;
        $slot->{name} = $name;
        $slot->{key} = $key;
        $slot->{icon} = $self->{icons}->indexOf($icon);
        if ($slot->{icon} < 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Missing ability icon " . ($icon // 'null'));
        }
        $slot->{interval} = List::Util::max(0, java::lang::Object::jround_long($seconds * 1000.0));
        $slot->{maximum} = List::Util::max(0, $maximum);
        $slot->reset();
        if (!($found)) {
            $self->{slots}->add($slot);
        }
}


sub reset {
    my ($self) = @_;
        for my $item (@{java::lang::Object::jforeach($self->{slots})}) {
            $item->reset();
        }
}


sub lock {
    my ($self, $id, $locked) = @_;
        $self->slot($id)->{locked} = $locked;
}


sub highlight {
    my ($self, $id, $active) = @_;
        $self->slot($id)->{highlighted} = $active;
}


sub triggered {
    my ($self, $id) = @_;
        return $self->slot($id)->{triggered};
}


sub locked {
    my ($self, $id) = @_;
        return $self->slot($id)->{locked};
}


sub charges {
    my ($self, $id) = @_;
        return $self->slot($id)->{charges};
}


sub count {
    my ($self) = @_;
        return $self->{slots}->size();
}


sub key {
    my ($self, $index) = @_;
        return $self->{slots}->get($index)->{key};
}


sub keys {
    my ($self) = @_;
        return $self->{useKeys};
}


sub remaining {
    my ($self, $id) = @_;
        return List::Util::max(0, do { use integer; $self->slot($id)->{deadline} - $self->{time} });
}


sub begin {
    my ($self, $now) = @_;
        $self->{time} = $now;
        for my $item (@{java::lang::Object::jforeach($self->{slots})}) {
            $item->advance($now);
        }
}


sub input {
    my ($self, $index, $held, $pressed) = @_;
        my $slot = $self->{slots}->get($index);
        if ($pressed || ($held && !($slot->{held}))) {
            $slot->trigger($self->{time});
        }
        $slot->{held} = $held;
}


sub at {
    my ($self, $x, $y) = @_;
        for (my $index = 0; $index < $self->{slots}->size(); $index++) {
            my $dx = (((($x - $self->{startX} - (((($index * $self->{stepX}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            my $dy = (((($y - $self->{startY} - (((($index * $self->{stepY}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            if ($dx >= 0 && $dx < $self->{size} && $dy >= 0 && $dy < $self->{size}) {
                return $index;
            }
        }
        return -1;
}


sub click {
    my ($self, $x1, $y1, $x2, $y2) = @_;
        my $index = $self->at($x1, $y1);
        if ($index >= 0 && $index == $self->at($x2, $y2)) {
            $self->{slots}->get($index)->trigger($self->{time});
        }
}


sub draw {
    my ($self, $graphics, $index, $x, $y, $rows) = @_;
        my $start = (((($self->{size} - $rows) & 4294967295) ^ 2147483648) - 2147483648);
        if ($rows > 0) {
            my $offset = ((((((((((((($self->{height} + ((((int($index / 4) * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648) + $start) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + ((((do { use integer; $index % 4 } * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $graphics->drawRGB($self->{pixels}, $offset, $self->{stride}, $x, (((($y + $start) & 4294967295) ^ 2147483648) - 2147483648), $self->{size}, $rows, 1);
        }
}


sub label {
    my ($self, $graphics, $value, $kind, $x, $y) = @_;
        my $first = (((((0 + $self->{height}) + (((((0 + $self->{size}) * (int(((((($self->{icons}->size() + 6) & 4294967295) ^ 2147483648) - 2147483648)) / 4))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $i = 0; $i < length($value); $i++) {
            my $glyph = index("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", uc((($i) >= 0 && ($i) < length($value) ? substr($value, $i, 1) : java::lang::Object::jsioobe($i, $value))));
            if ($glyph < 0) {
                next;
            }
            my $offset = ((((((((((((($first + ((((((((($kind + int($glyph / 10)) & 4294967295) ^ 2147483648) - 2147483648)) * 30) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + ((((do { use integer; $glyph % 10 } * 28) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $graphics->drawRGB($self->{pixels}, $offset, $self->{stride}, (((($x + (((($i * 16) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $y, 28, 30, 1);
        }
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        $graphics->drawRGB($self->{pixels}, 0, $self->{stride}, $x, $y, $self->{width}, $self->{height}, 1);
        for (my $index = 0; $index < $self->{slots}->size(); $index++) {
            my $slot = $self->{slots}->get($index);
            my $left = (((($x + $self->{startX} + (((($index * $self->{stepX}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = (((($y + $self->{startY} + (((($index * $self->{stepY}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->draw($graphics, $slot->{icon}, $left, $top, $self->{size});
            if ($slot->{highlighted}) {
                $self->draw($graphics, (((($self->{icons}->size() + 1) & 4294967295) ^ 2147483648) - 2147483648), $left, $top, $self->{size});
            }
            if ($slot->{locked}) {
                $self->draw($graphics, $self->{icons}->size(), $left, $top, $self->{size});
            }
            my $remaining = List::Util::max(0, do { use integer; $slot->{deadline} - $self->{time} });
            if ($remaining > 0 && $slot->{interval} > 0) {
                $self->draw($graphics, (((($self->{icons}->size() + 2) & 4294967295) ^ 2147483648) - 2147483648), $left, $top, ((((List::Util::min($self->{size}, do { use integer; do { use integer; $remaining * $self->{size} } / $slot->{interval} })) & 4294967295) ^ 2147483648) - 2147483648));
                $self->label($graphics, ("" . (do { use integer; (do { use integer; $remaining + 999 }) / 1000 })), 5, (((($left + int($self->{size} / 2) - 14) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($self->{size} / 2) - 12) & 4294967295) ^ 2147483648) - 2147483648));
            }
            if ($self->{useKeys}) {
                $self->label($graphics, $slot->{key}, 0, $left, (((($top - 3) & 4294967295) ^ 2147483648) - 2147483648));
            }
            if ($slot->{maximum} > 0) {
                $self->label($graphics, ("" . ($slot->{charges})), 4, (((($left + $self->{size} - 29) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $self->{size} - 31) & 4294967295) ^ 2147483648) - 2147483648));
            }
        }
}
{
    package org::allbinary::game::layer::Slot;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{id} = "";
        $self->{name} = "";
        $self->{key} = "";
        $self->{icon} = 0 unless exists $self->{icon};
        $self->{interval} = 0 unless exists $self->{interval};
        $self->{deadline} = 0 unless exists $self->{deadline};
        $self->{maximum} = 0 unless exists $self->{maximum};
        $self->{charges} = 0 unless exists $self->{charges};
        $self->{locked} = 0 unless exists $self->{locked};
        $self->{highlighted} = 0 unless exists $self->{highlighted};
        $self->{triggered} = 0 unless exists $self->{triggered};
        $self->{held} = 0 unless exists $self->{held};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub reset {
        my ($self) = @_;
            $self->{deadline} = 0;
            $self->{charges} = $self->{maximum};
    }
    

    sub advance {
        my ($self, $now) = @_;
            $self->{triggered} = 0;
            if ($self->{deadline} == 0 || $self->{deadline} > $now) {
                return;
            }
            if ($self->{maximum} > 0 && $self->{charges} < $self->{maximum}) {
                (++$self->{charges} > 2147483647 && ($self->{charges} = -2147483648));
            }
            $self->{deadline} = ($self->{charges} < $self->{maximum} ? do { use integer; $now + $self->{interval} } : 0);
    }
    

    sub trigger {
        my ($self, $now) = @_;
            if ($self->{locked} || $self->{triggered} || (($self->{maximum} == 0 ? $self->{deadline} > $now : $self->{charges} == 0))) {
                return;
            }
            if ($self->{maximum} > 0) {
                (--$self->{charges} < -2147483648 && ($self->{charges} = 2147483647));
            }
            if ($self->{interval} > 0 && $self->{deadline} == 0) {
                $self->{deadline} = do { use integer; $now + $self->{interval} };
            }
            $self->{triggered} = 1;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

