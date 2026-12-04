<template>
  <v-container>
    <v-banner sticky class="text-h4 font-weight-medium mb-6" elevation="2" rounded="lg">
      <v-icon icon="mdi-book-open-page-variant" class="mr-2" size="large"></v-icon>
      当前借阅
    </v-banner>
    <v-card rounded="xl" variant="elevated" elevation="5" class="card">
      <v-container>
        <v-row>
          <v-col cols="3">
            <v-text-field variant="outlined" density="compact" label="检索书籍..." v-model="search" clearable 
                        prepend-inner-icon="mdi-magnify"></v-text-field>
          </v-col>
          <v-spacer></v-spacer>
          <v-col cols="2">
            <v-card rounded="xl" variant="tonal" class="d-flex align-center justify-center pa-2">
              <v-icon icon="mdi-book-multiple" class="mr-2"></v-icon>
              <span>共 {{ totalItems }} 本书籍</span>
            </v-card>
          </v-col>
        </v-row>
        <v-row>
          <v-col>
            <v-data-table-server v-model:items-per-page="itemsPerPage" :headers="headers" :items-length="totalItems"
              :items="tableData" :loading="loading" :search="search" class="elevation-1" item-value="name"
              @update:options="loadItems" loading-text="正在加载数据..." fixed-header height="60vh">
              <template #[`item.moreInfo`]="{ item }">
                <v-btn variant="tonal" color="primary" @click="returnBook(item)" :loading="returnLoading === item.id">
                  <v-icon icon="mdi-keyboard-return" class="mr-1"></v-icon>
                  归还
                </v-btn>
              </template>
              <template #bottom>
                <div class="text-center pt-2">
                  <v-pagination rounded="circle" v-model="page" :length="pageCount"></v-pagination>
                </div>
              </template>
            </v-data-table-server>
          </v-col>
        </v-row>
      </v-container>
      <v-dialog v-model="dialog" max-width="40vw">
        <v-card rounded="xl">
          <v-card-title class="d-flex align-center">
            <v-icon icon="mdi-help-circle" class="mr-2" color="warning"></v-icon>
            <span class="text-h5">确认归还</span>
          </v-card-title>
          <v-card-text>
            <v-container>
              <p>你确定要归还这本书吗？</p>
              <v-alert v-if="currItem" density="compact" variant="tonal" color="info" class="mt-2">
                <strong>书名：</strong> {{ currItem.title }}<br>
                <strong>作者：</strong> {{ currItem.author }}<br>
                <strong>借阅时间：</strong> {{ currItem.borrowDate }}
              </v-alert>
            </v-container>
          </v-card-text>

          <v-card-actions>
            <v-spacer></v-spacer>
            <v-btn color="grey" variant="text" @click="dialog = false;">取消</v-btn>
            <v-btn color="primary" variant="text" @click="dialog = false; returnConfirmed()" :loading="loading">确定</v-btn>
          </v-card-actions>
        </v-card>
      </v-dialog>
    </v-card>
    <v-fade-transition>
      <v-alert v-if="isErrorHappened" rounded="xl" variant="elevated" elevation="5" class="card error-alert my-4">
        <div class="d-flex align-center mb-2">
          <v-icon icon="mdi-alert-circle" color="error" class="mr-2"></v-icon>
          <span class="text-subtitle-1">操作出现问题</span>
        </div>
        <div class="text-body-2 mb-3">{{ requestError }}</div>
        <div class="d-flex justify-end">
          <v-btn variant="tonal" color="primary" @click="isErrorHappened = false">关闭</v-btn>
          <v-btn variant="tonal" color="error" class="ml-2" @click="retry">重试</v-btn>
        </div>
      </v-alert>
    </v-fade-transition>
    <v-snackbar v-model="snackbar" timeout="5000" rounded="pill" :color="skyColor">
      <div class="d-flex align-center">
        <v-icon :icon="snackbarIcon" class="mr-2"></v-icon>
        {{ prompt }}
      </div>
    </v-snackbar>
  </v-container>
</template>
  
<script setup>
import axiosInstance from '@/plugins/util/axiosInstance'
import { ref, watch, computed } from 'vue';
import { getSkyColor } from '@/plugins/util/color';

import '@/style.css';

const skyColor = getSkyColor();
const tableData = ref([])
const search = ref('')
const totalItems = ref(0)
const itemsPerPage = ref(10)
const pageCount = ref(0)
const page = ref(1)
const sortBy = ref([])
const requestError = ref(null)
const isErrorHappened = ref(false)
const loading = ref(true)
const returnLoading = ref(null)
const dialog = ref(false)
const currItem = ref(null)
const snackbar = ref(false)
const prompt = ref('')
const snackbarStatus = ref('info') // 'success', 'error', 'info'

const snackbarIcon = computed(() => {
  switch(snackbarStatus.value) {
    case 'success': return 'mdi-check-circle';
    case 'error': return 'mdi-alert-circle';
    default: return 'mdi-information';
  }
})

function returnBook(item) {
  currItem.value = item
  dialog.value = true
}

function returnConfirmed() {
  if (!currItem.value) return;
  
  loading.value = true;
  returnLoading.value = currItem.value.id;
  const url = `/user/return?bookId=${currItem.value.id}`;
  
  axiosInstance.post(url).then((response) => {
    loading.value = false;
    returnLoading.value = null;
    
    if (response.data.code === 0) {
      snackbarStatus.value = 'success';
      prompt.value = "归还成功";
      snackbar.value = true;
      loadItems({
        page: 1,
        itemsPerPage: itemsPerPage.value,
        sortBy: sortBy.value
      })
    } else {
      console.error("归还失败: " + response.data.message);
      snackbarStatus.value = 'error';
      prompt.value = "归还失败: " + response.data.message;
      snackbar.value = true;
    }
  }).catch((error) => {
    loading.value = false;
    returnLoading.value = null;
    console.error(error);
    
    // 提取更有用的错误信息
    let errorMessage = "归还失败";
    
    if (error.response) {
      // 服务器响应了，但状态码超出了2xx范围
      if (error.response.status === 500) {
        errorMessage += ": 服务器内部错误";
        // 尝试从响应中提取更详细的错误信息
        if (error.response.data && typeof error.response.data === 'string') {
          const dbErrorMatch = error.response.data.match(/Microsoft\.EntityFrameworkCore\.DbUpdateException: (.*?)(?:\r|\n|$)/);
          if (dbErrorMatch && dbErrorMatch[1]) {
            errorMessage += " - " + dbErrorMatch[1];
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
      errorMessage += ": " + error.message;
    }
    
    isErrorHappened.value = true;
    requestError.value = errorMessage;
    snackbarStatus.value = 'error';
    prompt.value = errorMessage;
    snackbar.value = true;
  })
}

watch(page, () => {
  loadItems({
    page: page.value,
    itemsPerPage: itemsPerPage.value,
    sortBy: sortBy.value
  })
})

const headers = ref([
  {
    title: '书名',
    align: 'center',
    sortable: true,
    key: 'title'
  },
  {
    title: '作者',
    align: 'center',
    sortable: true,
    key: 'author',
  },
  {
    title: '出版社',
    align: 'center',
    sortable: true,
    key: 'publisher',
  },
  {
    title: '借阅时间',
    align: 'center',
    sortable: true,
    key: 'borrowDate',
  },
  {
    title: '借阅时长（天）',
    align: 'center',
    sortable: true,
    key: 'borrowDuration',
  },
  {
    title: '操作',
    align: 'center',
    sortable: false,
    key: 'moreInfo',
  },
])

async function request(page, itemsPerPage, sortBy, search) {
  let orderBy = '';
  let order = '';
  if (sortBy.length !== 0) {
    orderBy = sortBy[0].key
    order = sortBy[0].order
  }
  const url = `/user/currentborrow?pageIndex=${page - 1}&pageSize=${itemsPerPage}&sortColumn=${orderBy}&sortOrder=${order}&filterQuery=${search}`
  try {
    const response = await axiosInstance.get(url)

    if (response.data.code === 0) {
      return response.data
    } else {
      isErrorHappened.value = true
      console.error('请求失败！')
    }
  } catch (error) {
    console.error(error)
    requestError.value = error.message
    isErrorHappened.value = true
  }
}

async function loadItems({ page, itemsPerPage, sortBy }) {
  loading.value = true
  const result = await request(page, itemsPerPage, sortBy, search.value)
  loading.value = false
  
  if (result) {
    totalItems.value = result.recordCount
    pageCount.value = Math.ceil(result.recordCount / result.pageSize)
    const packedData = result.data
    if (packedData.length !== 0) {
      tableData.value = packedData
    } else {
      tableData.value = []
    }
  }
}

function retry() {
  isErrorHappened.value = false;
  if (currItem.value) {
    returnConfirmed();
  } else {
    loadItems({
      page: page.value,
      itemsPerPage: itemsPerPage.value,
      sortBy: sortBy.value
    });
  }
}
</script>

<style scoped>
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
</style>
  