# Generated Code Do Not Modify

# Lay out styled labels into transparent pixels for the existing game graphics surface. 
package org::allbinary::game::init::GDSwtRichText;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'GDRichText::Renderer';

tie our $CONTEXT, 'java::lang::LazyStatic', sub { 'java::awt::font::FontRenderContext'->new('java::awt::geom::AffineTransform'->new(), 1, 1) };

sub _init_fields {
    my ($self) = @_;
    $self->{cache} = 'java::util::WeakHashMap'->new();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub parse {
    my ($class, $source, $base, $spans) = @_;
        my $stack = 'java::util::ArrayList'->new();
        my $plain = 'java::lang::StringBuilder'->new();
        my $current = 'org::allbinary::game::init::Span'->_new1_1($base);
        for (my $i = 0; $i < length($source); $i++) {
            my $ch = (($i) >= 0 && ($i) < length($source) ? substr($source, $i, 1) : java::lang::Object::jsioobe($i, $source));
            if ($base->{markup} && $ch eq "[") {
                my $end = index($source, "]", (((($i + 1) & 4294967295) ^ 2147483648) - 2147483648));
                if ($end > $i) {
                    my $tag = (($i + 1) >= 0 && ($end) <= length($source) && ($i + 1) <= ($end) ? substr($source, ($i + 1), ($end) - ($i + 1)) : java::lang::Object::jsubstring($source, ($i + 1), ($end)));
                    my $close = (index($tag, "/") == 0) && !($stack->isEmpty());
                    my $next = ($close ? 'org::allbinary::game::init::Span'->_new1_2($stack->get((((($stack->size() - 1) & 4294967295) ^ 2147483648) - 2147483648))) : 'org::allbinary::game::init::Span'->_new1_2($current));
                    if ($close || $next->apply($tag)) {
                        $current->{end} = java::lang::Object::jstring_call($plain, 'length');
                        if ($current->{end} > $current->{begin}) {
                            $spans->add($current);
                        }
                        if ($close) {
                            $stack->remove((((($stack->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
                        } else {
                            $stack->add($current);
                        }
                        $current = $next;
                        $current->{begin} = java::lang::Object::jstring_call($plain, 'length');
                        $i = $end;
                        next;
                    }
                }
            }
            if ($ch ne "\r") {
                $plain->append($ch);
            }
        }
        $current->{end} = java::lang::Object::jstring_call($plain, 'length');
        if ($current->{end} > $current->{begin}) {
            $spans->add($current);
        }
        return java::lang::Object::jstring($plain);
}


sub paint {
    my ($self, $style, $graphics, $layer, $x, $y) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::GDRichText')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::layer::GDGameLayer'))) && __PACKAGE__->can('SUPER::paint');
        my $content = $layer->Text();
        my $signature = 'java::util::Objects'->hash($style->{family}, $style->{align}, $style->{size}, $style->{color}, $style->{wrap}, $style->{shadow}, $style->{shadowColor}, $style->{outline}, $style->{outlineWidth}, $style->{distance}, $style->{direction});
        my $frame = $self->{cache}->get($style);
        if (!defined($frame) || $frame->{signature} != $signature || !(($frame->{source} eq ($content // "\x{110000}")))) {
            $frame = 'org::allbinary::game::init::Frame'->new($style, $content, $signature);
            $self->{cache}->put($style, $frame);
            $layer->setTextGeometry($frame->{width}, $frame->{height});
        }
        my $alpha = List::Util::min(255, List::Util::max(0, java::lang::Object::jd2i($layer->{gdObject}->{opacity})));
        if ($alpha > 0) {
            my $pixels = undef;
            if ($alpha == 255) {
                $pixels = $frame->{pixels};
            } else {
                $pixels = [(0) x (scalar(@{$frame->{pixels}}))];
                for (my $i = 0; $i < scalar(@{$pixels}); $i++) {
                    my $rgba = $frame->{pixels}->[$i];
                    $pixels->[$i] = ((((((((((int(((((((((($rgba) & 4294967295) >> 24)) * $alpha) & 4294967295) ^ 2147483648) - 2147483648)) / 255)) << 24) & 4294967295) ^ 2147483648) - 2147483648)) | ((((($rgba & 0xffffff) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                }
            }
            $graphics->drawRGB($pixels, 0, $frame->{width}, $x, $y, $frame->{width}, $frame->{height}, 1);
        }
        return 1;
}
{
    package org::allbinary::game::init::Span;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{begin} = 0 unless exists $self->{begin};
        $self->{end} = 0 unless exists $self->{end};
        $self->{style} = 0 unless exists $self->{style};
        $self->{size} = 0 unless exists $self->{size};
        $self->{color} = 0 unless exists $self->{color};
        $self->{outline} = 0 unless exists $self->{outline};
        $self->{shadow} = 0 unless exists $self->{shadow};
        $self->{spacing} = 0.0 unless exists $self->{spacing};
        $self->{family} = undef unless exists $self->{family};
    }

    sub new {
        my ($class, @arguments) = @_;
        return _new1($class, @arguments) if scalar(@arguments) == 1;
        return _new1($class, @arguments) if scalar(@arguments) == 1;
        die "No constructor of Span takes " . scalar(@arguments) . " arguments";
    }

    sub _new1 {
        my ($class, @arguments) = @_;
        return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::game::layer::GDRichText'));
        return _new1_2($class, @arguments);
    }
    

    sub _new1_1 {
        my ($class, $base) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{size} = $base->{size};
            $self->{color} = $base->{color};
            $self->{outline} = ($base->{outlineWidth} > 0 ? $base->{outline} : -1);
            $self->{shadow} = ($base->{shadow} ? $base->{shadowColor} : -1);
            $self->{family} = $base->{family};
        return $self;
    }
    

    sub _new1_2 {
        my ($class, $source) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{style} = $source->{style};
            $self->{size} = $source->{size};
            $self->{family} = $source->{family};
            $self->{color} = $source->{color};
            $self->{spacing} = $source->{spacing};
            $self->{outline} = $source->{outline};
            $self->{shadow} = $source->{shadow};
        return $self;
    }
    

    sub color {
        my ($class, $value) = @_;
            for my $switch_value (lc($value)) {
                my $switch_start = 6;
                    $switch_start = 0 if $switch_value eq "red";
                    $switch_start = 1 if $switch_value eq "blue";
                    $switch_start = 2 if $switch_value eq "green";
                    $switch_start = 3 if $switch_value eq "yellow";
                    $switch_start = 4 if $switch_value eq "white";
                    $switch_start = 5 if $switch_value eq "black";
                if ($switch_start <= 0) {
                    return 0xff0000;
                }
                if ($switch_start <= 1) {
                    return 0x0000ff;
                }
                if ($switch_start <= 2) {
                    return 0x008000;
                }
                if ($switch_start <= 3) {
                    return 0xffff00;
                }
                if ($switch_start <= 4) {
                    return 0xffffff;
                }
                if ($switch_start <= 5) {
                    return 0;
                }
                if ($switch_start <= 6) {
                    return ($java::lang::Object::jloaded{'org::allbinary::game::layer::GDRichText'} // java::lang::Object::jload('org::allbinary::game::layer::GDRichText'))->rgb($value);
                }
            }
    }
    

    sub apply {
        my ($self, $tag) = @_;
            my $equal = index($tag, "=");
            my $token = ($equal < 0 ? $tag : (($equal) <= length($tag) && ($equal) >= 0 ? substr($tag, 0, ($equal)) : java::lang::Object::jsubstring($tag, 0, ($equal))));
            my $value = (($equal + 1) >= 0 && ($equal + 1) <= length($tag) ? substr($tag, ($equal + 1)) : java::lang::Object::jsubstring($tag, ($equal + 1)));
            try {
                for my $switch_value ($token) {
                    my $switch_start = 8;
                        $switch_start = 0 if $switch_value eq "b";
                        $switch_start = 1 if $switch_value eq "i";
                        $switch_start = 2 if $switch_value eq "color";
                        $switch_start = 3 if $switch_value eq "outline";
                        $switch_start = 4 if $switch_value eq "shadow";
                        $switch_start = 5 if $switch_value eq "font";
                        $switch_start = 6 if $switch_value eq "size";
                        $switch_start = 7 if $switch_value eq "spacing";
                    if ($switch_start <= 0) {
                        $self->{style} = (((($self->{style} | (($java::awt::Font::BOLD // java::lang::Object::jstatic('java::awt::Font', 'BOLD')))) & 4294967295) ^ 2147483648) - 2147483648);
                        last;
                    }
                    if ($switch_start <= 1) {
                        $self->{style} = (((($self->{style} | (($java::awt::Font::ITALIC // java::lang::Object::jstatic('java::awt::Font', 'ITALIC')))) & 4294967295) ^ 2147483648) - 2147483648);
                        last;
                    }
                    if ($switch_start <= 2) {
                        $self->{color} = 'org::allbinary::game::init::Span'->color($value);
                        last;
                    }
                    if ($switch_start <= 3) {
                        $self->{outline} = 'org::allbinary::game::init::Span'->color($value);
                        last;
                    }
                    if ($switch_start <= 4) {
                        $self->{shadow} = 'org::allbinary::game::init::Span'->color($value);
                        last;
                    }
                    if ($switch_start <= 5) {
                        $self->{family} = ((lc("times") eq lc($value)) ? "Serif" : $value);
                        last;
                    }
                    if ($switch_start <= 6) {
                        $self->{size} = List::Util::min(512, List::Util::max(1, java::lang::Object::jparse_int($value)));
                        last;
                    }
                    if ($switch_start <= 7) {
                        $self->{spacing} = ($value + 0) / List::Util::max(1, $self->{size});
                        last;
                    }
                    if ($switch_start <= 8) {
                        return 0;
                    }
                }
                return 1;
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::IllegalArgumentException')) { my $invalid = $jexception;
                return 0;
                } else { die $jexception; }}
    }
    

    sub attribute {
        my ($self, $text) = @_;
            my $font = 'java::awt::Font'->new($self->{family}, $self->{style}, $self->{size});
            $text->addAttribute(($java::awt::font::TextAttribute::FAMILY // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'FAMILY')), $font->getFamily(), $self->{begin}, $self->{end});
            $text->addAttribute(($java::awt::font::TextAttribute::SIZE // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'SIZE')), $self->{size}, $self->{begin}, $self->{end});
            $text->addAttribute(($java::awt::font::TextAttribute::FOREGROUND // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'FOREGROUND')), 'java::awt::Color'->new($self->{color}), $self->{begin}, $self->{end});
            if ($font->isBold()) {
                $text->addAttribute(($java::awt::font::TextAttribute::WEIGHT // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'WEIGHT')), ($java::awt::font::TextAttribute::WEIGHT_BOLD // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'WEIGHT_BOLD')), $self->{begin}, $self->{end});
            }
            if ($font->isItalic()) {
                $text->addAttribute(($java::awt::font::TextAttribute::POSTURE // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'POSTURE')), ($java::awt::font::TextAttribute::POSTURE_OBLIQUE // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'POSTURE_OBLIQUE')), $self->{begin}, $self->{end});
            }
            if ($self->{spacing} != 0.0) {
                $text->addAttribute(($java::awt::font::TextAttribute::TRACKING // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'TRACKING')), $self->{spacing}, $self->{begin}, $self->{end});
            }
    }
    }

{
    package org::allbinary::game::init::Line;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{layout} = undef unless exists $self->{layout};
        $self->{start} = 0 unless exists $self->{start};
        $self->{baseline} = 0 unless exists $self->{baseline};
    }
    

    sub new {
        my ($class, $layout, $start, $baseline) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{layout} = $layout;
            $self->{start} = $start;
            $self->{baseline} = $baseline;
        return $self;
    }
    }

{
    package org::allbinary::game::init::Frame;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use POSIX ();
    use List::Util ();
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{source} = undef unless exists $self->{source};
        $self->{signature} = 0 unless exists $self->{signature};
        $self->{width} = 0 unless exists $self->{width};
        $self->{height} = 0 unless exists $self->{height};
        $self->{pixels} = undef unless exists $self->{pixels};
    }
    

    sub new {
        my ($class, $style, $source, $signature) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{source} = $source;
            $self->{signature} = $signature;
            my $spans = 'java::util::ArrayList'->new();
            my $plain = 'org::allbinary::game::init::GDSwtRichText'->parse($source, $style, $spans);
            $style->{drawnStyles} = $spans->size();
            my $text = 'java::text::AttributedString'->new(((length($plain) == 0) ? " " : $plain));
            for my $span (@{java::lang::Object::jforeach($spans)}) {
                $span->attribute($text);
            }
            if ((length($plain) == 0)) {
                $text->addAttribute(($java::awt::font::TextAttribute::FONT // java::lang::Object::jstatic('java::awt::font::TextAttribute', 'FONT')), 'java::awt::Font'->new($style->{family}, ($java::awt::Font::PLAIN // java::lang::Object::jstatic('java::awt::Font', 'PLAIN')), $style->{size}));
            }
            my $lines = 'java::util::ArrayList'->new();
            my $measure = 'java::awt::font::LineBreakMeasurer'->new($text->getIterator(), ($org::allbinary::game::init::GDSwtRichText::CONTEXT // java::lang::Object::jstatic('org::allbinary::game::init::GDSwtRichText', 'CONTEXT')));
            my $top = 2;
            my $widest = 1;
            my $widthLimit = ($style->{wrap} > 0 ? List::Util::min($style->{wrap}, 4096) : 4096);
            while ($measure->getPosition() < length($plain) && $top < 4096) {
                my $first = $measure->getPosition();
                if ((($first) >= 0 && ($first) < length($plain) ? substr($plain, $first, 1) : java::lang::Object::jsioobe($first, $plain)) eq "\n") {
                    $measure->setPosition((((($first + 1) & 4294967295) ^ 2147483648) - 2147483648));
                    $top = (((($top + ($style->{size})) & 4294967295) ^ 2147483648) - 2147483648);
                    next;
                }
                my $next = index($plain, "\n", $first);
                my $layout = $measure->nextLayout($widthLimit, ($next < 0 ? length($plain) : $next), 0);
                $top = (((($top + (java::lang::Object::jd2i(POSIX::ceil($layout->getAscent())))) & 4294967295) ^ 2147483648) - 2147483648);
                $lines->add('org::allbinary::game::init::Line'->new($layout, $first, $top));
                $widest = List::Util::max($widest, java::lang::Object::jd2i(POSIX::ceil($layout->getAdvance())));
                $top = (((($top + (java::lang::Object::jd2i(POSIX::ceil($layout->getDescent() + $layout->getLeading())))) & 4294967295) ^ 2147483648) - 2147483648);
                if ($next == $measure->getPosition()) {
                    $measure->setPosition((((($next + 1) & 4294967295) ^ 2147483648) - 2147483648));
                }
            }
            $style->{drawnLines} = $lines->size();
            $self->{width} = List::Util::min(4104, (((((($style->{wrap} > 0 ? $widthLimit : $widest)) + 8) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{height} = List::Util::min(4104, (((($top + 6) & 4294967295) ^ 2147483648) - 2147483648));
            my $image = 'java::awt::image::BufferedImage'->new($self->{width}, $self->{height}, ($java::awt::image::BufferedImage::TYPE_INT_ARGB // java::lang::Object::jstatic('java::awt::image::BufferedImage', 'TYPE_INT_ARGB')));
            my $g = $image->createGraphics();
            try {
                $g->setRenderingHint(($java::awt::RenderingHints::KEY_ANTIALIASING // java::lang::Object::jstatic('java::awt::RenderingHints', 'KEY_ANTIALIASING')), ($java::awt::RenderingHints::VALUE_ANTIALIAS_ON // java::lang::Object::jstatic('java::awt::RenderingHints', 'VALUE_ANTIALIAS_ON')));
                $g->setRenderingHint(($java::awt::RenderingHints::KEY_TEXT_ANTIALIASING // java::lang::Object::jstatic('java::awt::RenderingHints', 'KEY_TEXT_ANTIALIASING')), ($java::awt::RenderingHints::VALUE_TEXT_ANTIALIAS_ON // java::lang::Object::jstatic('java::awt::RenderingHints', 'VALUE_TEXT_ANTIALIAS_ON')));
                for my $line (@{java::lang::Object::jforeach($lines)}) {
                    my $layout = $line->{layout};
                    my $spare = (((($self->{width} - 8) & 4294967295) ^ 2147483648) - 2147483648) - $layout->getAdvance();
                    my $x = 2.0 + ((("center" eq ($style->{align} // "\x{110000}")) ? $spare / 2.0 : (("right" eq ($style->{align} // "\x{110000}")) ? $spare : 0)));
                    my $position = 'java::awt::geom::AffineTransform'->getTranslateInstance($x, $line->{baseline});
                    for my $span (@{java::lang::Object::jforeach($spans)}) {
                        if ($span->{shadow} < 0 && $span->{outline} < 0) {
                            next;
                        }
                        my $start = List::Util::max(0, (((($span->{begin} - $line->{start}) & 4294967295) ^ 2147483648) - 2147483648));
                        my $end = List::Util::min($layout->getCharacterCount(), (((($span->{end} - $line->{start}) & 4294967295) ^ 2147483648) - 2147483648));
                        if ($start >= $end) {
                            next;
                        }
                        my $glyphs = $layout->getOutline($position);
                        my $selection = $position->createTransformedShape($layout->getLogicalHighlightShape($start, $end));
                        $g->setClip($selection);
                        if ($span->{shadow} >= 0) {
                            my $distance = ($style->{markup} ? 2 : $style->{distance});
                            my $angle = ($style->{markup} ? 3.141592653589793 / 4 : (($style->{direction}) * 3.14159265358979 / 180));
                            my $shadow = 'java::awt::geom::AffineTransform'->getTranslateInstance($distance * cos($angle), $distance * sin($angle));
                            $g->setColor('java::awt::Color'->new($span->{shadow}));
                            $g->fill($shadow->createTransformedShape($glyphs));
                        }
                        if ($span->{outline} >= 0) {
                            $g->setColor('java::awt::Color'->new($span->{outline}));
                            $g->setStroke('java::awt::BasicStroke'->new(List::Util::max(1, $style->{outlineWidth}) * 2));
                            $g->draw($glyphs);
                        }
                        $g->setClip(undef);
                    }
                    $layout->draw($g, $x, $line->{baseline});
                }
            } catch ($exception) { die $exception; } finally {
                $g->dispose();
            }
            $self->{pixels} = ($image->getRaster()->getDataBuffer())->getData();
        return $self;
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::lang::StringBuilder ();
# use java::awt::BasicStroke ();
# use java::awt::Color ();
# use java::awt::Font ();
# use java::awt::Graphics2D ();
# use java::awt::RenderingHints ();
# use java::awt::Shape ();
# use java::awt::font::FontRenderContext ();
# use java::awt::font::LineBreakMeasurer ();
# use java::awt::font::TextAttribute ();
# use java::awt::font::TextLayout ();
# use java::awt::geom::AffineTransform ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::DataBufferInt ();
# use java::text::AttributedString ();
use java::util::ArrayList ();
# use java::util::Locale ();
# use java::util::Objects ();
use java::util::WeakHashMap ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::layer::GDGameLayer ();
# lazy: use org::allbinary::game::layer::GDRichText ();

1;

