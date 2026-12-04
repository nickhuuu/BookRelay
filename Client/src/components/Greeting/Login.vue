<template>
  <v-container>
    <v-form class="login-form" :fast-fail="true" @submit.prevent>
      <v-container>
        <h2 class="form-title">登录</h2>
        
        <div class="input-container">
          <v-text-field 
            v-model="userAccount" 
            :rules="[notNullRule]" 
            label="账号" 
            variant="outlined"
            color="cyan-accent-2"
            bg-color="rgba(0, 0, 0, 0.1)"
            class="neon-input"
            prepend-inner-icon="mdi-account"
          />
        </div>
        
        <div class="input-container">
          <v-text-field 
            v-model="password" 
            :rules="[notNullRule]" 
            label="密码"
            variant="outlined"
            color="cyan-accent-2"
            bg-color="rgba(0, 0, 0, 0.1)"
            class="neon-input"
            prepend-inner-icon="mdi-lock"
            :append-icon="showPassword ? 'mdi-eye-off' : 'mdi-eye'"
            :type="showPassword ? 'text' : 'password'"
            @click:append="showPassword = !showPassword" 
          />
        </div>
        
        <div class="btn-container">
          <v-btn 
            class="login-btn" 
            type="submit" 
            :disabled="submitButtonDisabled"
            :loading="submitButtonLoading" 
            @click="onLoginSubmit"
          >
            登录
          </v-btn>
        </div>
      </v-container>
    </v-form>
    
    <v-snackbar v-model="snackbar" timeout="5000" rounded="pill" :color="skyColor">
      {{ loginPrompt }}
    </v-snackbar>
  </v-container>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router';

// Directly import functions without using @/ path alias
import { getSkyColor } from '../../plugins/util/color';
import axiosInstance from '../../plugins/util/axiosInstance';

const skyColor = getSkyColor();

const userAccount = ref<string>('')
const password = ref<string>('')

const snackbar = ref<boolean>(false)
const loginPrompt = ref<string>('')

const router = useRouter()

const submitButtonDisabled = ref(true)
const submitButtonLoading = ref(false)
const showPassword = ref(false)

const notNullRule = (value: string | any[]) => {
  if (value !== '') {
    submitButtonDisabled.value = false;
    return true;
  } else {
    submitButtonDisabled.value = true;
    return '请填入信息';
  }
}

function onLoginSubmit() {
  submitButtonLoading.value = true;

  const url = '/Account/Login'
  axiosInstance.post(url, {
    account: userAccount.value,
    password: password.value,
  }).then((response) => {
    const { userName: name, token: token, role: userType, avatar: avatar } = response.data;
    window.localStorage.setItem("name", name);
    window.localStorage.setItem("token", token);
    window.localStorage.setItem("avatar", avatar);

    if (userType === 'User') {
      router.push('/user');
    } else if (userType === 'Admin') {
      router.push('/admin');
    } else {
      loginPrompt.value = "暂不支持此用户类型登录：" + userType.value;
      snackbar.value = true;
    }
  }).catch((error) => {
    console.error(error);
    let message;
    if (error.message == 'Request failed with status code 401') {   // 密码错误的情况
      message = "密码错误"
    } else if (error.message == 'Request failed with status code 400') {
      message = "你不能登录名为 DeletedUser 的特殊账号"
    } else {    // axios 本身遇到错误的情况
      message = error.message
    }
    loginPrompt.value = "遇到错误：" + message;
    snackbar.value = true;
    console.error('尝试登录时遇到错误：', error);
  })

  submitButtonLoading.value = false;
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

.login-form {
  width: 100%;
  padding: 0.5rem;
}

.input-container {
  margin-bottom: 1.5rem;
}

.neon-input {
  border-radius: 8px;
}

.neon-input :deep(.v-field__outline) {
  opacity: 0.5;
  border-color: #00c9ff !important;
}

.neon-input:hover :deep(.v-field__outline) {
  border-color: #00ffaa !important;
  box-shadow: 0 0 8px rgba(0, 255, 170, 0.6);
}

.neon-input :deep(.v-field--focused .v-field__outline) {
  border-color: #00ffaa !important;
  box-shadow: 0 0 12px rgba(0, 255, 170, 0.8);
}

.neon-input :deep(.v-field__input) {
  color: #fff !important;
}

.neon-input :deep(.v-field__input::placeholder) {
  color: rgba(255, 255, 255, 0.7) !important;
}

.neon-input :deep(.v-label) {
  color: rgba(255, 255, 255, 0.7) !important;
}

.neon-input :deep(.v-icon) {
  color: #00c9ff !important;
}

.btn-container {
  display: flex;
  justify-content: center;
  margin-top: 1rem;
}

.login-btn {
  width: 180px;
  background: linear-gradient(45deg, #00c9ff, #00ffaa);
  color: rgba(0, 0, 20, 0.9);
  font-weight: 600;
  letter-spacing: 1px;
  text-transform: uppercase;
  border-radius: 8px;
  padding: 12px;
  position: relative;
  overflow: hidden;
  transition: all 0.3s ease;
  box-shadow: 0 0 15px rgba(0, 201, 255, 0.5);
}

.login-btn:hover {
  box-shadow: 0 0 25px rgba(0, 255, 170, 0.7);
  transform: translateY(-2px);
}

.login-btn:active {
  transform: translateY(1px);
  box-shadow: 0 0 15px rgba(0, 201, 255, 0.3);
}

.login-btn:disabled {
  opacity: 0.6;
  background: linear-gradient(45deg, #505050, #707070);
  box-shadow: none;
}
</style>
