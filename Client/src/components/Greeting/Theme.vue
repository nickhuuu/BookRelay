<template>
  <v-container>
    <v-form class="theme-form">
      <v-container>
        <h2 class="form-title">主题设置</h2>
        
        <div class="theme-option-container">
          <div class="theme-info">
            <p class="current-theme">当前主题: {{ theme.global.current.value.dark ? '暗色' : '亮色' }}</p>
            <p class="theme-description">选择适合您阅读习惯的视觉风格</p>
          </div>
          
          <div class="theme-cards">
            <v-card
              class="theme-card"
              :class="{ 'selected-card': !isDarkTheme }"
              @click="selectTheme(false)"
              elevation="4"
              rounded="lg"
            >
              <div class="card-content light-theme">
                <div class="theme-preview">
                  <v-icon icon="mdi-book-open-page-variant" size="x-large" class="theme-icon"></v-icon>
                  <div class="theme-lines">
                    <div class="line-short"></div>
                    <div class="line-long"></div>
                    <div class="line-medium"></div>
                  </div>
                </div>
                <div class="theme-label">
                  <v-icon icon="mdi-weather-sunny" class="light-icon"></v-icon>
                  <span>明亮</span>
                </div>
              </div>
            </v-card>
            
            <v-card
              class="theme-card"
              :class="{ 'selected-card': isDarkTheme }"
              @click="selectTheme(true)"
              elevation="4"
              rounded="lg"
            >
              <div class="card-content dark-theme">
                <div class="theme-preview">
                  <v-icon icon="mdi-book-open-page-variant" size="x-large" class="theme-icon"></v-icon>
                  <div class="theme-lines">
                    <div class="line-short"></div>
                    <div class="line-long"></div>
                    <div class="line-medium"></div>
                  </div>
                </div>
                <div class="theme-label">
                  <v-icon icon="mdi-weather-night" class="dark-icon"></v-icon>
                  <span>夜间</span>
                </div>
              </div>
            </v-card>
          </div>

          <div class="sync-button-container">
            <v-btn
              variant="outlined"
              color="cyan-accent-2"
              class="sync-button"
              prepend-icon="mdi-sync"
              @click="syncWithSystem"
            >
              同步系统主题
            </v-btn>
            <p class="sync-description">根据您的系统设置自动切换主题</p>
          </div>
        </div>
      </v-container>
    </v-form>
    
    <v-snackbar
      v-model="snackbar"
      :timeout="3000"
      color="success"
      rounded="pill"
    >
      {{ snackbarText }}
    </v-snackbar>
  </v-container>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useTheme } from 'vuetify'

const theme = useTheme()
const isDarkTheme = ref(false)
const snackbar = ref(false)
const snackbarText = ref('')

onMounted(() => {
  isDarkTheme.value = theme.global.current.value.dark
})

function selectTheme(dark: boolean) {
  isDarkTheme.value = dark
  theme.global.name.value = dark ? 'dark' : 'light'
  snackbarText.value = `已切换至${dark ? '暗色' : '亮色'}主题`
  snackbar.value = true
}

function syncWithSystem() {
  const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches
  isDarkTheme.value = prefersDark
  theme.global.name.value = prefersDark ? 'dark' : 'light'
  
  // 添加系统主题变化的监听器
  const mediaQuery = window.matchMedia('(prefers-color-scheme: dark)')
  const handleThemeChange = (e: MediaQueryListEvent) => {
    isDarkTheme.value = e.matches
    theme.global.name.value = e.matches ? 'dark' : 'light'
  }
  
  // 先移除可能已存在的监听器，再添加新的
  try {
    mediaQuery.removeEventListener('change', handleThemeChange as EventListener)
  } catch (e) {
    // 忽略错误，可能是首次添加
  }
  
  mediaQuery.addEventListener('change', handleThemeChange as EventListener)
  
  snackbarText.value = '已同步系统主题设置'
  snackbar.value = true
}
</script>

<style scoped>
.form-title {
  font-size: 1.8rem;
  color: #fff;
  text-align: center;
  margin-bottom: 1.5rem;
  font-weight: 600;
  letter-spacing: 1px;
  text-shadow: 0 0 10px rgba(0, 201, 255, 0.7),
               0 0 20px rgba(0, 201, 255, 0.4);
}

.theme-form {
  width: 100%;
  padding: 0.5rem;
}

.theme-option-container {
  background: rgba(0, 0, 0, 0.2);
  border-radius: 12px;
  padding: 1.5rem;
  border: 1px solid rgba(0, 201, 255, 0.3);
  box-shadow: 0 0 10px rgba(0, 201, 255, 0.2);
}

.theme-info {
  margin-bottom: 1.5rem;
  text-align: center;
}

.current-theme {
  font-size: 1.2rem;
  color: #00ffaa;
  margin-bottom: 0.5rem;
  text-shadow: 0 0 10px rgba(0, 255, 170, 0.5);
}

.theme-description {
  color: rgba(255, 255, 255, 0.7);
  font-size: 0.9rem;
}

.theme-cards {
  display: flex;
  justify-content: space-between;
  gap: 1rem;
  margin-bottom: 1.5rem;
}

.theme-card {
  flex: 1;
  cursor: pointer;
  transition: all 0.3s ease;
  overflow: hidden;
  border: 2px solid transparent;
}

.theme-card:hover {
  transform: translateY(-5px);
}

.selected-card {
  border: 2px solid #00ffaa;
  box-shadow: 0 0 15px rgba(0, 255, 170, 0.5) !important;
}

.card-content {
  padding: 1.5rem;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1rem;
  height: 100%;
}

.light-theme {
  background: linear-gradient(135deg, #f5f7fa, #e4e8f0);
  color: #333;
}

.dark-theme {
  background: linear-gradient(135deg, #1a1f35, #111827);
  color: #eee;
}

.theme-preview {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.5rem;
  width: 100%;
}

.theme-icon {
  color: inherit;
  margin-bottom: 0.5rem;
}

.theme-lines {
  width: 100%;
  display: flex;
  flex-direction: column;
  gap: 0.3rem;
}

.line-short, .line-medium, .line-long {
  height: 2px;
  border-radius: 1px;
}

.light-theme .line-short, 
.light-theme .line-medium, 
.light-theme .line-long {
  background-color: rgba(0, 0, 0, 0.2);
}

.dark-theme .line-short, 
.dark-theme .line-medium, 
.dark-theme .line-long {
  background-color: rgba(255, 255, 255, 0.2);
}

.line-short {
  width: 30%;
  align-self: flex-start;
}

.line-medium {
  width: 60%;
  align-self: center;
}

.line-long {
  width: 80%;
  align-self: flex-end;
}

.theme-label {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-weight: 500;
  margin-top: auto;
}

.light-icon {
  color: #ffca28;
}

.dark-icon {
  color: #7e57c2;
}

.sync-button-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-top: 1rem;
}

.sync-button {
  min-width: 200px;
  border: 1px solid rgba(0, 201, 255, 0.5);
  transition: all 0.3s ease;
}

.sync-button:hover {
  background: rgba(0, 201, 255, 0.1);
  box-shadow: 0 0 15px rgba(0, 201, 255, 0.3);
  transform: translateY(-2px);
}

.sync-description {
  color: rgba(255, 255, 255, 0.6);
  font-size: 0.8rem;
  margin-top: 0.5rem;
  text-align: center;
}
</style>