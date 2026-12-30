# Generated Code Do Not Modify

# Local weapon HUD. The firing behavior remains the source of ammunition counts. 
package org::allbinary::game::canvas::GDWeaponHud;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDWeaponHud'->new(0, 0, 0) };
our $PANEL = 0x142231;
our $TEXT = 0xf3f6ff;
our $ACTIVE = 0x52dcff;
our $LOW = 0xff9455;
our $DISABLED = 0x405063;
our $FLASH_MILLIS = 120;

sub _init_fields {
    my ($self) = @_;
    $self->{slots} = 'java::util::ArrayList'->new();
    $self->{hotkeys} = 0 unless exists $self->{hotkeys};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{bounds} = [(0) x (2)];
    $self->{selected} = 0 unless exists $self->{selected};
    $self->{changedFrame} = -1;
    $self->{lastInput} = -1;
    $self->{flashUntil} = 0 unless exists $self->{flashUntil};
    $self->{flashColor} = 0 unless exists $self->{flashColor};
    $self->{remaining} = 0.0 unless exists $self->{remaining};
    $self->{duration} = 0.0 unless exists $self->{duration};
}


sub new {
    my ($class, $width, $height, $hotkeys) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{hotkeys} = $hotkeys;
    return $self;
}


sub setSlot {
    my ($self, $index, $name, $magazine, $capacity, $reserve, $locked) = @_;
        if ($index < 1 || $index > 64) {
            return;
        }
        while ($self->{slots}->size() < $index) {
            $self->{slots}->add('org::allbinary::game::canvas::Slot'->new());
        }
        my $slot = $self->{slots}->get((((($index - 1) & 4294967295) ^ 2147483648) - 2147483648));
        $slot->{name} = $name;
        $slot->{locked} = $locked;
        'org::allbinary::game::canvas::GDWeaponHud'->ammo($slot, $magazine, $capacity, $reserve);
        if ($self->{selected} == 0 && !($locked)) {
            $self->{selected} = $index;
        }
        $self->{bounds} = [(0) x (((((2 + (((($self->{slots}->size() * 4) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648))];
        my $step = ((((int((0 + $self->{width}) / $self->{slots}->size())) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $i = 0; $i < $self->{slots}->size(); $i++) {
            my $at = ((((2 + ((((4 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{bounds}->[$at] = (((($step * $i) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{bounds}->[$at + 1] = int((((($self->{height} * 2) & 4294967295) ^ 2147483648) - 2147483648) / 3);
            $self->{bounds}->[$at + 2] = (((($step - 2) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{bounds}->[$at + 3] = int($self->{height} / 3);
        }
}


sub ammo_j4 {
    my ($class, $slot, $magazine, $capacity, $reserve) = @_;
        $slot->{capacity} = List::Util::max(1, $capacity);
        $slot->{magazine} = List::Util::min($slot->{capacity}, $magazine);
        $slot->{reserve} = $reserve;
}


sub select {
    my ($self, $index, $frame) = @_;
        if ($index < 1 || $index > $self->{slots}->size() || $self->{selected} == $index || $self->{slots}->get((((($index - 1) & 4294967295) ^ 2147483648) - 2147483648))->{locked}) {
            return;
        }
        $self->{selected} = $index;
        $self->{changedFrame} = $frame;
}


sub selected {
    my ($self) = @_;
        return $self->{selected};
}


sub changed {
    my ($self, $state, $layer) = @_;
        my $frame = $state->frameIndex();
        if ($self->{lastInput} != $frame && $state->layerVisible($layer->{gdObject}->{gdLayerName})) {
            $self->{lastInput} = $frame;
            my $hit = $state->titleHit($layer, $self->{bounds});
            if ($hit >= 0) {
                $self->select((((($hit + 1) & 4294967295) ^ 2147483648) - 2147483648), $frame);
            } elsif ($self->{hotkeys}) {
                if ($state->justPressed("q") && !($self->{slots}->isEmpty())) {
                    $self->select(((((do { use integer; (0 + $self->{selected}) % $self->{slots}->size() } + 1) & 4294967295) ^ 2147483648) - 2147483648), $frame);
                }
                for (my $i = 1; $i <= $self->{slots}->size(); $i++) {
                    if ($state->justPressed("Num" . $i)) {
                        $self->select($i, $frame);
                    }
                }
            }
        }
        return $self->{changedFrame} == $frame;
}


sub ammo_j3 {
    my ($self, $magazine, $capacity, $reserve) = @_;
        if ($self->{selected} > 0) {
            'org::allbinary::game::canvas::GDWeaponHud'->ammo($self->{slots}->get((((($self->{selected} - 1) & 4294967295) ^ 2147483648) - 2147483648)), $magazine, $capacity, $reserve);
        }
}

sub ammo {
    my ($invocant, @arguments) = @_;
    return ammo_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return ammo_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method ammo takes " . scalar(@arguments) . " arguments";
}


sub reload {
    my ($self, $remaining, $duration) = @_;
        $self->{remaining} = java::lang::Object::jfmax(0, $remaining);
        $self->{duration} = java::lang::Object::jfmax(0, $duration);
}


sub flash {
    my ($self, $now, $empty) = @_;
        $self->{flashUntil} = $now + $org::allbinary::game::canvas::GDWeaponHud::FLASH_MILLIS;
        $self->{flashColor} = ($empty ? $org::allbinary::game::canvas::GDWeaponHud::LOW : $org::allbinary::game::canvas::GDWeaponHud::TEXT);
}


sub paint {
    my ($self, $graphics, $x, $y, $now) = @_;
        if ($self->{selected} == 0) {
            return;
        }
        my $slot = $self->{slots}->get((((($self->{selected} - 1) & 4294967295) ^ 2147483648) - 2147483648));
        my $color = $graphics->getColor();
        my $accent = ($now < $self->{flashUntil} ? $self->{flashColor} : ($slot->{magazine} >= 0 && (((($slot->{magazine} * 4) & 4294967295) ^ 2147483648) - 2147483648) <= $slot->{capacity} ? $org::allbinary::game::canvas::GDWeaponHud::LOW : $org::allbinary::game::canvas::GDWeaponHud::ACTIVE));
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $x, $y, $self->{width}, $self->{height}, $org::allbinary::game::canvas::GDWeaponHud::PANEL);
        my $label = ($slot->{magazine} < 0 ? "Unlimited" : $slot->{magazine} . " / " . ((($slot->{reserve} < 0 ? "Unlimited" : $slot->{reserve})) // 'null'));
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, $slot->{name}, (((($x + 8) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($self->{height} / 6)) & 4294967295) ^ 2147483648) - 2147483648), $org::allbinary::game::canvas::GDWeaponHud::TEXT);
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, $label, (((($x + 8) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int((((($self->{height} * 2) & 4294967295) ^ 2147483648) - 2147483648) / 5)) & 4294967295) ^ 2147483648) - 2147483648), $accent);
        my $fill = ($self->{remaining} > 0.0 && $self->{duration} > 0.0 ? java::lang::Object::jfmax(0, 1.0 - do { my $jl = $self->{remaining}; my $jr = $self->{duration}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) : ($slot->{magazine} < 0 ? 1 : do { my $jl = $slot->{magazine}; my $jr = $slot->{capacity}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        $graphics->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $accent) & 4294967295) ^ 2147483648) - 2147483648));
        $graphics->fillRect((((($x + 8) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int((((($self->{height} * 11) & 4294967295) ^ 2147483648) - 2147483648) / 20)) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i((((((($self->{width} - 16) & 4294967295) ^ 2147483648) - 2147483648)) * $fill)), 4);
        for (my $i = 0; $i < $self->{slots}->size(); $i++) {
            my $at = ((((2 + ((((4 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            my $left = (((($x + $self->{bounds}->[$at]) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = (((($y + $self->{bounds}->[$at + 1]) & 4294967295) ^ 2147483648) - 2147483648);
            my $w = $self->{bounds}->[$at + 2];
            my $h = $self->{bounds}->[$at + 3];
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $left, $top, $w, $h, ($self->{selected} == (((($i + 1) & 4294967295) ^ 2147483648) - 2147483648) ? $accent : $org::allbinary::game::canvas::GDWeaponHud::DISABLED));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, ($self->{slots}->get($i)->{locked} ? "-" : ("" . ((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648)))), (((($left + int($w / 2) - 4) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648), ($self->{selected} == (((($i + 1) & 4294967295) ^ 2147483648) - 2147483648) ? $org::allbinary::game::canvas::GDWeaponHud::PANEL : $org::allbinary::game::canvas::GDWeaponHud::TEXT));
        }
        $graphics->setColor($color);
}
{
    package org::allbinary::game::canvas::Slot;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{name} = "";
        $self->{magazine} = 0 unless exists $self->{magazine};
        $self->{capacity} = 0 unless exists $self->{capacity};
        $self->{reserve} = 0 unless exists $self->{reserve};
        $self->{locked} = 0 unless exists $self->{locked};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::canvas::GDSettingsDialog ();

1;

