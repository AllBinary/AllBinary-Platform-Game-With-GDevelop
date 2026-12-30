# Generated Code Do Not Modify

# A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
package org::allbinary::game::canvas::GDDeviceVibration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $output, 'java::lang::LazyStatic', sub { 'org::allbinary::game::canvas::Output'->new() };
our $platformInstalled = 0;
our $EMPTY = [(0) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{pattern} = $org::allbinary::game::canvas::GDDeviceVibration::EMPTY;
    $self->{index} = 0 unless exists $self->{index};
    $self->{remaining} = 0 unless exists $self->{remaining};
    $self->{pulseCount} = 0 unless exists $self->{pulseCount};
    $self->{lastPulse} = 0 unless exists $self->{lastPulse};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub installPlatform {
    my ($class, $output) = @_;
        $org::allbinary::game::canvas::GDDeviceVibration::output = $output;
        $org::allbinary::game::canvas::GDDeviceVibration::platformInstalled = 1;
}


sub installDisplay {
    my ($class, $output) = @_;
        if (!($org::allbinary::game::canvas::GDDeviceVibration::platformInstalled)) {
            $org::allbinary::game::canvas::GDDeviceVibration::output = $output;
        }
}


sub pulseCount {
    my ($self) = @_;
        return $self->{pulseCount};
}


sub lastPulse {
    my ($self) = @_;
        return $self->{lastPulse};
}


sub active {
    my ($self) = @_;
        return $self->{index} < scalar(@{$self->{pattern}});
}


sub stop {
    my ($self) = @_;
        if ($self->active()) {
            $org::allbinary::game::canvas::GDDeviceVibration::output->vibrate(0);
        }
        $self->{pattern} = $org::allbinary::game::canvas::GDDeviceVibration::EMPTY;
        $self->{index} = 0;
        $self->{remaining} = 0;
}


sub start {
    my ($self, $duration) = @_;
        $self->stop();
        if ($duration > 0) {
            $self->play([$duration]);
        }
}


sub startPattern {
    my ($self, $text) = @_;
        my $parts = [split(",", $text, -1)];
        my $values = [(0) x (scalar(@{$parts}))];
        for (my $i = 0; $i < scalar(@{$parts}); $i++) {
            try {
                $values->[$i] = List::Util::max(0, java::lang::Object::jparse_int(java::lang::Object::jstring_call($parts->[$i], 'trim')));
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::NumberFormatException')) { my $invalid = $jexception;
                return;
                } else { die $jexception; }
        }
        }
        $self->stop();
        $self->play($values);
}


sub play {
    my ($self, $values) = @_;
        $self->{pattern} = $values;
        $self->{remaining} = $values->[0];
        $self->advance(0, 1);
}


sub advance_j1 {
    my ($self, $elapsed) = @_;
        if ($elapsed > 0) {
            $self->advance($elapsed, 0);
        }
}


sub advance_j2 {
    my ($self, $elapsed, $starting) = @_;
        if (!($self->active())) {
            return;
        }
        my $previous = $self->{index};
        my $delta = List::Util::max(0, $elapsed);
        while ($self->active() && $delta >= $self->{remaining}) {
            $delta = do { use integer; $delta - ($self->{remaining}) };
            (++$self->{index} > 2147483647 && ($self->{index} = -2147483648));
            if ($self->active()) {
                $self->{remaining} = $self->{pattern}->[$self->{index}];
            }
        }
        if (!($self->active())) {
            return;
        }
        $self->{remaining} = (((($self->{remaining} - ((((($delta) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        if (($self->{index} & 1) == 0 && ($previous != $self->{index} || $starting)) {
            (++$self->{pulseCount} > 2147483647 && ($self->{pulseCount} = -2147483648));
            $self->{lastPulse} = $self->{pattern}->[$self->{index}];
            $org::allbinary::game::canvas::GDDeviceVibration::output->vibrate($self->{remaining});
        }
}

sub advance {
    my ($invocant, @arguments) = @_;
    return advance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return advance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method advance takes " . scalar(@arguments) . " arguments";
}
{
    package org::allbinary::game::canvas::Output;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        return $self;
    }
    

    sub vibrate {
        my ($self, $milliseconds) = @_;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();

1;

