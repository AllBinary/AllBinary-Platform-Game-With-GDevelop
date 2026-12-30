# Generated Code Do Not Modify

# Playback clock for an imported silent clip with equally sized strips of video frames. 
package org::allbinary::game::layout::GDVideoTimeline;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layout::GDVideoTimeline'->new(0, 1, 1, 0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{frames} = 0 unless exists $self->{frames};
    $self->{stripSize} = 0 unless exists $self->{stripSize};
    $self->{rate} = 0.0 unless exists $self->{rate};
    $self->{time} = 0.0 unless exists $self->{time};
    $self->{playing} = 0 unless exists $self->{playing};
    $self->{loop} = 0 unless exists $self->{loop};
    $self->{muted} = 0 unless exists $self->{muted};
    $self->{toggleHeld} = 0 unless exists $self->{toggleHeld};
    $self->{playingAtToggle} = 0 unless exists $self->{playingAtToggle};
    $self->{volume} = 0.0 unless exists $self->{volume};
}


sub new {
    my ($class, $frames, $stripSize, $rate, $loop, $volume) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        if ($frames < 0 || $stripSize < 1 || !(($rate > 0.0))) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Invalid video dimensions");
        }
        $self->{frames} = $frames;
        $self->{stripSize} = $stripSize;
        $self->{rate} = $rate;
        $self->{loop} = $loop;
        $self->{volume} = java::lang::Object::jfmax(0, java::lang::Object::jfmin(100, $volume));
    return $self;
}


sub toggleRequested {
    my ($self, $down) = @_;
        my $edge = $down && !($self->{toggleHeld}) && $self->{frames} > 0;
        if ($edge) {
            $self->{playingAtToggle} = $self->{playing};
        }
        $self->{toggleHeld} = $down && $self->{frames} > 0;
        return $edge;
}


sub play {
    my ($self) = @_;
        if ($self->{frames} == 0) {
            return;
        }
        if ((0 + $self->{time}) >= $self->duration()) {
            $self->{time} = 0.0;
        }
        $self->{playing} = 1;
}


sub pause {
    my ($self) = @_;
        $self->{playing} = 0;
}


sub playing {
    my ($self) = @_;
        return $self->{playing};
}


sub wasPlaying {
    my ($self) = @_;
        return $self->{playingAtToggle};
}


sub looping {
    my ($self) = @_;
        return $self->{loop};
}


sub muted {
    my ($self) = @_;
        return $self->{muted};
}


sub loop {
    my ($self, $enabled) = @_;
        if ($self->{frames} > 0) {
            $self->{loop} = $enabled;
        }
}


sub mute {
    my ($self, $enabled) = @_;
        if ($self->{frames} > 0) {
            $self->{muted} = $enabled;
        }
}


sub volume_j1 {
    my ($self, $value) = @_;
        if ($self->{frames} > 0) {
            $self->{volume} = java::lang::Object::jfmax(0, java::lang::Object::jfmin(100, $value));
        }
}


sub volume_j0 {
    my ($self) = @_;
        return $self->{volume};
}

sub volume {
    my ($invocant, @arguments) = @_;
    return volume_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return volume_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method volume takes " . scalar(@arguments) . " arguments";
}


sub duration {
    my ($self) = @_;
        return do { my $jl = $self->{frames}; my $jr = $self->{rate}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub time {
    my ($self) = @_;
        return $self->{time};
}


sub seek {
    my ($self, $seconds) = @_;
        if ($self->{frames} > 0 && !(($seconds != $seconds))) {
            $self->{time} = java::lang::Object::jfmax(0, java::lang::Object::jfmin($self->duration(), $seconds));
        }
}


sub advance {
    my ($self, $milliseconds) = @_;
        if (!($self->{playing}) || $milliseconds <= 0) {
            return;
        }
        $self->{time} += $milliseconds * 0.001;
        if ((0 + $self->{time}) >= $self->duration()) {
            if ($self->{loop}) {
                $self->{time} %= $self->duration();
            } else {
                $self->{time} = $self->duration();
                $self->{playing} = 0;
            }
        }
}


sub frame {
    my ($self) = @_;
        return List::Util::max(0, List::Util::min((((($self->{frames} - 1) & 4294967295) ^ 2147483648) - 2147483648), java::lang::Object::jd2i(($self->{time} * $self->{rate}))));
}


sub strip {
    my ($self) = @_;
        return ((((int($self->frame() / $self->{stripSize})) & 4294967295) ^ 2147483648) - 2147483648);
}


sub offset {
    my ($self) = @_;
        return do { use integer; $self->frame() % $self->{stripSize} };
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

