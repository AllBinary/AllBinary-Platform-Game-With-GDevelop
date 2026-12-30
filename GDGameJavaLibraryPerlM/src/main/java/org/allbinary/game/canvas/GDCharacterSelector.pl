# Generated Code Do Not Modify

# CharacterSelector carousel. The selected item is distinct from the currently focused card. 
package org::allbinary::game::canvas::GDCharacterSelector;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Time::HiRes ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDCharacterSelector'->new([(undef) x (0)], [(0) x (0)], [(undef) x (0)]) };

sub _init_fields {
    my ($self) = @_;
    $self->{cards} = 'java::util::ArrayList'->new();
    $self->{labels} = undef unless exists $self->{labels};
    $self->{bounds} = undef unless exists $self->{bounds};
    $self->{animations} = undef unless exists $self->{animations};
    $self->{focused} = 0 unless exists $self->{focused};
    $self->{selected} = "";
    $self->{lockedChoice} = "";
    $self->{selectedFrame} = -1;
    $self->{lockedFrame} = -1;
    $self->{inputFrame} = -1;
}


sub new {
    my ($class, $labels, $bounds, $animations) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{labels} = $labels;
        $self->{bounds} = $bounds;
        $self->{animations} = $animations;
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{cards}->clear();
        $self->{focused} = 0;
        $self->{selected} = "";
        $self->{lockedChoice} = "";
        $self->{selectedFrame} = -1;
        $self->{lockedFrame} = -1;
        $self->{inputFrame} = -1;
}


sub find {
    my ($self, $id) = @_;
        for (my $index = 0; $index < $self->{cards}->size(); $index++) {
            if (($id eq ($self->{cards}->get($index)->{id} // "\x{110000}"))) {
                return $index;
            }
        }
        return -1;
}


# throws Exception
sub add {
    my ($self, $state, $card) = @_;
        for my $frames (@{java::lang::Object::jforeach($self->{animations})}) {
            if (scalar(@{$frames}) > 1 && java::lang::Object::jequals($frames->[0], $card->{animation})) {
                $card->{images} = [(undef) x (((((scalar(@{$frames}) - 1) & 4294967295) ^ 2147483648) - 2147483648))];
                for (my $i = 1; $i < scalar(@{$frames}); $i++) {
                    do { my $ja = $card->{images}; my $ji = $i - 1; $ja->[$ji] = $state->worldImage($frames->[$i])->[0] };
                }
                last;
            }
        }
        my $index = $self->find($card->{id});
        if ($index < 0) {
            $self->{cards}->add($card);
        } else {
            $self->{cards}->set($index, $card);
        }
}


sub confirm {
    my ($self, $card, $frame) = @_;
        if ($card->{locked}) {
            $self->{lockedChoice} = $card->{id};
            $self->{lockedFrame} = $frame;
        } else {
            $self->{selected} = $card->{id};
            $self->{selectedFrame} = $frame;
        }
}


sub input {
    my ($self, $state, $layer) = @_;
        my $frame = $state->frameIndex();
        if ($self->{inputFrame} == $frame || $self->{cards}->isEmpty() || !($layer->isVisible())) {
            return;
        }
        $self->{inputFrame} = $frame;
        my $hit = $state->titleHit($layer, $self->{bounds});
        if ($hit == 0 || $state->justPressed("Left") || $state->justPressed("a")) {
            $self->{focused} = do { use integer; ((((((0 + $self->{focused}) + $self->{cards}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)) % $self->{cards}->size() };
        } elsif ($hit == 1 || $state->justPressed("Right") || $state->justPressed("d")) {
            $self->{focused} = do { use integer; ((((($self->{focused} + 1) & 4294967295) ^ 2147483648) - 2147483648)) % $self->{cards}->size() };
        }
        if ($hit == 2 || $state->justPressed("Return") || $state->justPressed("Space") || $state->justPressed("NumpadReturn")) {
            $self->confirm($self->{cards}->get($self->{focused}), $frame);
        }
}


# throws Exception
sub process {
    my ($self, $data, $layer, $operation) = @_;
        my $frame = $data->{state}->frameIndex();
        if (("WasItemSelected" eq ($operation // "\x{110000}")) || ("WasLockedItemChosen" eq ($operation // "\x{110000}"))) {
            $self->input($data->{state}, $layer);
            return (("WasItemSelected" eq ($operation // "\x{110000}")) ? $self->{selectedFrame} == $frame : $self->{lockedFrame} == $frame);
        }
        my $id = $data->text($data->p(1));
        if (("AddItem" eq ($operation // "\x{110000}"))) {
            $self->add(do { my $jc = $data->{state}; $jc }, 'org::allbinary::game::canvas::GDCharacterSelector::Card'->new($id, $data->text($data->p(2)), $data->text($data->p(3)), $data->text($data->p(4))));
            return 1;
        }
        my $index = $self->find($id);
        if ($index < 0) {
            return 0;
        }
        my $card = $self->{cards}->get($index);
        for my $switch_value ($operation) {
            my $switch_start = 6;
                $switch_start = 0 if $switch_value eq "SetItemStats";
                $switch_start = 1 if $switch_value eq "LockItem";
                $switch_start = 2 if $switch_value eq "SelectItem";
                $switch_start = 3 if $switch_value eq "FocusItem";
                $switch_start = 4 if $switch_value eq "ChooseItem";
                $switch_start = 5 if $switch_value eq "IsItemLocked";
            if ($switch_start <= 0) {
                for (my $i = 0; $i < scalar(@{$card->{stats}}); $i++) {
                    do { my $ja = $card->{stats}; my $ji = $i; $ja->[$ji] = List::Util::max(0, List::Util::min(100, int(java::lang::Object::jround_long($data->n((((($i + 2) & 4294967295) ^ 2147483648) - 2147483648)))))) };
                }
                last;
            }
            if ($switch_start <= 1) {
                $card->{locked} = (lc("yes") eq lc($data->p(2))) || (lc("true") eq lc($data->p(2)));
                $card->{price} = java::lang::Object::jd2i($data->n(3));
                last;
            }
            if ($switch_start <= 2) {
                $self->{selected} = $id;
                $self->{focused} = $index;
                last;
            }
            if ($switch_start <= 3) {
                $self->{focused} = $index;
                last;
            }
            if ($switch_start <= 4) {
                $self->confirm($card, $frame);
                last;
            }
            if ($switch_start <= 5) {
                return $card->{locked};
            }
            if ($switch_start <= 6) {
                return 0;
            }
        }
        return 1;
}


sub selected {
    my ($self) = @_;
        return $self->{selected};
}


sub lockedChoice {
    my ($self) = @_;
        return $self->{lockedChoice};
}


sub focused {
    my ($self) = @_;
        return ($self->{cards}->isEmpty() ? "" : $self->{cards}->get($self->{focused})->{id});
}


sub button {
    my ($class, $g, $bounds, $index, $x, $y, $label) = @_;
        my $start = ((((2 + (((($index * 4) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        my $left = (((($x + $bounds->[$start]) & 4294967295) ^ 2147483648) - 2147483648);
        my $top = (((($y + $bounds->[$start + 1]) & 4294967295) ^ 2147483648) - 2147483648);
        my $width = $bounds->[$start + 2];
        my $height = $bounds->[$start + 3];
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $left, $top, $width, $height, 0x3967a0);
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $label, (((($left + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($height / 2)) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paint {
    my ($self, $g, $x, $y) = @_;
        if ($self->{cards}->isEmpty()) {
            return;
        }
        my $original = $g->getFont();
        my $color = $g->getColor();
        try {
            my $center = (((($x + int($self->{bounds}->[0] / 2)) & 4294967295) ^ 2147483648) - 2147483648);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $x, $y, $self->{bounds}->[0], $self->{bounds}->[1], 0x14263e);
            $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 32));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $self->{labels}->[0], $center, (((($y + 66) & 4294967295) ^ 2147483648) - 2147483648));
            for (my $delta = -1; $delta <= 1; $delta++) {
                if (((((abs($delta)) & 4294967295) ^ 2147483648) - 2147483648) >= $self->{cards}->size()) {
                    next;
                }
                my $card = $self->{cards}->get('Math'->floorMod((((($self->{focused} + $delta) & 4294967295) ^ 2147483648) - 2147483648), $self->{cards}->size()));
                my $mid = (((($center + (((($delta * 258) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                my $top = (((($y + 128 + ((((28 * ((((abs($delta)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                my $width = ($delta == 0 ? 268 : 190);
                my $height = ($delta == 0 ? 362 : 304);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($mid - int($width / 2) - 3) & 4294967295) ^ 2147483648) - 2147483648), (((($top - 3) & 4294967295) ^ 2147483648) - 2147483648), (((($width + 6) & 4294967295) ^ 2147483648) - 2147483648), (((($height + 6) & 4294967295) ^ 2147483648) - 2147483648), ($delta == 0 ? 0xe9c064 : 0x344869));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($mid - int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), $top, $width, $height, 0x223957);
                if (scalar(@{$card->{images}}) > 0) {
                    my $image = $card->{images}->[int(((int(Time::HiRes::time() * 1000) / 120) % scalar(@{$card->{images}})))];
                    my $size = ($delta == 0 ? 128 : 92);
                    my $imageWidth = $image->getSource()->getWidth();
                    my $imageHeight = $image->getSource()->getHeight();
                    my $largest = List::Util::max(1, List::Util::max($imageWidth, $imageHeight));
                    my $w = ((((int((((($imageWidth * $size) & 4294967295) ^ 2147483648) - 2147483648) / $largest)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $h = ((((int((((($imageHeight * $size) & 4294967295) ^ 2147483648) - 2147483648) / $largest)) & 4294967295) ^ 2147483648) - 2147483648);
                    $image->draw($g, (((($mid - int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 20 + int(((((($size - $h) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648), 0, $w, $h);
                }
                $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 21));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $card->{name}, $mid, (((($top + $height - 176) & 4294967295) ^ 2147483648) - 2147483648));
                $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), 15));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $card->{description}, $mid, (((($top + $height - 148) & 4294967295) ^ 2147483648) - 2147483648));
                for (my $i = 0; $i < scalar(@{$card->{stats}}); $i++) {
                    my $row = (((($top + $height - 112 + ((((27 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $start = (((($mid - int($width / 2) + 82) & 4294967295) ^ 2147483648) - 2147483648);
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $self->{labels}->[$i + 1], (((($mid - int($width / 2) + 44) & 4294967295) ^ 2147483648) - 2147483648), $row);
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $start, (((($row - 5) & 4294967295) ^ 2147483648) - 2147483648), (((($width - 100) & 4294967295) ^ 2147483648) - 2147483648), 10, 0x14263e);
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $start, (((($row - 5) & 4294967295) ^ 2147483648) - 2147483648), int(((((((((($width - 100) & 4294967295) ^ 2147483648) - 2147483648)) * $card->{stats}->[$i]) & 4294967295) ^ 2147483648) - 2147483648) / 100), 10, 0x50d6bc);
                }
                if ($card->{locked} || ($self->{selected} eq ($card->{id} // "\x{110000}"))) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, ($card->{locked} ? ($self->{labels}->[6] // 'null') . " " . $card->{price} : $self->{labels}->[5]), $mid, (((($top + $height - 24) & 4294967295) ^ 2147483648) - 2147483648));
                }
            }
            $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 23));
            'org::allbinary::game::canvas::GDCharacterSelector'->button($g, $self->{bounds}, 0, $x, $y, "<");
            'org::allbinary::game::canvas::GDCharacterSelector'->button($g, $self->{bounds}, 1, $x, $y, ">");
            'org::allbinary::game::canvas::GDCharacterSelector'->button($g, $self->{bounds}, 2, $x, $y, ($self->{cards}->get($self->{focused})->{locked} ? $self->{labels}->[6] : $self->{labels}->[4]));
        } catch ($exception) { die $exception; } finally {
            $g->setFont($original);
            $g->setColor($color);
        }
}
{
    package org::allbinary::game::canvas::GDCharacterSelector::Card;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Time::HiRes ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{id} = undef unless exists $self->{id};
        $self->{name} = undef unless exists $self->{name};
        $self->{description} = undef unless exists $self->{description};
        $self->{animation} = undef unless exists $self->{animation};
        $self->{stats} = [(0) x (3)];
        $self->{images} = [(undef) x (0)];
        $self->{locked} = 0 unless exists $self->{locked};
        $self->{price} = 0 unless exists $self->{price};
    }
    

    sub new {
        my ($class, $id, $name, $description, $animation) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{id} = $id;
            $self->{name} = $name;
            $self->{description} = $description;
            $self->{animation} = $animation;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
# lazy: use org::allbinary::game::canvas::GDSettingsDialog ();
use java::lang::System ();

1;

