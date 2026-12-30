# Generated Code Do Not Modify

# Unscaled single-frame scene images, projected around the sprite center. 
package org::allbinary::game::layer::GDWorldImage;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $loader, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::Source'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{source} = undef unless exists $self->{source};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{original} = [(0) x (0)];
    $self->{suppliedFrame} = 0 unless exists $self->{suppliedFrame};
    $self->{rotated} = [(0) x (0)];
    $self->{lastWidth} = 0 unless exists $self->{lastWidth};
    $self->{lastHeight} = 0 unless exists $self->{lastHeight};
    $self->{lastAngle} = -1;
    $self->{panelPixels} = [(0) x (0)];
    $self->{panelWidth} = 0 unless exists $self->{panelWidth};
    $self->{panelHeight} = 0 unless exists $self->{panelHeight};
    $self->{panelBorders} = [(0) x (0)];
    $self->{tiledPanel} = 0 unless exists $self->{tiledPanel};
    $self->{lastAlpha} = 255;
    $self->{translucent} = [(undef) x (0)];
    $self->{repeated} = [(undef) x (0)];
    $self->{lastTint} = ((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648);
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of GDWorldImage takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_2($class, @arguments);
}


sub setFrame {
    my ($self, $pixels) = @_;
        if (scalar(@{$pixels}) != (((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648)) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Incorrect frame dimensions");
        }
        if (scalar(@{$self->{original}}) != scalar(@{$pixels})) {
            $self->{original} = [(0) x (scalar(@{$pixels}))];
        }
        java::lang::System::arraycopy($pixels, 0, $self->{original}, 0, scalar(@{$pixels}));
        $self->{suppliedFrame} = 1;
        $self->{lastAngle} = -1;
}


sub install {
    my ($class, $loader) = @_;
        $org::allbinary::game::layer::GDWorldImage::loader = $loader;
}


# throws Exception
sub load {
    my ($class, $resource) = @_;
        return $org::allbinary::game::layer::GDWorldImage::loader->load($resource);
}


sub _new1_1 {
    my ($class, $resource) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{source} = 'org::allbinary::game::layer::GDWorldImage'->load($resource);
        $self->{width} = $self->{source}->getWidth();
        $self->{height} = $self->{source}->getHeight();
    return $self;
}


sub getSource {
    my ($self) = @_;
        return $self->{source};
}


sub _new1_2 {
    my ($class, $image) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{source} = $image;
        $self->{width} = $image->getWidth();
        $self->{height} = $image->getHeight();
    return $self;
}


sub filter {
    my ($self, $type, $amount, $color) = @_;
        my $pixels = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
        my $result = [(0) x (scalar(@{$pixels}))];
        $self->{source}->getRGB($pixels, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
        my $size = List::Util::max(1, List::Util::min($amount, List::Util::max($self->{width}, $self->{height})));
        my $pixelate = ($type eq "Pixelate");
        for (my $y = 0; $y < $self->{height}; $y++) {
            for (my $x = 0; $x < $self->{width}; $x++) {
                my $index = (((((((($y * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $x) & 4294967295) ^ 2147483648) - 2147483648);
                if ($pixelate) {
                    my $sx = List::Util::min((((($self->{width} - 1) & 4294967295) ^ 2147483648) - 2147483648), ((((((((((((int($x / $size)) & 4294967295) ^ 2147483648) - 2147483648) * $size) & 4294967295) ^ 2147483648) - 2147483648) + int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                    my $sy = List::Util::min((((($self->{height} - 1) & 4294967295) ^ 2147483648) - 2147483648), ((((((((((((int($y / $size)) & 4294967295) ^ 2147483648) - 2147483648) * $size) & 4294967295) ^ 2147483648) - 2147483648) + int($size / 2)) & 4294967295) ^ 2147483648) - 2147483648));
                    $result->[$index] = $pixels->[(((($sy * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $sx];
                } else {
                    $result->[$index] = $pixels->[$index];
                    if ((((($pixels->[$index]) & 4294967295) >> 24)) > 0) {
                        next;
                    }
                    for (my $row = List::Util::max(0, (((($y - $size) & 4294967295) ^ 2147483648) - 2147483648)); $row <= List::Util::min((((($self->{height} - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $size) & 4294967295) ^ 2147483648) - 2147483648)); $row++) {
                        for (my $col = List::Util::max(0, (((($x - $size) & 4294967295) ^ 2147483648) - 2147483648)); $col <= List::Util::min((((($self->{width} - 1) & 4294967295) ^ 2147483648) - 2147483648), (((($x + $size) & 4294967295) ^ 2147483648) - 2147483648)); $col++) {
                            if (((((((((((((($col - $x) & 4294967295) ^ 2147483648) - 2147483648)) * ((((($col - $x) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) + ((((((((($row - $y) & 4294967295) ^ 2147483648) - 2147483648)) * ((((($row - $y) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) <= (((($size * $size) & 4294967295) ^ 2147483648) - 2147483648) && (((($pixels->[(((($row * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $col]) & 4294967295) >> 24)) > 0) {
                                $result->[$index] = $color;
                                last;
                            }
                        }
                        if ($result->[$index] == $color) {
                            last;
                        }
                    }
                }
            }
        }
        return 'org::allbinary::game::layer::GDWorldImage'->_new1_2(($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createRGBImage($result, $self->{width}, $self->{height}, 1));
}


sub panelCoordinate {
    my ($class, $position, $span, $sourceSpan, $start, $end, $tiled) = @_;
        my $first = List::Util::max(0, List::Util::min($start, List::Util::min($sourceSpan, $span)));
        my $last = List::Util::max(0, List::Util::min($end, ((((List::Util::min($sourceSpan, $span) - $first) & 4294967295) ^ 2147483648) - 2147483648)));
        if ($position < $first) {
            return $position;
        }
        if ($position >= (((($span - $last) & 4294967295) ^ 2147483648) - 2147483648)) {
            return (((($sourceSpan - ($span - $position)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        my $center = (((($sourceSpan - $first - $last) & 4294967295) ^ 2147483648) - 2147483648);
        if ($center <= 0) {
            return List::Util::min($first, (((($sourceSpan - 1) & 4294967295) ^ 2147483648) - 2147483648));
        }
        return (((($first + (($tiled ? do { use integer; ((((($position - $first) & 4294967295) ^ 2147483648) - 2147483648)) % $center } : ((((int(((((((((($position - $first) & 4294967295) ^ 2147483648) - 2147483648)) * $center) & 4294967295) ^ 2147483648) - 2147483648) / ((((($span - $first - $last) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub panel {
    my ($self, $graphics, $x, $y, $w, $h, $borders, $tiled) = @_;
        if ($w <= 0 || $h <= 0 || do { use integer; $w * $h } > 4194304) {
            return;
        }
        if ($self->{panelWidth} != $w || $self->{panelHeight} != $h || !java::lang::Object::jsame($self->{panelBorders}, $borders)
             || $self->{tiledPanel} != $tiled) {
            if (scalar(@{$self->{original}}) == 0) {
                $self->{original} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
                $self->{source}->getRGB($self->{original}, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
            }
            if (scalar(@{$self->{panelPixels}}) != (((($w * $h) & 4294967295) ^ 2147483648) - 2147483648)) {
                $self->{panelPixels} = [(0) x ((((($w * $h) & 4294967295) ^ 2147483648) - 2147483648))];
            }
            for (my $row = 0; $row < $h; $row++) {
                my $sy = 'org::allbinary::game::layer::GDWorldImage'->panelCoordinate($row, $h, $self->{height}, $borders->[1], $borders->[3], $tiled);
                for (my $col = 0; $col < $w; $col++) {
                    my $sx = 'org::allbinary::game::layer::GDWorldImage'->panelCoordinate($col, $w, $self->{width}, $borders->[0], $borders->[2], $tiled);
                    $self->{panelPixels}->[(((($row * $w) & 4294967295) ^ 2147483648) - 2147483648) + $col] = $self->{original}->[(((($sy * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $sx];
                }
            }
            $self->{panelWidth} = $w;
            $self->{panelHeight} = $h;
            $self->{panelBorders} = $borders;
            $self->{tiledPanel} = $tiled;
        }
        $graphics->drawRGB($self->{panelPixels}, 0, $w, $x, $y, $w, $h, 1);
}


sub tileImage {
    my ($self, $opacity) = @_;
        if ($opacity >= 255) {
            return $self->{source};
        }
        if ($self->{lastAlpha} != $opacity) {
            my $tinted = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
            $self->{source}->getRGB($tinted, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
            for (my $i = 0; $i < scalar(@{$tinted}); $i++) {
                my $alpha = int((((((((($tinted->[$i]) & 4294967295) >> 24)) * $opacity) & 4294967295) ^ 2147483648) - 2147483648) / 255);
                $tinted->[$i] = ((((((((($tinted->[$i] & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $self->{translucent} = [($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createRGBImage($tinted, $self->{width}, $self->{height}, 1)];
            $self->{lastAlpha} = $opacity;
        }
        return $self->{translucent}->[0];
}


sub repeatedTile {
    my ($self) = @_;
        if (scalar(@{$self->{repeated}}) == 0) {
            my $width = ((((((((int(256 / $self->{width})) & 4294967295) ^ 2147483648) - 2147483648) * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648);
            my $height = ((((((((int(256 / $self->{height})) & 4294967295) ^ 2147483648) - 2147483648) * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648);
            my $sourcePixels = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
            $self->{source}->getRGB($sourcePixels, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
            my $pixels = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
            for (my $y = 0; $y < $height; $y++) {
                for (my $x = 0; $x < $width; $x = (((($x + ($self->{width})) & 4294967295) ^ 2147483648) - 2147483648)) {
                    java::lang::System::arraycopy($sourcePixels, (((((do { use integer; $y % $self->{height} }) * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648), $pixels, (((((((($y * $width) & 4294967295) ^ 2147483648) - 2147483648) + $x) & 4294967295) ^ 2147483648) - 2147483648), $self->{width});
                }
            }
            $self->{repeated} = [($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createRGBImage($pixels, $width, $height, 1)];
        }
        return $self->{repeated}->[0];
}


sub tile {
    my ($self, $graphics, $x, $y, $w, $h, $offsetX, $offsetY, $opacity) = @_;
        if ($opacity <= 0) {
            return;
        }
        my $repeat = !($self->{suppliedFrame}) && $opacity >= 255 && $self->{width} > 0 && $self->{height} > 0 && $self->{width} <= 128 && $self->{height} <= 128 && do { use integer; $w * $h } > do { use integer; 256 * 256 };
        my $tile = ($self->{suppliedFrame} ? $self->{source} : ($repeat ? $self->repeatedTile() : $self->tileImage($opacity)));
        my $tileWidth = $tile->getWidth();
        my $tileHeight = $tile->getHeight();
        my $left = List::Util::max($x, $graphics->getClipX());
        my $top = List::Util::max($y, $graphics->getClipY());
        my $right = List::Util::min((((($x + $w) & 4294967295) ^ 2147483648) - 2147483648), (((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648));
        my $bottom = List::Util::min((((($y + $h) & 4294967295) ^ 2147483648) - 2147483648), (((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        for (my $row = $top; $row < $bottom; ) {
            my $sy = 'Math'->floorMod((((($row - $y + $offsetY) & 4294967295) ^ 2147483648) - 2147483648), $tileHeight);
            my $rows = List::Util::min((((($tileHeight - $sy) & 4294967295) ^ 2147483648) - 2147483648), (((($bottom - $row) & 4294967295) ^ 2147483648) - 2147483648));
            for (my $col = $left; $col < $right; ) {
                my $sx = 'Math'->floorMod((((($col - $x + $offsetX) & 4294967295) ^ 2147483648) - 2147483648), $tileWidth);
                my $columns = List::Util::min((((($tileWidth - $sx) & 4294967295) ^ 2147483648) - 2147483648), (((($right - $col) & 4294967295) ^ 2147483648) - 2147483648));
                if ($self->{suppliedFrame}) {
                    $graphics->drawRGB($self->{original}, (((((((($sy * $tileWidth) & 4294967295) ^ 2147483648) - 2147483648) + $sx) & 4294967295) ^ 2147483648) - 2147483648), $tileWidth, $col, $row, $columns, $rows, 1);
                } else {
                    $graphics->drawRegion($tile, $sx, $sy, $columns, $rows, 0, $col, $row, ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
                }
                $col = (((($col + ($columns)) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $row = (((($row + ($rows)) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


sub region {
    my ($self, $graphics, $x, $y, $maskX, $maskY, $maskWidth, $maskHeight) = @_;
        my $left = List::Util::max($x, $maskX);
        my $top = List::Util::max($y, $maskY);
        my $right = List::Util::min((((($x + $self->{width}) & 4294967295) ^ 2147483648) - 2147483648), (((($maskX + $maskWidth) & 4294967295) ^ 2147483648) - 2147483648));
        my $bottom = List::Util::min((((($y + $self->{height}) & 4294967295) ^ 2147483648) - 2147483648), (((($maskY + $maskHeight) & 4294967295) ^ 2147483648) - 2147483648));
        if ($left < $right && $top < $bottom) {
            $graphics->drawRegion($self->{source}, (((($left - $x) & 4294967295) ^ 2147483648) - 2147483648), (((($top - $y) & 4294967295) ^ 2147483648) - 2147483648), (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648), (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648), 0, $left, $top, ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub tint {
    my ($class, $pixel, $tint) = @_;
        if ($tint == ((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $pixel;
        }
        my $alpha = int((((((((($pixel) & 4294967295) >> 24)) * (((($tint) & 4294967295) >> 24))) & 4294967295) ^ 2147483648) - 2147483648) / 255);
        my $red = int((((((do { use integer; $pixel >> 16 } & 255) * (do { use integer; $tint >> 16 } & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255);
        my $green = int((((((do { use integer; $pixel >> 8 } & 255) * (do { use integer; $tint >> 8 } & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255);
        my $blue = int(((((($pixel & 255) * ($tint & 255)) & 4294967295) ^ 2147483648) - 2147483648) / 255);
        return (((((((((((((((($alpha << 24) & 4294967295) ^ 2147483648) - 2147483648) | (((($red << 16) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) | (((($green << 8) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648) | $blue) & 4294967295) ^ 2147483648) - 2147483648);
}


sub draw_j6 {
    my ($self, $graphics, $x, $y, $angle, $w, $h) = @_;
        $self->draw($graphics, $x, $y, $angle, $w, $h, ((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648));
}


sub draw_j7 {
    my ($self, $graphics, $x, $y, $angle, $w, $h, $tint) = @_;
        if ($w <= 0 || $h <= 0) {
            return;
        }
        my $heading = 'Math'->floorMod($angle, 360);
        if ($self->{suppliedFrame} && $heading == 0 && $w == $self->{width} && $h == $self->{height} && $tint == ((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648)) {
            $graphics->drawRGB($self->{original}, 0, $w, $x, $y, $w, $h, 1);
            return;
        }
        if (!($self->{suppliedFrame}) && (($tint == ((((0xffffffff) & 4294967295) ^ 2147483648) - 2147483648) && $heading == 0 && $w == $self->{width} && $h == $self->{height}) || do { use integer; $w * $h } > 1048576)) {
            my $left = List::Util::max($x, $graphics->getClipX());
            my $top = List::Util::max($y, $graphics->getClipY());
            my $right = List::Util::min((((($x + $self->{width}) & 4294967295) ^ 2147483648) - 2147483648), (((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648));
            my $bottom = List::Util::min((((($y + $self->{height}) & 4294967295) ^ 2147483648) - 2147483648), (((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648));
            if ($left < $right && $top < $bottom) {
                $graphics->drawRegion($self->{source}, (((($left - $x) & 4294967295) ^ 2147483648) - 2147483648), (((($top - $y) & 4294967295) ^ 2147483648) - 2147483648), (((($right - $left) & 4294967295) ^ 2147483648) - 2147483648), (((($bottom - $top) & 4294967295) ^ 2147483648) - 2147483648), 0, $left, $top, ((((($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT')) | ($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP'))) & 4294967295) ^ 2147483648) - 2147483648));
            }
            return;
        }
        my $columns = ($heading == 0 ? $w : java::lang::Object::jd2i(POSIX::ceil('Math'->hypot($w, $h))));
        my $rows = ($heading == 0 ? $h : $columns);
        my $drawX = (((($x + int(((((($w - $columns) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        my $drawY = (((($y + int(((((($h - $rows) & 4294967295) ^ 2147483648) - 2147483648)) / 2)) & 4294967295) ^ 2147483648) - 2147483648);
        if ((((($drawX + $columns) & 4294967295) ^ 2147483648) - 2147483648) <= $graphics->getClipX() || (((($drawY + $rows) & 4294967295) ^ 2147483648) - 2147483648) <= $graphics->getClipY() || $drawX >= (((($graphics->getClipX() + $graphics->getClipWidth()) & 4294967295) ^ 2147483648) - 2147483648) || $drawY >= (((($graphics->getClipY() + $graphics->getClipHeight()) & 4294967295) ^ 2147483648) - 2147483648)) {
            return;
        }
        if (scalar(@{$self->{original}}) == 0) {
            $self->{original} = [(0) x ((((($self->{width} * $self->{height}) & 4294967295) ^ 2147483648) - 2147483648))];
            $self->{source}->getRGB($self->{original}, 0, $self->{width}, 0, 0, $self->{width}, $self->{height});
        }
        if (scalar(@{$self->{rotated}}) != (((($columns * $rows) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{rotated} = [(0) x ((((($columns * $rows) & 4294967295) ^ 2147483648) - 2147483648))];
        }
        if ($self->{lastAngle} != $heading || $self->{lastWidth} != $w || $self->{lastHeight} != $h || $self->{lastTint} != $tint) {
            my $cos = cos((($heading) * 3.14159265358979 / 180));
            my $sin = sin((($heading) * 3.14159265358979 / 180));
            for (my $row = 0; $row < $rows; $row++) {
                my $dy = $row + 0.5 - $rows * 0.5;
                for (my $col = 0; $col < $columns; $col++) {
                    my $dx = $col + 0.5 - $columns * 0.5;
                    my $sx = java::lang::Object::jd2i(POSIX::floor($self->{width} * 0.5 + do { my $jl = ($cos * $dx + $sin * $dy) * $self->{width}; my $jr = $w; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                    my $sy = java::lang::Object::jd2i(POSIX::floor($self->{height} * 0.5 + do { my $jl = (-$sin * $dx + $cos * $dy) * $self->{height}; my $jr = $h; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                    do { my $ja = $self->{rotated}; my $ji = (((($row * $columns) & 4294967295) ^ 2147483648) - 2147483648) + $col; $ja->[$ji] = ($sx < 0 || $sy < 0 || $sx >= $self->{width} || $sy >= $self->{height} ? 0 : 'org::allbinary::game::layer::GDWorldImage'->tint($self->{original}->[(((($sy * $self->{width}) & 4294967295) ^ 2147483648) - 2147483648) + $sx], $tint)) };
                }
            }
            $self->{lastWidth} = $w;
            $self->{lastHeight} = $h;
            $self->{lastAngle} = $heading;
            $self->{lastTint} = $tint;
        }
        $graphics->drawRGB($self->{rotated}, 0, $columns, $drawX, $drawY, $columns, $rows, 1);
}

sub draw {
    my ($invocant, @arguments) = @_;
    return draw_j6($invocant, @arguments) if scalar(@arguments) == 6;
    return draw_j7($invocant, @arguments) if scalar(@arguments) == 7;
    die "No method draw takes " . scalar(@arguments) . " arguments";
}
{
    package org::allbinary::game::layer::Source;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use POSIX ();
    use parent -norequire,'java::lang::Object';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        return $self;
    }
    

    # throws Exception
    sub load {
        my ($self, $resource) = @_;
            return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createImage("/" . ($resource // 'null'));
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use java::lang::System ();

1;

