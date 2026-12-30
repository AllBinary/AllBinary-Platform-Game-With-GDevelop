# Generated Code Do Not Modify

# One editable square-tile layer, with shared visual and platform state. 
package org::allbinary::game::layer::GDMutableGrid;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDMutableGrid'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{columns} = 0 unless exists $self->{columns};
    $self->{rows} = 0 unless exists $self->{rows};
    $self->{size} = 0 unless exists $self->{size};
    $self->{stride} = 0 unless exists $self->{stride};
    $self->{ids} = [(0) x (0)];
    $self->{source} = [(0) x (0)];
    $self->{picture} = [(0) x (0)];
    $self->{solid} = [(0) x (0)];
    $self->{bounds} = [(0) x (0)];
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new7($class, @arguments) if scalar(@arguments) == 7;
    die "No constructor of GDMutableGrid takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new7 {
    my ($class, $map, $resource, $columns, $rows, $size, $cells, $collision) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{columns} = $columns;
        $self->{rows} = $rows;
        $self->{size} = $size;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($resource);
        $self->{stride} = $image->getWidth();
        $self->{source} = [(0) x ((((((0 + $self->{stride}) * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($self->{source}, 0, $self->{stride}, 0, 0, $self->{stride}, $image->getHeight());
        $self->{solid} = [(0) x (((((((((int($self->{stride} / $size)) & 4294967295) ^ 2147483648) - 2147483648) * (((((int($image->getHeight() / $size)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648))];
        for my $token (@{java::lang::Object::jforeach([split(",", $collision)])}) {
            if (!((length(($token =~ s/^\s+|\s+$//gr)) == 0))) {
                $self->{solid}->[java::lang::Object::jparse_int(($token =~ s/^\s+|\s+$//gr))] = 1;
            }
        }
        $self->{picture} = [(0) x ((((((((((((($columns * $rows) & 4294967295) ^ 2147483648) - 2147483648) * $size) & 4294967295) ^ 2147483648) - 2147483648) * $size) & 4294967295) ^ 2147483648) - 2147483648))];
        my $tokens = [split(",", $cells)];
        if (scalar(@{$tokens}) != (((($columns * $rows) & 4294967295) ^ 2147483648) - 2147483648)) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Bad grid length");
        }
        $self->{ids} = [(0) x (scalar(@{$tokens}))];
        for (my $i = 0; $i < scalar(@{$self->{ids}}); $i++) {
            do { my $ja = $self->{ids}; my $ji = $i; $ja->[$ji] = java::lang::Object::jparse_int($tokens->[$i]) };
            $self->copyCell($i);
        }
        $self->rebuild($map);
    return $self;
}


sub copyCell {
    my ($self, $at) = @_;
        my $id = $self->{ids}->[$at];
        my $across = ((((int($self->{stride} / $self->{size})) & 4294967295) ^ 2147483648) - 2147483648);
        my $from = (((((((((((((((((int($id / $across)) & 4294967295) ^ 2147483648) - 2147483648) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + do { use integer; $id % $across }) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648);
        my $width = (((($self->{columns} * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648);
        my $to = (((((((((((((((((int($at / $self->{columns})) & 4294967295) ^ 2147483648) - 2147483648) * $width) & 4294967295) ^ 2147483648) - 2147483648) + do { use integer; $at % $self->{columns} }) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{size}) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $y = 0; $y < $self->{size}; $y++) {
            if ($id < 0) {
                'java::util::Arrays'->fill($self->{picture}, (((($to + (((($y * $width) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), (((($to + (((($y * $width) & 4294967295) ^ 2147483648) - 2147483648) + $self->{size}) & 4294967295) ^ 2147483648) - 2147483648), 0);
            } else {
                java::lang::System::arraycopy($self->{source}, (((($from + (((($y * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $self->{picture}, (((($to + (((($y * $width) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648), $self->{size});
            }
        }
}


sub rebuild {
    my ($self, $map) = @_;
        $map->{worldImage}->[0]->setFrame($self->{picture});
        my $rectangles = [(0) x (((((scalar(@{$self->{ids}}) * 4) & 4294967295) ^ 2147483648) - 2147483648))];
        my $used = 0;
        for (my $i = 0; $i < scalar(@{$self->{ids}}); $i++) {
            my $id = $self->{ids}->[$i];
            if ($id < 0 || !($self->{solid}->[$id])) {
                next;
            }
            my $x = do { use integer; $i % $self->{columns} };
            my $y = ((((int($i / $self->{columns})) & 4294967295) ^ 2147483648) - 2147483648);
            my $left = ((((int((((($x * $map->{gdObject}->{width}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{columns})) & 4294967295) ^ 2147483648) - 2147483648);
            my $top = ((((int((((($y * $map->{gdObject}->{height}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{rows})) & 4294967295) ^ 2147483648) - 2147483648);
            $rectangles->[$used++] = $left;
            $rectangles->[$used++] = $top;
            $rectangles->[$used++] = ((((((((int(((((((((($x + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $map->{gdObject}->{width}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{columns})) & 4294967295) ^ 2147483648) - 2147483648) - $left) & 4294967295) ^ 2147483648) - 2147483648);
            $rectangles->[$used++] = ((((((((int(((((((((($y + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $map->{gdObject}->{height}) & 4294967295) ^ 2147483648) - 2147483648) / $self->{rows})) & 4294967295) ^ 2147483648) - 2147483648) - $top) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{bounds} = 'java::util::Arrays'->copyOf($rectangles, $used);
        $map->{tileSurfaces} = 'java::util::Arrays'->copyOf($self->{bounds}, scalar(@{$self->{bounds}}));
        for (my $r = 0; $r < $used; $r = (((($r + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
            do { my $ja = $map->{tileSurfaces}; my $ji = $r + 2; $ja->[$ji] = (((($ja->[$ji] + ($map->{tileSurfaces}->[$r])) & 4294967295) ^ 2147483648) - 2147483648) };
            do { my $ja = $map->{tileSurfaces}; my $ji = $r + 3; $ja->[$ji] = (((($ja->[$ji] + ($map->{tileSurfaces}->[$r + 1])) & 4294967295) ^ 2147483648) - 2147483648) };
        }
}


sub at {
    my ($self, $map, $cursor) = @_;
        my $x = (((($cursor->{gdObject}->CenterX() - $map->{gdObject}->X()) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($cursor->{gdObject}->CenterY() - $map->{gdObject}->Y()) & 4294967295) ^ 2147483648) - 2147483648);
        if ($x < 0 || $y < 0 || $x >= $map->{gdObject}->{width} || $y >= $map->{gdObject}->{height}) {
            return -1;
        }
        return (((((((((((((int((((($y * $self->{rows}) & 4294967295) ^ 2147483648) - 2147483648) / $map->{gdObject}->{height})) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648) + ((((int((((($x * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648) / $map->{gdObject}->{width})) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub id {
    my ($self, $cell) = @_;
        return ($cell < 0 || $cell >= scalar(@{$self->{ids}}) ? -1 : $self->{ids}->[$cell]);
}


sub set {
    my ($self, $map, $cell, $value) = @_;
        if ($cell < 0 || $cell >= scalar(@{$self->{ids}}) || $value < -1 || $value >= scalar(@{$self->{solid}}) || $self->{ids}->[$cell] == $value) {
            return;
        }
        $self->{ids}->[$cell] = $value;
        $self->copyCell($cell);
        $self->rebuild($map);
}


# throws Exception
sub snap {
    my ($self, $map, $cursor, $cell) = @_;
        if ($cell < 0) {
            return;
        }
        my $x = (((($map->{gdObject}->X() + ((((int((((((((((((((2 * (do { use integer; $cell % $self->{columns} })) & 4294967295) ^ 2147483648) - 2147483648) + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $map->{gdObject}->{width}) & 4294967295) ^ 2147483648) - 2147483648) / (((((2 * $self->{columns}) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($map->{gdObject}->Y() + ((((int((((((((((((((2 * (((((int($cell / $self->{columns})) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) + 1) & 4294967295) ^ 2147483648) - 2147483648)) * $map->{gdObject}->{height}) & 4294967295) ^ 2147483648) - 2147483648) / (((((2 * $self->{rows}) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        $cursor->setPosition((((($x - int($cursor->{gdObject}->{width} / 2)) & 4294967295) ^ 2147483648) - 2147483648), (((($y - int($cursor->{gdObject}->{height} / 2)) & 4294967295) ^ 2147483648) - 2147483648), $cursor->getZP());
        $cursor->updateGDObject(0);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();
use java::lang::System ();

1;

