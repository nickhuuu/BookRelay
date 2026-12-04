<template>
  <div class="celestial-container">
    <div 
      class="celestial-object" 
      :class="{ 
        'sun': !isDarkTheme, 
        'moon': isDarkTheme,
        'rising': isRising,
        'setting': isSetting,
        'hidden': isHidden
      }"
    >
      <div v-if="!isDarkTheme" class="sun-rays"></div>
      <div v-if="isDarkTheme" class="moon-craters">
        <div class="crater crater-1"></div>
        <div class="crater crater-2"></div>
        <div class="crater crater-3"></div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch, onBeforeUnmount } from 'vue';
import { useTheme } from 'vuetify';

const theme = useTheme();
const isDarkTheme = ref(theme.global.current.value.dark);
const isRising = ref(false);
const isSetting = ref(false);
const isHidden = ref(false);

// 根据当前时间确定太阳/月亮的状态
function updateCelestialState() {
  const now = new Date();
  const hours = now.getHours();
  
  // 决定是否显示
  if (isDarkTheme.value) {
    // 月亮在晚上显示 (18:00-06:00)
    isHidden.value = hours > 6 && hours < 18;
    
    // 月亮升起 (18:00-19:00)
    isRising.value = hours >= 18 && hours < 19;
    
    // 月亮落下 (05:00-06:00)
    isSetting.value = hours >= 5 && hours < 6;
  } else {
    // 太阳在白天显示 (06:00-18:00)
    isHidden.value = hours < 6 || hours >= 18;
    
    // 太阳升起 (06:00-07:00)
    isRising.value = hours >= 6 && hours < 7;
    
    // 太阳落下 (17:00-18:00)
    isSetting.value = hours >= 17 && hours < 18;
  }
}

// 主题变化时更新状态
watch(
  () => theme.global.name.value,
  () => {
    isDarkTheme.value = theme.global.current.value.dark;
    updateCelestialState();
  }
);

// 定时更新状态
let intervalId: number;

onMounted(() => {
  updateCelestialState();
  
  // 每分钟更新一次状态
  intervalId = window.setInterval(() => {
    updateCelestialState();
  }, 60000);
});

onBeforeUnmount(() => {
  clearInterval(intervalId);
});
</script>

<style scoped>
.celestial-container {
  position: absolute;
  top: 0;
  right: 5%;
  width: 100px;
  height: 100vh;
  pointer-events: none;
  z-index: 1;
  overflow: hidden;
}

.celestial-object {
  position: absolute;
  width: 80px;
  height: 80px;
  border-radius: 50%;
  transition: all 1.5s cubic-bezier(0.33, 1, 0.68, 1);
}

.sun {
  background: radial-gradient(circle, #fff5c3 20%, #ffd452 40%, #ffb700 60%);
  box-shadow: 0 0 60px #ffb700, 0 0 100px rgba(255, 183, 0, 0.4);
}

.moon {
  background: radial-gradient(circle, #f5f5f5 20%, #e0e0e0 60%, #bdbdbd 100%);
  box-shadow: 0 0 40px rgba(255, 255, 255, 0.6), 0 0 80px rgba(255, 255, 255, 0.3);
}

.sun-rays {
  position: absolute;
  top: -20px;
  left: -20px;
  right: -20px;
  bottom: -20px;
  background: transparent;
  border-radius: 50%;
  animation: rotate 20s linear infinite;
}

.sun-rays::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: repeating-conic-gradient(
    transparent 0deg,
    rgba(255, 183, 0, 0.2) 5deg,
    transparent 10deg,
    transparent 30deg
  );
  border-radius: 50%;
}

.moon-craters {
  position: absolute;
  width: 100%;
  height: 100%;
  border-radius: 50%;
}

.crater {
  position: absolute;
  background: rgba(150, 150, 150, 0.3);
  border-radius: 50%;
}

.crater-1 {
  width: 20px;
  height: 20px;
  top: 15px;
  left: 25px;
}

.crater-2 {
  width: 15px;
  height: 15px;
  top: 45px;
  left: 15px;
}

.crater-3 {
  width: 25px;
  height: 25px;
  top: 30px;
  left: 50px;
}

/* 位置状态 */
.celestial-object.rising {
  animation: rise 3s ease-out forwards;
}

.celestial-object.setting {
  animation: set 3s ease-in forwards;
}

.celestial-object.hidden {
  opacity: 0;
  transform: translateY(100vh);
}

/* 不同状态的动画 */
@keyframes rise {
  from {
    transform: translateY(100vh);
    opacity: 0.3;
  }
  to {
    transform: translateY(15vh);
    opacity: 1;
  }
}

@keyframes set {
  from {
    transform: translateY(15vh);
    opacity: 1;
  }
  to {
    transform: translateY(100vh);
    opacity: 0.3;
  }
}

@keyframes rotate {
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
}
</style> 