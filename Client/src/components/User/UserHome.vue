<template>
  <v-container>
    <v-banner sticky class="text-h4 font-weight-medium mb-6" elevation="2" rounded="lg">
      <v-icon icon="mdi-home" class="mr-2" size="large"></v-icon>
      主页
    </v-banner>

    <!-- 汇总数据卡片部分 -->
    <v-card rounded="xl" variant="elevated" elevation="5" class="card mb-6">
      <v-container class="pa-6">
        <v-row>
          <v-col cols="12" md="4">
            <v-card color="homecard" rounded="xl" variant="elevated" elevation="2" 
                  class="stat-card" hover v-ripple>
              <v-fade-transition>
                <div class="stat-card-content pa-6">
                  <v-icon icon="mdi-book-multiple" size="x-large" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-regular">你在过去一共借阅了</div>
                  <div class="d-flex align-center">
                    <span class="big-font text-primary">{{ totalHistoryBorrowedBooks }}</span>
                    <span class="text-h6 ml-2">本书籍</span>
                  </div>
                </div>
              </v-fade-transition>
            </v-card>
          </v-col>
          <v-col cols="12" md="4">
            <v-card color="homecard" rounded="xl" variant="elevated" elevation="2" 
                  class="stat-card" hover v-ripple>
              <v-fade-transition>
                <div class="stat-card-content pa-6">
                  <v-icon icon="mdi-book-open-variant" size="x-large" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-regular">你当前借阅了</div>
                  <div class="d-flex align-center">
                    <span class="big-font text-primary">{{ totalCurrentBorrowedBooks }}</span>
                    <span class="text-h6 ml-2">本书籍</span>
                  </div>
                </div>
              </v-fade-transition>
            </v-card>
          </v-col>
          <v-col cols="12" md="4">
            <v-card color="homecard" rounded="xl" variant="elevated" elevation="2" 
                  class="stat-card" hover v-ripple>
              <v-fade-transition>
                <div class="stat-card-content pa-6">
                  <v-icon icon="mdi-calendar-month" size="x-large" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-regular">你在过去一个月借阅了</div>
                  <div class="d-flex align-center">
                    <span class="big-font text-primary">{{ lastMonthBorrowedBooks }}</span>
                    <span class="text-h6 ml-2">本书籍</span>
                  </div>
                </div>
              </v-fade-transition>
            </v-card>
          </v-col>
        </v-row>

        <!-- 图表部分 -->
        <v-row class="mt-4">
          <v-col cols="12" md="6">
            <v-card rounded="xl" variant="elevated" elevation="2" class="chart-card">
              <v-card-title class="chart-title d-flex align-center">
                <v-icon icon="mdi-pie-chart" class="mr-2"></v-icon>
                借阅书籍分类统计
              </v-card-title>
              <v-card-text class="chart-container">
                <div class="chart">
                  <v-scale-transition>
                    <span v-if="isPieEmpty" class="text-subtitle-1 text-medium-emphasis">
                      暂无借阅记录
                      <v-icon icon="mdi-book-off" class="ml-2"></v-icon>
                    </span>
                    <Pie v-if="!isPieEmpty" :data="borrowByClassfication" :options="pieOptions" />
                  </v-scale-transition>
                </div>
              </v-card-text>
            </v-card>
          </v-col>
          <v-col cols="12" md="6">
            <v-card rounded="xl" variant="elevated" elevation="2" class="chart-card">
              <v-card-title class="chart-title d-flex align-center">
                <v-icon icon="mdi-chart-bar" class="mr-2"></v-icon>
                过去12个月借阅书籍数量统计
              </v-card-title>
              <v-card-text class="chart-container">
                <div class="chart">
                  <v-scale-transition>
                    <span v-if="isBarEmpty" class="text-subtitle-1 text-medium-emphasis">
                      暂无借阅记录
                      <v-icon icon="mdi-chart-timeline-variant" class="ml-2"></v-icon>
                    </span>
                    <Bar v-if="!isBarEmpty" :data="monthlyBorrow" :options="barOptions" />
                  </v-scale-transition>
                </div>
              </v-card-text>
            </v-card>
          </v-col>
        </v-row>

        <!-- 平均借阅时长卡片 -->
        <v-row class="mt-4">
          <v-col cols="12" md="6" offset-md="3">
            <v-card color="homecard" rounded="xl" variant="elevated" elevation="2"
                  class="duration-card" hover v-ripple>
              <v-fade-transition>
                <div class="stat-card-content pa-6">
                  <v-icon icon="mdi-clock-time-four" size="x-large" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-regular">你的平均借阅时长为</div>
                  <div class="d-flex align-center justify-center">
                    <v-scale-transition>
                      <span class="big-font text-primary">{{ averageBorrowDuration }}</span>
                    </v-scale-transition>
                    <span class="text-h6 ml-2">天</span>
                  </div>
                </div>
              </v-fade-transition>
            </v-card>
          </v-col>
        </v-row>
      </v-container>
    </v-card>

    <!-- 新增：快捷操作卡片 -->
    <v-card rounded="xl" variant="elevated" elevation="5" class="card mb-6">
      <v-container class="pa-6">
        <v-card-title class="text-h5 mb-4">
          <v-icon icon="mdi-lightning-bolt" class="mr-2"></v-icon>
          快捷操作
        </v-card-title>
        <v-row>
          <v-col cols="6" md="3">
            <v-hover v-slot="{ isHovering, props }">
              <v-card
                v-bind="props"
                :elevation="isHovering ? 8 : 2"
                :class="{ 'on-hover': isHovering }"
                class="quick-action-card"
                @click="changeView('UserBooks')"
                color="primary"
              >
                <v-card-text class="quick-action-content text-center">
                  <v-icon icon="mdi-book-search" size="36px" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-medium">查找图书</div>
                </v-card-text>
              </v-card>
            </v-hover>
          </v-col>
          <v-col cols="6" md="3">
            <v-hover v-slot="{ isHovering, props }">
              <v-card
                v-bind="props"
                :elevation="isHovering ? 8 : 2"
                :class="{ 'on-hover': isHovering }"
                class="quick-action-card"
                @click="changeView('UserCurrentBorrow')"
                color="success"
              >
                <v-card-text class="quick-action-content text-center">
                  <v-icon icon="mdi-book-open-page-variant" size="36px" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-medium">查看借阅</div>
                </v-card-text>
              </v-card>
            </v-hover>
          </v-col>
          <v-col cols="6" md="3">
            <v-hover v-slot="{ isHovering, props }">
              <v-card
                v-bind="props"
                :elevation="isHovering ? 8 : 2"
                :class="{ 'on-hover': isHovering }"
                class="quick-action-card"
                @click="changeView('UserRecommend')"
                color="info"
              >
                <v-card-text class="quick-action-content text-center">
                  <v-icon icon="mdi-plus-circle" size="36px" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-medium">芸悦读书籍</div>
                </v-card-text>
              </v-card>
            </v-hover>
          </v-col>
          <v-col cols="6" md="3">
            <v-hover v-slot="{ isHovering, props }">
              <v-card
                v-bind="props"
                :elevation="isHovering ? 8 : 2"
                :class="{ 'on-hover': isHovering }"
                class="quick-action-card"
                @click="changeView('UserAccount')"
                color="warning"
              >
                <v-card-text class="quick-action-content text-center">
                  <v-icon icon="mdi-account-cog" size="36px" class="mb-2"></v-icon>
                  <div class="text-subtitle-1 font-weight-medium">个人设置</div>
                </v-card-text>
              </v-card>
            </v-hover>
          </v-col>
        </v-row>
      </v-container>
    </v-card>

    <v-fade-transition>
      <v-alert v-if="isErrorHappened" rounded="xl" variant="elevated" elevation="5" class="card error-alert my-4">
        <div class="d-flex align-center mb-2">
          <v-icon icon="mdi-alert-circle" color="error" class="mr-2"></v-icon>
          <span class="text-subtitle-1">加载统计数据失败</span>
        </div>
        <div class="text-body-2 mb-3">{{ requestError }}</div>
        <div class="d-flex justify-end">
          <v-btn variant="tonal" color="primary" @click="isErrorHappened = false">关闭</v-btn>
          <v-btn variant="tonal" color="error" class="ml-2" @click="retryLoadData">
            <v-icon icon="mdi-refresh" class="mr-1"></v-icon>
            重新加载
          </v-btn>
        </div>
      </v-alert>
    </v-fade-transition>

    <v-snackbar v-model="snackbar" timeout="5000" rounded="pill" :color="isErrorHappened ? 'error' : skyColor">
      <div class="d-flex align-center">
        <v-icon :icon="isErrorHappened ? 'mdi-alert-circle' : 'mdi-information'" class="mr-2"></v-icon>
        {{ prompt }}
      </div>
    </v-snackbar>

    <v-overlay v-model="loading" class="align-center justify-center">
      <v-progress-circular indeterminate size="64"></v-progress-circular>
    </v-overlay>
  </v-container>
</template>

<script setup lang="ts">
import axiosInstance from '@/plugins/util/axiosInstance'
import { ref, onMounted, inject } from 'vue';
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
import { getSkyColor, getRandomColorList } from '@/plugins/util/color';
import '@/style.css';

ChartJS.register(ArcElement, Tooltip, Legend, BarElement, CategoryScale, LinearScale)

const skyColor = getSkyColor();
const requestError = ref()
const isErrorHappened = ref(false)
const snackbar = ref(false)
const prompt = ref('')

const totalHistoryBorrowedBooks = ref(0)
const totalCurrentBorrowedBooks = ref(0)
const lastMonthBorrowedBooks = ref(0)
const monthlyBorrowdBooks = ref([])
const borrowedBooksByClassification = ref<Record<string, number>>({})
const averageBorrowDuration = ref('')
const isPieEmpty = ref(false)
const isBarEmpty = ref(false)

const theme = useTheme();

const loading = ref(false);

// 用于处理快捷操作卡片的导航
function changeView(view: string) {
  // 由于我们需要在父组件中更改视图，我们可以通过emit事件来实现
  // 但由于这是一个新功能，为了避免修改太多现有代码，我们使用更简洁的解决方案
  // 只是模拟点击导航栏相应的菜单项
  document.querySelector(`v-list-item[value="${view.toLowerCase()}"]`)?.dispatchEvent(
    new Event('click', { bubbles: true })
  );
}

const borrowByClassfication = ref<ChartData<'pie'>>({
  labels: [],
  datasets: [
    {
      backgroundColor: [],
      data: [],
    },
  ],
})

const monthlyBorrow = ref<ChartData<'bar'>>({
  labels: [],
  datasets: [
    {
      backgroundColor: [],
      data: [],
      label: '借阅数量'
    },
  ],
})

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
        padding: 15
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
  request().catch(err => {
    console.error('加载组件时出错:', err);
  });
})

async function request() {
  loading.value = true;
  const url = '/user/statistics';
  try {
    const result = await axiosInstance.get(url);
    loading.value = false;
    const data = result.data.data;
    
    // 设置默认值，防止数据不存在时的错误
    totalHistoryBorrowedBooks.value = data?.totalHistoryBorrowedBooks || 0;
    totalCurrentBorrowedBooks.value = data?.totalCurrentBorrowedBooks || 0;
    lastMonthBorrowedBooks.value = data?.lastMonthBorrowedBooks || 0;
    monthlyBorrowdBooks.value = data?.monthlyBorrowedBooks || [];
    borrowedBooksByClassification.value = data?.borrowedBooksByClassification || {};
    averageBorrowDuration.value = data?.averageBorrowDuration || '0';

    formatData();
    return true;
  } catch (err) {
    loading.value = false;
    const error = err as any; // 类型断言
    console.error('加载统计数据失败:', error);
    
    // 提取更有用的错误信息
    let errorMessage = "加载统计数据失败";
    
    if (error.response) {
      // 服务器响应了，但状态码超出了2xx范围
      if (error.response.status === 500) {
        errorMessage += ": 服务器内部错误";
        // 尝试从响应中提取更详细的错误信息
        if (error.response.data && typeof error.response.data === 'string') {
          const errorMatch = error.response.data.match(/(?:Exception|Error): (.*?)(?:\r|\n|$)/i);
          if (errorMatch && errorMatch[1]) {
            errorMessage += " - " + errorMatch[1];
          }
        }
      } else {
        errorMessage += `: ${error.response.status} ${error.response.statusText}`;
      }
    } else if (error.request) {
      // 请求已发送但没有收到响应
      errorMessage += ": 服务器无响应，请检查网络连接";
    } else {
      // 设置请求时出现了一些问题
      errorMessage += ": " + (error.message || '未知错误');
    }
    
    requestError.value = errorMessage;
    isErrorHappened.value = true;
    snackbar.value = true;
    prompt.value = errorMessage;
    
    // 设置默认值以确保界面不会完全崩溃
    totalHistoryBorrowedBooks.value = 0;
    totalCurrentBorrowedBooks.value = 0;
    lastMonthBorrowedBooks.value = 0;
    monthlyBorrowdBooks.value = [];
    borrowedBooksByClassification.value = {};
    averageBorrowDuration.value = '0';
    
    isPieEmpty.value = true;
    isBarEmpty.value = true;
    
    return false;
  }
}

function retryLoadData() {
  isErrorHappened.value = false;
  request();
}

function formatData() {
  const currentTheme = theme.global.name.value == "dark" ? "dark" : "light";

  // 确保我们有有效的数据
  try {
    // 检查数据有效性
    if (totalHistoryBorrowedBooks.value > 0 && 
        Object.keys(borrowedBooksByClassification.value || {}).length > 0) {
      
      // 处理分类数据
      const classLabels = Object.keys(borrowedBooksByClassification.value || {});
      const classValues = Object.values(borrowedBooksByClassification.value || {});
      
      if (classLabels.length > 0 && classValues.length > 0) {
        borrowByClassfication.value = {
          labels: classLabels,
          datasets: [
            {
              backgroundColor: getRandomColorList(classLabels.length, currentTheme),
              data: classValues,
              borderWidth: 1
            },
          ],
        };
        isPieEmpty.value = false;
      } else {
        isPieEmpty.value = true;
      }
      
      // 处理月度数据
      if (monthlyBorrowdBooks.value && typeof monthlyBorrowdBooks.value === 'object') {
        const monthLabels = Object.keys(monthlyBorrowdBooks.value);
        const monthValues = Object.values(monthlyBorrowdBooks.value).map(value => Number(value));
        
        if (monthLabels.length > 0 && monthValues.length > 0) {
          monthlyBorrow.value = {
            labels: monthLabels,
            datasets: [
              {
                backgroundColor: getRandomColorList(monthLabels.length, currentTheme),
                data: monthValues,
                borderWidth: 1,
                borderRadius: 4,
                label: '借阅数量'
              },
            ],
          };
          isBarEmpty.value = false;
        } else {
          isBarEmpty.value = true;
        }
      } else {
        isBarEmpty.value = true;
      }
    } else {
      isPieEmpty.value = true;
      isBarEmpty.value = true;
    }
  } catch (err) {
    console.error('格式化图表数据失败:', err);
    isPieEmpty.value = true;
    isBarEmpty.value = true;
  }
}
</script>

<style scoped>
.big-font {
  font-size: 2.5rem;
  font-weight: 600;
}

.chart {
  height: 40vh;
  display: flex;
  justify-content: center;
  align-items: center;
}

.chart-title {
  font-size: 1.25rem;
  font-weight: 500;
  padding: 16px;
  border-bottom: 1px solid rgba(var(--v-border-color), var(--v-border-opacity));
}

.stat-card {
  height: 100%;
  transition: all 0.3s ease;
  overflow: hidden;
}

.stat-card:hover {
  transform: translateY(-5px);
}

.stat-card-content {
  display: flex;
  flex-direction: column;
}

.chart-card {
  height: 100%;
  transition: all 0.3s ease;
}

.chart-container {
  padding: 16px;
}

.duration-card {
  text-align: center;
  transition: all 0.3s ease;
}

.duration-card:hover {
  transform: translateY(-5px);
}

.error-alert {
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

.quick-action-card {
  transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
  cursor: pointer;
  color: white !important;
}

.quick-action-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 24px 16px;
}

.on-hover {
  transform: translateY(-8px);
}
</style>
