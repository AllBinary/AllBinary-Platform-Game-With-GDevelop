# Generated Code Do Not Modify

# Projects the imported Tiled layers and per-cell animation sequences. 
package org::allbinary::game::layer::GDTiledScene;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDTiledScene'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{maps} = 'java::util::HashMap'->new();
    $self->{atlas} = [(0) x (0)];
    $self->{frame} = [(0) x (0)];
    $self->{stride} = 0 unless exists $self->{stride};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{fps} = 0.0 unless exists $self->{fps};
    $self->{elapsed} = 0.0 unless exists $self->{elapsed};
    $self->{lastIndex} = -1;
    $self->{lastMode} = "";
    $self->{lastFile} = "";
    $self->{lastFrame} = -1;
    $self->{tick} = 0 unless exists $self->{tick};
    $self->{file} = "";
    $self->{mode} = "";
    $self->{index} = 0 unless exists $self->{index};
    $self->{speed} = 0.0 unless exists $self->{speed};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    die "No constructor of GDTiledScene takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub _new5 {
    my ($class, $file, $mode, $index, $fps, $speed) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{file} = $file;
        $self->{mode} = $mode;
        $self->{index} = $index;
        $self->{fps} = $fps;
        $self->{speed} = $speed;
    return $self;
}


# throws Exception
sub add {
    my ($self, $file, $texture, $w, $h, $tileSize, $animated, $layers) = @_;
        if (scalar(@{$self->{atlas}}) == 0) {
            my $source = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDWorldImage'} // java::lang::Object::jload('org::allbinary::game::layer::GDWorldImage'))->load($texture);
            $self->{stride} = $source->getWidth();
            $self->{atlas} = [(0) x ((((((0 + $self->{stride}) * $source->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
            $source->getRGB($self->{atlas}, 0, $self->{stride}, 0, 0, $self->{stride}, $source->getHeight());
            $self->{width} = $w;
            $self->{height} = $h;
            $self->{frame} = [(0) x ((((($w * $h) & 4294967295) ^ 2147483648) - 2147483648))];
        }
        if ($self->{width} != $w || $self->{height} != $h) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Inconsistent map size " . ($file // 'null'));
        }
        $self->{maps}->put($file, 'org::allbinary::game::layer::MapData'->new($tileSize, $animated, $layers));
}


sub update {
    my ($self, $image, $milliseconds) = @_;
        my $map = $self->{maps}->get($self->{file});
        if (!defined($map)) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Unknown Tiled map " . ($self->{file} // 'null'));
        }
        if ($map->{animated} && $self->{speed} > 0.0 && $self->{fps} > 0.0) {
            $self->{elapsed} += $milliseconds * 0.001 * $self->{fps} * $self->{speed};
            my $frames = java::lang::Object::jd2i($self->{elapsed});
            $self->{tick} = (((($self->{tick} + ($frames)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{elapsed} -= $frames;
        }
        if ($self->{tick} == $self->{lastFrame} && $self->{index} == $self->{lastIndex} && ($self->{mode} eq ($self->{lastMode} // "\x{110000}")) && ($self->{file} eq ($self->{lastFile} // "\x{110000}"))) {
            return;
        }
        'java::util::Arrays'->fill($self->{frame}, 0);
        for (my $i = 0; $i < scalar(@{$map->{layers}}); $i++) {
            my $layer = $map->{layers}->[$i];
            if ((("index" eq ($self->{mode} // "\x{110000}")) ? $i != $self->{index} : ("visible" eq ($self->{mode} // "\x{110000}")) && $layer->[0] == 0)) {
                next;
            }
            my $size = $map->{tileSize};
            my $offset = 1;
            while ($offset < scalar(@{$layer})) {
                my $x = $layer->[$offset++];
                my $y = $layer->[$offset++];
                my $flags = $layer->[$offset++];
                my $count = $layer->[$offset++];
                my $sample = $offset + 'Math'->floorMod($self->{tick}, $count) * 2;
                my $u = $layer->[$sample];
                my $v = $layer->[$sample + 1];
                $offset = (((($offset + ((((($count * 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                for (my $dy = 0; $dy < $size; $dy++) {
                    if ((((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648) < 0 || (((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648) >= $self->{height}) {
                        next;
                    }
                    my $iy = (($flags & 2) == 0 ? $dy : (((($size - 1 - $dy) & 4294967295) ^ 2147483648) - 2147483648));
                    for (my $dx = 0; $dx < $size; $dx++) {
                        if ((((($x + $dx) & 4294967295) ^ 2147483648) - 2147483648) < 0 || (((($x + $dx) & 4294967295) ^ 2147483648) - 2147483648) >= $self->{width}) {
                            next;
                        }
                        my $ix = (($flags & 4) == 0 ? $dx : (((($size - 1 - $dx) & 4294967295) ^ 2147483648) - 2147483648));
                        my $pixel = (($flags & 1) == 0 ? $self->{atlas}->[((((((((($v + $iy) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $u + $ix] : $self->{atlas}->[((((((((($v + $ix) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{stride}) & 4294967295) ^ 2147483648) - 2147483648) + $u + $iy]);
                        if (((($pixel) & 4294967295) >> 24) != 0) {
                            $self->{frame}->[((((((((($y + $dy) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $x + $dx] = $pixel;
                        }
                    }
                }
            }
        }
        $self->{lastFrame} = $self->{tick};
        $self->{lastIndex} = $self->{index};
        $self->{lastMode} = $self->{mode};
        $self->{lastFile} = $self->{file};
        $image->setFrame($self->{frame});
}
{
    package org::allbinary::game::layer::MapData;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{layers} = undef unless exists $self->{layers};
        $self->{animated} = 0 unless exists $self->{animated};
        $self->{tileSize} = 0 unless exists $self->{tileSize};
    }
    

    sub new {
        my ($class, $tileSize, $animated, $layers) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{tileSize} = $tileSize;
            $self->{animated} = $animated;
            $self->{layers} = [(undef) x (scalar(@{$layers}))];
            for (my $i = 0; $i < scalar(@{$layers}); $i++) {
                my $tokens = $layers->[$i]->split(",");
                $self->{layers}->[$i] = [(0) x (scalar(@{$tokens}))];
                for (my $k = 0; $k < scalar(@{$tokens}); $k++) {
                    do { my $ja = $self->{layers}->[$i]; my $ji = $k; $ja->[$ji] = java::lang::Object::jparse_int($tokens->[$k]) };
                }
            }
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# use java::util::Arrays ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::layer::GDWorldImage ();

1;

