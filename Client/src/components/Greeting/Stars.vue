<template>
  <div class="stars-container" v-if="isDarkTheme">
    <div class="stars stars-1"></div>
    <div class="stars stars-2"></div>
    <div class="stars stars-3"></div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue';
import { useTheme } from 'vuetify';

const theme = useTheme();
const isDarkTheme = ref(theme.global.current.value.dark);

// 监听主题变化
watch(
  () => theme.global.name.value,
  () => {
    isDarkTheme.value = theme.global.current.value.dark;
  }
);
</script>

<style scoped>
.stars-container {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  z-index: 0;
  overflow: hidden;
  pointer-events: none;
}

.stars {
  position: absolute;
  width: 100%;
  height: 100%;
  background: transparent;
}

.stars-1 {
  background-image: 
    radial-gradient(1px 1px at 25% 5%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 50% 15%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 75% 25%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 10% 35%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 30% 45%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 60% 55%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 85% 65%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 15% 75%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 40% 85%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 70% 95%, white, rgba(255, 255, 255, 0));
  animation: twinkle 8s ease-in-out infinite alternate;
}

.stars-2 {
  background-image: 
    radial-gradient(1px 1px at 10% 10%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 35% 20%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 65% 30%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 20% 40%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 45% 50%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 75% 60%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 5% 70%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 30% 80%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 55% 90%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 85% 5%, white, rgba(255, 255, 255, 0));
  animation: twinkle 10s ease-in-out infinite alternate;
}

.stars-3 {
  background-image: 
    radial-gradient(1px 1px at 15% 15%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 40% 25%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 70% 35%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 25% 45%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 50% 55%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 80% 65%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 10% 75%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1.5px 1.5px at 35% 85%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 60% 95%, white, rgba(255, 255, 255, 0)),
    radial-gradient(1px 1px at 90% 10%, white, rgba(255, 255, 255, 0));
  animation: twinkle 12s ease-in-out infinite alternate;
}

@keyframes twinkle {
  0% {
    opacity: 0.3;
  }
  50% {
    opacity: 0.8;
  }
  100% {
    opacity: 0.3;
  }
}
</style> 