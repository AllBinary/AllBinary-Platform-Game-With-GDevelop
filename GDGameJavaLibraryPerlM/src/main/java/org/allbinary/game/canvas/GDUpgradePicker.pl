# Generated Code Do Not Modify

# Upgrade picker cards, selection and rerolls for layouts using the GDevelop custom object. 
package org::allbinary::game::canvas::GDUpgradePicker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDUpgradePicker'->new("", "", "", 0, 0, 0, 0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{cards} = 'java::util::ArrayList'->new();
    $self->{originalTitle} = undef unless exists $self->{originalTitle};
    $self->{originalSubtitle} = undef unless exists $self->{originalSubtitle};
    $self->{originalRerollText} = undef unless exists $self->{originalRerollText};
    $self->{originalCount} = 0 unless exists $self->{originalCount};
    $self->{spacing} = 0 unless exists $self->{spacing};
    $self->{pause} = 0 unless exists $self->{pause};
    $self->{darken} = 0 unless exists $self->{darken};
    $self->{escape} = 0 unless exists $self->{escape};
    $self->{lastFrame} = -1;
    $self->{pickedFrame} = -1;
    $self->{rerollFrame} = -1;
    $self->{picked} = "";
    $self->{focused} = 0 unless exists $self->{focused};
    $self->{bounds} = [(0) x (0)];
    $self->{opened} = 0 unless exists $self->{opened};
    $self->{previousScale} = 1.0;
    $self->{title} = undef unless exists $self->{title};
    $self->{subtitle} = undef unless exists $self->{subtitle};
    $self->{rerollText} = undef unless exists $self->{rerollText};
    $self->{rerolls} = 0 unless exists $self->{rerolls};
}


sub new {
    my ($class, $title, $subtitle, $rerollText, $rerolls, $spacing, $pause, $darken, $escape) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{originalTitle} = $title;
        $self->{originalSubtitle} = $subtitle;
        $self->{originalRerollText} = $rerollText;
        $self->{originalCount} = List::Util::max(0, $rerolls);
        $self->{spacing} = List::Util::max(0, $spacing);
        $self->{pause} = $pause;
        $self->{darken} = $darken;
        $self->{escape} = $escape;
        $self->reset();
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->clear();
        $self->{title} = $self->{originalTitle};
        $self->{subtitle} = $self->{originalSubtitle};
        $self->{rerollText} = $self->{originalRerollText};
        $self->{rerolls} = $self->{originalCount};
        $self->{opened} = 0;
        $self->{lastFrame} = -1;
        $self->{pickedFrame} = -1;
        $self->{rerollFrame} = -1;
        $self->{picked} = "";
}


sub clear {
    my ($self) = @_;
        $self->{cards}->clear();
        $self->{focused} = 0;
        $self->{bounds} = [(0) x (0)];
}


sub add {
    my ($self, $id, $title, $description, $icon, $rarity, $badge, $stat) = @_;
        $self->{cards}->add('org::allbinary::game::canvas::GDUpgradePicker::Card'->new($id, $title, $description, $icon, $rarity, $badge, $stat));
}


sub count {
    my ($self) = @_;
        return $self->{cards}->size();
}


sub isOpen {
    my ($self) = @_;
        return $self->{opened};
}


sub rerolled {
    my ($self, $frame) = @_;
        return $self->{rerollFrame} == $frame;
}


sub wasPicked {
    my ($self, $frame) = @_;
        return $self->{pickedFrame} == $frame;
}


sub picked {
    my ($self, $frame, $id) = @_;
        return $self->wasPicked($frame) && ($self->{picked} eq ($id // "\x{110000}"));
}


sub open {
    my ($self, $state) = @_;
        if (!($self->{opened}) && $self->{pause}) {
            $self->{previousScale} = $state->{timeScale};
            $state->{timeScale} = 0.0;
        }
        $self->{opened} = 1;
        $self->{lastFrame} = $state->frameIndex();
        $self->{focused} = 0;
}


sub close {
    my ($self, $state) = @_;
        if ($self->{opened} && $self->{pause}) {
            $state->{timeScale} = $self->{previousScale};
        }
        $self->{opened} = 0;
}


sub layout {
    my ($self, $width, $height) = @_;
        my $count = $self->{cards}->size();
        my $length = ((((2 + ((((4 * ((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        if (scalar(@{$self->{bounds}}) == $length && $self->{bounds}->[0] == $width && $self->{bounds}->[1] == $height) {
            return;
        }
        $self->{bounds} = [(0) x ($length)];
        $self->{bounds}->[0] = $width;
        $self->{bounds}->[1] = $height;
        my $gap = List::Util::min($self->{spacing}, ((((int($width / (((((3 * ((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648));
        my $cardWidth = ((((int(((((($width - ((((((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $gap) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) / List::Util::max(1, $count))) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $i = 0; $i < $count; $i++) {
            my $start = ((((2 + ((((4 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{bounds}->[$start] = (((($gap + (((($i * ((((($cardWidth + $gap) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{bounds}->[$start + 1] = int($height / 5);
            $self->{bounds}->[$start + 2] = $cardWidth;
            $self->{bounds}->[$start + 3] = int((((($height * 3) & 4294967295) ^ 2147483648) - 2147483648) / 5);
        }
        $self->{bounds}->[$length - 4] = int($width / 3);
        $self->{bounds}->[$length - 3] = int((((($height * 5) & 4294967295) ^ 2147483648) - 2147483648) / 6);
        $self->{bounds}->[$length - 2] = int($width / 3);
        $self->{bounds}->[$length - 1] = int($height / 8);
}


sub input {
    my ($self, $state, $layer) = @_;
        my $frame = $state->frameIndex();
        if (!($self->{opened}) || $self->{lastFrame} == $frame || $self->{cards}->isEmpty() || !($layer->isVisible())) {
            return;
        }
        $self->{lastFrame} = $frame;
        $self->layout($layer->{gdObject}->{width}, $layer->{gdObject}->{height});
        my $hit = $state->titleHit($layer, $self->{bounds});
        my $count = $self->{cards}->size();
        if ($self->{escape} && $state->justPressed("Escape")) {
            $self->close($state);
            return;
        }
        my $selection = $hit;
        if ($selection < 0) {
            for (my $i = 0; $i < List::Util::min(4, $count); $i++) {
                if ($state->justPressed("Num" . ((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648)))) {
                    $selection = $i;
                    last;
                }
            }
        }
        if ($self->{rerolls} > 0 && ($hit == $count || ($selection < 0 && $state->justPressed("r")))) {
            (--$self->{rerolls} < -2147483648 && ($self->{rerolls} = 2147483647));
            $self->{rerollFrame} = $frame;
            return;
        }
        if ($selection < 0) {
            if ($state->justPressed("Right") || $state->justPressed("d")) {
                $self->{focused} = do { use integer; ((((($self->{focused} + 1) & 4294967295) ^ 2147483648) - 2147483648)) % $count };
            } elsif ($state->justPressed("Left") || $state->justPressed("a")) {
                $self->{focused} = do { use integer; ((((($self->{focused} + $count - 1) & 4294967295) ^ 2147483648) - 2147483648)) % $count };
            }
            if ($state->justPressed("Space") || $state->justPressed("Return")) {
                $selection = $self->{focused};
            }
        }
        if ($selection >= 0 && $selection < $count) {
            $self->{picked} = $self->{cards}->get($selection)->{id};
            $self->{pickedFrame} = $frame;
            $self->close($state);
        }
}


sub description {
    my ($class, $graphics, $text, $center, $y, $width) = @_;
        my $font = $graphics->getFont();
        my $start = 0;
        for (my $row = 0; $row < 3 && $start < length($text); (++$row > 2147483647 && ($row = -2147483648))) {
            my $end = length($text);
            while ($end > (((($start + 1) & 4294967295) ^ 2147483648) - 2147483648) && $font->stringWidth((($start) >= 0 && ($end) <= length($text) && ($start) <= ($end) ? substr($text, ($start), ($end) - ($start)) : java::lang::Object::jsubstring($text, ($start), ($end)))) > $width) {
                (--$end < -2147483648 && ($end = 2147483647));
            }
            if ($end < length($text)) {
                my $space = rindex($text, " ", $end);
                if ($space > $start) {
                    $end = $space;
                }
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, (($start) >= 0 && ($end) <= length($text) && ($start) <= ($end) ? substr($text, ($start), ($end) - ($start)) : java::lang::Object::jsubstring($text, ($start), ($end))), $center, (((($y + (((($row * $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648));
            $start = $end;
            while ($start < length($text) && (($start) >= 0 && ($start) < length($text) ? substr($text, $start, 1) : java::lang::Object::jsioobe($start, $text)) eq " ") {
                (++$start > 2147483647 && ($start = -2147483648));
            }
        }
}


sub paint {
    my ($self, $graphics, $x, $y, $width, $height) = @_;
        if (!($self->{opened}) || $width <= 0 || $height <= 0) {
            return;
        }
        $self->layout($width, $height);
        my $font = $graphics->getFont();
        my $color = $graphics->getColor();
        try {
            if ($self->{darken}) {
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $x, $y, $width, $height, 0x141a30);
            }
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), List::Util::max(12, int($height / 16))));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{title}, (((($x + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($height / 15)) & 4294967295) ^ 2147483648) - 2147483648));
            my $regular = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), List::Util::max(10, int($height / 30)));
            $graphics->setFont($regular);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{subtitle}, (((($x + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($height / 7)) & 4294967295) ^ 2147483648) - 2147483648));
            for (my $i = 0; $i < $self->{cards}->size(); $i++) {
                my $card = $self->{cards}->get($i);
                my $offset = ((((2 + ((((4 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                my $left = (((($x + $self->{bounds}->[$offset]) & 4294967295) ^ 2147483648) - 2147483648);
                my $top = (((($y + $self->{bounds}->[$offset + 1]) & 4294967295) ^ 2147483648) - 2147483648);
                my $w = $self->{bounds}->[$offset + 2];
                my $h = $self->{bounds}->[$offset + 3];
                my $center = (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $left, $top, $w, $h, ($i == $self->{focused} ? 0xffffff : $card->color()));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, (((($left + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 8) & 4294967295) ^ 2147483648) - 2147483648), (((($h - 8) & 4294967295) ^ 2147483648) - 2147483648), ($i == $self->{focused} ? 0x394575 : 0x283253));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, ((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648)) . "  " . ($card->{rarity} // 'null'), (((($left + 14) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($h / 10)) & 4294967295) ^ 2147483648) - 2147483648), $card->color());
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $card->{badge}, $center, (((($top + int($h / 4)) & 4294967295) ^ 2147483648) - 2147483648));
                $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), List::Util::max(11, List::Util::min(int($w / 10), int($h / 13)))));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $card->{title}, $center, (((($top + int((((($h * 2) & 4294967295) ^ 2147483648) - 2147483648) / 5)) & 4294967295) ^ 2147483648) - 2147483648));
                $graphics->setFont($regular);
                'org::allbinary::game::canvas::GDUpgradePicker'->description($graphics, $card->{description}, $center, (((($top + int((((($h * 11) & 4294967295) ^ 2147483648) - 2147483648) / 20)) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 26) & 4294967295) ^ 2147483648) - 2147483648));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $card->{stat}, $center, (((($top + int((((($h * 7) & 4294967295) ^ 2147483648) - 2147483648) / 8)) & 4294967295) ^ 2147483648) - 2147483648));
            }
            my $button = ((((scalar(@{$self->{bounds}}) - 4) & 4294967295) ^ 2147483648) - 2147483648);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, (((($x + $self->{bounds}->[$button]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[$button + 1]) & 4294967295) ^ 2147483648) - 2147483648), $self->{bounds}->[$button + 2], $self->{bounds}->[$button + 3], ($self->{rerolls} > 0 ? 0x395d90 : 0x3e4353));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, ($self->{rerollText} // 'null') . " (" . $self->{rerolls} . ")", (((($x + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[$button + 1] + int($self->{bounds}->[$button + 3] / 2)) & 4294967295) ^ 2147483648) - 2147483648));
        } catch ($exception) { die $exception; } finally {
            $graphics->setFont($font);
            $graphics->setColor($color);
        }
}
{
    package org::allbinary::game::canvas::GDUpgradePicker::Card;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{id} = undef unless exists $self->{id};
        $self->{title} = undef unless exists $self->{title};
        $self->{description} = undef unless exists $self->{description};
        $self->{icon} = undef unless exists $self->{icon};
        $self->{rarity} = undef unless exists $self->{rarity};
        $self->{badge} = undef unless exists $self->{badge};
        $self->{stat} = undef unless exists $self->{stat};
    }
    

    sub new {
        my ($class, $id, $title, $description, $icon, $rarity, $badge, $stat) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{id} = $id;
            $self->{title} = $title;
            $self->{description} = $description;
            $self->{icon} = $icon;
            $self->{rarity} = $rarity;
            $self->{badge} = $badge;
            $self->{stat} = $stat;
        return $self;
    }
    

    sub color {
        my ($self) = @_;
            if ((lc("Legendary") eq lc($self->{rarity}))) {
                return 0xffbd42;
            }
            if ((lc("Epic") eq lc($self->{rarity}))) {
                return 0xc48aff;
            }
            if ((lc("Rare") eq lc($self->{rarity}))) {
                return 0x61c9ff;
            }
            return 0x7be3b2;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::canvas::GDSettingsDialog ();

1;

