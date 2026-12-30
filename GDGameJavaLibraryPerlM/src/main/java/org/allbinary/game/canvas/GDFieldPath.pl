# Generated Code Do Not Modify

# A PathPainter stroke advances once per scene frame, even when several conditions inspect it. 
package org::allbinary::game::canvas::GDFieldPath;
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
    $self->{width} = 0.0 unless exists $self->{width};
    $self->{height} = 0.0 unless exists $self->{height};
    $self->{minimumLength} = 0.0 unless exists $self->{minimumLength};
    $self->{x} = [(0.0) x (32)];
    $self->{y} = [(0.0) x (32)];
    $self->{count} = 0 unless exists $self->{count};
    $self->{frame} = -1;
    $self->{length} = 0.0 unless exists $self->{length};
    $self->{start} = 0 unless exists $self->{start};
    $self->{vertex} = 0 unless exists $self->{vertex};
    $self->{done} = 0 unless exists $self->{done};
    $self->{drawing} = 0 unless exists $self->{drawing};
    $self->{hitX} = 0.0 unless exists $self->{hitX};
    $self->{hitY} = 0.0 unless exists $self->{hitY};
}


sub new {
    my ($class, $width, $height, $minimumLength) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{width} = java::lang::Object::jfmax(1, $width);
        $self->{height} = java::lang::Object::jfmax(1, $height);
        $self->{minimumLength} = $minimumLength;
    return $self;
}


sub append {
    my ($self, $x, $y) = @_;
        if ($self->{count} == scalar(@{$self->{x}})) {
            $self->{x} = 'java::util::Arrays'->copyOf($self->{x}, (((($self->{count} * 2) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{y} = 'java::util::Arrays'->copyOf($self->{y}, (((($self->{count} * 2) & 4294967295) ^ 2147483648) - 2147483648));
        }
        if ($self->{count} > 0) {
            $self->{length} = java::lang::Object::jd2i($self->{length} + 'Math'->hypot($self->{x}->[$self->{count} - 1] - $x, $self->{y}->[$self->{count} - 1] - $y));
        }
        $self->{x}->[$self->{count}] = $x;
        $self->{y}->[$self->{count}] = $y;
        (++$self->{count} > 2147483647 && ($self->{count} = -2147483648));
}


sub reset {
    my ($self, $down, $x, $y) = @_;
        $self->{start} = 0;
        $self->{vertex} = 0;
        $self->{done} = 0;
        $self->{drawing} = $down;
        $self->{count} = 0;
        $self->{length} = 0;
        if ($down) {
            $self->append($x, $y);
        }
}


sub step {
    my ($self, $frame, $down, $x, $y) = @_;
        if ($self->{frame} == $frame) {
            return 0;
        }
        $self->{frame} = $frame;
        $self->{start} = 0;
        $self->{vertex} = 0;
        $self->{done} = 0;
        if (!($self->{drawing}) && $down) {
            $self->reset(1, $x, $y);
            $self->{start} = 1;
        } elsif ($self->{drawing}) {
            my $last = (((($self->{count} - 1) & 4294967295) ^ 2147483648) - 2147483648);
            if (POSIX::floor(do { my $jl = $x; my $jr = $self->{width}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) != POSIX::floor(do { my $jl = $self->{x}->[$last]; my $jr = $self->{width}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) || POSIX::floor(do { my $jl = $y; my $jr = $self->{height}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }) != POSIX::floor(do { my $jl = $self->{y}->[$last]; my $jr = $self->{height}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) })) {
                $self->append($x, $y);
                $self->{vertex} = 1;
            }
            if (!($down)) {
                $self->{drawing} = 0;
                $self->{done} = $self->{length} >= $self->{minimumLength};
                $self->{vertex} = 0;
            }
        }
        return 1;
}


sub condition {
    my ($self, $type) = @_;
        if ((substr($type, -length("::PathIsStarted")) eq "::PathIsStarted")) {
            return $self->{start};
        }
        if ((substr($type, -length("::VertexIsAdded")) eq "::VertexIsAdded")) {
            return $self->{vertex};
        }
        if ((substr($type, -length("::PathIsDone")) eq "::PathIsDone")) {
            return $self->{done};
        }
        if ((substr($type, -length("::IsDrawingPath")) eq "::IsDrawingPath")) {
            return $self->{drawing};
        }
        if ((substr($type, -length("::PathIsLongEnough")) eq "::PathIsLongEnough")) {
            return $self->{length} >= $self->{minimumLength};
        }
        if ((substr($type, -length("::HasIntersection")) eq "::HasIntersection")) {
            return $self->crossed();
        }
        return 0;
}


sub crossed {
    my ($self) = @_;
        my $last = (((($self->{count} - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($last < 3) {
            return 0;
        }
        my $ax = $self->{x}->[$last - 1];
        my $ay = $self->{y}->[$last - 1];
        my $dx = $self->{x}->[$last] - $ax;
        my $dy = $self->{y}->[$last] - $ay;
        for (my $i = 1; $i < (((($last - 1) & 4294967295) ^ 2147483648) - 2147483648); $i++) {
            my $ex = $self->{x}->[$i] - $self->{x}->[$i - 1];
            my $ey = $self->{y}->[$i] - $self->{y}->[$i - 1];
            my $divisor = $dx * $ey - $dy * $ex;
            if ($divisor == 0.0) {
                next;
            }
            my $ux = $self->{x}->[$i - 1] - $ax;
            my $uy = $self->{y}->[$i - 1] - $ay;
            my $t = do { my $jl = ($ux * $ey - $uy * $ex); my $jr = $divisor; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $u = do { my $jl = ($ux * $dy - $uy * $dx); my $jr = $divisor; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if ($t >= 0.0 && $t <= 1.0 && $u >= 0.0 && $u <= 1.0) {
                $self->{hitX} = $ax + $t * $dx;
                $self->{hitY} = $ay + $t * $dy;
                return 1;
            }
        }
        return 0;
}


sub intersects {
    my ($self, $field, $x, $y) = @_;
        for (my $i = 0; $i <= $self->{count}; $i++) {
            my $px = ($i == $self->{count} ? $x : $self->{x}->[$i]);
            my $py = ($i == $self->{count} ? $y : $self->{y}->[$i]);
            if ($field->contains($px, $py)) {
                $self->{hitX} = $px;
                $self->{hitY} = $py;
                return 1;
            }
        }
        return 0;
}


sub deposit {
    my ($self, $field) = @_;
        for (my $i = 1; $i < $self->{count}; $i++) {
            $field->stroke($self->{x}->[$i - 1], $self->{y}->[$i - 1], $self->{x}->[$i], $self->{y}->[$i], 10, 1.5, 0);
        }
}


sub display {
    my ($self, $layer, $x, $y) = @_;
        if (!(((Scalar::Util::blessed($layer->{primitiveDrawing}) && $layer->{primitiveDrawing}->isa('org::allbinary::game::layer::GDPrimitiveDrawing'))))) {
            return;
        }
        my $painter = $layer->{primitiveDrawing};
        $painter->clearShapes();
        if (!($self->{drawing})) {
            return;
        }
        for (my $i = 1; $i <= $self->{count}; $i++) {
            my $px = ($i == $self->{count} ? $x : $self->{x}->[$i]);
            my $py = ($i == $self->{count} ? $y : $self->{y}->[$i]);
            $painter->draw(0, ((((java::lang::Object::jd2i($self->{x}->[$i - 1]) - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($self->{y}->[$i - 1]) - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($px) - $layer->getXP()) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i($py) - $layer->getYP()) & 4294967295) ^ 2147483648) - 2147483648), 4);
        }
}

use java::lang::Object ();
# use java::util::Arrays ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDMarchingField ();
# lazy: use org::allbinary::game::layer::GDPrimitiveDrawing ();

1;

