# Generated Code Do Not Modify

# Updates position relative to the layer's current position, including camera scrolling. 
package org::allbinary::game::canvas::GDPositionTweens;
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
    $self->{lockObject} = {};
    $self->{active} = 'java::util::ArrayList'->new();
    $self->{sceneTransitions} = 'java::util::ArrayList'->new();
    $self->{cameraTransitions} = 'java::util::ArrayList'->new();
    $self->{completed} = 'java::util::WeakHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub eased {
    my ($class, $t, $easing) = @_;
        my $progress = 0.0;
        if (("swingFrom" eq ($easing // "\x{110000}")) || ("easeInBack" eq ($easing // "\x{110000}"))) {
            $progress = $t * $t * (2.70158 * $t - 1.70158);
        } elsif (("swingTo" eq ($easing // "\x{110000}")) || ("easeOutBack" eq ($easing // "\x{110000}"))) {
            my $u = $t - 1.0;
            $progress = $u * $u * (2.70158 * $u + 1.70158) + 1.0;
        } elsif (("bouncePast" eq ($easing // "\x{110000}"))) {
            my $center = ($t < 1.0 / 2.75 ? 0 : ($t < 2.0 / 2.75 ? 1.5 : ($t < 2.5 / 2.75 ? 2.25 : 2.625)));
            my $distance = 2.75 * $t - $center;
            $progress = ($center == 0.0 ? $distance * $distance : (($center == 1.5 ? 1.25 : ($center == 2.25 ? 1.0625 : 1.015625))) - $distance * $distance);
        } elsif (("easeOutQuad" eq ($easing // "\x{110000}"))) {
            $progress = $t * (2.0 - $t);
        } elsif (("easeInOutQuad" eq ($easing // "\x{110000}"))) {
            $progress = ($t < 0.5 ? 2.0 * $t * $t : 1.0 - 2.0 * (1.0 - $t) * (1.0 - $t));
        } elsif (("easeInOutCubic" eq ($easing // "\x{110000}"))) {
            $progress = ($t < 0.5 ? 4.0 * $t * $t * $t : 1.0 - 4.0 * (1.0 - $t) * (1.0 - $t) * (1.0 - $t));
        } elsif (("easeInOutSine" eq ($easing // "\x{110000}"))) {
            $progress = (1.0 - cos($t * 3.141592653589793)) / 2.0;
        } elsif (("easeOutSine" eq ($easing // "\x{110000}"))) {
            $progress = sin($t * 3.141592653589793 / 2);
        } elsif (("easeOutExpo" eq ($easing // "\x{110000}"))) {
            $progress = ($t >= 1.0 ? 1 : 1.0 - ((2) ** (-10 * $t)));
        } elsif (("easeOutCubic" eq ($easing // "\x{110000}"))) {
            my $inverse = 1.0 - $t;
            $progress = 1.0 - $inverse * $inverse * $inverse;
        } elsif (("easeInCirc" eq ($easing // "\x{110000}"))) {
            $progress = 1.0 - sqrt(java::lang::Object::jfmax(0, 1.0 - $t * $t));
        } elsif (("easeInCubic" eq ($easing // "\x{110000}"))) {
            $progress = $t * $t * $t;
        } else {
            $progress = $t;
        }
        return $progress;
}


sub startCamera {
    my ($self, $state, $name, $layer, $x, $y, $easing, $duration) = @_;
        {; # synchronized ($self->{lockObject})
            for (my $i = (((($self->{cameraTransitions}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
                my $prior = $self->{cameraTransitions}->get($i);
                if (($prior->{name} eq ($name // "\x{110000}")) || ($prior->{layer} eq ($layer // "\x{110000}"))) {
                    $self->{cameraTransitions}->remove($i);
                }
            }
            my $camera = 'org::allbinary::game::canvas::CameraTransition'->new($state, $name, $layer, $x, $y, $easing, $duration);
            if (!($camera->update($camera->{start}))) {
                $self->{cameraTransitions}->add($camera);
            }
        }
}


# throws Exception
sub startSceneVariable {
    my ($self, $scene, $variables, $name, $path, $target, $easing, $start, $duration) = @_;
        {; # synchronized ($self->{lockObject})
            for (my $index = (((($self->{sceneTransitions}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                if (($self->{sceneTransitions}->get($index)->{name} eq ($name // "\x{110000}"))) {
                    $self->{sceneTransitions}->remove($index);
                }
            }
            my $transition = 'org::allbinary::game::canvas::SceneTransition'->new($scene, $variables, $name, $path, $target, $easing, $start, $duration);
            if (!($transition->update($start))) {
                $self->{sceneTransitions}->add($transition);
            }
        }
}


# throws Exception
sub startVariable {
    my ($self, $layer, $name, $path, $variables, $target, $easing, $start, $duration, $destroy) = @_;
        $self->schedule('org::allbinary::game::canvas::VariableTransition'->new($layer, $name, $path, $variables, $target, $easing, $start, $duration, $destroy));
}


# throws Exception
sub stop {
    my ($self, $layer, $name, $finish) = @_;
        {; # synchronized ($self->{lockObject})
            for (my $index = (((($self->{active}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                my $item = $self->{active}->get($index);
                if (java::lang::Object::jsame($item->{layer}, $layer)
             && ($item->{name} eq ($name // "\x{110000}"))) {
                    $self->{active}->remove($index);
                    if ($finish && $item->update(do { use integer; $item->{start} + $item->{duration} })) {
                        $self->complete($item);
                    }
                }
            }
        }
}


sub clear {
    my ($self) = @_;
        {; # synchronized ($self->{lockObject})
            $self->{active}->clear();
            $self->{sceneTransitions}->clear();
            $self->{cameraTransitions}->clear();
            $self->{completed}->clear();
        }
}


sub finished {
    my ($self, $layer, $name) = @_;
        {; # synchronized ($self->{lockObject})
            return $self->{completed}->containsKey($layer->{gdObject}) && $self->{completed}->get($layer->{gdObject})->contains($name);
        }
}


# throws Exception
sub complete {
    my ($self, $transition) = @_;
        if (!java::lang::Object::jsame($transition->{layer}->{gdObject}, $transition->{owner})
             || $transition->{layer}->isDestroyed()) {
            $self->{completed}->remove($transition->{owner});
            return;
        }
        if (!($self->{completed}->containsKey($transition->{layer}->{gdObject}))) {
            $self->{completed}->put(do { my $jc = $transition->{layer}->{gdObject}; $jc }, 'java::util::HashSet'->new());
        }
        $self->{completed}->get($transition->{layer}->{gdObject})->add($transition->{name});
}


sub progress {
    my ($self, $layer, $name, $now) = @_;
        {; # synchronized ($self->{lockObject})
            for my $item (@{java::lang::Object::jforeach($self->{active})}) {
                if (java::lang::Object::jsame($item->{layer}, $layer)
             && java::lang::Object::jsame($item->{owner}, $layer->{gdObject})
             && ($item->{name} eq ($name // "\x{110000}"))) {
                    return $item->progress($now);
                }
            }
            return ($self->finished($layer, $name) ? 1.0 : 0.0);
        }
}


sub playing {
    my ($self, $layer, $name) = @_;
        {; # synchronized ($self->{lockObject})
            for my $item (@{java::lang::Object::jforeach($self->{active})}) {
                if (java::lang::Object::jsame($item->{layer}, $layer)
             && java::lang::Object::jsame($item->{owner}, $layer->{gdObject})
             && ($item->{name} eq ($name // "\x{110000}"))) {
                    return 1;
                }
            }
            return 0;
        }
}


# throws Exception
sub start {
    my ($self, $layer, $name, $horizontal, $target, $easing, $now, $duration, $destroy) = @_;
        $self->schedule('org::allbinary::game::canvas::Transition'->new($layer, $name, $horizontal, $target, $easing, $now, $duration, $destroy));
}


# throws Exception
sub startSize {
    my ($self, $layer, $name, $width, $target, $easing, $now, $duration, $destroy) = @_;
        my $item = 'org::allbinary::game::canvas::Transition'->new($layer, $name, $width, $target, $easing, $now, $duration, $destroy);
        $item->{resizing} = 1;
        $item->{initialSize} = ($width ? $layer->{gdObject}->{width} : $layer->{gdObject}->{height});
        $item->{distance} = $target - $item->{initialSize};
        $self->schedule($item);
}


# throws Exception
sub startOpacity {
    my ($self, $layer, $name, $target, $easing, $now, $duration, $destroy) = @_;
        my $transition = 'org::allbinary::game::canvas::Transition'->new($layer, $name, 1, $layer->getXP(), $easing, $now, $duration, $destroy);
        $transition->{alpha} = 1;
        $transition->{initialOpacity} = $layer->{gdObject}->{opacity};
        $transition->{distance} = java::lang::Object::jfmax(0, java::lang::Object::jfmin(255, $target)) - $transition->{initialOpacity};
        $self->schedule($transition);
}


# throws Exception
sub startScale {
    my ($self, $layer, $name, $x, $y, $easing, $now, $duration, $destroy) = @_;
        my $transition = 'org::allbinary::game::canvas::Transition'->new($layer, $name, 1, $layer->getXP(), $easing, $now, $duration, $destroy);
        $transition->{scaling} = 1;
        $transition->{initialScaleX} = $layer->{gdObject}->{scaleX};
        $transition->{initialScaleY} = $layer->{gdObject}->{scaleY};
        $transition->{distance} = $x - $transition->{initialScaleX};
        $transition->{otherDistance} = $y - $transition->{initialScaleY};
        $layer->setScalable();
        $self->schedule($transition);
}


# throws Exception
sub startAngle {
    my ($self, $layer, $name, $target, $easing, $now, $duration, $destroy) = @_;
        my $transition = 'org::allbinary::game::canvas::Transition'->new($layer, $name, 1, $layer->getXP(), $easing, $now, $duration, $destroy);
        $transition->{angular} = 1;
        $transition->{initialAngle} = $layer->{gdObject}->Angle();
        $transition->{distance} = $target - $transition->{initialAngle};
        $self->schedule($transition);
}


# throws Exception
sub startPosition {
    my ($self, $layer, $name, $x, $y, $easing, $now, $duration, $destroy) = @_;
        my $transition = 'org::allbinary::game::canvas::Transition'->new($layer, $name, 1, $x, $easing, $now, $duration, $destroy);
        $transition->{otherDistance} = $y - $layer->getYP();
        $self->schedule($transition);
}


# throws Exception
sub schedule {
    my ($self, $next) = @_;
        {; # synchronized ($self->{lockObject})
            for (my $index = (((($self->{active}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                my $item = $self->{active}->get($index);
                if (java::lang::Object::jsame($item->{layer}, $next->{layer})
             && ($item->{name} eq ($next->{name} // "\x{110000}"))) {
                    $self->{active}->remove($index);
                }
            }
            if ($self->{completed}->containsKey($next->{layer}->{gdObject})) {
                $self->{completed}->get($next->{layer}->{gdObject})->remove($next->{name});
            }
            if ($next->update($next->{start})) {
                $self->complete($next);
            } else {
                $self->{active}->add($next);
            }
        }
}


# throws Exception
sub update {
    my ($self, $now) = @_;
        {; # synchronized ($self->{lockObject})
            for (my $index = (((($self->{cameraTransitions}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                if ($self->{cameraTransitions}->get($index)->update($now)) {
                    $self->{cameraTransitions}->remove($index);
                }
            }
            for (my $index = (((($self->{sceneTransitions}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                if ($self->{sceneTransitions}->get($index)->update($now)) {
                    $self->{sceneTransitions}->remove($index);
                }
            }
            for (my $index = (((($self->{active}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                my $transition = $self->{active}->get($index);
                if ($transition->update($now)) {
                    $self->{active}->remove($index);
                    $self->complete($transition);
                }
            }
        }
}
{
    package org::allbinary::game::canvas::CameraTransition;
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
        $self->{state} = undef unless exists $self->{state};
        $self->{name} = undef unless exists $self->{name};
        $self->{layer} = undef unless exists $self->{layer};
        $self->{easing} = undef unless exists $self->{easing};
        $self->{fromX} = 0 unless exists $self->{fromX};
        $self->{fromY} = 0 unless exists $self->{fromY};
        $self->{toX} = 0.0 unless exists $self->{toX};
        $self->{toY} = 0.0 unless exists $self->{toY};
        $self->{start} = 0 unless exists $self->{start};
        $self->{duration} = 0 unless exists $self->{duration};
    }
    

    sub new {
        my ($class, $state, $name, $layer, $x, $y, $easing, $duration) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{state} = $state;
            $self->{name} = $name;
            $self->{layer} = $layer;
            $self->{easing} = $easing;
            $self->{fromX} = $state->cameraLeft($layer);
            $self->{fromY} = $state->cameraTop($layer);
            $self->{toX} = $x;
            $self->{toY} = $y;
            $self->{start} = $state->sceneTime();
            $self->{duration} = $duration;
        return $self;
    }
    

    sub update {
        my ($self, $now) = @_;
            my $t = ($self->{duration} <= 0 ? 1 : java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, do { my $jl = (do { use integer; $now - $self->{start} }); my $jr = $self->{duration}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
            my $progress = ($t >= 1.0 ? 1 : 'org::allbinary::game::canvas::GDPositionTweens'->eased($t, $self->{easing}));
            $self->{state}->centerWorldView($self->{layer}, int(java::lang::Object::jround_long($self->{fromX} + ($self->{toX} - $self->{fromX}) * $progress)), int(java::lang::Object::jround_long($self->{fromY} + ($self->{toY} - $self->{fromY}) * $progress)));
            return $t >= 1.0;
    }
    }

{
    package org::allbinary::game::canvas::SceneTransition;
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
        $self->{scene} = undef unless exists $self->{scene};
        $self->{variables} = undef unless exists $self->{variables};
        $self->{name} = undef unless exists $self->{name};
        $self->{path} = undef unless exists $self->{path};
        $self->{easing} = undef unless exists $self->{easing};
        $self->{initial} = 0.0 unless exists $self->{initial};
        $self->{target} = 0.0 unless exists $self->{target};
        $self->{start} = 0 unless exists $self->{start};
        $self->{duration} = 0 unless exists $self->{duration};
    }
    

    sub new {
        my ($class, $scene, $variables, $name, $path, $target, $easing, $start, $duration) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{scene} = $scene;
            $self->{variables} = $variables;
            $self->{name} = $name;
            $self->{path} = $path;
            $self->{target} = $target;
            $self->{easing} = $easing;
            $self->{start} = $start;
            $self->{duration} = $duration;
            my $value = $variables->get($scene, $path);
            $self->{initial} = ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) ? (($value) // java::lang::Object::jnpe()) : 0);
        return $self;
    }
    

    # throws Exception
    sub update {
        my ($self, $now) = @_;
            my $t = ($self->{duration} <= 0 ? 1 : java::lang::Object::jfmin(1, java::lang::Object::jfmax(0, do { my $jl = (do { use integer; $now - $self->{start} }); my $jr = $self->{duration}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
            my $value = ($t >= 1.0 ? $self->{target} : (0 + $self->{initial}) + ($self->{target} - $self->{initial}) * 'org::allbinary::game::canvas::GDPositionTweens'->eased($t, $self->{easing}));
            $self->{variables}->set($self->{scene}, $self->{path}, $value);
            return $t >= 1.0;
    }
    }

{
    package org::allbinary::game::canvas::Transition;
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
        $self->{layer} = undef unless exists $self->{layer};
        $self->{owner} = undef unless exists $self->{owner};
        $self->{name} = undef unless exists $self->{name};
        $self->{horizontal} = 0 unless exists $self->{horizontal};
        $self->{distance} = 0.0 unless exists $self->{distance};
        $self->{angular} = 0 unless exists $self->{angular};
        $self->{resizing} = 0 unless exists $self->{resizing};
        $self->{scaling} = 0 unless exists $self->{scaling};
        $self->{initialScaleX} = 0.0 unless exists $self->{initialScaleX};
        $self->{initialScaleY} = 0.0 unless exists $self->{initialScaleY};
        $self->{initialSize} = 0 unless exists $self->{initialSize};
        $self->{alpha} = 0 unless exists $self->{alpha};
        $self->{initialOpacity} = 0.0 unless exists $self->{initialOpacity};
        $self->{initialAngle} = 0 unless exists $self->{initialAngle};
        $self->{easing} = undef unless exists $self->{easing};
        $self->{start} = 0 unless exists $self->{start};
        $self->{duration} = 0 unless exists $self->{duration};
        $self->{destroy} = 0 unless exists $self->{destroy};
        $self->{advanced} = 0 unless exists $self->{advanced};
        $self->{otherDistance} = 0.0 unless exists $self->{otherDistance};
        $self->{otherAdvanced} = 0 unless exists $self->{otherAdvanced};
    }
    

    sub new {
        my ($class, $layer, $name, $horizontal, $target, $easing, $start, $duration, $destroy) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        _init_fields($self);
            $self->{layer} = $layer;
            $self->{owner} = $layer->{gdObject};
            $self->{name} = $name;
            $self->{horizontal} = $horizontal;
            $self->{distance} = $target - (($horizontal ? $layer->getXP() : $layer->getYP()));
            $self->{easing} = $easing;
            $self->{start} = $start;
            $self->{duration} = $duration;
            $self->{destroy} = $destroy;
        return $self;
    }
    

    sub progress {
        my ($self, $now) = @_;
            return ($self->{duration} <= 0 ? 1.0 : java::lang::Object::jfmax(0, java::lang::Object::jfmin(1, do { my $jl = (do { use integer; $now - $self->{start} }); my $jr = $self->{duration}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })));
    }
    

    # throws Exception
    sub update {
        my ($self, $now) = @_;
            if (!java::lang::Object::jsame($self->{layer}->{gdObject}, $self->{owner})
             || $self->{layer}->isDestroyed()) {
                return 1;
            }
            my $t = $self->progress($now);
            $self->apply('org::allbinary::game::canvas::GDPositionTweens'->eased($t, $self->{easing}));
            if ($t >= 1.0 && $self->{destroy}) {
                $self->{layer}->setDestroyed(1);
            }
            return $t >= 1.0;
    }
    

    # throws Exception
    sub apply {
        my ($self, $progress) = @_;
            my $amount = int(java::lang::Object::jround_long($self->{distance} * $progress));
            my $delta = (((($amount - $self->{advanced}) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{advanced} = $amount;
            my $otherAmount = int(java::lang::Object::jround_long($self->{otherDistance} * $progress));
            my $otherDelta = (((($otherAmount - $self->{otherAdvanced}) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{otherAdvanced} = $otherAmount;
            if ($self->{scaling}) {
                $self->{owner}->{scaleX} = ($self->{initialScaleX} + $self->{distance} * $progress);
                $self->{owner}->{scaleY} = ($self->{initialScaleY} + $self->{otherDistance} * $progress);
                $self->{layer}->updateGDObject(0);
            } elsif ($self->{resizing}) {
                my $dimension = List::Util::max(0, (((($self->{initialSize} + $amount) & 4294967295) ^ 2147483648) - 2147483648));
                $self->{layer}->{gdObject}->updateSize(($self->{horizontal} ? $dimension : $self->{layer}->{gdObject}->{width}), ($self->{horizontal} ? $self->{layer}->{gdObject}->{height} : $dimension));
                $self->{layer}->updateSize();
            } elsif ($self->{alpha}) {
                $self->{layer}->{gdObject}->{opacity} = ($self->{initialOpacity} + $self->{distance} * $progress);
                $self->{layer}->updateGDObject(0);
            } elsif ($self->{angular}) {
                if ($delta != 0) {
                    $self->{layer}->{gdObject}->setAngle(((int(((((($self->{initialAngle} + $amount) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $self->{layer});
                }
            } elsif ($delta != 0 || $otherDelta != 0) {
                $self->{layer}->setPosition((((($self->{layer}->getXP() + (($self->{horizontal} ? $delta : $otherDelta))) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{layer}->getYP() + (($self->{horizontal} ? $otherDelta : $delta))) & 4294967295) ^ 2147483648) - 2147483648), $self->{layer}->getZP());
                $self->{layer}->updateGDObject(0);
            }
    }
    }

{
    package org::allbinary::game::canvas::VariableTransition;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'org::allbinary::game::canvas::Transition';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{variables} = undef unless exists $self->{variables};
        $self->{path} = undef unless exists $self->{path};
        $self->{initial} = 0.0 unless exists $self->{initial};
        $self->{target} = 0.0 unless exists $self->{target};
    }
    

    sub new {
        my ($class, $layer, $name, $path, $variables, $target, $easing, $start, $duration, $destroy) = @_;
        @{$java::lang::Object::jpre{$class}}{'initial', 'target'} = (0.0, 0.0); my $self = $class->SUPER::new($layer, $name, 1, $layer->getXP(), $easing, $start, $duration, $destroy);
        _init_fields($self);
            # super(...) made $self above
            $self->{variables} = $variables;
            $self->{path} = $path;
            $self->{target} = $target;
            my $value = $variables->get($self->{owner}, $path);
            $self->{initial} = ((defined($value) && !ref($value) && Scalar::Util::looks_like_number($value)) ? (($value) // java::lang::Object::jnpe()) : 0.0);
        return $self;
    }
    

    # throws Exception
    sub apply {
        my ($self, $progress) = @_;
        return $self->SUPER::apply(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::apply');
            $self->{variables}->set($self->{owner}, $self->{path}, ($progress == 1.0 ? $self->{target} : $self->{initial} + ($self->{target} - $self->{initial}) * $progress));
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashSet ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

