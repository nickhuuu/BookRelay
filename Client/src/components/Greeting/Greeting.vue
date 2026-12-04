<template>
  <!-- 动态背景 -->
  <div class="auth-container" ref="vantaRef">
    <!-- 星星背景 (仅在暗色主题显示) -->
    <Stars />
    
    <!-- 太阳/月亮 -->
    <CelestialObject />
    
    <div class="library-title">
      <h1>浙江工业大学图书馆借阅系统</h1>
      <div class="neon-line"></div>
    </div>
    
    <!-- 登录/注册卡片 -->
    <v-sheet class="auth-card" elevation="10" rounded="xl">
      <v-container>
        <v-row>
          <v-tabs v-model="currComponent" class="auth-tabs" align-tabs="center">
            <v-tab :value="Login" class="tab-item">登录</v-tab>
            <v-tab :value="Register" class="tab-item">注册</v-tab>
            <v-tab :value="Theme" class="tab-item">主题</v-tab>
          </v-tabs>
          <component :is="currComponent"></component>
        </v-row>
      </v-container>
    </v-sheet>
  </div>
</template>

<script setup lang="ts">
import {onMounted, onBeforeUnmount, ref, shallowRef, watch, defineAsyncComponent} from 'vue';
import {useTheme} from 'vuetify';
import * as THREE from 'three';
import HALO from "vanta/dist/vanta.halo.min";

// 使用异步组件导入解决默认导出问题
const Login = defineAsyncComponent(() => import('./Login.vue'));
const Register = defineAsyncComponent(() => import('./Register.vue'));
const Theme = defineAsyncComponent(() => import('./Theme.vue'));
const CelestialObject = defineAsyncComponent(() => import('./CelestialObject.vue'));
const Stars = defineAsyncComponent(() => import('./Stars.vue'));

// Directly import Color function without using @/ path alias
import { getSkyColor } from "../../plugins/util/color";

const skyColor = getSkyColor();
const theme = useTheme();

const vantaRef = ref(null)
let vantaEffect: any = null

const currComponent = shallowRef<any>()
currComponent.value = Login

let backgroundColor = ref(0);
let foregroundColor = ref(0);
let highlightColor = ref(0);

function updateBackgroundColors() {
  const preferDark = theme.global.current.value.dark;
  if (preferDark) {
    // 暗色主题：深蓝色背景，蓝紫色前景
    backgroundColor.value = 0x050a20;
    foregroundColor.value = 0x4b5bab;
    highlightColor.value = 0x8a92d9;
  } else {
    // 亮色主题：浅蓝色背景，蓝绿色前景
    backgroundColor.value = 0xd6e4f0;
    foregroundColor.value = 0x5a8db8;
    highlightColor.value = 0x83c9f4;
  }
  
  // 如果动画已经初始化，更新颜色
  if (vantaEffect) {
    vantaEffect.setOptions({
      baseColor: backgroundColor.value,
      backgroundColor: backgroundColor.value,
      xOffset: preferDark ? 0.2 : 0.0,
      yOffset: preferDark ? 0.1 : 0.0,
      size: preferDark ? 1.5 : 1.0,
      amplitudeFactor: preferDark ? 1.2 : 0.8
    });
  }
}

onMounted(() => {
  updateBackgroundColors();
  
  // 使用HALO效果，更优雅、高级的3D效果
  vantaEffect = HALO({
    el: vantaRef.value,
    THREE: THREE,
    mouseControls: true,
    touchControls: true,
    gyroControls: false,
    minHeight: 200.00,
    minWidth: 200.00,
    baseColor: backgroundColor.value,
    backgroundColor: backgroundColor.value,
    amplitudeFactor: theme.global.current.value.dark ? 1.2 : 0.8,
    xOffset: theme.global.current.value.dark ? 0.2 : 0.0,
    yOffset: theme.global.current.value.dark ? 0.1 : 0.0,
    size: theme.global.current.value.dark ? 1.5 : 1.0,
    speed: 0.5
  })
})

// 监听主题变化，更新背景颜色
watch(
  () => theme.global.name.value,
  () => {
    updateBackgroundColors();
  }
)

onBeforeUnmount(() => {
  if (vantaEffect) {
    vantaEffect.destroy()
  }
})

</script>

<style scoped>
.auth-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 100vh;
  width: 100%;
  position: relative;
  overflow: hidden;
}

.library-title {
  margin-bottom: 2rem;
  text-align: center;
  animation: glow 2s ease-in-out infinite alternate;
  position: relative;
  z-index: 2;
}

.library-title h1 {
  font-size: 2.5rem;
  font-weight: 700;
  color: #fff;
  text-shadow: 0 0 10px rgba(0, 200, 255, 0.7),
               0 0 20px rgba(0, 200, 255, 0.5),
               0 0 30px rgba(0, 200, 255, 0.3);
  margin-bottom: 0.5rem;
}

.neon-line {
  height: 3px;
  background: linear-gradient(90deg, transparent, #00c9ff, #00ffaa, #00c9ff, transparent);
  width: 100%;
  margin: 0 auto;
}

.auth-card {
  width: 450px;
  background: rgba(16, 18, 27, 0.8) !important;
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.1);
  box-shadow: 0 0 15px rgba(0, 201, 255, 0.3) !important;
  z-index: 2;
}

.auth-tabs {
  width: 100%;
  margin-bottom: 20px;
}

.tab-item {
  color: #fff;
  letter-spacing: 1px;
  font-weight: 500;
}

/* 荧光呼吸动画 */
@keyframes glow {
  from {
    filter: drop-shadow(0 0 2px rgba(0, 201, 255, 0.7));
  }
  to {
    filter: drop-shadow(0 0 8px rgba(0, 255, 170, 0.9));
  }
}

:deep(.v-tab--selected) {
  color: #00ffaa !important;
  text-shadow: 0 0 10px rgba(0, 255, 170, 0.5);
}

:deep(.v-tab) {
  transition: all 0.3s ease;
}

:deep(.v-tab:hover) {
  text-shadow: 0 0 10px rgba(0, 201, 255, 0.7);
}
</style>
