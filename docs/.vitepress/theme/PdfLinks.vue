<script setup>
import { useData, withBase } from 'vitepress'

const { lang } = useData()
</script>

<template>
  <nav class="pdf-links" :aria-label="lang === 'zh-CN' ? '下载 PDF 手册' : 'Download PDF guides'">
    <span>{{ lang === 'zh-CN' ? '离线手册 PDF' : 'Offline PDF' }}</span>
    <a v-for="theme in ['Copper', 'Patina']" :key="theme" download
       :href="withBase(`/pdf/Cuprum-${theme}-${lang}.pdf`)">
      {{ theme }}
      {{ theme === 'Copper' ? (lang === 'zh-CN' ? '深色' : 'dark') : (lang === 'zh-CN' ? '浅色' : 'light') }}
    </a>
  </nav>
</template>

<style scoped>
.pdf-links {
  display: flex;
  flex-wrap: wrap;
  align-items: baseline;
  gap: 4px 16px;
  margin-top: 24px;
  color: var(--vp-c-text-2);
  font-size: 14px;
  line-height: 24px;
}

.pdf-links a {
  color: var(--vp-c-brand-1);
  text-decoration: underline;
  text-underline-offset: 4px;
}

.pdf-links a:hover {
  color: var(--cuprum-copper);
}

.VPSidebar .pdf-links {
  border-top: 1px solid var(--vp-c-divider);
  padding-top: 16px;
}

.VPSidebar .pdf-links span {
  width: 100%;
}

@media (max-width: 959px) {
  .VPHero .pdf-links {
    justify-content: center;
  }
}

@media (max-width: 380px) {
  .pdf-links span {
    width: 100%;
  }
}
</style>
