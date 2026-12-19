import { h } from 'vue'
import DefaultTheme from 'vitepress/theme'
import PdfLinks from './PdfLinks.vue'
import './style.css'

export default {
  extends: DefaultTheme,
  Layout: () => h(DefaultTheme.Layout, null, {
    'home-hero-actions-after': () => h(PdfLinks),
    'sidebar-nav-after': () => h(PdfLinks)
  })
}
