<template>
  <div class="admin-dashboard">
    <!-- 页面标题区域 -->
    <div class="dashboard-header">
      <h1 class="page-title">
        <v-icon icon="mdi-library" class="header-icon" size="large"></v-icon>
        图书馆管理中心
      </h1>
      <p class="welcome-text">欢迎回来，今天是 {{ formattedDate }}</p>
    </div>

    <!-- 概览卡片区域 -->
    <div class="dashboard-overview">
      <v-row>
        <v-col cols="12" md="3">
          <v-card class="stat-card" elevation="2" rounded="lg">
            <div class="stat-icon-wrapper deep-purple">
              <v-icon icon="mdi-book-multiple" size="36"></v-icon>
            </div>
            <div class="stat-content">
              <h3 class="stat-title">借阅记录总数</h3>
              <div class="stat-value">{{ totalHistoryBorrowedBooks }}</div>
              <p class="stat-subtitle">历史借阅总量</p>
            </div>
          </v-card>
        </v-col>
        
        <v-col cols="12" md="3">
          <v-card class="stat-card" elevation="2" rounded="lg">
            <div class="stat-icon-wrapper indigo">
              <v-icon icon="mdi-book-open-variant" size="36"></v-icon>
            </div>
            <div class="stat-content">
              <h3 class="stat-title">当前借阅量</h3>
              <div class="stat-value">{{ totalCurrentBorrowedBooks }}</div>
              <p class="stat-subtitle">活跃借阅记录</p>
            </div>
          </v-card>
        </v-col>
        
        <v-col cols="12" md="3">
          <v-card class="stat-card" elevation="2" rounded="lg">
            <div class="stat-icon-wrapper teal">
              <v-icon icon="mdi-account-group" size="36"></v-icon>
            </div>
            <div class="stat-content">
              <h3 class="stat-title">用户总数</h3>
              <div class="stat-value">{{ totalUsers }}</div>
              <p class="stat-subtitle">注册读者数量</p>
            </div>
          </v-card>
        </v-col>
        
        <v-col cols="12" md="3">
          <v-card class="stat-card" elevation="2" rounded="lg">
            <div class="stat-icon-wrapper amber">
              <v-icon icon="mdi-clock-time-four" size="36"></v-icon>
            </div>
            <div class="stat-content">
              <h3 class="stat-title">平均借阅天数</h3>
              <div class="stat-value">{{ averageBorrowDuration }}</div>
              <p class="stat-subtitle">天/每次借阅</p>
            </div>
          </v-card>
        </v-col>
      </v-row>
    </div>

    <!-- 快捷操作区域 -->
    <div class="quick-actions-section">
      <h2 class="section-title">
        <v-icon icon="mdi-lightning-bolt" class="section-icon"></v-icon>
        快捷操作
      </h2>
      
      <v-row class="quick-actions-grid">
        <v-col cols="6" sm="4" md="3" lg="2">
          <v-hover v-slot="{ isHovering, props }">
            <v-card
              v-bind="props"
              class="action-card"
              :class="{ 'action-card-hover': isHovering }"
              @click="changeView('AdminBooks')"
              height="130"
            >
              <div class="action-card-content">
                <v-icon icon="mdi-bookshelf" size="36" color="primary" class="action-icon"></v-icon>
                <div class="action-title">图书管理</div>
              </div>
            </v-card>
          </v-hover>
        </v-col>
        
        <v-col cols="6" sm="4" md="3" lg="2">
          <v-hover v-slot="{ isHovering, props }">
            <v-card
              v-bind="props"
              class="action-card"
              :class="{ 'action-card-hover': isHovering }"
              @click="changeView('AdminCurrentBorrow')"
              height="130"
            >
              <div class="action-card-content">
                <v-icon icon="mdi-book-open-page-variant" size="36" color="indigo" class="action-icon"></v-icon>
                <div class="action-title">当前借阅</div>
              </div>
            </v-card>
          </v-hover>
        </v-col>
        
        <v-col cols="6" sm="4" md="3" lg="2">
          <v-hover v-slot="{ isHovering, props }">
            <v-card
              v-bind="props"
              class="action-card"
              :class="{ 'action-card-hover': isHovering }"
              @click="changeView('AdminUsers')"
              height="130"
            >
              <div class="action-card-content">
                <v-icon icon="mdi-account-group" size="36" color="teal" class="action-icon"></v-icon>
                <div class="action-title">用户管理</div>
              </div>
            </v-card>
          </v-hover>
        </v-col>
        
        <v-col cols="6" sm="4" md="3" lg="2">
          <v-hover v-slot="{ isHovering, props }">
            <v-card
              v-bind="props"
              class="action-card"
              :class="{ 'action-card-hover': isHovering }"
              @click="changeView('AdminRecommend')"
              height="130"
            >
              <div class="action-card-content">
                <v-badge :content="unhandledRecommends" :value="unhandledRecommends" color="error" offset-x="15" offset-y="15">
                  <v-icon icon="mdi-book-plus" size="36" color="deep-orange" class="action-icon"></v-icon>
                </v-badge>
                <div class="action-title">芸悦读处理</div>
              </div>
            </v-card>
          </v-hover>
        </v-col>
        
        <v-col cols="6" sm="4" md="3" lg="2">
          <v-hover v-slot="{ isHovering, props }">
            <v-card
              v-bind="props"
              class="action-card"
              :class="{ 'action-card-hover': isHovering }"
              @click="changeView('AdminBorrowHistory')"
              height="130"
            >
              <div class="action-card-content">
                <v-icon icon="mdi-history" size="36" color="blue-grey" class="action-icon"></v-icon>
                <div class="action-title">借阅历史</div>
              </div>
            </v-card>
          </v-hover>
        </v-col>
        
        <v-col cols="6" sm="4" md="3" lg="2">
          <v-hover v-slot="{ isHovering, props }">
            <v-card
              v-bind="props"
              class="action-card"
              :class="{ 'action-card-hover': isHovering }"
              @click="changeView('AdminSystemSettings')"
              height="130"
            >
              <div class="action-card-content">
                <v-icon icon="mdi-cog" size="36" color="grey-darken-1" class="action-icon"></v-icon>
                <div class="action-title">系统设置</div>
              </div>
            </v-card>
          </v-hover>
        </v-col>
      </v-row>
    </div>

    <!-- 统计图表区域 -->
    <div class="dashboard-charts">
      <v-row>
        <v-col cols="12" md="6">
          <v-card class="chart-card" elevation="2" rounded="lg">
            <div class="chart-header">
              <h3 class="chart-title">
                <v-icon icon="mdi-chart-pie" class="chart-icon"></v-icon>
                图书借阅分类统计
              </h3>
            </div>
            <v-divider></v-divider>
            <div class="chart-body">
              <v-scale-transition>
                <div v-if="isPieEmpty" class="empty-chart-message">
                  <v-icon icon="mdi-book-off" size="36" color="grey-lighten-1"></v-icon>
                  <p>暂无借阅记录</p>
                </div>
                <div v-else class="chart-container">
                  <Pie :data="borrowByClassfication" :options="pieOptions" />
                </div>
              </v-scale-transition>
            </div>
          </v-card>
        </v-col>
        
        <v-col cols="12" md="6">
          <v-card class="chart-card" elevation="2" rounded="lg">
            <div class="chart-header">
              <h3 class="chart-title">
                <v-icon icon="mdi-chart-bar" class="chart-icon"></v-icon>
                近12个月借阅趋势
              </h3>
            </div>
            <v-divider></v-divider>
            <div class="chart-body">
              <v-scale-transition>
                <div v-if="isBarEmpty" class="empty-chart-message">
                  <v-icon icon="mdi-chart-timeline-variant" size="36" color="grey-lighten-1"></v-icon>
                  <p>暂无借阅记录</p>
                </div>
                <div v-else class="chart-container">
                  <Bar :data="monthlyBorrow" :options="barOptions" />
                </div>
              </v-scale-transition>
            </div>
          </v-card>
        </v-col>
      </v-row>
    </div>
    
    <!-- 通知及错误提示 -->
    <v-fade-transition>
      <v-alert 
        v-if="isErrorHappened" 
        class="error-alert" 
        type="error"
        variant="tonal"
        closable
        border="start"
        elevation="2"
        rounded="lg"
      >
        <div class="d-flex align-center mb-2">
          <v-icon icon="mdi-alert-circle" color="error" class="mr-2"></v-icon>
          <span class="text-subtitle-1 font-weight-medium">加载统计数据失败</span>
        </div>
        <div class="text-body-2 mb-3">{{ requestError }}</div>
        <div class="d-flex justify-end">
          <v-btn variant="text" color="primary" @click="isErrorHappened = false">关闭</v-btn>
          <v-btn variant="elevated" color="error" class="ml-2" @click="request">
            <v-icon icon="mdi-refresh" class="mr-1"></v-icon>
            重新加载
          </v-btn>
        </div>
      </v-alert>
    </v-fade-transition>

    <v-snackbar v-model="snackbar" timeout="5000" rounded="pill" :color="skyColor">
      <div class="d-flex align-center">
        <v-icon icon="mdi-information" class="mr-2"></v-icon>
        {{ prompt }}
      </div>
    </v-snackbar>

    <v-overlay v-model="loading" class="align-center justify-center">
      <v-progress-circular indeterminate size="64"></v-progress-circular>
    </v-overlay>
  </div>
</template>
  
<script setup lang="ts">
import axiosInstance from '../../plugins/util/axiosInstance'
import { ref, onMounted, computed } from 'vue';
import { useTheme } from 'vuetify';
import {
  Chart as ChartJS,
  ArcElement,
  Tooltip,
  Legend,
  ChartData,
  ChartOptions,
  BarElement,
  CategoryScale,
  LinearScale,
} from 'chart.js'
import { Pie, Bar } from 'vue-chartjs'
import { getSkyColor, getRandomColorList } from '../../plugins/util/color';
import '../../style.css';

ChartJS.register(ArcElement, Tooltip, Legend, BarElement, CategoryScale, LinearScale)

const skyColor = getSkyColor();
const requestError = ref();
const isErrorHappened = ref(false);
const snackbar = ref(false);
const prompt = ref('');
const loading = ref(false);

const totalHistoryBorrowedBooks = ref(0);
const totalCurrentBorrowedBooks = ref(0);
const totalUsers = ref(0);
const monthlyBorrowdBooks = ref([]);
const borrowedBooksByClassification = ref({});
const averageBorrowDuration = ref('');
const unhandledRecommends = ref(0);
const isPieEmpty = ref(false);
const isBarEmpty = ref(false);

const theme = useTheme();

// 格式化当前日期
const formattedDate = computed(() => {
  const now = new Date();
  return now.toLocaleDateString('zh-CN', { 
    year: 'numeric', 
    month: 'long', 
    day: 'numeric',
    weekday: 'long'
  });
});

// 用于处理快捷操作卡片的导航
function changeView(view: string) {
  // 通过选择器找到对应的列表项并模拟点击
  document.querySelector(`v-list-item[value="${view.toLowerCase()}"]`)?.dispatchEvent(
    new Event('click', { bubbles: true })
  );
}

// 快捷跳转到推荐页面
function navigateToRecommend() {
  changeView('AdminRecommend');
}

const borrowByClassfication = ref<ChartData<'pie'>>({
  labels: [],
  datasets: [
    {
      backgroundColor: [],
      data: [],
    },
  ],
});

const monthlyBorrow = ref<ChartData<'bar'>>({
  labels: [],
  datasets: [
    {
      backgroundColor: [],
      data: [],
      label: '借阅数量'
    },
  ],
});

const pieOptions: ChartOptions<'pie'> = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: {
    title: {
      display: false
    },
    legend: {
      position: 'right',
      labels: {
        boxWidth: 15,
        padding: 15,
        font: {
          family: "'Source Sans Pro', 'Helvetica', 'Arial', sans-serif",
          size: 12
        }
      }
    },
    tooltip: {
      padding: 10,
      backgroundColor: 'rgba(0, 0, 0, 0.7)',
      titleFont: {
        size: 14
      },
      bodyFont: {
        size: 13
      }
    }
  },
  animation: {
    animateScale: true,
    animateRotate: true
  }
};

const barOptions: ChartOptions<'bar'> = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: {
    title: {
      display: false
    },
    legend: {
      display: false
    },
    tooltip: {
      padding: 10,
      backgroundColor: 'rgba(0, 0, 0, 0.7)',
      titleFont: {
        size: 14
      },
      bodyFont: {
        size: 13
      }
    }
  },
  scales: {
    y: {
      beginAtZero: true,
      ticks: {
        precision: 0
      }
    }
  },
  animation: {
    delay: (context) => context.dataIndex * 100
  }
};

onMounted(() => {
  request();
})

async function request() {
  loading.value = true;
  const url = '/admin/statistics';
  
  try {
    const result = await axiosInstance.get(url);
    loading.value = false;
    const data = result.data.data;
    
    // 设置默认值，防止数据不存在时的错误
    totalHistoryBorrowedBooks.value = data?.totalHistoryBorrowedBooks || 0;
    totalCurrentBorrowedBooks.value = data?.totalCurrentBorrowedBooks || 0;
    totalUsers.value = data?.totalUsers || 0;
    monthlyBorrowdBooks.value = data?.monthlyBorrowedBooks || {};
    borrowedBooksByClassification.value = data?.borrowedBooksByClassification || {};
    averageBorrowDuration.value = data?.averageBorrowDuration || '0';
    unhandledRecommends.value = data?.unhandledRecommends || 0;

    formatData();
  } catch (error) {
    loading.value = false;
    console.error('加载统计数据失败:', error);
    requestError.value = error;
    isErrorHappened.value = true;
    
    // 设置默认值以确保界面不会崩溃
    isPieEmpty.value = true;
    isBarEmpty.value = true;
  }
}

function formatData() {
  const currentTheme = theme.global.name.value == "dark" ? "dark" : "light";

  // 确保我们有有效的数据
  if (totalHistoryBorrowedBooks.value > 0 && 
      Object.keys(borrowedBooksByClassification.value || {}).length > 0) {
    
    borrowByClassfication.value = {
      labels: Object.keys(borrowedBooksByClassification.value),
      datasets: [
        {
          backgroundColor: getRandomColorList(Object.keys(borrowedBooksByClassification.value).length, currentTheme),
          data: Object.values(borrowedBooksByClassification.value),
          borderWidth: 1
        },
      ],
    };
    
    monthlyBorrow.value = {
      labels: Object.keys(monthlyBorrowdBooks.value),
      datasets: [
        {
          backgroundColor: getRandomColorList(Object.keys(monthlyBorrowdBooks.value).length, currentTheme),
          data: Object.values(monthlyBorrowdBooks.value),
          borderWidth: 1,
          borderRadius: 4,
          label: '借阅数量'
        },
      ],
    };
    
    isPieEmpty.value = false;
    isBarEmpty.value = false;
  } else {
    isPieEmpty.value = true;
    isBarEmpty.value = true;
  }
}
</script>
  
<style scoped>
.admin-dashboard {
  padding: 0;
  font-family: 'Source Sans Pro', 'Helvetica', 'Arial', sans-serif;
}

/* 页面标题区域样式 */
.dashboard-header {
  margin-bottom: 2rem;
}

.page-title {
  font-size: 2rem;
  font-weight: 600;
  color: var(--v-theme-primary);
  margin-bottom: 0.5rem;
  display: flex;
  align-items: center;
}

.header-icon {
  margin-right: 1rem;
  opacity: 0.85;
}

.welcome-text {
  font-size: 1rem;
  color: var(--v-theme-on-surface);
  opacity: 0.7;
  margin-left: 3.5rem;
}

/* 概览卡片区域样式 */
.dashboard-overview {
  margin-bottom: 2.5rem;
}

.stat-card {
  display: flex;
  flex-direction: row;
  align-items: center;
  padding: 1.5rem;
  height: 100%;
  position: relative;
  overflow: hidden;
  transition: all 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1) !important;
}

.stat-icon-wrapper {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 60px;
  height: 60px;
  border-radius: 12px;
  margin-right: 1rem;
  color: white;
}

.deep-purple {
  background-color: #673AB7;
}

.indigo {
  background-color: #3F51B5;
}

.teal {
  background-color: #009688;
}

.amber {
  background-color: #FFC107;
}

.stat-content {
  flex: 1;
}

.stat-title {
  font-size: 0.9rem;
  font-weight: 600;
  margin-bottom: 0.5rem;
  color: var(--v-theme-on-surface);
  opacity: 0.8;
}

.stat-value {
  font-size: 1.8rem;
  font-weight: 700;
  color: var(--v-theme-on-surface);
  margin-bottom: 0.25rem;
}

.stat-subtitle {
  font-size: 0.8rem;
  color: var(--v-theme-on-surface);
  opacity: 0.6;
  margin: 0;
}

/* 快捷操作区域样式 */
.quick-actions-section {
  margin-bottom: 2.5rem;
}

.section-title {
  font-size: 1.5rem;
  font-weight: 600;
  margin-bottom: 1.5rem;
  color: var(--v-theme-on-surface);
  display: flex;
  align-items: center;
}

.section-icon {
  margin-right: 0.5rem;
  color: var(--v-theme-primary);
}

.action-card {
  transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
  cursor: pointer;
  background-color: var(--v-theme-surface);
  border: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.action-card-hover {
  transform: translateY(-8px);
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1) !important;
}

.action-card-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  padding: 1rem;
}

.action-icon {
  margin-bottom: 1rem;
}

.action-title {
  font-size: 0.9rem;
  font-weight: 600;
  text-align: center;
  color: var(--v-theme-on-surface);
}

/* 统计图表区域样式 */
.dashboard-charts {
  margin-bottom: 2.5rem;
}

.chart-card {
  height: 100%;
  display: flex;
  flex-direction: column;
}

.chart-header {
  padding: 1.25rem;
}

.chart-title {
  font-size: 1.1rem;
  font-weight: 600;
  margin: 0;
  display: flex;
  align-items: center;
}

.chart-icon {
  margin-right: 0.75rem;
  color: var(--v-theme-primary);
}

.chart-body {
  flex: 1;
  padding: 1.25rem;
  display: flex;
  align-items: center;
  justify-content: center;
}

.chart-container {
  height: 40vh;
  width: 100%;
}

.empty-chart-message {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 40vh;
  color: var(--v-theme-on-surface);
  opacity: 0.5;
}

.empty-chart-message p {
  margin-top: 1rem;
  font-size: 1rem;
}

/* 错误提示样式 */
.error-alert {
  margin-bottom: 2rem;
  animation: shake 0.82s cubic-bezier(.36,.07,.19,.97) both;
}

@keyframes shake {
  10%, 90% {
    transform: translate3d(-1px, 0, 0);
  }
  
  20%, 80% {
    transform: translate3d(2px, 0, 0);
  }

  30%, 50%, 70% {
    transform: translate3d(-4px, 0, 0);
  }

  40%, 60% {
    transform: translate3d(4px, 0, 0);
  }
}
</style>