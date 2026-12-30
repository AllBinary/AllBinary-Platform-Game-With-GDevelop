# Generated Code Do Not Modify

# Score and retry controls for the GameOverDialog extension. 
package org::allbinary::game::canvas::GDGameOverDialog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::GDGameOverDialog'->new("", "", "", 0, [(0) x (0)]) };

sub _init_fields {
    my ($self) = @_;
    $self->{header} = undef unless exists $self->{header};
    $self->{highScore} = undef unless exists $self->{highScore};
    $self->{retry} = undef unless exists $self->{retry};
    $self->{maximum} = 0 unless exists $self->{maximum};
    $self->{bounds} = undef unless exists $self->{bounds};
    $self->{ready} = 0 unless exists $self->{ready};
    $self->{scoreLabel} = "";
    $self->{challenge} = "";
}


sub new {
    my ($class, $header, $highScore, $retry, $maximum, $bounds) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{header} = $header;
        $self->{highScore} = $highScore;
        $self->{retry} = $retry;
        $self->{maximum} = $maximum;
        $self->{bounds} = $bounds;
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{ready} = 0;
}


sub setScore {
    my ($self, $score) = @_;
        $self->{scoreLabel} = "You got " . $score . " points!";
        $self->{challenge} = ($score < $self->{maximum} ? "Can you get " . $self->{maximum} . " points?" : $self->{highScore});
        $self->{ready} = 1;
}


sub retryClicked {
    my ($self, $state, $layer) = @_;
        return $self->{ready} && $layer->isVisible() && $state->titleHit($layer, $self->{bounds}) == 0;
}


sub paint {
    my ($self, $graphics, $x, $y, $width, $height) = @_;
        if (!($self->{ready}) || $width <= 0 || $height <= 0 || $self->{bounds}->[0] <= 0 || $self->{bounds}->[1] <= 0) {
            return;
        }
        my $font = $graphics->getFont();
        my $color = $graphics->getColor();
        try {
            my $center = (((($x + int($width / 2)) & 4294967295) ^ 2147483648) - 2147483648);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $x, $y, $width, $height, 0x20213b);
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), List::Util::max(12, int($height / 11))));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{header}, $center, (((($y + int($height / 4)) & 4294967295) ^ 2147483648) - 2147483648));
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), List::Util::max(10, int($height / 16))));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{scoreLabel}, $center, (((($y + int((((($height * 2) & 4294967295) ^ 2147483648) - 2147483648) / 5)) & 4294967295) ^ 2147483648) - 2147483648));
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{challenge}, $center, (((($y + int((((($height * 3) & 4294967295) ^ 2147483648) - 2147483648) / 5)) & 4294967295) ^ 2147483648) - 2147483648));
            my $left = (((($x + ((((int((((($self->{bounds}->[2] * $width) & 4294967295) ^ 2147483648) - 2147483648) / $self->{bounds}->[0])) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = (((($y + ((((int((((($self->{bounds}->[3] * $height) & 4294967295) ^ 2147483648) - 2147483648) / $self->{bounds}->[1])) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            my $w = ((((int((((($self->{bounds}->[4] * $width) & 4294967295) ^ 2147483648) - 2147483648) / $self->{bounds}->[0])) & 4294967295) ^ 2147483648) - 2147483648);
            my $h = ((((int((((($self->{bounds}->[5] * $height) & 4294967295) ^ 2147483648) - 2147483648) / $self->{bounds}->[1])) & 4294967295) ^ 2147483648) - 2147483648);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->box($graphics, $left, $top, $w, $h, 0x783ac2);
            ($java::lang::Object::jloaded{'org::allbinary::game::canvas::GDSettingsDialog'} // java::lang::Object::jload('org::allbinary::game::canvas::GDSettingsDialog'))->center($graphics, $self->{retry}, (((($left + int($w / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($top + int($h / 2)) & 4294967295) ^ 2147483648) - 2147483648));
        } catch ($exception) { die $exception; } finally {
            $graphics->setFont($font);
            $graphics->setColor($color);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::canvas::GDSettingsDialog ();

1;

