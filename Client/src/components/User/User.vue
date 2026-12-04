<template>
  <v-card>
    <v-layout>
      <v-navigation-drawer rounded="xl" elevation="8" class="navigation-drawer">
        <!-- 添加背景渐变和美化的用户信息区域 -->
        <v-sheet color="profile" class="user-profile-section pa-6" rounded="xl">
          <div class="profile-content">
            <v-avatar :image="userAvatar" size="80" class="mb-4 profile-avatar">
              <v-overlay activator="parent" contained location-strategy="connected" scroll-strategy="close">
                <v-card class="avatar-info pa-2" min-width="120">
                  <div class="text-center">{{ userName }}</div>
                </v-card>
              </v-overlay>
            </v-avatar>
            <div class="text-h6 font-weight-medium">{{ userName }}</div>
            <div class="text-caption text-medium-emphasis">在线图书馆用户</div>
          </div>
        </v-sheet>

        <v-divider class="mx-4 my-2"></v-divider>

        <v-list class="nav-list px-2" :nav="true">
          <v-list-item prepend-icon="mdi-home" title="主页" value="user_home" rounded="xl"
            class="nav-item mb-2" active-color="primary"
            @click="changeView(UserHome);" v-ripple></v-list-item>
          <v-list-item prepend-icon="mdi-book-search-outline" title="查看书籍" value="user_books" rounded="xl"
            class="nav-item mb-2" active-color="primary"
            @click="changeView(UserBooks);" v-ripple></v-list-item>
          <v-list-item prepend-icon="mdi-book-open-page-variant-outline" title="当前借阅" value="user_current_borrow" rounded="xl"
            class="nav-item mb-2" active-color="primary"
            @click="changeView(UserCurrentBorrow);" v-ripple></v-list-item>
          <v-list-item prepend-icon="mdi-book-open-variant" title="借阅历史" value="user_borrow_history" rounded="xl"
            class="nav-item mb-2" active-color="primary"
            @click="changeView(UserBorrowHistory);" v-ripple></v-list-item>
          <v-list-item prepend-icon="mdi-account-edit-outline" title="芸悦读" value="user_recommend" rounded="xl"
            class="nav-item mb-2" active-color="primary"
            @click="changeView(UserRecommend);" v-ripple></v-list-item>
          <v-list-item prepend-icon="mdi-account" title="个人信息" value="user_account" rounded="xl"
            class="nav-item mb-2" active-color="primary"
            @click="changeView(UserAccount);" v-ripple></v-list-item>
        </v-list>

        <template v-slot:append>
          <div class="action-buttons pa-4">
            <v-btn variant="tonal" @click="toggleTheme" class="mb-2 theme-toggle-btn" block prepend-icon="mdi-theme-light-dark" color="primary">
              {{ theme.global.current.value.dark ? '切换亮色主题' : '切换暗色主题' }}
            </v-btn>
            
            <v-dialog width="500">
              <template v-slot:activator="{ props }">
                <v-btn v-bind="props" variant="tonal" class="logout-btn" block prepend-icon="mdi-logout" color="error">登出</v-btn>
              </template>

              <template v-slot:default="{ isActive }">
                <v-card title="确认登出" rounded="lg">
                  <v-card-text>
                    你确定要登出吗？
                  </v-card-text>

                  <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn text="取消" @click="isActive.value = false;"></v-btn>
                    <v-btn text="确定" color="error" @click="isActive.value = false; logout();"></v-btn>
                  </v-card-actions>
                </v-card>
              </template>
            </v-dialog>
          </div>
        </template>

      </v-navigation-drawer>
      <v-main style="height: 100vh; overflow-y: auto;">
        <v-container>
          <v-slide-x-transition>
            <component :is="currentView" @change-avatar="(avatar: string) => { userAvatar = avatar;}"></component>
          </v-slide-x-transition>
        </v-container>
      </v-main>
    </v-layout>
  </v-card>
</template>

<script setup lang="ts">

import UserHome from './UserHome.vue';
import UserAccount from './UserAccount.vue';
import UserBooks from './UserBooks.vue';
import UserBorrowHistory from './UserBorrowHistory.vue';
import UserCurrentBorrow from './UserCurrentBorrow.vue';
import UserRecommend from './UserRecommend.vue';

import { ref, shallowRef, onMounted } from 'vue';
import { useRouter } from 'vue-router';
import { useTheme } from 'vuetify'

const theme = useTheme()

function toggleTheme () {
  theme.global.name.value = theme.global.current.value.dark ? 'light' : 'dark'
}

// https://router.vuejs.org/zh/guide/advanced/composition-api.html
const router = useRouter()

const currentView = shallowRef()
const userName = ref<string | undefined>('')
const userAvatar = ref<string | undefined>('')

function changeView(view: any) {
  currentView.value = view
}

function logout() {
  window.localStorage.removeItem("name");
  window.localStorage.removeItem("avatar");
  window.localStorage.removeItem("token");
  window.localStorage.removeItem("id");
  router.push('/');
}

onMounted(() => {
  userName.value = window.localStorage.getItem("name") as string;
  userAvatar.value = window.localStorage.getItem("avatar") as string;
  currentView.value = UserHome;
})

</script>

<style scoped>
.navigation-drawer {
  border-right: none !important;
  transition: all 0.3s ease;
}

.user-profile-section {
  position: relative;
  margin: 16px;
  transition: all 0.3s ease;
  background: linear-gradient(135deg, var(--v-theme-profile) 0%, var(--v-theme-primary) 100%) !important;
}

.profile-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
}

.profile-avatar {
  border: 3px solid rgba(255, 255, 255, 0.2);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.profile-avatar:hover {
  transform: scale(1.05);
  box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
}

.avatar-info {
  opacity: 0.9;
}

.nav-list {
  padding-top: 8px;
}

.nav-item {
  transition: all 0.2s ease;
  border-radius: 12px !important;
  margin-bottom: 8px;
}

.nav-item:hover {
  transform: translateX(4px);
  background-color: rgba(var(--v-theme-primary), 0.1) !important;
}

.action-buttons {
  width: 100%;
}

.theme-toggle-btn, .logout-btn {
  border-radius: 12px;
  transition: all 0.2s ease;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.theme-toggle-btn:hover, .logout-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
}
</style>
