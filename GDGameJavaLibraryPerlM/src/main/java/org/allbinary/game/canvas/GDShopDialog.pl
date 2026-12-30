# Generated Code Do Not Modify

# An in-memory inventory and dialog for game tokens, with no payment or network API. 
package org::allbinary::game::canvas::GDShopDialog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDShopDialog'->new("", 0, 0, [(0) x (0)]) };

sub _init_fields {
    my ($self) = @_;
    $self->{items} = 'java::util::ArrayList'->new();
    $self->{groups} = 'java::util::ArrayList'->new();
    $self->{byId} = 'java::util::HashMap'->new();
    $self->{equipped} = 'java::util::HashMap'->new();
    $self->{balances} = 'java::util::HashMap'->new();
    $self->{icons} = 'java::util::HashMap'->new();
    $self->{bounds} = undef unless exists $self->{bounds};
    $self->{title} = undef unless exists $self->{title};
    $self->{counter} = 0 unless exists $self->{counter};
    $self->{autoEquip} = 0 unless exists $self->{autoEquip};
    $self->{page} = 0 unless exists $self->{page};
    $self->{offset} = 0 unless exists $self->{offset};
    $self->{amount} = 0 unless exists $self->{amount};
    $self->{last} = -1;
    $self->{closed} = -1;
    $self->{bought} = "";
    $self->{failure} = "";
}


sub new {
    my ($class, $title, $counter, $autoEquip, $bounds) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{title} = $title;
        $self->{counter} = $counter;
        $self->{autoEquip} = $autoEquip;
        $self->{bounds} = $bounds;
    return $self;
}


sub icon {
    my ($self, $key, $texture) = @_;
        $self->{icons}->put($key, $texture);
}


sub money_j1 {
    my ($self, $currency) = @_;
        return (((($self->{balances}->getOrDefault($currency, 0)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub amount_j0 {
    my ($self) = @_;
        return $self->{amount};
}


sub count {
    my ($self) = @_;
        return $self->{items}->size();
}


sub level {
    my ($self, $id) = @_;
        return ($self->{byId}->containsKey($id) ? $self->{byId}->get($id)->{level} : 0);
}


sub image {
    my ($self, $id) = @_;
        return ($self->{byId}->containsKey($id) ? $self->{byId}->get($id)->{icon} : "");
}


sub equipped {
    my ($self, $group) = @_;
        return $self->{equipped}->getOrDefault($group, "");
}


sub failure {
    my ($self) = @_;
        return $self->{failure};
}


sub bought {
    my ($self) = @_;
        return $self->{bought};
}


sub closed {
    my ($self, $frame) = @_;
        return $self->{closed} == $frame;
}


sub known {
    my ($self, $id) = @_;
        return $self->{byId}->containsKey($id);
}


sub item {
    my ($self, $id) = @_;
        return $self->{byId}->get($id);
}


sub money_j2 {
    my ($self, $currency, $total) = @_;
        $self->{balances}->put($currency, List::Util::max(0, $total));
}

sub money {
    my ($invocant, @arguments) = @_;
    return money_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return money_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method money takes " . scalar(@arguments) . " arguments";
}


sub amount_j1 {
    my ($self, $total) = @_;
        $self->{amount} = List::Util::max(0, $total);
}

sub amount {
    my ($invocant, @arguments) = @_;
    return amount_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return amount_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method amount takes " . scalar(@arguments) . " arguments";
}


sub reset {
    my ($self, $layer) = @_;
        $self->{items}->clear();
        $self->{groups}->clear();
        $self->{byId}->clear();
        $self->{equipped}->clear();
        $self->{balances}->clear();
        $self->{amount} = 0;
        $self->{closed} = -1;
        $self->{last} = -1;
        $self->{bought} = "";
        $self->{failure} = "";
        $layer->setVisible($self->{counter});
}


sub add {
    my ($self, $id, $title, $description, $price, $icon, $category) = @_;
        if ((length($id) == 0) || $self->{byId}->containsKey($id)) {
            return;
        }
        my $item = 'org::allbinary::game::canvas::Item'->new($id, $title, $description, $price, $icon, $category);
        $self->{items}->add($item);
        $self->{byId}->put($id, $item);
        if (!($self->{groups}->contains($category))) {
            $self->{groups}->add($category);
        }
}


sub equip {
    my ($self, $item) = @_;
        if ($item->{equip} && $item->{level} > 0) {
            $self->{equipped}->put($item->{category}, $item->{id});
        }
}


# throws Exception
sub save {
    my ($self) = @_;
        my $data = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
        for my $item (@{java::lang::Object::jforeach($self->{items})}) {
            if ($item->{level} <= 0) {
                next;
            }
            my $state = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new();
            $state->put("level", $item->{level});
            $state->put("equipped", ($item->{id} eq ($self->equipped($item->{category}) // "\x{110000}")));
            $data->put($item->{id}, $state);
        }
        return java::lang::Object::jstring($data);
}


# throws Exception
sub load {
    my ($self, $saved) = @_;
        if ((length($saved) == 0)) {
            return;
        }
        my $data = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new($saved);
        for my $item (@{java::lang::Object::jforeach($self->{items})}) {
            if (!($data->has($item->{id}))) {
                next;
            }
            my $fields = $data->getJSONObject($item->{id});
            $item->{level} = List::Util::max(0, $fields->getInt("level"));
            if ($fields->getBoolean("equipped")) {
                $self->equip($item);
            }
        }
}


sub open {
    my ($self, $layer, $frame) = @_;
        $self->{page} = 0;
        $self->{offset} = 0;
        $self->{bought} = "";
        $self->{failure} = "";
        $self->{last} = $frame;
        $self->{closed} = -1;
        $layer->setVisible(1);
}


sub spendTokens {
    my ($self, $item) = @_;
        if ($item->{locked}) {
            $self->{failure} = "Locked";
            return;
        }
        if ($item->maxed()) {
            if ($item->{equip}) {
                $self->equip($item);
            } else {
                $self->{failure} = "MaxLevel";
            }
            return;
        }
        my $funds = $self->money($item->{currency});
        my $price = $item->price();
        if ($funds < $price) {
            $self->{failure} = "NotEnoughMoney";
            return;
        }
        $self->money($item->{currency}, (((($funds - $price) & 4294967295) ^ 2147483648) - 2147483648));
        (++$item->{level} > 2147483647 && ($item->{level} = -2147483648));
        if ($self->{autoEquip}) {
            $self->equip($item);
        }
        $self->{bought} = $item->{id};
}


sub current {
    my ($self, $item) = @_;
        return $self->{groups}->isEmpty() || ($self->{groups}->get($self->{page}) eq ($item->{category} // "\x{110000}"));
}


sub columns {
    my ($self) = @_;
        return List::Util::max(1, $self->{bounds}->[2]);
}


sub rowHeight {
    my ($self) = @_;
        return ($self->columns() > 1 ? List::Util::min($self->{bounds}->[8], int(((((($self->{bounds}->[20] - $self->{bounds}->[3]) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) : $self->{bounds}->[8]);
}


sub capacity {
    my ($self) = @_;
        return (((($self->columns() * List::Util::max(1, ((((int(((((($self->{bounds}->[20] + $self->{bounds}->[3]) & 4294967295) ^ 2147483648) - 2147483648)) / ((((($self->rowHeight() + $self->{bounds}->[3]) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub left {
    my ($self, $index) = @_;
        return (((((0 + $self->{bounds}->[5]) + ((((do { use integer; $index % $self->columns() } * ((((($self->{bounds}->[7] + $self->{bounds}->[4]) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub top {
    my ($self, $index) = @_;
        return (((((0 + $self->{bounds}->[6]) + ((((((((int($index / $self->columns())) & 4294967295) ^ 2147483648) - 2147483648) * ((((($self->rowHeight() + $self->{bounds}->[3]) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub visibleCount {
    my ($self) = @_;
        my $size = 0;
        for my $item (@{java::lang::Object::jforeach($self->{items})}) {
            if ($self->current($item)) {
                (++$size > 2147483647 && ($size = -2147483648));
            }
        }
        return $size;
}


sub input {
    my ($self, $state, $layer) = @_;
        if ($self->{counter} || (0 + $self->{last}) == $state->frameIndex()) {
            return;
        }
        $self->{last} = $state->frameIndex();
        $self->{bought} = "";
        $self->{failure} = "";
        if (!($layer->isVisible())) {
            return;
        }
        my $x = $state->dialogCoordinate($layer, 1);
        my $y = $state->dialogCoordinate($layer, 0);
        if ($state->justPressed("Escape") || ($x >= $self->{bounds}->[13] && $x < (((($self->{bounds}->[13] + $self->{bounds}->[15]) & 4294967295) ^ 2147483648) - 2147483648) && $y >= $self->{bounds}->[14] && $y < (((($self->{bounds}->[14] + $self->{bounds}->[16]) & 4294967295) ^ 2147483648) - 2147483648))) {
            $self->{closed} = $self->{last};
            $layer->setVisible(0);
            return;
        }
        if ($self->{groups}->size() > 1 && $x >= $self->{bounds}->[9] && $y >= $self->{bounds}->[10] && $y < (((($self->{bounds}->[10] + $self->{bounds}->[12]) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $tab = ((((int(((((($x - $self->{bounds}->[9]) & 4294967295) ^ 2147483648) - 2147483648)) / ((((($self->{bounds}->[11] + $self->{bounds}->[4]) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
            if ($tab < $self->{groups}->size()) {
                $self->{page} = $tab;
                $self->{offset} = 0;
            }
            return;
        }
        my $size = $self->visibleCount();
        if ($size > $self->capacity()) {
            my $edge = $x >= (((($self->{bounds}->[0] - 66) & 4294967295) ^ 2147483648) - 2147483648) && $x < $self->{bounds}->[0] && $y >= $self->{bounds}->[6];
            if ($state->justPressed("Up") || ($edge && $y < int($self->{bounds}->[1] / 2))) {
                $self->{offset} = List::Util::max(0, (((((0 + $self->{offset}) - $self->columns()) & 4294967295) ^ 2147483648) - 2147483648));
                return;
            }
            if ($state->justPressed("Down") || $edge) {
                if ((((((0 + $self->{offset}) + $self->capacity()) & 4294967295) ^ 2147483648) - 2147483648) < $size) {
                    $self->{offset} = (((((0 + $self->{offset}) + ($self->columns())) & 4294967295) ^ 2147483648) - 2147483648);
                }
                return;
            }
        }
        if ($x < 0 || $y < 0) {
            return;
        }
        my $available = 0;
        for my $item (@{java::lang::Object::jforeach($self->{items})}) {
            if (!($self->current($item))) {
                next;
            }
            my $index = ((((($available++ + 0 * ($available > 2147483647 && ($available = -2147483648))) - $self->{offset}) & 4294967295) ^ 2147483648) - 2147483648);
            if ($index < 0) {
                next;
            }
            if ($index >= $self->capacity()) {
                last;
            }
            my $left = $self->left($index);
            my $top = $self->top($index);
            if ($x >= $left && $x < (((($left + $self->{bounds}->[7]) & 4294967295) ^ 2147483648) - 2147483648) && $y >= $top && $y < (((($top + $self->rowHeight()) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->spendTokens($item);
                return;
            }
        }
}


sub glyph {
    my ($self, $g, $key, $x, $y, $size) = @_;
        if ($self->{icons}->containsKey($key)) {
            $self->{icons}->get($key)->[0]->draw($g, $x, $y, 0, $size, $size);
        }
}


sub paintRow {
    my ($self, $g, $item, $left, $top) = @_;
        my $w = $self->{bounds}->[7];
        my $h = $self->rowHeight();
        ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $left, $top, $w, $h, ($item->{locked} ? 0x503b54 : 0x283f5e));
        my $state = ($item->{locked} ? $item->{lockReason} : ($item->maxed() ? ((($item->{id} eq ($self->equipped($item->{category}) // "\x{110000}")) ? "Equipped" : ($item->{equip} ? "Equip" : "Owned"))) : $item->price() . " " . ($item->{currency} // 'null')));
        if ($self->columns() == 1) {
            $self->glyph($g, $item->{icon}, (((($left + 14) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int(((((($h - 54) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648), 54);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($g, ($item->{title} // 'null') . ((($item->{max} > 1 ? "   " . $item->{level} . "/" . $item->{max} : "")) // 'null'), (((($left + 86) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($h / 3)) & 4294967295) ^ 2147483648) - 2147483648), 0xffffff);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($g, $item->{description}, (((($left + 86) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int(((((2 * $h) & 4294967295) ^ 2147483648) - 2147483648) / 3)) & 4294967295) ^ 2147483648) - 2147483648), 0x99c4ef);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($left + $w - 177) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 16) & 4294967295) ^ 2147483648) - 2147483648), 158, (((($h - 32) & 4294967295) ^ 2147483648) - 2147483648), ($item->{locked} ? 0x7e4863 : 0x1b7260));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $state, (((($left + $w - 98) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            my $center = (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->glyph($g, $item->{icon}, (((($center - 40) & 4294967295) ^ 2147483648) - 2147483648), (((($top + 22) & 4294967295) ^ 2147483648) - 2147483648), 80);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $item->{title}, $center, (((($top + 122) & 4294967295) ^ 2147483648) - 2147483648));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($left + 8) & 4294967295) ^ 2147483648) - 2147483648), (((($top + $h - 63) & 4294967295) ^ 2147483648) - 2147483648), (((($w - 16) & 4294967295) ^ 2147483648) - 2147483648), 50, 0x1b7260);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $state, $center, (((($top + $h - 38) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub paintNotice {
    my ($class, $g, $x, $y, $message) = @_;
        my $font = $g->getFont();
        my $color = $g->getColor();
        try {
            $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 26));
            my $w = (((($g->getFont()->stringWidth($message) + 22) & 4294967295) ^ 2147483648) - 2147483648);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($x - int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y - 20) & 4294967295) ^ 2147483648) - 2147483648), $w, 40, 0x18354e);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $message, $x, $y);
        } catch ($exception) { die $exception; } finally {
            $g->setFont($font);
            $g->setColor($color);
        }
}


sub paint {
    my ($self, $g, $x, $y) = @_;
        my $original = $g->getFont();
        my $color = $g->getColor();
        my $width = $self->{bounds}->[0];
        my $height = $self->{bounds}->[1];
        try {
            $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 22));
            if ($self->{counter}) {
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($x + 5) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 5) & 4294967295) ^ 2147483648) - 2147483648), (((($width - 10) & 4294967295) ^ 2147483648) - 2147483648), (((($height - 10) & 4294967295) ^ 2147483648) - 2147483648), 0x162944);
                $self->glyph($g, $self->{title}, (((($x + 13) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 7) & 4294967295) ^ 2147483648) - 2147483648), 32);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($g, ("" . ($self->{amount})), (((($x + 51) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($height / 2)) & 4294967295) ^ 2147483648) - 2147483648), 0xffffff);
                return;
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($x + 15) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 15) & 4294967295) ^ 2147483648) - 2147483648), (((($width - 30) & 4294967295) ^ 2147483648) - 2147483648), (((($height - 30) & 4294967295) ^ 2147483648) - 2147483648), 0x18263a);
            $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 30));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($g, $self->{title}, (((($x + $self->{bounds}->[5]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 64) & 4294967295) ^ 2147483648) - 2147483648), 0xffffff);
            $g->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), 22));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($g, "Coins " . $self->money("Coins") . "     Gems " . $self->money("Gems"), (((($x + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 64) & 4294967295) ^ 2147483648) - 2147483648), 0xfadb77);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, (((($x + $self->{bounds}->[13]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[14]) & 4294967295) ^ 2147483648) - 2147483648), $self->{bounds}->[15], $self->{bounds}->[16], 0x9b4564);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, "X", (((($x + $self->{bounds}->[13] + int($self->{bounds}->[15] / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[14] + int($self->{bounds}->[16] / 2)) & 4294967295) ^ 2147483648) - 2147483648));
            if ($self->{groups}->size() > 1) {
                for (my $i = 0; $i < $self->{groups}->size(); $i++) {
                    my $tab = (((($x + $self->{bounds}->[9] + (((($i * ((((($self->{bounds}->[11] + $self->{bounds}->[4]) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $tab, (((($y + $self->{bounds}->[10]) & 4294967295) ^ 2147483648) - 2147483648), $self->{bounds}->[11], $self->{bounds}->[12], ($self->{page} == $i ? 0x3574aa : 0x324763));
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, $self->{groups}->get($i), (((($tab + int($self->{bounds}->[11] / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[10] + int($self->{bounds}->[12] / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                }
            }
            my $available = 0;
            for my $item (@{java::lang::Object::jforeach($self->{items})}) {
                if (!($self->current($item))) {
                    next;
                }
                my $index = ((((($available++ + 0 * ($available > 2147483647 && ($available = -2147483648))) - $self->{offset}) & 4294967295) ^ 2147483648) - 2147483648);
                if ($index < 0) {
                    next;
                }
                if ($index >= $self->capacity()) {
                    last;
                }
                $self->paintRow($g, $item, (((($x + $self->left($index)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->top($index)) & 4294967295) ^ 2147483648) - 2147483648));
            }
            my $count = $self->visibleCount();
            if ($count > $self->capacity()) {
                my $edge = (((($x + $width - 61) & 4294967295) ^ 2147483648) - 2147483648);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $edge, (((($y + $self->{bounds}->[6]) & 4294967295) ^ 2147483648) - 2147483648), 39, 50, 0x316eaf);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, "^", (((($edge + 20) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{bounds}->[6] + 25) & 4294967295) ^ 2147483648) - 2147483648));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($g, $edge, (((($y + $height - 89) & 4294967295) ^ 2147483648) - 2147483648), 39, 50, 0x316eaf);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($g, "v", (((($edge + 20) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $height - 64) & 4294967295) ^ 2147483648) - 2147483648));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($g, ((((($self->{offset} + 1) & 4294967295) ^ 2147483648) - 2147483648)) . " - " . List::Util::min($count, (((((0 + $self->{offset}) + $self->capacity()) & 4294967295) ^ 2147483648) - 2147483648)) . " / " . $count, (((($x + $self->{bounds}->[5]) & 4294967295) ^ 2147483648) - 2147483648), (((($y + 139) & 4294967295) ^ 2147483648) - 2147483648), 0xb5deff);
            }
        } catch ($exception) { die $exception; } finally {
            $g->setFont($original);
            $g->setColor($color);
        }
}
{
    package org::allbinary::game::canvas::Item;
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
        $self->{category} = undef unless exists $self->{category};
        $self->{base} = 0 unless exists $self->{base};
        $self->{currency} = "Coins";
        $self->{lockReason} = "";
        $self->{multiplier} = 1.0;
        $self->{level} = 0 unless exists $self->{level};
        $self->{max} = 1;
        $self->{equip} = 0 unless exists $self->{equip};
        $self->{locked} = 0 unless exists $self->{locked};
    }
    

    sub new {
        my ($class, $id, $title, $description, $price, $icon, $category) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{id} = $id;
            $self->{title} = $title;
            $self->{description} = $description;
            $self->{base} = List::Util::max(0, $price);
            $self->{icon} = $icon;
            $self->{category} = $category;
        return $self;
    }
    

    sub price {
        my ($self) = @_;
            return int(List::Util::min(2147483647, java::lang::Object::jround_long($self->{base} * (($self->{multiplier}) ** ($self->{level})))));
    }
    

    sub maxed {
        my ($self) = @_;
            return $self->{max} > 0 && $self->{level} >= $self->{max};
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
use java::util::HashMap ();
use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::game::canvas::GDSettingsDialog ();

1;

