import { execSync } from 'node:child_process'
import WebSocket from 'ws'

const adb = 'C:\\Users\\ferna\\platform-tools\\adb.exe'

function sh(cmd) {
  return execSync(`"${adb}" ${cmd}`, { encoding: 'utf8' }).trim()
}

sh('shell am start -n co.bloomora.app/.MainActivity')
await new Promise((r) => setTimeout(r, 3500))

const appPid = sh('shell pidof co.bloomora.app')
console.log('pid', appPid)
try {
  sh('forward --remove tcp:9222')
} catch {
  /* ignore */
}
sh(`forward tcp:9222 localabstract:webview_devtools_remote_${appPid}`)
await new Promise((r) => setTimeout(r, 800))

const pages = await fetch('http://127.0.0.1:9222/json').then((r) => r.json())
const page = pages.find((p) => String(p.url || '').includes('localhost')) || pages[0]
if (!page?.webSocketDebuggerUrl) {
  console.error('no page', pages)
  process.exit(1)
}
console.log('page', page.url)

const expr = `
(async () => {
  const cap = window.Capacitor;
  if (!cap) return { ok:false, err:'no Capacitor' };
  let plugin = cap.Plugins && cap.Plugins.LocalNotifications;
  if (!plugin && typeof cap.registerPlugin === 'function') {
    try { plugin = cap.registerPlugin('LocalNotifications'); } catch (e) {}
  }
  if (!plugin) return { ok:false, err:'no plugin', keys:Object.keys(cap.Plugins||{}) };
  const perm = await plugin.requestPermissions();
  try {
    await plugin.createChannel({
      id: 'bloomora-alarms',
      name: 'Alarmas de Bloomora',
      importance: 5,
      visibility: 1,
      vibration: true,
      lights: true,
      sound: 'default',
    });
  } catch (e) {}
  const at = new Date(Date.now() + 15000);
  await plugin.schedule({
    notifications: [{
      id: 900002,
      title: '¡Recuerda!',
      body: 'Prueba fullscreen Bloomora',
      channelId: 'bloomora-alarms',
      schedule: { at, allowWhileIdle: true },
      ongoing: true,
      autoCancel: false,
      foreground: true,
      extra: { kind: 'goals-alarm', tag: 'bloomora-test' },
    }],
  });
  const pending = await plugin.getPending();
  return { ok:true, perm, at: at.toISOString(), pendingCount: (pending.notifications||[]).length };
})()
`

const result = await new Promise((resolve, reject) => {
  const ws = new WebSocket(page.webSocketDebuggerUrl)
  const timer = setTimeout(() => reject(new Error('timeout')), 25000)
  ws.on('open', () => {
    ws.send(
      JSON.stringify({
        id: 1,
        method: 'Runtime.evaluate',
        params: { expression: expr, awaitPromise: true, returnByValue: true },
      }),
    )
  })
  ws.on('message', (data) => {
    const msg = JSON.parse(data.toString())
    if (msg.id === 1) {
      clearTimeout(timer)
      ws.close()
      resolve(msg.result?.result?.value || msg)
    }
  })
  ws.on('error', reject)
})

console.log('schedule', JSON.stringify(result, null, 2))
if (!result.ok) process.exit(1)

sh('shell input keyevent KEYCODE_HOME')
console.log('backgrounded at', new Date().toLocaleTimeString())
console.log('waiting 18s for alarm...')
await new Promise((r) => setTimeout(r, 18000))
console.log('check at', new Date().toLocaleTimeString())

const notif = sh('shell dumpsys notification --noredact')
const hits = notif
  .split('\n')
  .filter((l) => /co\.bloomora|900002|Prueba fullscreen|¡Recuerda!|fullscreenIntent=Pending/i.test(l))
  .slice(0, 40)
console.log('notif hits:\n' + hits.join('\n'))

const act = sh('shell dumpsys activity activities')
const actHits = act
  .split('\n')
  .filter((l) => /co\.bloomora|mResumed=true/i.test(l))
  .slice(0, 20)
console.log('activity hits:\n' + actHits.join('\n'))
