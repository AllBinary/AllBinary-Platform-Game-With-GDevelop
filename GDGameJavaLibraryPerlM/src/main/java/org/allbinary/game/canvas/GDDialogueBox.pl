# Generated Code Do Not Modify

# Local queued dialogue and choices. The event sheet owns the results of each choice. 
package org::allbinary::game::canvas::GDDialogueBox;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDDialogueBox'->new(0, 0, 0, 0, 0, 0, 0, 0, "", 0, [(0) x (0)]) };
our $WIDTH = 0;
our $HEIGHT = 1;
our $BODY_LEFT = 2;
our $BODY_TOP = 3;
our $BODY_WIDTH = 4;
our $FULL_LEFT = 5;
our $BUTTON_WIDTH = 6;
our $BUTTON_HEIGHT = 7;
our $SIDE_MARGIN = 8;
our $MINIMUM_WIDTH = 9;
our $GAP = 10;

sub _init_fields {
    my ($self) = @_;
    $self->{lines} = 'java::util::ArrayList'->new();
    $self->{ids} = 'java::util::ArrayList'->new();
    $self->{labels} = 'java::util::ArrayList'->new();
    $self->{starts} = 'java::util::ArrayList'->new();
    $self->{ends} = 'java::util::ArrayList'->new();
    $self->{initialSpeed} = 0.0 unless exists $self->{initialSpeed};
    $self->{openOnAdd} = 0 unless exists $self->{openOnAdd};
    $self->{anywhere} = 0 unless exists $self->{anywhere};
    $self->{initialPause} = 0 unless exists $self->{initialPause};
    $self->{escape} = 0 unless exists $self->{escape};
    $self->{initialPortrait} = 0 unless exists $self->{initialPortrait};
    $self->{closeAtEnd} = 0 unless exists $self->{closeAtEnd};
    $self->{controls} = 0 unless exists $self->{controls};
    $self->{widthMode} = undef unless exists $self->{widthMode};
    $self->{spacing} = 0 unless exists $self->{spacing};
    $self->{style} = undef unless exists $self->{style};
    $self->{bounds} = [(0) x (0)];
    $self->{current} = 0 unless exists $self->{current};
    $self->{focused} = 0 unless exists $self->{focused};
    $self->{speed} = 0.0 unless exists $self->{speed};
    $self->{revealed} = 0.0 unless exists $self->{revealed};
    $self->{priorScale} = 1.0;
    $self->{open} = 0 unless exists $self->{open};
    $self->{pause} = 0 unless exists $self->{pause};
    $self->{portrait} = 0 unless exists $self->{portrait};
    $self->{pendingClose} = 0 unless exists $self->{pendingClose};
    $self->{layoutDirty} = 0 unless exists $self->{layoutDirty};
    $self->{picked} = "";
    $self->{inputFrame} = -1;
    $self->{openedFrame} = -1;
    $self->{pickedFrame} = -1;
    $self->{advancedFrame} = -1;
    $self->{typedFrame} = -1;
    $self->{finishedFrame} = -1;
}


sub new {
    my ($class, $speed, $openOnAdd, $anywhere, $pause, $escape, $portrait, $closeAtEnd, $controls, $widthMode, $spacing, $style) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{initialSpeed} = $speed;
        $self->{openOnAdd} = $openOnAdd;
        $self->{anywhere} = $anywhere;
        $self->{initialPause} = $pause;
        $self->{escape} = $escape;
        $self->{initialPortrait} = $portrait;
        $self->{closeAtEnd} = $closeAtEnd;
        $self->{controls} = $controls;
        $self->{widthMode} = $widthMode;
        $self->{spacing} = $spacing;
        $self->{style} = $style;
        $self->reset();
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->clear();
        $self->{open} = 0;
        $self->{pause} = $self->{initialPause};
        $self->{portrait} = $self->{initialPortrait};
        $self->{speed} = $self->{initialSpeed};
        $self->{inputFrame} = -1;
        $self->{openedFrame} = -1;
        $self->{pickedFrame} = -1;
        $self->{finishedFrame} = -1;
        $self->{advancedFrame} = -1;
        $self->{typedFrame} = -1;
        $self->{picked} = "";
}


sub clear {
    my ($self) = @_;
        $self->{lines}->clear();
        $self->{ids}->clear();
        $self->{labels}->clear();
        $self->{current} = 0;
        $self->{focused} = 0;
        $self->{revealed} = 0.0;
        $self->{layoutDirty} = 1;
        $self->{bounds} = [(0) x (0)];
}


sub setPause {
    my ($self, $state, $pause) = @_;
        if ($self->{open} && $self->{pause} != $pause) {
            if ($pause) {
                $self->{priorScale} = $state->{timeScale};
                $state->{timeScale} = 0.0;
            } else {
                $state->{timeScale} = $self->{priorScale};
            }
        }
        $self->{pause} = $pause;
}


sub setPortrait {
    my ($self, $portrait) = @_;
        $self->{portrait} = $portrait;
        $self->{layoutDirty} = 1;
}


sub setSpeed {
    my ($self, $speed) = @_;
        $self->{speed} = $speed;
        if ($speed <= 0.0) {
            $self->skip();
        }
}


sub open {
    my ($self, $state) = @_;
        if (!($self->{open}) && $self->{pause}) {
            $self->{priorScale} = $state->{timeScale};
            $state->{timeScale} = 0.0;
        }
        $self->{open} = 1;
        $self->{openedFrame} = $state->frameIndex();
        $self->{inputFrame} = $self->{openedFrame};
        $self->{pendingClose} = 0;
        $self->{current} = 0;
        $self->loadLine();
}


sub close {
    my ($self, $state) = @_;
        if ($self->{open} && $self->{pause}) {
            $state->{timeScale} = $self->{priorScale};
        }
        $self->{open} = 0;
        $self->{pendingClose} = 0;
}


sub addLine {
    my ($self, $state, $speaker, $body, $portrait, $replace) = @_;
        if ($replace) {
            $self->clear();
        }
        $self->{lines}->add('org::allbinary::game::canvas::Line'->new($speaker, $body, $portrait));
        $self->{pendingClose} = 0;
        if (!($self->{open}) && ($self->{openOnAdd} || $replace)) {
            $self->open($state);
        } elsif ($self->{lines}->size() == 1) {
            $self->loadLine();
        }
}


sub addChoice {
    my ($self, $id, $label) = @_;
        $self->{ids}->add($id);
        $self->{labels}->add($label);
        $self->{layoutDirty} = 1;
}


sub loadLine {
    my ($self) = @_;
        $self->{focused} = 0;
        $self->{revealed} = 0.0;
        $self->{layoutDirty} = 1;
        if ($self->{speed} <= 0.0) {
            $self->skip();
        }
}


sub skip {
    my ($self) = @_;
        if ((0 + $self->{current}) < $self->{lines}->size()) {
            $self->{revealed} = length($self->{lines}->get($self->{current})->{body});
        }
}


sub typing {
    my ($self) = @_;
        return $self->{open} && (0 + $self->{current}) < $self->{lines}->size() && (0 + $self->{revealed}) < length($self->{lines}->get($self->{current})->{body});
}


sub waiting {
    my ($self) = @_;
        return $self->{open} && !($self->typing()) && (((($self->{current} + 1) & 4294967295) ^ 2147483648) - 2147483648) == $self->{lines}->size() && !($self->{ids}->isEmpty());
}


sub isOpen {
    my ($self) = @_;
        return $self->{open};
}


sub finished {
    my ($self, $frame) = @_;
        return $self->{finishedFrame} == $frame;
}


sub advanced {
    my ($self, $frame) = @_;
        return $self->{advancedFrame} == $frame;
}


sub typed {
    my ($self, $frame) = @_;
        return $self->{typedFrame} == $frame;
}


sub chose {
    my ($self, $frame) = @_;
        return $self->{pickedFrame} == $frame;
}


sub picked {
    my ($self, $frame) = @_;
        return ($self->chose($frame) ? $self->{picked} : "");
}


sub focusedChoice {
    my ($self) = @_;
        return ($self->waiting() ? $self->{ids}->get($self->{focused}) : "");
}


sub speaker {
    my ($self) = @_;
        return ($self->{lines}->isEmpty() ? "" : $self->{lines}->get($self->{current})->{speaker});
}


sub portrait {
    my ($self) = @_;
        return ($self->{lines}->isEmpty() ? "" : $self->{lines}->get($self->{current})->{portrait});
}


sub lineIndex {
    my ($self) = @_;
        return $self->{current};
}


sub lineCount {
    my ($self) = @_;
        return $self->{lines}->size();
}


sub advance {
    my ($self, $state) = @_;
        if (!($self->{open}) || $self->{lines}->isEmpty()) {
            return;
        }
        if ($self->typing()) {
            $self->skip();
        } elsif ($self->waiting()) {
            $self->{picked} = $self->{ids}->get($self->{focused});
            $self->{pickedFrame} = $state->frameIndex();
            $self->clear();
            $self->{pendingClose} = $self->{closeAtEnd};
        } elsif ((((($self->{current} + 1) & 4294967295) ^ 2147483648) - 2147483648) < $self->{lines}->size()) {
            (++$self->{current} > 2147483647 && ($self->{current} = -2147483648));
            $self->{advancedFrame} = $state->frameIndex();
            $self->loadLine();
        } else {
            $self->{finishedFrame} = $state->frameIndex();
            $self->clear();
            if ($self->{closeAtEnd}) {
                $self->close($state);
            }
        }
}


sub input {
    my ($self, $state, $layer) = @_;
        my $frame = $state->frameIndex();
        if (!($self->{open}) || $self->{inputFrame} == $frame) {
            return;
        }
        $self->{inputFrame} = $frame;
        if ($self->{pendingClose}) {
            $self->close($state);
            return;
        }
        if ($self->typing()) {
            my $before = java::lang::Object::jd2i($self->{revealed});
            $self->{revealed} = java::lang::Object::jfmin(length($self->{lines}->get($self->{current})->{body}), $self->{revealed} + $self->{speed} * $state->{dialogueDelta});
            if (java::lang::Object::jd2i($self->{revealed}) > $before) {
                $self->{typedFrame} = $frame;
            }
        }
        if (!($self->{controls}) || !($layer->isVisible()) || !($state->layerVisible($layer->{gdObject}->{gdLayerName})) || do { use integer; $frame - $self->{openedFrame} } < 2) {
            return;
        }
        if ($self->{escape} && $state->justPressed("Escape")) {
            $self->close($state);
            return;
        }
        if ($self->waiting()) {
            if (scalar(@{$self->{bounds}}) != ((((2 + ((((4 * $self->{ids}->size()) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->choiceBounds($layer->getYP(), [(0) x (0)]);
            }
            my $hit = $state->titleHit($layer, $self->{bounds});
            if ($hit >= 0) {
                $self->{focused} = $hit;
                $self->advance($state);
                return;
            }
            if ($state->justPressed("Up") || $state->justPressed("w")) {
                $self->{focused} = do { use integer; ((((((0 + $self->{focused}) + $self->{ids}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)) % $self->{ids}->size() };
            } elsif ($state->justPressed("Down") || $state->justPressed("s")) {
                $self->{focused} = do { use integer; ((((($self->{focused} + 1) & 4294967295) ^ 2147483648) - 2147483648)) % $self->{ids}->size() };
            }
        } elsif (($self->{anywhere} ? $state->hasDialogueClick() : $state->clicked($layer))) {
            $self->advance($state);
            return;
        }
        if ($state->justPressed("Space") || $state->justPressed("Return")) {
            $self->advance($state);
        }
}


sub choiceBounds {
    my ($self, $originY, $measured) = @_;
        my $width = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::WIDTH];
        my $height = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::HEIGHT];
        my $margin = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::SIDE_MARGIN];
        my $h = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BUTTON_HEIGHT];
        my $stack = (((((((($self->{ids}->size() * ((((($h + $self->{spacing}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) - $self->{spacing}) & 4294967295) ^ 2147483648) - 2147483648);
        my $gap = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::GAP];
        my $top = ($originY >= (((($stack + $gap + 8) & 4294967295) ^ 2147483648) - 2147483648) ? ((((((((-($stack)) & 4294967295) ^ 2147483648) - 2147483648) - $gap) & 4294967295) ^ 2147483648) - 2147483648) : (((($height + $gap) & 4294967295) ^ 2147483648) - 2147483648));
        my $shape = [(0) x (((((2 + ((((4 * $self->{ids}->size()) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648))];
        $shape->[0] = $width;
        $shape->[1] = $height;
        my $widest = 0;
        for my $label (@{java::lang::Object::jforeach($measured)}) {
            $widest = List::Util::max($widest, $label);
        }
        for (my $i = 0; $i < $self->{ids}->size(); $i++) {
            my $w = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BUTTON_WIDTH];
            if ($i < scalar(@{$measured}) && (index($self->{widthMode}, "Fit to") == 0)) {
                my $text = (($self->{widthMode} eq "Fit to each label") ? $measured->[$i] : $widest);
                $w = List::Util::min((((($width - ((((2 * $margin) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), List::Util::max($self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::MINIMUM_WIDTH], (((($text + $h) & 4294967295) ^ 2147483648) - 2147483648)));
            }
            my $start = ((((2 + (((($i * 4) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $shape->[$start] = (((($width - $margin - $w) & 4294967295) ^ 2147483648) - 2147483648);
            $shape->[$start + 1] = (((($top + (((($i * ((((($h + $self->{spacing}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $shape->[$start + 2] = $w;
            $shape->[$start + 3] = $h;
        }
        $self->{bounds} = $shape;
}


sub layoutBodyText {
    my ($self, $text, $font, $width) = @_;
        $self->{starts}->clear();
        $self->{ends}->clear();
        my $first = 0;
        while ($first < length($text)) {
            my $end = $first;
            my $space = -1;
            while ($end < length($text) && (($end) >= 0 && ($end) < length($text) ? substr($text, $end, 1) : java::lang::Object::jsioobe($end, $text)) ne "\n") {
                if ($end > $first && $font->stringWidth((($first) >= 0 && ($end + 1) <= length($text) && ($first) <= ($end + 1) ? substr($text, ($first), ($end + 1) - ($first)) : java::lang::Object::jsubstring($text, ($first), ($end + 1)))) > $width) {
                    last;
                }
                if ((($end) >= 0 && ($end) < length($text) ? substr($text, $end, 1) : java::lang::Object::jsioobe($end, $text)) eq " ") {
                    $space = $end;
                }
                (++$end > 2147483647 && ($end = -2147483648));
            }
            if ($end < length($text) && (($end) >= 0 && ($end) < length($text) ? substr($text, $end, 1) : java::lang::Object::jsioobe($end, $text)) ne "\n" && $space > $first) {
                $end = $space;
            }
            $self->{starts}->add($first);
            $self->{ends}->add($end);
            $first = $end;
            while ($first < length($text) && (($first) >= 0 && ($first) < length($text) ? substr($text, $first, 1) : java::lang::Object::jsioobe($first, $text)) eq " ") {
                (++$first > 2147483647 && ($first = -2147483648));
            }
            if ($first < length($text) && (($first) >= 0 && ($first) < length($text) ? substr($text, $first, 1) : java::lang::Object::jsioobe($first, $text)) eq "\n") {
                (++$first > 2147483647 && ($first = -2147483648));
            }
        }
}


sub paint {
    my ($self, $graphics, $x, $y, $width, $height) = @_;
        if (!($self->{open}) || $self->{lines}->isEmpty() || $width <= 0 || $height <= 0) {
            return;
        }
        my $line = $self->{lines}->get($self->{current});
        my $previous = $graphics->getFont();
        my $color = $graphics->getColor();
        my $sx = do { my $jl = $width; my $jr = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::WIDTH]; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $sy = do { my $jl = $height; my $jr = $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::HEIGHT]; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $hasPortrait = $self->{portrait} && !((length($line->{portrait}) == 0)) && $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::FULL_LEFT] < $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BODY_LEFT];
        my $left = ($hasPortrait ? $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BODY_LEFT] : $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::FULL_LEFT]);
        my $textWidth = List::Util::max(1, java::lang::Object::jd2i((((((($self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BODY_WIDTH] + $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BODY_LEFT] - $left) & 4294967295) ^ 2147483648) - 2147483648)) * $sx)));
        my $top = (((($y + java::lang::Object::jd2i(($self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::BODY_TOP] * $sy))) & 4294967295) ^ 2147483648) - 2147483648);
        my $accent = ($self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::WIDTH] > 800 ? 0x296451 : 0x246181);
        try {
            my $normal = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), List::Util::max(10, int($height / 11)));
            my $bold = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), List::Util::max(10, int($height / 11)));
            if ($self->{layoutDirty}) {
                $self->layoutBodyText($line->{body}, $normal, $textWidth);
                my $widths = [(0) x ($self->{labels}->size())];
                for (my $i = 0; $i < scalar(@{$widths}); $i++) {
                    $widths->[$i] = java::lang::Object::jd2i(POSIX::ceil(do { my $jl = $bold->stringWidth($self->{labels}->get($i)); my $jr = $sx; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                }
                $self->choiceBounds(java::lang::Object::jd2i((do { my $jl = $y; my $jr = $sy; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })), $widths);
                $self->{layoutDirty} = 0;
            }
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $x, (((($y + int($height / 8)) & 4294967295) ^ 2147483648) - 2147483648), $width, int((((($height * 7) & 4294967295) ^ 2147483648) - 2147483648) / 8), $accent);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, (((($x + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($height / 8) + 4) & 4294967295) ^ 2147483648) - 2147483648), (((($width - 8) & 4294967295) ^ 2147483648) - 2147483648), ((((int((((($height * 7) & 4294967295) ^ 2147483648) - 2147483648) / 8) - 8) & 4294967295) ^ 2147483648) - 2147483648), 0x162338);
            $graphics->setFont($bold);
            if (!((length($line->{speaker}) == 0))) {
                my $plate = List::Util::min(int((((($width * 4) & 4294967295) ^ 2147483648) - 2147483648) / 5), List::Util::max(int($width / 4), (((($bold->stringWidth($line->{speaker}) + 40) & 4294967295) ^ 2147483648) - 2147483648)));
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, (((($x + int($width / 16)) & 4294967295) ^ 2147483648) - 2147483648), $y, $plate, int($height / 4), $accent);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $line->{speaker}, (((($x + int($width / 16) + int($plate / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y + int($height / 8)) & 4294967295) ^ 2147483648) - 2147483648));
            }
            if ($hasPortrait) {
                my $inset = (((($x + java::lang::Object::jd2i(($self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::FULL_LEFT] * $sx))) & 4294967295) ^ 2147483648) - 2147483648);
                my $size = ((((java::lang::Object::jd2i((((((($left - $self->{style}->[$org::allbinary::game::canvas::GDDialogueBox::FULL_LEFT]) & 4294967295) ^ 2147483648) - 2147483648)) * $sx)) - 14) & 4294967295) ^ 2147483648) - 2147483648);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $inset, $top, $size, $size, $accent);
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $line->{portrait}, (((($inset + int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648));
            }
            $graphics->setFont($normal);
            for (my $i = 0; $i < $self->{starts}->size(); $i++) {
                my $start = $self->{starts}->get($i);
                my $end = List::Util::min($self->{ends}->get($i), java::lang::Object::jd2i($self->{revealed}));
                if ($end <= $start) {
                    next;
                }
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, (($start) >= 0 && ($end) <= length($line->{body}) && ($start) <= ($end) ? substr($line->{body}, ($start), ($end) - ($start)) : java::lang::Object::jsubstring($line->{body}, ($start), ($end))), (((($x + java::lang::Object::jd2i(($left * $sx))) & 4294967295) ^ 2147483648) - 2147483648), (((($top + (((($i * $normal->getHeight()) & 4294967295) ^ 2147483648) - 2147483648) + int($normal->getHeight() / 2)) & 4294967295) ^ 2147483648) - 2147483648), 0xffffff);
            }
            if ($self->waiting()) {
                $graphics->setFont($bold);
                for (my $i = 0; $i < $self->{ids}->size(); $i++) {
                    my $start = ((((2 + ((((4 * $i) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
                    my $bx = (((($x + java::lang::Object::jd2i(($self->{bounds}->[$start] * $sx))) & 4294967295) ^ 2147483648) - 2147483648);
                    my $by = (((($y + java::lang::Object::jd2i(($self->{bounds}->[$start + 1] * $sy))) & 4294967295) ^ 2147483648) - 2147483648);
                    my $w = java::lang::Object::jd2i(($self->{bounds}->[$start + 2] * $sx));
                    my $h = java::lang::Object::jd2i(($self->{bounds}->[$start + 3] * $sy));
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $bx, $by, $w, $h, ($i == $self->{focused} ? 0x8c5b26 : $accent));
                    ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{labels}->get($i), (((($bx + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($by + int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                }
            } elsif (!($self->typing())) {
                ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->text($graphics, ">", (((($x + $width - 46) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $height - 34) & 4294967295) ^ 2147483648) - 2147483648), 0xffdc84);
            }
        } catch ($exception) { die $exception; } finally {
            $graphics->setFont($previous);
            $graphics->setColor($color);
        }
}
{
    package org::allbinary::game::canvas::Line;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{speaker} = undef unless exists $self->{speaker};
        $self->{body} = undef unless exists $self->{body};
        $self->{portrait} = undef unless exists $self->{portrait};
    }
    

    sub new {
        my ($class, $speaker, $body, $portrait) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{speaker} = $speaker;
            $self->{body} = $body;
            $self->{portrait} = $portrait;
        return $self;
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

