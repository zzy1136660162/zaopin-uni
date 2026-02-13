# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a **uni-app** project using Vue 3 for cross-platform development (H5, App, Mini Programs). The project uses `uni_modules` for component management (DCloud uni-ui library).

## Development Commands

This project is designed to be developed with **HBuilderX** (DCloud's official IDE). The standard workflow:

- **Run/Debug**: Use HBuilderX - right-click on `main.js` → Run to Browser / Run to Mini Program Simulator
- **Build**: Use HBuilderX - Release → Build to target platform

If using CLI/terminal:
- `npm` commands are not directly applicable as this project lacks a root `package.json`
- Components are managed via `uni_modules/` directory

## Project Structure

```
├── pages/              # Application pages
│   └── index/index.vue # Main entry page
├── static/             # Static assets (images, fonts, icons)
├── uni_modules/        # uni-ui component library (auto-imported)
├── App.vue             # Application lifecycle component
├── main.js             # Application entry point
├── pages.json          # Pages configuration, routing, global styles
├── manifest.json       # App configuration (appid, permissions, platforms)
└── uni.scss            # Global SCSS variables
```

## Key Configuration Files

- **pages.json**: Defines pages, navigation bar, tabbar, and global styles
- **manifest.json**: App ID (`__UNI__BF571F4`), platform-specific settings, permissions
- **main.js**: Vue 2/3 compatible entry with conditional compilation

## Development Notes

- Components from `uni_modules/` are auto-registered and can be used directly without import
- The project uses conditional compilation (`// #ifdef`, `// #ifndef`) for platform-specific code
- SCSS is used for styling with variables imported from `uni_modules/uni-scss`
