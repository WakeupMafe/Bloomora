import fs from 'fs'

const s = fs.readFileSync(
  'tmp/apk-inspect/native/assets/public/assets/nativeNotifications-BVhLtN1b.js',
  'utf8',
)
const start = s.indexOf("e(`LocalNotifications`")
const from = s.lastIndexOf('var u=', start)
console.log('--- nativeNotifications core ---')
console.log(s.slice(from))

const idx = fs.readFileSync(
  'tmp/apk-inspect/native/assets/public/assets/index-1yVQrnET.js',
  'utf8',
)
for (const needle of [
  'nativeNotifications',
  'schedulePushGroup',
  'enableBloomoraPush',
  'bloomora-native',
  'LocalNotifications',
  'isNativePlatform',
]) {
  let i = 0
  let n = 0
  while ((i = idx.indexOf(needle, i)) !== -1 && n < 3) {
    console.log(`\n=== index ${needle} @${i} ===`)
    console.log(idx.slice(Math.max(0, i - 80), i + 200))
    i += needle.length
    n++
  }
}
