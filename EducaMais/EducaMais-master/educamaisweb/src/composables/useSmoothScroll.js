import Lenis from '@studio-freight/lenis';
import { onMounted, onUnmounted } from 'vue';

export function useSmoothScroll() {
  let lenis;

  onMounted(() => {
    lenis = new Lenis();

    function raf(time) {
      lenis.raf(time);
      requestAnimationFrame(raf);
    }

    requestAnimationFrame(raf);
  });

  onUnmounted(() => {
    if (lenis) {
      lenis.destroy();
    }
  });
}