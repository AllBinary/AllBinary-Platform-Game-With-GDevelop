# Generated Code Do Not Modify

# Per-emitter history in update frames, independent of render frequency. 
package org::allbinary::game::canvas::GDShadowClones;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{owner} = undef unless exists $self->{owner};
    $self->{clones} = 'java::util::ArrayList'->new();
    $self->{history} = 'java::util::ArrayList'->new();
    $self->{head} = 0 unless exists $self->{head};
}


sub new {
    my ($class, $owner) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{owner} = $owner;
    return $self;
}


# throws Exception
sub trim {
    my ($self, $count) = @_;
        while ($self->{clones}->size() > $count) {
            my $clone = $self->{clones}->remove((((($self->{clones}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{owner}->{linkedGDGameLayerList}->remove($clone);
            $clone->{linkedGDGameLayerList}->remove($self->{owner});
            if (!($clone->isDestroyed())) {
                $clone->setDestroyed(1);
            }
        }
}


# throws Exception
sub expired {
    my ($self) = @_;
        if (!($self->{owner}->isDestroyed())) {
            return 0;
        }
        java::lang::Object::jstring_call($self, 'trim', 0);
        return 1;
}


sub scale {
    my ($class, $value, $end, $ratio, $copyScale, $copyFlip) = @_;
        my $magnitude = ($end != 1.0 ? abs($value) * (1.0 - $ratio) + $end * $ratio : ($copyScale ? abs($value) : 1));
        return (($copyFlip && $value < 0.0 ? -$magnitude : $magnitude));
}


# throws Exception
sub animate {
    my ($self, $state, $factory, $count, $gap, $start, $end, $targetScale, $scaleX, $scaleY, $angle, $animation, $frame, $horizontal, $vertical) = @_;
        if ($count < 0 || $gap < 0 || do { use integer; $count * List::Util::max($gap, 1) } >= 2147483647) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Invalid shadow history size");
        }
        my $source = $self->{owner}->{gdObject};
        my $size = (((((((($count * $gap) & 4294967295) ^ 2147483648) - 2147483648) + 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{history}->size() != $size) {
            $self->{history}->clear();
            $self->{head} = 0;
            for (my $i = 0; $i < $size; $i++) {
                my $initial = 'org::allbinary::game::canvas::Pose'->new();
                $initial->read($self->{owner});
                $self->{history}->add($initial);
            }
        }
        $self->{history}->get($self->{head})->read($self->{owner});
        java::lang::Object::jstring_call($self, 'trim', $count);
        my $lastOpacity = java::lang::Object::jfmax($end, do { my $jl = ($start - $end); my $jr = ((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        my $lastScale = java::lang::Object::jfmax($targetScale, do { my $jl = 1.0; my $jr = ((((($count + 1) & 4294967295) ^ 2147483648) - 2147483648)); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        for (my $i = 0; $i < $count; $i++) {
            my $pose = $self->{history}->get(do { use integer; ((((($self->{head} + $size - ((((((((($i + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $gap) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648)) % $size });
            if ($self->{clones}->size() == $i || $self->{clones}->get($i)->isDestroyed()) {
                my $next = $factory->create($state, $pose->{x}, $pose->{y}, $source->{gdLayerName});
                if ($self->{clones}->size() == $i) {
                    $self->{clones}->add($next);
                } else {
                    $self->{owner}->{linkedGDGameLayerList}->remove($self->{clones}->set($i, $next));
                }
                $self->{owner}->{linkedGDGameLayerList}->add($next);
                $next->{linkedGDGameLayerList}->add($self->{owner});
                $next->{gdObject}->{zOrder} = (((($source->{zOrder} - 1) & 4294967295) ^ 2147483648) - 2147483648);
                $next->moveDXYZ(0, 0, (((((0 + $next->{gdObject}->{zOrder}) - $next->getZP()) & 4294967295) ^ 2147483648) - 2147483648));
                $state->updateDepth($next);
            }
            my $clone = $self->{clones}->get($i);
            my $anyType = $clone->{gdObject};
            my $ratio = do { my $jl = ($i + 1.0); my $jr = $count; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            $clone->setPosition($pose->{x}, $pose->{y}, $anyType->{zOrder});
            $anyType->{opacity} = ($source->{opacity} * ($start * (1.0 - $ratio) + $lastOpacity * $ratio));
            $anyType->{scaleX} = 'org::allbinary::game::canvas::GDShadowClones'->scale($pose->{scaleX}, $lastScale, $ratio, $scaleX, $horizontal);
            $anyType->{scaleY} = 'org::allbinary::game::canvas::GDShadowClones'->scale($pose->{scaleY}, $lastScale, $ratio, $scaleY, $vertical);
            if ($angle) {
                $anyType->setAngle($pose->{angle}, $clone);
            }
            if ($animation && $anyType->setAnimationByIndex($pose->{animation})) {
                $clone->resetAnimation();
            }
            if ($frame) {
                $clone->pauseAnimation();
                $clone->changeFrame($pose->{frame});
            }
            $clone->updateGDObject(0);
        }
        $self->{head} = do { use integer; ((((($self->{head} + 1) & 4294967295) ^ 2147483648) - 2147483648)) % $size };
}
{
    package org::allbinary::game::canvas::Pose;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{x} = 0 unless exists $self->{x};
        $self->{y} = 0 unless exists $self->{y};
        $self->{angle} = 0 unless exists $self->{angle};
        $self->{scaleX} = 0.0 unless exists $self->{scaleX};
        $self->{scaleY} = 0.0 unless exists $self->{scaleY};
        $self->{animation} = 0 unless exists $self->{animation};
        $self->{frame} = 0 unless exists $self->{frame};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub read {
        my ($self, $owner) = @_;
            my $anyType = $owner->{gdObject};
            $self->{x} = $anyType->X();
            $self->{y} = $anyType->Y();
            $self->{angle} = $anyType->Angle();
            $self->{scaleX} = $anyType->{scaleX};
            $self->{scaleY} = $anyType->{scaleY};
            $self->{animation} = $anyType->{animation};
            $self->{frame} = $owner->getIndexedAnimationInterface()->getFrame();
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

