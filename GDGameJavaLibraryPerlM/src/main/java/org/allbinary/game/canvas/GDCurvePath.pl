# Generated Code Do Not Modify

# Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
package org::allbinary::game::canvas::GDCurvePath;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{paths} = 'java::util::HashMap'->new();
    $self->{motions} = 'java::util::WeakHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub create {
    my ($self, $name, $svg) = @_;
        my $track = 'org::allbinary::game::canvas::GDCurvePath::Track'->new();
        $track->parse($svg);
        $self->{paths}->put($name, $track);
}


sub endpoint {
    my ($self, $name, $horizontal) = @_;
        if (!($self->{paths}->containsKey($name))) {
            return 0.0;
        }
        my $track = $self->{paths}->get($name);
        return ($horizontal ? $track->{x} : $track->{y});
}


sub scale {
    my ($self, $name, $x, $y) = @_;
        my $result = 'org::allbinary::game::canvas::GDCurvePath::Track'->new();
        for my $point (@{java::lang::Object::jforeach($self->{paths}->get($name)->{points})}) {
            $result->add($x * $point->[0], $y * $point->[1]);
        }
        $self->{paths}->put($name, $result);
}


sub assign {
    my ($self, $owner, $name, $repeat) = @_;
        $self->{motions}->put($owner, 'org::allbinary::game::canvas::GDCurvePath::Motion'->new($self->{paths}->get($name), $owner, $repeat));
}


sub position {
    my ($self, $owner, $offset) = @_;
        if ($self->{motions}->containsKey($owner)) {
            $self->{motions}->get($owner)->{offset} = $offset;
        }
}


sub accelerate {
    my ($self, $owner, $target, $amount) = @_;
        if (!($self->{motions}->containsKey($owner))) {
            return;
        }
        my $motion = $self->{motions}->get($owner);
        $motion->{target} = $target;
        $motion->{acceleration} = abs($amount);
}


sub speed {
    my ($self, $owner) = @_;
        return ($self->{motions}->containsKey($owner) ? $self->{motions}->get($owner)->{speed} : 0);
}


sub angle {
    my ($self, $owner) = @_;
        return ($self->{motions}->containsKey($owner) ? $self->{motions}->get($owner)->{angle} : 0);
}


# throws Exception
sub step {
    my ($self, $layer, $delta) = @_;
        if (!($self->{motions}->containsKey($layer))) {
            return;
        }
        my $motion = $self->{motions}->get($layer);
        my $change = $motion->{acceleration} * $delta / 1000.0;
        $motion->{speed} += java::lang::Object::jfmax(-$change, java::lang::Object::jfmin($change, $motion->{target} - $motion->{speed}));
        my $track = $motion->{track};
        $motion->{offset} += $motion->{speed} * $delta / 1000.0;
        if ($motion->{repeat}) {
            $motion->{offset} -= POSIX::floor(do { my $jl = $motion->{offset}; my $jr = $track->{length}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) * $track->{length};
        } else {
            $motion->{offset} = java::lang::Object::jfmax(0, java::lang::Object::jfmin($track->{length}, $motion->{offset}));
        }
        my $high = (((($track->{points}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $low = 0;
        while ((((($high - $low) & 4294967295) ^ 2147483648) - 2147483648) > 1) {
            my $middle = int(((((($high + $low) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            if ($track->{points}->get($middle)->[2] < $motion->{offset}) {
                $low = $middle;
            } else {
                $high = $middle;
            }
        }
        my $a = $track->{points}->get($low);
        my $b = $track->{points}->get($high);
        my $t = do { my $jl = ($motion->{offset} - $a->[2]); my $jr = java::lang::Object::jfmax(0.000001, $b->[2] - $a->[2]); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        $motion->{angle} = ((atan2($b->[1] - $a->[1], $b->[0] - $a->[0])) * 180 / 3.14159265358979) + (($motion->{speed} < 0.0 ? 180 : 0));
        if ($motion->{angle} < 0.0) {
            $motion->{angle} += 360.0;
        }
        $layer->{gdObject}->setX(int(java::lang::Object::jround_long($motion->{x} + $a->[0] + ($b->[0] - $a->[0]) * $t)));
        $layer->{gdObject}->setY(int(java::lang::Object::jround_long($motion->{y} + $a->[1] + ($b->[1] - $a->[1]) * $t)));
        $layer->updatePosition();
}
{
    package org::allbinary::game::canvas::GDCurvePath::Track;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{points} = 'java::util::ArrayList'->new();
        $self->{length} = 0.0 unless exists $self->{length};
        $self->{x} = 0.0 unless exists $self->{x};
        $self->{y} = 0.0 unless exists $self->{y};
        $self->{cx} = 0.0 unless exists $self->{cx};
        $self->{cy} = 0.0 unless exists $self->{cy};
    }

    sub new {
        my ($class) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
        return $self;
    }
    

    sub add {
        my ($self, $x, $y) = @_;
            if (!($self->{points}->isEmpty())) {
                $self->{length} = java::lang::Object::jd2i($self->{length} + 'Math'->hypot($x - $self->{x}, $y - $self->{y}));
            }
            $self->{x} = $x;
            $self->{y} = $y;
            $self->{points}->add([$x, $y, $self->{length}]);
    }
    

    sub cubic {
        my ($self, $a, $b, $c, $d, $e, $f) = @_;
            my $startX = $self->{x};
            my $startY = $self->{y};
            for (my $i = 1; $i <= 48; $i++) {
                my $t = $i / 48.0;
                my $u = 1.0 - $t;
                $self->add($u * $u * $u * $startX + 3.0 * $u * $u * $t * $a + 3.0 * $u * $t * $t * $c + $t * $t * $t * $e, $u * $u * $u * $startY + 3.0 * $u * $u * $t * $b + 3.0 * $u * $t * $t * $d + $t * $t * $t * $f);
            }
            $self->{cx} = $c;
            $self->{cy} = $d;
    }
    

    sub parse {
        my ($self, $svg) = @_;
            my $index = 0;
            my $mode = "M";
            my $values = [(0.0) x (6)];
            my $count = 0;
            while ($index < length($svg)) {
                my $first = (($index) >= 0 && ($index) < length($svg) ? substr($svg, $index, 1) : java::lang::Object::jsioobe($index, $svg));
                if (($first =~ /^\s$/) || $first eq ",") {
                    (++$index > 2147483647 && ($index = -2147483648));
                    next;
                }
                if (($first =~ /^[[:alpha:]]$/)) {
                    $mode = $first;
                    (++$index > 2147483647 && ($index = -2147483648));
                    if ($mode eq "z" || $mode eq "Z") {
                        $self->add($self->{points}->get(0)->[0], $self->{points}->get(0)->[1]);
                    }
                    next;
                }
                my $start = $index;
                if ($first eq "-" || $first eq "+") {
                    (++$index > 2147483647 && ($index = -2147483648));
                }
                while ($index < length($svg) && ((($index) >= 0 && ($index) < length($svg) ? substr($svg, $index, 1) : java::lang::Object::jsioobe($index, $svg)) =~ /^\d$/)) {
                    (++$index > 2147483647 && ($index = -2147483648));
                }
                if ($index < length($svg) && (($index) >= 0 && ($index) < length($svg) ? substr($svg, $index, 1) : java::lang::Object::jsioobe($index, $svg)) eq ".") {
                    (++$index > 2147483647 && ($index = -2147483648));
                    while ($index < length($svg) && ((($index) >= 0 && ($index) < length($svg) ? substr($svg, $index, 1) : java::lang::Object::jsioobe($index, $svg)) =~ /^\d$/)) {
                        (++$index > 2147483647 && ($index = -2147483648));
                    }
                }
                my $base = ('Character'->isLowerCase($mode) ? ((do { use integer; $count % 2 } == 0 ? $self->{x} : $self->{y})) : 0);
                $values->[$count++] = $base + ((($start) >= 0 && ($index) <= length($svg) && ($start) <= ($index) ? substr($svg, ($start), ($index) - ($start)) : java::lang::Object::jsubstring($svg, ($start), ($index))) + 0);
                for my $switch_value (uc($mode)) {
                    my $switch_start = 3;
                        $switch_start = 0 if $switch_value eq "M";
                        $switch_start = 0 if $switch_value eq "L";
                        $switch_start = 1 if $switch_value eq "C";
                        $switch_start = 2 if $switch_value eq "S";
                    if ($switch_start <= 0) {
                        if ($count == 2) {
                            $self->add($values->[0], $values->[1]);
                            $count = 0;
                        }
                        last;
                    }
                    if ($switch_start <= 1) {
                        if ($count == 6) {
                            $self->cubic($values->[0], $values->[1], $values->[2], $values->[3], $values->[4], $values->[5]);
                            $count = 0;
                        }
                        last;
                    }
                    if ($switch_start <= 2) {
                        if ($count == 4) {
                            $self->cubic(2.0 * $self->{x} - $self->{cx}, 2.0 * $self->{y} - $self->{cy}, $values->[0], $values->[1], $values->[2], $values->[3]);
                            $count = 0;
                        }
                        last;
                    }
                    if ($switch_start <= 3) {
                        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unsupported SVG command " . $mode);
                    }
                }
            }
            if ($count != 0 || $self->{length} == 0) {
                die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Incomplete SVG path");
            }
    }
    }

{
    package org::allbinary::game::canvas::GDCurvePath::Motion;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{track} = undef unless exists $self->{track};
        $self->{x} = 0.0 unless exists $self->{x};
        $self->{y} = 0.0 unless exists $self->{y};
        $self->{repeat} = 0 unless exists $self->{repeat};
        $self->{speed} = 0.0 unless exists $self->{speed};
        $self->{target} = 0.0 unless exists $self->{target};
        $self->{acceleration} = 0.0 unless exists $self->{acceleration};
        $self->{offset} = 0.0 unless exists $self->{offset};
        $self->{angle} = 0.0 unless exists $self->{angle};
    }
    

    sub new {
        my ($class, $track, $layer, $repeat) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{track} = $track;
            $self->{x} = $layer->getXP() - $track->{points}->get(0)->[0];
            $self->{y} = $layer->getYP() - $track->{points}->get(0)->[1];
            $self->{repeat} = $repeat;
        return $self;
    }
    }


use java::lang::Object ();
use java::util::ArrayList ();
use java::util::HashMap ();
use java::util::WeakHashMap ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();

1;

