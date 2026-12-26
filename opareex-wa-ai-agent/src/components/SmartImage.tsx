interface SmartImageProps {
  src: string;
  avifSrc?: string;
  webpSrc?: string;
  alt: string;
  className?: string;
  width?: number;
  height?: number;
}

/**
 * High-performance media component:
 * - Prefers AVIF -> WebP -> fallback
 * - Always sets loading="lazy" and decoding="async" for 120fps scrolling
 */
export function SmartImage({
  src,
  avifSrc,
  webpSrc,
  alt,
  className = '',
  width,
  height,
}: SmartImageProps) {
  return (
    <picture>
      {avifSrc && <source srcSet={avifSrc} type="image/avif" />}
      {webpSrc && <source srcSet={webpSrc} type="image/webp" />}
      <img
        src={src}
        alt={alt}
        width={width}
        height={height}
        loading="lazy"
        decoding="async"
        className={className}
      />
    </picture>
  );
}
