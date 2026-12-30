# Generated Code Do Not Modify

# Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
package org::allbinary::game::layer::GDRenderView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $EMPTY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GDRenderView'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{layers} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance();
    $self->{left} = 0 unless exists $self->{left};
    $self->{top} = 0 unless exists $self->{top};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{excluded} = "";
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub capture {
    my ($self, $layers, $left, $top, $width, $height, $excluded) = @_;
        $self->{layers} = $layers;
        $self->{left} = $left;
        $self->{top} = $top;
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{excluded} = $excluded;
}


# throws Exception
sub paint {
    my ($self, $graphics, $x, $y, $width, $height) = @_;
        if ($self->{width} <= 0 || $self->{height} <= 0 || $width <= 0 || $height <= 0) {
            return 0;
        }
        my $clipX = $graphics->getClipX();
        my $clipY = $graphics->getClipY();
        my $clipW = $graphics->getClipWidth();
        my $clipH = $graphics->getClipHeight();
        if ($x >= (((($clipX + $clipW) & 4294967295) ^ 2147483648) - 2147483648) || $y >= (((($clipY + $clipH) & 4294967295) ^ 2147483648) - 2147483648) || (((($x + $width) & 4294967295) ^ 2147483648) - 2147483648) <= $clipX || (((($y + $height) & 4294967295) ^ 2147483648) - 2147483648) <= $clipY) {
            return 1;
        }
        my $projection = ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDCameraProjection'} // java::lang::Object::jload('org::allbinary::game::layer::GDCameraProjection'))->getInstance();
        my $saved = $projection->clipViewport($graphics, $x, $y, $width, $height);
        my $mapped = 0;
        try {
            $mapped = $projection->viewport($graphics, $x, $y, do { my $jl = $width; my $jr = $self->{width}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }, do { my $jl = $height; my $jr = $self->{height}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
            if (!($mapped)) {
                return 0;
            }
            for (my $i = (((($self->{layers}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
                if (!(((Scalar::Util::blessed($self->{layers}->getLayerAt($i)) && $self->{layers}->getLayerAt($i)->isa('org::allbinary::game::layer::GDGameLayer'))))) {
                    next;
                }
                my $item = $self->{layers}->getLayerAt($i);
                if (!($item->isVisible()) || $item->isDestroyed() || !java::lang::Object::jsame($item->{renderView}, $org::allbinary::game::layer::GDRenderView::EMPTY)
             || ($self->{excluded} eq ($item->{gdObject}->{name} // "\x{110000}"))) {
                    next;
                }
                $item->paintView($graphics, $self->{left}, $self->{top}, 1);
            }
        } catch ($exception) { die $exception; } finally {
            if ($mapped) {
                $projection->transform($graphics, 1.0);
            }
            $projection->restoreViewport($graphics, $saved, $clipX, $clipY, $clipW, $clipH);
        }
        return 1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::GDCameraProjection ();

1;

