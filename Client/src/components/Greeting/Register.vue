<template>
  <v-container>
    <v-form class="register-form" :fast-fail="true" @submit.prevent>
      <v-container>
        <h2 class="form-title">注册</h2>
        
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
        
        <div class="input-container">
          <v-text-field 
            v-model="passwordConfirmed" 
            :rules="passwordRule" 
            label="确认密码"
            variant="outlined"
            color="cyan-accent-2"
            bg-color="rgba(0, 0, 0, 0.1)"
            class="neon-input"
            prepend-inner-icon="mdi-lock-check"
            :append-icon="showPassword ? 'mdi-eye-off' : 'mdi-eye'"
            :type="showPassword ? 'text' : 'password'"
            @click:append="showPassword = !showPassword"
          />
        </div>
        
        <div class="btn-container">
          <v-btn 
            class="register-btn" 
            type="submit" 
            :disabled="submitButtonDisabled"
            :loading="submitButtonLoading" 
            @click="onRegisterSubmit"
          >
            注册
          </v-btn>
        </div>
      </v-container>
    </v-form>
    
    <v-snackbar v-model="snackbar" timeout="5000" rounded="pill" :color="skyColor">
      {{ registerPrompt }}
    </v-snackbar>
  </v-container>
</template>

<script setup lang="ts">
import { ref } from 'vue'
// Directly import functions without using @/ path alias
import { getSkyColor } from '../../plugins/util/color';
import axiosInstance from '../../plugins/util/axiosInstance';
import { notNullRule } from '../../plugins/util/rules';

const skyColor = getSkyColor()

const userAccount = ref<string>('')
const password = ref<string>('')
const passwordConfirmed = ref<string>('')

const snackbar = ref<boolean>(false)
const registerPrompt = ref<string>('')

const submitButtonDisabled = ref(true)
const submitButtonLoading = ref(false)
const showPassword = ref(false)

const passwordRule = [
  (value: string | any[]) => {
    if (password.value === passwordConfirmed.value) {
      if (password.value !== '') {
        submitButtonDisabled.value = false;
        return true;
      } else {
        submitButtonDisabled.value = true;
        return '请填入信息';
      }
    } else {
      submitButtonDisabled.value = true;
      return '两次输入的密码不一致';
    }
  },
]

function onRegisterSubmit() {
  submitButtonLoading.value = true;

  const url = '/Account/Register';
  axiosInstance.post(url, {
    userName: userAccount.value,
    password: password.value,
  }).then(() => {
    registerPrompt.value = "注册成功，请登录";
    snackbar.value = true
  }).catch((error) => {
    let message;
    if (error.message == 'Request failed with status code 400') {   // 后端返回错误的情况
      message = "已经存在一个同名用户"
    } else {    // axios 本身遇到错误的情况
      message = error
    }

    registerPrompt.value = "遇到错误：" + message;
    snackbar.value = true
    console.error('尝试注册时遇到错误：', error)
  })
  submitButtonLoading.value = false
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

.register-form {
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

.register-btn {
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

.register-btn:hover {
  box-shadow: 0 0 25px rgba(0, 255, 170, 0.7);
  transform: translateY(-2px);
}

.register-btn:active {
  transform: translateY(1px);
  box-shadow: 0 0 15px rgba(0, 201, 255, 0.3);
}

.register-btn:disabled {
  opacity: 0.6;
  background: linear-gradient(45deg, #505050, #707070);
  box-shadow: none;
}
</style>
