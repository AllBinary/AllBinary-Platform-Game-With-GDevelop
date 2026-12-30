# Generated Code Do Not Modify

package org::allbinary::game::init::GDSwtCameraProjection;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'org::allbinary::game::layer::GDCameraProjection';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub readFrame {
    my ($self, $graphics, $pixels, $width, $height) = @_;
    return $self->SUPER::readFrame(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::readFrame');
        if (!(((Scalar::Util::blessed($graphics) && $graphics->isa('org::microemu::device::swt::SwtDisplayGraphics'))))) {
            return 0;
        }
        my $display = $graphics;
        if (!(((Scalar::Util::blessed($display->getImage()) && $display->getImage()->isa('org::microemu::device::swt::SwtMutableImage'))))) {
            return 0;
        }
        my $image = $display->getImage();
        if ($image->getWidth() < $width || $image->getHeight() < $height) {
            return 0;
        }
        my $data = ($image->getImage())->getImageData();
        if (!($data->{palette}->{isDirect})) {
            return 0;
        }
        for (my $y = 0; $y < $height; $y++) {
            $data->getPixels(0, $y, $width, $pixels, (((($y * $width) & 4294967295) ^ 2147483648) - 2147483648));
        }
        my $red = $data->{palette}->{redMask};
        my $green = $data->{palette}->{greenMask};
        my $blue = $data->{palette}->{blueMask};
        if ($red != 0xff0000 || $green != 0xff00 || $blue != 0xff) {
            my $r = 'Integer'->numberOfTrailingZeros($red);
            my $g = 'Integer'->numberOfTrailingZeros($green);
            my $b = 'Integer'->numberOfTrailingZeros($blue);
            for (my $i = 0; $i < (((($width * $height) & 4294967295) ^ 2147483648) - 2147483648); $i++) {
                my $pixel = $pixels->[$i];
                $pixels->[$i] = ((((((((((((((((((((((((($pixel & $red) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) >> (($r) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) << 16) & 4294967295) ^ 2147483648) - 2147483648)) | ((((((((((((((((($pixel & $green) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) >> (($g) & 31)) & 4294967295) ^ 2147483648) - 2147483648)) << 8) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) | (((((((((((($pixel & $blue) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) >> (($b) & 31)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        return 1;
}


sub viewport {
    my ($self, $graphics, $x, $y, $scaleX, $scaleY) = @_;
    return $self->SUPER::viewport(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::viewport');
        if (!(((Scalar::Util::blessed($graphics) && $graphics->isa('org::microemu::device::swt::SwtDisplayGraphics'))))) {
            return 0;
        }
        my $transform = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Transform'} // java::lang::Object::jload('org::eclipse::swt::graphics::Transform'))->new(($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault());
        try {
            $transform->setElements($scaleX, 0, 0, $scaleY, $x, $y);
            ($graphics)->{g}->setTransform($transform);
        } catch ($exception) { die $exception; } finally {
            $transform->dispose();
        }
        return 1;
}


sub supportsSliderRotation {
    my ($self) = @_;
    return $self->SUPER::supportsSliderRotation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::supportsSliderRotation');
        return 1;
}


sub rotateSlider {
    my ($self, $graphics, $zoom, $angle, $centerX, $centerY) = @_;
    return $self->SUPER::rotateSlider(@_[1..$#_]) if (@_ != 6) && __PACKAGE__->can('SUPER::rotateSlider');
        if (!(((Scalar::Util::blessed($graphics) && $graphics->isa('org::microemu::device::swt::SwtDisplayGraphics'))))) {
            return;
        }
        my $matrix = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Transform'} // java::lang::Object::jload('org::eclipse::swt::graphics::Transform'))->new(($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault());
        try {
            my $swt = $graphics;
            my $util = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
            my $scale = $zoom;
            $matrix->setElements($scale, 0, 0, $scale, $util->SceneWindowWidth() * (1.0 - $scale) / 2.0, $util->SceneWindowHeight() * (1.0 - $scale) / 2.0);
            $matrix->translate($centerX, $centerY);
            $matrix->rotate($angle);
            $matrix->translate(((((-($centerX)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($centerY)) & 4294967295) ^ 2147483648) - 2147483648));
            $swt->{g}->setTransform($matrix);
        } catch ($exception) { die $exception; } finally {
            $matrix->dispose();
        }
}


sub supportsWidthScale {
    my ($self) = @_;
    return $self->SUPER::supportsWidthScale(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::supportsWidthScale');
        return 1;
}


sub scaleWidth {
    my ($self, $graphics, $widthScale, $originX) = @_;
    return $self->SUPER::scaleWidth(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::scaleWidth');
        if (!(((Scalar::Util::blessed($graphics) && $graphics->isa('org::microemu::device::swt::SwtDisplayGraphics'))))) {
            return $graphics;
        }
        return 'org::allbinary::game::init::WidthGraphics'->new($graphics, $widthScale, $originX);
}


sub reflect {
    my ($self, $graphics, $zoom, $y, $height) = @_;
    return $self->SUPER::reflect(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::reflect');
        if (!(((Scalar::Util::blessed($graphics) && $graphics->isa('org::microemu::device::swt::SwtDisplayGraphics'))))) {
            return;
        }
        my $matrix = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Transform'} // java::lang::Object::jload('org::eclipse::swt::graphics::Transform'))->new(($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault());
        try {
            my $util = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
            my $scale = $zoom;
            $matrix->setElements($scale, 0, 0, -$scale, $util->SceneWindowWidth() * (1.0 - $scale) / 2.0, $util->SceneWindowHeight() * (1.0 - $scale) / 2.0 + (((((((((2 * $y) & 4294967295) ^ 2147483648) - 2147483648) + $height) & 4294967295) ^ 2147483648) - 2147483648)) * $scale);
            ($graphics)->{g}->setTransform($matrix);
        } catch ($exception) { die $exception; } finally {
            $matrix->dispose();
        }
}


sub transform {
    my ($self, $graphics, $zoom) = @_;
    return $self->SUPER::transform(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::transform');
        if (!(((Scalar::Util::blessed($graphics) && $graphics->isa('org::microemu::device::swt::SwtDisplayGraphics'))))) {
            return;
        }
        my $matrix = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::Transform'} // java::lang::Object::jload('org::eclipse::swt::graphics::Transform'))->new(($java::lang::Object::jloaded{'org::eclipse::swt::widgets::Display'} // java::lang::Object::jload('org::eclipse::swt::widgets::Display'))->getDefault());
        try {
            my $util = ($java::lang::Object::jloaded{'org::allbinary::game::layout::GDUtil'} // java::lang::Object::jload('org::allbinary::game::layout::GDUtil'))->getInstance();
            my $scale = $zoom;
            $matrix->setElements($scale, 0, 0, $scale, $util->SceneWindowWidth() * (1.0 - $scale) / 2.0, $util->SceneWindowHeight() * (1.0 - $scale) / 2.0);
            ($graphics)->{g}->setTransform($matrix);
        } catch ($exception) { die $exception; } finally {
            $matrix->dispose();
        }
}
{
    package org::allbinary::game::init::WidthGraphics;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use Scalar::Util ();
    use parent -norequire,'org::microemu::device::swt::SwtDisplayGraphics';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{scale} = 0.0 unless exists $self->{scale};
        $self->{origin} = 0 unless exists $self->{origin};
    }
    

    sub new {
        my ($class, $graphics, $scale, $origin) = @_;
        @{$java::lang::Object::jpre{$class}}{'scale', 'origin'} = (0.0, 0); my $self = $class->SUPER::new($graphics->{g}, $graphics->getImage());
        _init_fields($self);
            # super(...) made $self above
            $self->{scale} = $scale;
            $self->{origin} = $origin;
        return $self;
    }
    

    sub drawImage {
        my ($self, $image, $x, $y, $anchor) = @_;
        return $self->SUPER::drawImage(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::drawImage');
            my $sourceWidth = $image->getWidth();
            my $height = $image->getHeight();
            my $width = java::lang::Object::jround_int($sourceWidth * $self->{scale});
            if ($width <= 0) {
                return;
            }
            my $left = $self->{origin} + java::lang::Object::jround_int(((((($x - $self->{origin}) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{scale});
            my $dx = (((((($anchor & ($javax::microedition::lcdui::Graphics::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'RIGHT'))) & 4294967295) ^ 2147483648) - 2147483648)) != 0 ? $width : (((((($anchor & ($javax::microedition::lcdui::Graphics::HCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'HCENTER'))) & 4294967295) ^ 2147483648) - 2147483648)) != 0 ? int($width / 2) : 0));
            my $dy = (((((($anchor & ($javax::microedition::lcdui::Graphics::BOTTOM // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'BOTTOM'))) & 4294967295) ^ 2147483648) - 2147483648)) != 0 ? $height : (((((($anchor & ($javax::microedition::lcdui::Graphics::VCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'VCENTER'))) & 4294967295) ^ 2147483648) - 2147483648)) != 0 ? int($height / 2) : 0));
            $self->{g}->drawImage($image->getImage(), 0, 0, $sourceWidth, $height, (((($left - $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($y - $dy) & 4294967295) ^ 2147483648) - 2147483648), $width, $height);
    }
    }


use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use org::allbinary::game::layer::GDCameraProjection ();
# lazy: use org::allbinary::game::layout::GDUtil ();
# lazy: use org::eclipse::swt::graphics::Transform ();
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::microemu::device::swt::SwtMutableImage ();
# lazy: use org::eclipse::swt::widgets::Display ();
use org::microemu::device::swt::SwtDisplayGraphics ();

1;

