# Test portal bundle

Prebuilt web app for the `testportal` portal. TestApp and TestAppCompose each hold an
identical copy; don't edit the build output by hand.

- Source: https://github.com/ionic-team/portals-debug-app, commit
  `82bc95af49f0cec6a2b7a97ac0caea8f920847d9`, repo root (no subfolder).
- `@capacitor/core`, `cli` and `ios` 9.1.1; `app` 9.0.2; `haptics` 9.0.0; `keyboard` 9.0.0;
  `status-bar` 9.0.2. Every other dependency is as pinned in the source's `package-lock.json`.
- Node 26.5.0, npm 11.17.0 (Capacitor 9 needs Node 24+).

```sh
npm ci --force   # @ionic/portals 0.10.0 declares a peer of @capacitor/core ^6
npm install --force --save-exact @capacitor/core@9.1.1 @capacitor/app@9.0.2 \
  @capacitor/haptics@9.0.0 @capacitor/keyboard@9.0.0 @capacitor/status-bar@9.0.2
npm install --force --save-exact -D @capacitor/cli@9.1.1 @capacitor/ios@9.1.1
npm run build
```

Then, in both `TestApp` and `TestAppCompose`, replace everything in
`src/main/assets/testportal/` except this README with the contents of `dist/`.
