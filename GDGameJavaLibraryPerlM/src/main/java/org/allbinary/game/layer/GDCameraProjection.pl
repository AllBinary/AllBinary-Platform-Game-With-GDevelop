# Generated Code Do Not Modify

package org::allbinary::game::layer::GDCameraProjection;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDCameraProjection'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::GDCameraProjection::instance;
}


sub install {
    my ($class, $projection) = @_;
        $org::allbinary::game::layer::GDCameraProjection::instance = $projection;
}


sub prepareSprite {
    my ($self, $animation) = @_;
}


sub beginOpacity {
    my ($self, $graphics, $fraction) = @_;
        return 1.0;
}


sub endOpacity {
    my ($self, $graphics, $previous) = @_;
}


# throws Exception
sub textBackdrop {
    my ($self, $layer, $resource) = @_;
}


sub labelButtons {
    my ($self, $buttons) = @_;
}


sub beginLighting {
    my ($self, $graphics) = @_;
        return $graphics;
}


sub finishLighting {
    my ($self, $screen, $scene) = @_;
}


sub publishFrame {
    my ($self, $scene) = @_;
}


sub readFrame {
    my ($self, $graphics, $pixels, $width, $height) = @_;
        return 0;
}


sub clipViewport {
    my ($self, $graphics, $x, $y, $width, $height) = @_;
        $graphics->clipRect($x, $y, $width, $height);
        return 0;
}


sub restoreViewport {
    my ($self, $graphics, $saved, $x, $y, $width, $height) = @_;
        $graphics->setClip($x, $y, $width, $height);
}


sub viewport {
    my ($self, $graphics, $x, $y, $scaleX, $scaleY) = @_;
        return 0;
}


sub supportsSliderRotation {
    my ($self) = @_;
        return 0;
}


sub rotateSlider {
    my ($self, $graphics, $zoom, $angle, $centerX, $centerY) = @_;
}


sub supportsWidthScale {
    my ($self) = @_;
        return 0;
}


sub scaleWidth {
    my ($self, $graphics, $widthScale, $originX) = @_;
        return $graphics;
}


sub reflect {
    my ($self, $graphics, $zoom, $y, $height) = @_;
        $self->transform($graphics, $zoom);
}


sub transform {
    my ($self, $graphics, $zoom) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

