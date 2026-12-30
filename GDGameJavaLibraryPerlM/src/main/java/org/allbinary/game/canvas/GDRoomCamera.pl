# Generated Code Do Not Modify

# State for the RoomBasedCameraMovement extension in one scene. 
package org::allbinary::game::canvas::GDRoomCamera;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{active} = 'java::util::ArrayList'->new();
    $self->{centerX} = 0.0 unless exists $self->{centerX};
    $self->{centerY} = 0.0 unless exists $self->{centerY};
    $self->{changed} = 0 unless exists $self->{changed};
    $self->{moving} = 0 unless exists $self->{moving};
    $self->{zooming} = 0 unless exists $self->{zooming};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub reset {
    my ($self) = @_;
        $self->{active}->clear();
        $self->{changed} = 0;
        $self->{moving} = 0;
        $self->{zooming} = 0;
}


sub target {
    my ($class, $position, $start, $size, $view, $margin) = @_;
        if ($size + 2.0 * $margin <= $view) {
            return $start + $size * 0.5;
        }
        return java::lang::Object::jfmax($start - $margin + $view * 0.5, java::lang::Object::jfmin($position, (((($start + $size) & 4294967295) ^ 2147483648) - 2147483648) + $margin - $view * 0.5));
}


# throws Exception
sub follow {
    my ($self, $state, $rooms, $trigger, $camera, $speed, $maxZoom, $minZoom, $margin, $width, $height) = @_;
        $self->{changed} = 0;
        $self->{moving} = 0;
        $self->{zooming} = 0;
        my $x = $trigger->CenterX();
        my $y = $trigger->CenterY();
        for my $layer (@{java::lang::Object::jforeach($rooms)}) {
            my $room = $layer->{gdObject};
            if ($layer->isDestroyed() || $x < $room->X() || $x >= (((($room->X() + $room->{width}) & 4294967295) ^ 2147483648) - 2147483648) || $y < $room->Y() || $y >= (((($room->Y() + $room->{height}) & 4294967295) ^ 2147483648) - 2147483648)) {
                next;
            }
            if ($self->{active}->isEmpty()) {
                $self->{centerX} = $state->cameraLeft($camera) + $width * 0.5;
                $self->{centerY} = $state->cameraTop($camera) + $height * 0.5;
            } elsif (!java::lang::Object::jsame($self->{active}->get(0), $layer)
            ) {
                $self->{changed} = 1;
            }
            $self->{active}->clear();
            $self->{active}->add($layer);
            my $goalX = 'org::allbinary::game::canvas::GDRoomCamera'->target($x, $room->X(), $room->{width}, $width, $margin);
            my $goalY = 'org::allbinary::game::canvas::GDRoomCamera'->target($y, $room->Y(), $room->{height}, $height, $margin);
            my $fit = java::lang::Object::jfmin(do { my $jl = $width; my $jr = ($room->{width} + 2.0 * $margin); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $height; my $jr = ($room->{height} + 2.0 * $margin); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            my $goalZoom = java::lang::Object::jfmax($minZoom, java::lang::Object::jfmin(($maxZoom > 0.0 ? $maxZoom : 1), $fit));
            my $ratio = ($speed > 0.0 ? $speed : 0.1);
            my $zoom = $state->cameraZoom($camera);
            my $nextZoom = POSIX::ceil(($zoom + ($goalZoom - $zoom) * $ratio) * 1000.0) / 1000.0;
            my $nextX = POSIX::ceil(($self->{centerX} + ($goalX - $self->{centerX}) * $ratio) * 100.0) / 100.0;
            my $nextY = POSIX::ceil(($self->{centerY} + ($goalY - $self->{centerY}) * $ratio) * 100.0) / 100.0;
            $self->{moving} = $nextX != $self->{centerX} || $nextY != $self->{centerY};
            $self->{zooming} = $nextZoom != $zoom;
            $self->{centerX} = $nextX;
            $self->{centerY} = $nextY;
            $state->easeView($camera, $nextX - $width * 0.5, $nextY - $height * 0.5, $nextZoom, 1);
            return;
        }
}

use java::lang::Object ();
use java::util::ArrayList ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layout::GDObject ();

1;

