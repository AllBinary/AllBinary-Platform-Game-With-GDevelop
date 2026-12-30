# Generated Code Do Not Modify

# Translate panel slider limits and steps to the native 0..100 thumb position. 
package org::allbinary::game::canvas::GDPanelControls;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{values} = 'java::util::WeakHashMap'->new();
    $self->{pending} = 'java::util::WeakHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub update {
    my ($self, $state, $sliders, $min, $max, $step, $initial) = @_;
        for (my $i = 0; $i < $sliders->size(); $i++) {
            my $slider = $sliders->get($i);
            if (!($self->{values}->containsKey($slider))) {
                my $range = 'org::allbinary::game::canvas::Range'->new($min, $max, $step);
                $self->{values}->put($slider, $range);
                $range->assign($slider, ($self->{pending}->containsKey($slider) ? $self->{pending}->remove($slider) : $initial));
            }
            my $range = $self->{values}->get($slider);
            if (!($state->enabled($slider, "PanelSpriteSlider"))) {
                if ($slider->Value() != $range->{percent}) {
                    $slider->setValue($range->{percent});
                }
                next;
            }
            if ($state->pressing($slider)) {
                my $x = $state->pressingX($slider);
                my $width = List::Util::max(1, (((($slider->getX2() - $slider->getXP()) & 4294967295) ^ 2147483648) - 2147483648));
                $range->assign($slider, $min + do { my $jl = ($max - $min) * ((((($x - $slider->getXP()) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            } elsif ($slider->Value() != $range->{percent}) {
                $range->assign($slider, $min + ($max - $min) * $slider->Value() / 100.0);
            }
        }
}


sub set {
    my ($self, $layer, $value) = @_;
        if ($self->{values}->containsKey($layer)) {
            $self->{values}->get($layer)->assign($layer, $value);
        } else {
            $self->{pending}->put($layer, $value);
        }
}


sub get {
    my ($self, $layer) = @_;
        return ($self->{values}->containsKey($layer) ? $self->{values}->get($layer)->{value} : $layer->Value());
}


sub reset {
    my ($self) = @_;
        $self->{values}->clear();
        $self->{pending}->clear();
}
{
    package org::allbinary::game::canvas::Range;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{min} = 0.0 unless exists $self->{min};
        $self->{max} = 0.0 unless exists $self->{max};
        $self->{step} = 0.0 unless exists $self->{step};
        $self->{value} = 0.0 unless exists $self->{value};
        $self->{percent} = 0 unless exists $self->{percent};
    }
    

    sub new {
        my ($class, $min, $max, $step) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{min} = $min;
            $self->{max} = $max;
            $self->{step} = $step;
        return $self;
    }
    

    sub assign {
        my ($self, $layer, $input) = @_;
            my $normalized = ($self->{step} > 0.0 ? $self->{min} + java::lang::Object::jround_long(do { my $jl = ($input - $self->{min}); my $jr = $self->{step}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * $self->{step} : $input);
            $self->{value} = java::lang::Object::jfmax($self->{min}, java::lang::Object::jfmin($self->{max}, $normalized));
            $self->{percent} = ($self->{max} > $self->{min} ? int(java::lang::Object::jround_long(do { my $jl = ($self->{value} - $self->{min}) * 100.0; my $jr = ($self->{max} - $self->{min}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) : 0);
            $layer->setValue($self->{percent});
    }
    }


use java::lang::Object ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

