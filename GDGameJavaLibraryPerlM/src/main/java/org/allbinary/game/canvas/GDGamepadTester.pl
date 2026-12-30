# Generated Code Do Not Modify

# Passive GamepadTester row. Only the local input adapter updates controller state. 
package org::allbinary::game::canvas::GDGamepadTester;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $NONE = [(undef) x (0)];
our $CELL = 100;
our $MARKER = 16;
our $TRAVEL = 34;
our $WHITE = 0xffffff;

sub _init_fields {
    my ($self) = @_;
    $self->{state} = undef unless exists $self->{state};
    $self->{controls} = 'java::util::ArrayList'->new();
    $self->{sceneWidth} = 0 unless exists $self->{sceneWidth};
    $self->{sceneHeight} = 0 unless exists $self->{sceneHeight};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{player} = 0 unless exists $self->{player};
}


sub new {
    my ($class, $state, $player, $specs, $width, $height, $sceneWidth, $sceneHeight) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{state} = $state;
        $self->{player} = $player;
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{sceneWidth} = $sceneWidth;
        $self->{sceneHeight} = $sceneHeight;
        for my $spec (@{java::lang::Object::jforeach($specs)}) {
            if (scalar(@{$spec}) == 5 && !($spec->[2]->isEmpty())) {
                $self->{controls}->add('org::allbinary::game::canvas::Control'->new($state, $spec));
            }
        }
    return $self;
}


sub connected {
    my ($self) = @_;
        return !((length($self->{state}->gamepadType($self->{player})) == 0));
}


sub direction {
    my ($self) = @_;
        if ($self->{state}->buttonHeld($self->{player}, "Right")) {
            return "Right";
        }
        if ($self->{state}->buttonHeld($self->{player}, "Left")) {
            return "Left";
        }
        if ($self->{state}->buttonHeld($self->{player}, "Down")) {
            return "Down";
        }
        if ($self->{state}->buttonHeld($self->{player}, "Up")) {
            return "Up";
        }
        return "Default";
}


sub offset {
    my ($self, $right, $vertical) = @_;
        return ((((java::lang::Object::jround_long($org::allbinary::game::canvas::GDGamepadTester::TRAVEL * $self->{state}->axisValue($self->{player}, ($right ? "Right" : "Left"), ($vertical ? "Vertical" : "Horizontal")))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub draw {
    my ($self, $graphics, $control, $left, $top, $scale, $alpha, $direction) = @_;
        if (("Dpad" eq ($control->{name} // "\x{110000}")) && !(($direction eq ($control->{frame} // "\x{110000}")))) {
            return;
        }
        my $down = $self->{state}->buttonHeld($self->{player}, $control->{button});
        my $x = $control->{x};
        my $y = $control->{y};
        my $w = $org::allbinary::game::canvas::GDGamepadTester::CELL;
        my $h = $org::allbinary::game::canvas::GDGamepadTester::CELL;
        if (("Cursor" eq ($control->{frame} // "\x{110000}"))) {
            my $right = ("RightStick" eq ($control->{name} // "\x{110000}"));
            $w = $org::allbinary::game::canvas::GDGamepadTester::MARKER;
            $h = $org::allbinary::game::canvas::GDGamepadTester::MARKER;
            $x = (((($x + (($org::allbinary::game::canvas::GDGamepadTester::CELL - $w) / 2 + $self->offset($right, 0))) & 4294967295) ^ 2147483648) - 2147483648);
            $y = (((($y + (($org::allbinary::game::canvas::GDGamepadTester::CELL - $h) / 2 + $self->offset($right, 1))) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif (("Bar" eq ($control->{frame} // "\x{110000}"))) {
            if (!($down)) {
                return;
            }
            $x = (((($x + (14)) & 4294967295) ^ 2147483648) - 2147483648);
            $y = (((($y + (90)) & 4294967295) ^ 2147483648) - 2147483648);
            $w = 72;
            $h = 6;
        }
        my $screenX = (((($left + int(java::lang::Object::jround_long($x * $scale))) & 4294967295) ^ 2147483648) - 2147483648);
        my $screenY = (((($top + int(java::lang::Object::jround_long($y * $scale))) & 4294967295) ^ 2147483648) - 2147483648);
        my $screenW = int(java::lang::Object::jround_long($w * $scale));
        my $screenH = int(java::lang::Object::jround_long($h * $scale));
        if ($down && !(("Bar" eq ($control->{frame} // "\x{110000}")))) {
            $graphics->setColor(((((0xfff7bd53) & 4294967295) ^ 2147483648) - 2147483648));
            $graphics->fillRect($screenX, $screenY, $screenW, $screenH);
        }
        if ($alpha == 255 && $screenW == $control->{image}->getSource()->getWidth() && $screenH == $control->{image}->getSource()->getHeight()) {
            $graphics->drawImage($control->{image}->getSource(), $screenX, $screenY, ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            $control->{image}->draw($graphics, $screenX, $screenY, 0, $screenW, $screenH, (((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648) | $org::allbinary::game::canvas::GDGamepadTester::WHITE);
        }
}


sub paint {
    my ($self, $graphics, $layer, $x, $y) = @_;
        my $alpha = java::lang::Object::jd2i($layer->{gdObject}->{opacity});
        if ($alpha <= 0) {
            return;
        }
        my $availableWidth = $graphics->getClipWidth();
        my $availableHeight = $graphics->getClipHeight();
        my $scale = ($self->{sceneWidth} > 0 && $self->{sceneHeight} > 0 && $availableWidth > 0 && $availableHeight > 0 ? java::lang::Object::jfmin(1.0, java::lang::Object::jfmin(do { my $jl = $availableWidth; my $jr = $self->{sceneWidth}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $availableHeight; my $jr = $self->{sceneHeight}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) : 1);
        my $left = int(java::lang::Object::jround_long($x * $scale));
        my $top = int(java::lang::Object::jround_long($y * $scale));
        my $oldColor = $graphics->getColor();
        my $oldFont = $graphics->getFont();
        try {
            my $online = $self->connected();
            $graphics->setColor(($online ? ((((0xff404040) & 4294967295) ^ 2147483648) - 2147483648) : ((((0xff292929) & 4294967295) ^ 2147483648) - 2147483648)));
            $graphics->fillRect($left, $top, int(java::lang::Object::jround_long($self->{width} * $scale)), int(java::lang::Object::jround_long($self->{height} * $scale)));
            my $direction = $self->direction();
            for my $control (@{java::lang::Object::jforeach($self->{controls})}) {
                $self->draw($graphics, $control, $left, $top, $scale, $alpha, $direction);
            }
            my $center = (((($left + int(java::lang::Object::jround_long(65.0 * $scale))) & 4294967295) ^ 2147483648) - 2147483648);
            $graphics->setColor(($online ? ((((0xffe4e4e4) & 4294967295) ^ 2147483648) - 2147483648) : ((((0xff989898) & 4294967295) ^ 2147483648) - 2147483648)));
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_BOLD // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_BOLD')), List::Util::max(12, java::lang::Object::jd2i((46.0 * $scale)))));
            $graphics->drawString("P" . $self->{player}, $center, (((($top + java::lang::Object::jd2i((53.0 * $scale))) & 4294967295) ^ 2147483648) - 2147483648), ((((($javax::microedition::lcdui::Graphics::HCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'HCENTER')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
            $graphics->setFont('javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), List::Util::max(9, java::lang::Object::jd2i((16.0 * $scale)))));
            $graphics->drawString(($online ? "Connected" : "Disconnected"), $center, (((($top + java::lang::Object::jd2i((123.0 * $scale))) & 4294967295) ^ 2147483648) - 2147483648), ((((($javax::microedition::lcdui::Graphics::HCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'HCENTER')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
        } catch ($exception) { die $exception; } finally {
            $graphics->setFont($oldFont);
            $graphics->setColor($oldColor);
        }
}
{
    package org::allbinary::game::canvas::Control;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{name} = undef unless exists $self->{name};
        $self->{frame} = undef unless exists $self->{frame};
        $self->{button} = undef unless exists $self->{button};
        $self->{x} = 0 unless exists $self->{x};
        $self->{y} = 0 unless exists $self->{y};
        $self->{image} = undef unless exists $self->{image};
    }
    

    sub new {
        my ($class, $state, $spec) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{name} = $spec->[0];
            $self->{frame} = $spec->[1];
            $self->{image} = $state->worldImage($spec->[2])->[0];
            $self->{x} = int(($spec->[3] + 0));
            $self->{y} = int(($spec->[4] + 0));
            if ((substr($self->{name}, -length("_Button")) eq "_Button")) {
                $self->{button} = ((length($self->{name}) - 7) <= length($self->{name}) && (length($self->{name}) - 7) >= 0 ? substr($self->{name}, 0, (length($self->{name}) - 7)) : java::lang::Object::jsubstring($self->{name}, 0, (length($self->{name}) - 7)));
            } elsif (("LeftTrigger" eq ($self->{name} // "\x{110000}"))) {
                $self->{button} = "LT";
            } elsif (("RightTrigger" eq ($self->{name} // "\x{110000}"))) {
                $self->{button} = "RT";
            } else {
                $self->{button} = $self->{name};
            }
        return $self;
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

