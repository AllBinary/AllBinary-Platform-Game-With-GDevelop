# Generated Code Do Not Modify

# Original dialog bounds and labels, shared settings by storage name. 
package org::allbinary::game::canvas::GDSettingsDialog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDSettingsDialog'->new(0, 0, 0, 0, "", "", "", [(0) x (0)], [(undef) x (0)]) };
our $SLIDER = 0;
our $TOGGLE = 1;
our $CHOICE = 2;

sub _init_fields {
    my ($self) = @_;
    $self->{pause} = 0 unless exists $self->{pause};
    $self->{freeze} = 0 unless exists $self->{freeze};
    $self->{save} = 0 unless exists $self->{save};
    $self->{closeOnEscape} = 0 unless exists $self->{closeOnEscape};
    $self->{title} = undef unless exists $self->{title};
    $self->{storage} = undef unless exists $self->{storage};
    $self->{resetLabel} = undef unless exists $self->{resetLabel};
    $self->{bounds} = undef unless exists $self->{bounds};
    $self->{buttons} = undef unless exists $self->{buttons};
    $self->{rows} = 'java::util::ArrayList'->new();
    $self->{categories} = 'java::util::ArrayList'->new();
    $self->{page} = 0 unless exists $self->{page};
    $self->{selection} = 0 unless exists $self->{selection};
    $self->{first} = 0 unless exists $self->{first};
    $self->{previousScale} = 1.0;
    $self->{lastInput} = -1;
    $self->{changed} = -1;
    $self->{moved} = -1;
    $self->{closed} = -1;
    $self->{clicked} = "";
}


sub new {
    my ($class, $pause, $freeze, $save, $closeOnEscape, $title, $storage, $resetLabel, $bounds, $buttons) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{pause} = $pause;
        $self->{freeze} = $freeze;
        $self->{save} = $save;
        $self->{closeOnEscape} = $closeOnEscape;
        $self->{title} = $title;
        $self->{storage} = $storage;
        $self->{resetLabel} = $resetLabel;
        $self->{bounds} = $bounds;
        $self->{buttons} = $buttons;
    return $self;
}


# throws Exception
sub add {
    my ($self, $state, $item, $caption, $category) = @_;
        for my $row (@{java::lang::Object::jforeach($self->{rows})}) {
            if (($row->{item}->{id} eq ($item->{id} // "\x{110000}"))) {
                return;
            }
        }
        my $shared = $state->{dialogs}->register($state, $self, $item);
        $self->{rows}->add('org::allbinary::game::canvas::GDSettingsDialog::Row'->new($shared, $caption, $category));
        if (!($self->{categories}->contains($category))) {
            $self->{categories}->add($category);
        }
}


# throws Exception
sub slider {
    my ($self, $state, $id, $label, $low, $high, $initial, $step, $suffix, $group) = @_;
        $self->add($state, 'org::allbinary::game::canvas::GDSettingsDialog::Item'->new($org::allbinary::game::canvas::GDSettingsDialog::SLIDER, $id, $low, $high, $step, $initial, [(undef) x (0)], $suffix), $label, $group);
}


# throws Exception
sub toggle {
    my ($self, $state, $id, $label, $on, $group) = @_;
        $self->add($state, 'org::allbinary::game::canvas::GDSettingsDialog::Item'->new($org::allbinary::game::canvas::GDSettingsDialog::TOGGLE, $id, 0, 1, 1, ($on ? 1 : 0), [(undef) x (0)], ""), $label, $group);
}


# throws Exception
sub choice {
    my ($self, $state, $id, $label, $values, $initial, $group) = @_;
        my $options = [split(",", $values)];
        $self->add($state, 'org::allbinary::game::canvas::GDSettingsDialog::Item'->new($org::allbinary::game::canvas::GDSettingsDialog::CHOICE, $id, 0, ((((scalar(@{$options}) - 1) & 4294967295) ^ 2147483648) - 2147483648), 1, $initial, $options, ""), $label, $group);
}


sub describe {
    my ($self, $id, $text) = @_;
        for my $row (@{java::lang::Object::jforeach($self->{rows})}) {
            if (($row->{item}->{id} eq ($id // "\x{110000}"))) {
                $row->{description} = $text;
            }
        }
}


sub reset {
    my ($self, $layer) = @_;
        $self->{rows}->clear();
        $self->{categories}->clear();
        $self->{lastInput} = -1;
        $self->{closed} = -1;
        $self->{moved} = -1;
        $self->{changed} = -1;
        $self->{clicked} = "";
        $layer->setVisible(0);
}


sub open {
    my ($self, $state, $layer) = @_;
        if (!($layer->isVisible()) && $self->{freeze}) {
            $self->{previousScale} = $state->{timeScale};
            $state->{timeScale} = 0.0;
        }
        if (!($self->{pause})) {
            $state->{dialogs}->{active} = $self->{storage};
        }
        $self->{page} = 0;
        $self->{selection} = 0;
        $self->{first} = 0;
        $self->{lastInput} = $state->frameIndex();
        $self->{closed} = -1;
        $self->{clicked} = "";
        $layer->setVisible(1);
}


sub close {
    my ($self, $state, $layer) = @_;
        if ($self->{freeze}) {
            $state->{timeScale} = $self->{previousScale};
        }
        $self->{closed} = $state->frameIndex();
        $layer->setVisible(0);
}


sub page {
    my ($self) = @_;
        return $self->{page};
}


sub rowCount {
    my ($self) = @_;
        return $self->{rows}->size();
}


sub wasClosed {
    my ($self, $frame) = @_;
        return $self->{closed} == $frame;
}


sub moved {
    my ($self, $frame) = @_;
        return $self->{moved} == $frame;
}


sub changed {
    my ($self, $frame) = @_;
        return $self->{changed} == $frame;
}


sub clicked {
    my ($self, $name) = @_;
        return !((length($name) == 0)) && (lc($self->{clicked}) eq lc($name));
}


sub count {
    my ($self) = @_;
        if ($self->{pause}) {
            return scalar(@{$self->{buttons}});
        }
        if ($self->{categories}->isEmpty()) {
            return 0;
        }
        my $count = 0;
        my $category = $self->{categories}->get($self->{page});
        for my $row (@{java::lang::Object::jforeach($self->{rows})}) {
            if (($row->{category} eq ($category // "\x{110000}"))) {
                (++$count > 2147483647 && ($count = -2147483648));
            }
        }
        return $count;
}


sub row {
    my ($self, $index) = @_;
        my $category = $self->{categories}->get($self->{page});
        my $current = 0;
        for my $row (@{java::lang::Object::jforeach($self->{rows})}) {
            if (($row->{category} eq ($category // "\x{110000}")) && ($current++ + 0 * ($current > 2147483647 && ($current = -2147483648))) == $index) {
                return $row;
            }
        }
        die java::lang::Throwable::jnew('java::lang::IndexOutOfBoundsException', "Settings row " . $index);
}


sub capacity {
    my ($self) = @_;
        if ($self->{pause}) {
            return scalar(@{$self->{buttons}});
        }
        return List::Util::max(1, ((((int(((((($self->{bounds}->[22] + $self->{bounds}->[2]) & 4294967295) ^ 2147483648) - 2147483648)) / ((((($self->{bounds}->[6] + $self->{bounds}->[2]) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648));
}


sub top {
    my ($self, $index) = @_;
        return (((($self->{bounds}->[4] + ((((((((($index - $self->{first}) & 4294967295) ^ 2147483648) - 2147483648)) * ((((($self->{bounds}->[6] + $self->{bounds}->[2]) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub contains {
    my ($class, $bounds, $offset, $x, $y) = @_;
        return $x >= $bounds->[$offset] && $y >= $bounds->[$offset + 1] && $x < (((($bounds->[$offset] + $bounds->[$offset + 2]) & 4294967295) ^ 2147483648) - 2147483648) && $y < (((($bounds->[$offset + 1] + $bounds->[$offset + 3]) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub adjust {
    my ($self, $state, $item, $desired) = @_;
        my $previous = $item->{value};
        $item->assign($desired);
        if ($previous != $item->{value}) {
            $self->{changed} = $state->frameIndex();
            $state->{dialogs}->write($state, $self, $item);
        }
}


sub select {
    my ($self, $state, $index) = @_;
        if ($self->{selection} != $index) {
            $self->{moved} = $state->frameIndex();
        }
        $self->{selection} = $index;
        $self->{first} = List::Util::max(0, List::Util::min($self->{first}, $index));
        if ($index >= (((((0 + $self->{first}) + $self->capacity()) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{first} = (((($index - $self->capacity() + 1) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


# throws Exception
sub input {
    my ($self, $state, $layer) = @_;
        my $frame = $state->frameIndex();
        if ($self->{lastInput} == $frame) {
            return;
        }
        $self->{lastInput} = $frame;
        $self->{clicked} = "";
        if (!($layer->isVisible())) {
            return;
        }
        my $px = $state->dialogCoordinate($layer, 1);
        my $py = $state->dialogCoordinate($layer, 0);
        if (($self->{closeOnEscape} && $state->justPressed("Escape")) || (!($self->{pause}) && 'org::allbinary::game::canvas::GDSettingsDialog'->contains($self->{bounds}, 11, $px, $py))) {
            $self->close($state, $layer);
            return;
        }
        if (!($self->{pause})) {
            if ('org::allbinary::game::canvas::GDSettingsDialog'->contains($self->{bounds}, 15, $px, $py)) {
                for my $row (@{java::lang::Object::jforeach($self->{rows})}) {
                    $self->adjust($state, $row->{item}, $row->{item}->{initial});
                }
                return;
            }
            if ($self->{categories}->size() > 1 && $py >= $self->{bounds}->[8] && $py < (((($self->{bounds}->[8] + $self->{bounds}->[10]) & 4294967295) ^ 2147483648) - 2147483648) && $px >= $self->{bounds}->[7]) {
                my $requested = ((((int(((((($px - $self->{bounds}->[7]) & 4294967295) ^ 2147483648) - 2147483648)) / ((((($self->{bounds}->[9] + $self->{bounds}->[2]) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
                if ($requested < $self->{categories}->size() && $requested != $self->{page}) {
                    $self->{page} = $requested;
                    $self->{first} = 0;
                    $self->{selection} = 0;
                    $self->{moved} = $frame;
                }
                return;
            }
        }
        my $count = $self->count();
        if ($count == 0) {
            return;
        }
        if ($state->justPressed("Up") || $state->justPressed("w")) {
            $self->select($state, do { use integer; ((((($self->{selection} + $count - 1) & 4294967295) ^ 2147483648) - 2147483648)) % $count });
        }
        if ($state->justPressed("Down") || $state->justPressed("s")) {
            $self->select($state, do { use integer; ((((($self->{selection} + 1) & 4294967295) ^ 2147483648) - 2147483648)) % $count });
        }
        my $left = $self->{bounds}->[3];
        my $width = $self->{bounds}->[5];
        my $hit = 0;
        if ($px >= $left && $px < (((($left + $width) & 4294967295) ^ 2147483648) - 2147483648)) {
            for (my $i = $self->{first}; $i < List::Util::min($count, (((((0 + $self->{first}) + $self->capacity()) & 4294967295) ^ 2147483648) - 2147483648)); $i++) {
                if ($py >= $self->top($i) && $py < (((($self->top($i) + $self->{bounds}->[6]) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $self->select($state, $i);
                    $hit = 1;
                    last;
                }
            }
        }
        my $confirm = $state->justPressed("Return") || $state->justPressed("Space");
        if ($self->{pause}) {
            if ($hit || $confirm) {
                $self->{clicked} = $self->{buttons}->[$self->{selection}];
                $self->close($state, $layer);
            }
            return;
        }
        my $previous = $state->justPressed("Left") || $state->justPressed("a");
        my $next = $state->justPressed("Right") || $state->justPressed("d");
        if (!($hit) && !($previous) && !($next) && !($confirm)) {
            return;
        }
        my $item = $self->row($self->{selection})->{item};
        if ($item->{kind} == $org::allbinary::game::canvas::GDSettingsDialog::TOGGLE) {
            $self->adjust($state, $item, ($item->{value} >= 0.5 ? 0 : 1));
        } elsif ($item->{kind} == $org::allbinary::game::canvas::GDSettingsDialog::CHOICE) {
            my $step = ($previous || $hit && $px < (((($left + int((((($width * 3) & 4294967295) ^ 2147483648) - 2147483648) / 5)) & 4294967295) ^ 2147483648) - 2147483648) ? -1 : 1);
            my $size = scalar(@{$item->{choices}});
            if ($size > 0) {
                $self->adjust($state, $item, do { use integer; (((((java::lang::Object::jd2i($item->{value}) + $size + $step) & 4294967295) ^ 2147483648) - 2147483648)) % $size });
            }
        } elsif ($hit) {
            my $sliderLeft = (((($left + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648);
            my $fraction = do { my $jl = ((((($px - $sliderLeft) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = List::Util::max(1, ((((int($width / 2) - 100) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $self->adjust($state, $item, $item->{low} + ($item->{high} - $item->{low}) * java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, $fraction)));
        } elsif (!($confirm)) {
            $self->adjust($state, $item, $item->{value} + (($previous ? -$item->{step} : $item->{step})));
        }
}


sub box {
    my ($class, $g, $left, $top, $w, $h, $color) = @_;
        if ($w <= 0 || $h <= 0) {
            return;
        }
        $g->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $color) & 4294967295) ^ 2147483648) - 2147483648));
        if ($w < 12 || $h < 12) {
            $g->fillRect($left, $top, $w, $h);
            return;
        }
        $g->fillRect($left, (((($top + 4) & 4294967295) ^ 2147483648) - 2147483648), $w, (((($h - 8) & 4294967295) ^ 2147483648) - 2147483648));
        $g->fillRect((((($left + 1) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 2) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 2) & 4294967295) ^ 2147483648) - 2147483648), 2);
        $g->fillRect((((($left + 1) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $h - 4) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 2) & 4294967295) ^ 2147483648) - 2147483648), 2);
        $g->fillRect((((($left + 2) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 1) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 4) & 4294967295) ^ 2147483648) - 2147483648), 1);
        $g->fillRect((((($left + 2) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $h - 2) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 4) & 4294967295) ^ 2147483648) - 2147483648), 1);
        $g->fillRect((((($left + 4) & 4294967295) ^ 2147483648) - 2147483648), $top, (((($w - 8) & 4294967295) ^ 2147483648) - 2147483648), 1);
        $g->fillRect((((($left + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $h - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 8) & 4294967295) ^ 2147483648) - 2147483648), 1);
}


sub text {
    my ($class, $g, $label, $left, $middle, $color) = @_;
        $g->setColor(((((((((0xff000000) & 4294967295) ^ 2147483648) - 2147483648) | $color) & 4294967295) ^ 2147483648) - 2147483648));
        $g->drawString($label, $left, (((($middle - int($g->getFont()->getHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648), ((((($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP')) | ($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT'))) & 4294967295) ^ 2147483648) - 2147483648));
}


sub center {
    my ($class, $g, $label, $x, $middle) = @_;
        'org::allbinary::game::canvas::GDSettingsDialog'->text($g, $label, (((($x - int($g->getFont()->stringWidth($label) / 2)) & 4294967295) ^ 2147483648) - 2147483648), $middle, 0xffffff);
}


sub paint {
    my ($self, $graphics, $x, $y) = @_;
        my $original = $graphics->getFont();
        my $color = $graphics->getColor();
        my $width = $self->{bounds}->[0];
        my $height = $self->{bounds}->[1];
        my $accent = ($self->{pause} ? 0x9959ba : 0x316eaf);
        try {
            'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, (((($x + 16) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 16) & 4294967295) ^ 2147483648) - 2147483648), (((($width - 32) & 4294967295) ^ 2147483648) - 2147483648), (((($height - 32) & 4294967295) ^ 2147483648) - 2147483648), 0x172640);
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 30));
            'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, $self->{title}, (((($x + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 58) & 4294967295) ^ 2147483648) - 2147483648));
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 22));
            if (!($self->{pause})) {
                'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, (((($x + $self->{bounds}->[11]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[12]) & 4294967295) ^ 2147483648) - 2147483648), $self->{bounds}->[13], $self->{bounds}->[14], 0x953a64);
                'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, "X", (((($x + $self->{bounds}->[11] + int($self->{bounds}->[13] / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[12] + int($self->{bounds}->[14] / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                if ($self->{categories}->size() > 1) {
                    for (my $i = 0; $i < $self->{categories}->size(); $i++) {
                        my $left = (((($x + $self->{bounds}->[7] + (((($i * ((((($self->{bounds}->[9] + $self->{bounds}->[2]) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                        'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, $left, (((($y + $self->{bounds}->[8]) & 4294967295) ^ 2147483648) - 2147483648), $self->{bounds}->[9], $self->{bounds}->[10], ($i == $self->{page} ? $accent : 0x324763));
                        'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, $self->{categories}->get($i), (((($left + int($self->{bounds}->[9] / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[8] + int($self->{bounds}->[10] / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                }
                'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, (((($x + $self->{bounds}->[15]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[16]) & 4294967295) ^ 2147483648) - 2147483648), $self->{bounds}->[17], $self->{bounds}->[18], 0x804666);
                'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, $self->{resetLabel}, (((($x + $self->{bounds}->[15] + int($self->{bounds}->[17] / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[16] + int($self->{bounds}->[18] / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                if ($self->count() > 0 && !((length($self->row($self->{selection})->{description}) == 0)) && $width > 700) {
                    $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), 18));
                    'org::allbinary::game::canvas::GDSettingsDialog'->text($graphics, $self->row($self->{selection})->{description}, (((($x + $self->{bounds}->[15] + $self->{bounds}->[17] + 14) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[16] + int($self->{bounds}->[18] / 2)) & 4294967295) ^ 2147483648) - 2147483648), 0xbbcde4);
                    $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 22));
                }
            }
            my $left = (((($x + $self->{bounds}->[3]) & 4294967295) ^ 2147483648) - 2147483648);
            my $w = $self->{bounds}->[5];
            my $h = $self->{bounds}->[6];
            for (my $i = $self->{first}; $i < List::Util::min($self->count(), (((((0 + $self->{first}) + $self->capacity()) & 4294967295) ^ 2147483648) - 2147483648)); $i++) {
                my $top = (((($y + $self->top($i)) & 4294967295) ^ 2147483648) - 2147483648);
                my $middle = (((($top + int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, $left, $top, $w, $h, ($i == $self->{selection} ? $accent : 0x2a415e));
                if ($self->{pause}) {
                    'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, $self->{buttons}->[$i], (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), $middle);
                } else {
                    my $row = $self->row($i);
                    my $item = $row->{item};
                    'org::allbinary::game::canvas::GDSettingsDialog'->text($graphics, $row->{caption}, (((($left + 16) & 4294967295) ^ 2147483648) - 2147483648), $middle, 0xffffff);
                    if ($item->{kind} == $org::allbinary::game::canvas::GDSettingsDialog::SLIDER) {
                        my $track = (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648);
                        my $range = ((((int($w / 2) - 100) & 4294967295) ^ 2147483648) - 2147483648);
                        my $fill = int(java::lang::Object::jround_long(do { my $jl = $range * ($item->{value} - $item->{low}); my $jr = java::lang::Object::jfmax(0.000001, $item->{high} - $item->{low}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                        'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, $track, (((($middle - 4) & 4294967295) ^ 2147483648) - 2147483648), $range, 8, 0x101c2b);
                        if ($fill > 0) {
                            'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, $track, (((($middle - 4) & 4294967295) ^ 2147483648) - 2147483648), $fill, 8, 0x88d9ed);
                        }
                        $graphics->setColor(((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648));
                        $graphics->fillArc((((($track + $fill - 8) & 4294967295) ^ 2147483648) - 2147483648), (((($middle - 8) & 4294967295) ^ 2147483648) - 2147483648), 16, 16, 0, 360);
                        'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, $item->label(), (((($left + $w - 51) & 4294967295) ^ 2147483648) - 2147483648), $middle);
                    } elsif ($item->{kind} == $org::allbinary::game::canvas::GDSettingsDialog::TOGGLE) {
                        'org::allbinary::game::canvas::GDSettingsDialog'->box($graphics, (((($left + $w - 108) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 14) & 4294967295) ^ 2147483648) - 2147483648), 90, (((($h - 28) & 4294967295) ^ 2147483648) - 2147483648), ($item->{value} >= 0.5 ? 0x267958 : 0x536079));
                        'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, $item->label(), (((($left + $w - 63) & 4294967295) ^ 2147483648) - 2147483648), $middle);
                    } else {
                        'org::allbinary::game::canvas::GDSettingsDialog'->center($graphics, "<  " . ($item->label() // 'null') . "  >", (((($left + int(((((3 * $w) & 4294967295) ^ 2147483648) - 2147483648) / 4)) & 4294967295) ^ 2147483648) - 2147483648), $middle);
                    }
                }
            }
        } catch ($exception) { die $exception; } finally {
            $graphics->setFont($original);
            $graphics->setColor($color);
        }
}
{
    package org::allbinary::game::canvas::Values;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{settings} = 'java::util::HashMap'->new();
        $self->{active} = "";
        $self->{client} = undef unless exists $self->{client};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub bind {
        my ($self, $client) = @_;
            $self->{client} = $client;
    }
    

    sub clear {
        my ($self) = @_;
            $self->{settings}->clear();
            $self->{active} = "";
    }
    

    # throws Exception
    sub register {
        my ($self, $state, $dialog, $item) = @_;
            $self->{active} = $dialog->{storage};
            my $key = ($self->{active} // 'null') . "/" . ($item->{id} // 'null');
            if ($self->{settings}->containsKey($key)) {
                return $self->{settings}->get($key);
            }
            if ($dialog->{save} && !((length($self->{active}) == 0))) {
                my $record = $state->load($self->{active}, $self->{client}, 1);
                if ($record->has($item->{id})) {
                    my $entry = $record->get($item->{id});
                    my $number = ((Scalar::Util::blessed($entry) && $entry->isa('org::json::me::JSONObject')) ? ($entry)->get("value") : $entry);
                    $item->assign((java::lang::Object::jstring($number) + 0));
                }
            }
            $self->{settings}->put($key, $item);
            return $item;
    }
    

    # throws Exception
    sub write {
        my ($self, $state, $dialog, $item) = @_;
            $self->{active} = $dialog->{storage};
            if ($dialog->{save} && !((length($self->{active}) == 0))) {
                $state->storeValue(do { my $jc = $self->{active}; $jc }, $state->load($self->{active}, $self->{client}, 0), $item->{id}, $item->{value}, $self->{client});
            }
    }
    

    sub number {
        my ($self, $id) = @_;
            my $key = ($self->{active} // 'null') . "/" . ($id // 'null');
            return ($self->{settings}->containsKey($key) ? $self->{settings}->get($key)->{value} : 0);
    }
    

    sub label {
        my ($self, $id) = @_;
            my $key = ($self->{active} // 'null') . "/" . ($id // 'null');
            return ($self->{settings}->containsKey($key) ? $self->{settings}->get($key)->label() : "");
    }
    }

{
    package org::allbinary::game::canvas::GDSettingsDialog::Item;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{kind} = 0 unless exists $self->{kind};
        $self->{id} = undef unless exists $self->{id};
        $self->{low} = 0.0 unless exists $self->{low};
        $self->{high} = 0.0 unless exists $self->{high};
        $self->{step} = 0.0 unless exists $self->{step};
        $self->{initial} = 0.0 unless exists $self->{initial};
        $self->{choices} = undef unless exists $self->{choices};
        $self->{suffix} = undef unless exists $self->{suffix};
        $self->{value} = 0.0 unless exists $self->{value};
    }
    

    sub new {
        my ($class, $kind, $id, $low, $high, $step, $initial, $choices, $suffix) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{kind} = $kind;
            $self->{id} = $id;
            $self->{low} = $low;
            $self->{high} = java::lang::Object::jfmax($low, $high);
            $self->{step} = ($step > 0.0 ? $step : 1);
            $self->{initial} = $initial;
            $self->{choices} = $choices;
            $self->{suffix} = $suffix;
            $self->assign($initial);
        return $self;
    }
    

    sub assign {
        my ($self, $requested) = @_;
            my $snapped = $self->{low} + java::lang::Object::jround_long(do { my $jl = ($requested - $self->{low}); my $jr = $self->{step}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * $self->{step};
            $self->{value} = List::Util::max($self->{low}, List::Util::min($self->{high}, java::lang::Object::jround_long($snapped * 1000000.0) / 1000000.0));
    }
    

    sub label {
        my ($self) = @_;
            if ($self->{kind} == ($org::allbinary::game::canvas::GDSettingsDialog::TOGGLE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSettingsDialog', 'TOGGLE'))) {
                return ($self->{value} >= 0.5 ? "On" : "Off");
            }
            if ($self->{kind} == ($org::allbinary::game::canvas::GDSettingsDialog::CHOICE // java::lang::Object::jstatic('org::allbinary::game::canvas::GDSettingsDialog', 'CHOICE')) && scalar(@{$self->{choices}}) > 0) {
                return java::lang::Object::jstring_call($self->{choices}->[java::lang::Object::jd2i($self->{value})], 'trim');
            }
            return ((($self->{value} == java::lang::Object::jd2l($self->{value}) ? ("" . (java::lang::Object::jd2l($self->{value}))) : ("" . (java::lang::Object::jdouble_text($self->{value}))))) // 'null') . ($self->{suffix} // 'null');
    }
    }

{
    package org::allbinary::game::canvas::GDSettingsDialog::Row;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{item} = undef unless exists $self->{item};
        $self->{caption} = undef unless exists $self->{caption};
        $self->{category} = undef unless exists $self->{category};
        $self->{description} = "";
    }
    

    sub new {
        my ($class, $item, $caption, $category) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{item} = $item;
            $self->{caption} = $caption;
            $self->{category} = $category;
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
use java::util::HashMap ();
use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::json::me::JSONObject ();

1;

