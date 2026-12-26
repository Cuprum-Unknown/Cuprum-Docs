import { defineConfig } from 'vitepress'

const project = 'https://github.com/Cuprum-Unknown/Cuprum'
const releases = `${project}/releases`
const base = process.env.DOCS_BASE || '/'

export default defineConfig({
  base,
  head: [['link', { rel: 'icon', type: 'image/png', href: `${base}favicon.png` }]],
  appearance: 'dark',
  locales: {
    root: {
      label: '简体中文',
      lang: 'zh-CN',
      title: 'Cuprum 文档',
      description: 'Cuprum 的用户文档。Cuprum 是 Casualties Unknown 的桌面工具。',
      themeConfig: {
        nav: [
          { text: '使用指南', link: '/guide/', activeMatch: '^/guide/' },
          { text: '开发者文档', link: '/developer/' },
          { text: '常见问题', link: '/support/', activeMatch: '^/support/' },
          { text: '下载', link: releases }
        ],
        sidebar: [
          {
            text: '使用指南',
            items: [
              { text: '快速开始', link: '/guide/' },
              { text: '模组管理', link: '/guide/mods' },
              { text: '模组档案', link: '/guide/profiles' },
              { text: '联机', link: '/guide/multiplayer' }
            ]
          },
          {
            text: '开发者文档',
            items: [
              { text: '选择包类型', link: '/developer/' },
              { text: '各类包配方示例', link: '/developer/forks' },
              { text: '编写 CUR v3 配方', link: '/developer/manifest' },
              { text: '依赖与兼容性', link: '/developer/dependencies' },
              { text: '安装规则与目标域', link: '/developer/layout' },
              { text: '发布与第三方仓库', link: '/developer/publishing' },
              { text: '投稿规则与撤销', link: '/developer/policies' },
              { text: '用 AI 助手准备投稿', link: '/developer/skill' }
            ]
          },
          {
            text: '帮助',
            items: [{ text: '常见问题', link: '/support/' }]
          }
        ],
        langMenuLabel: '切换语言',
        outline: { label: '本页目录' },
        sidebarMenuLabel: '文档目录',
        returnToTopLabel: '返回顶部',
        darkModeSwitchLabel: '外观',
        lightModeSwitchTitle: '切换到浅色模式',
        darkModeSwitchTitle: '切换到深色模式',
        docFooter: { prev: '上一篇', next: '下一篇' }
      }
    },
    en: {
      label: 'English',
      lang: 'en',
      title: 'Cuprum Docs',
      description: 'User documentation for Cuprum, a desktop tool for Casualties Unknown.',
      themeConfig: {
        nav: [
          { text: 'Guide', link: '/en/guide/', activeMatch: '^/en/guide/' },
          { text: 'Developer Documentation', link: '/en/developer/' },
          { text: 'FAQ', link: '/en/support/', activeMatch: '^/en/support/' },
          { text: 'Download', link: releases }
        ],
        sidebar: [
          {
            text: 'Guide',
            items: [
              { text: 'Getting started', link: '/en/guide/' },
              { text: 'Mod management', link: '/en/guide/mods' },
              { text: 'Mod profiles', link: '/en/guide/profiles' },
              { text: 'Multiplayer', link: '/en/guide/multiplayer' }
            ]
          },
          {
            text: 'Developer Documentation',
            items: [
              { text: 'Choose a package type', link: '/en/developer/' },
              { text: 'Complete recipe examples', link: '/en/developer/forks' },
              { text: 'Author a CUR v3 recipe', link: '/en/developer/manifest' },
              { text: 'Dependencies and compatibility', link: '/en/developer/dependencies' },
              { text: 'Install rules & target domains', link: '/en/developer/layout' },
              { text: 'Publishing & third-party repos', link: '/en/developer/publishing' },
              { text: 'Rules and withdrawals', link: '/en/developer/policies' },
              { text: 'Using an AI assistant', link: '/en/developer/skill' }
            ]
          },
          {
            text: 'Help',
            items: [{ text: 'FAQ', link: '/en/support/' }]
          }
        ]
      }
    }
  },
  themeConfig: {
    logo: { src: '/favicon.png', alt: '' },
    socialLinks: [{ icon: 'github', link: project }],
    search: {
      provider: 'local',
      options: {
        locales: {
          root: {
            translations: {
              button: { buttonText: '搜索文档', buttonAriaLabel: '搜索文档' },
              modal: {
                noResultsText: '没有找到结果',
                resetButtonTitle: '清空搜索',
                footer: { selectText: '选择', navigateText: '切换', closeText: '关闭' }
              }
            }
          }
        }
      }
    }
  }
})
