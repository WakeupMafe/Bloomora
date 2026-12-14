import WebSocket from 'ws'

const url = 'ws://127.0.0.1:9222/devtools/page/06B942D008DE2F2B2D15CD3A9F6D67B0'
const ws = new WebSocket(url)
let id = 1

const expr = `
(async () => {
  const cap = window.Capacitor;
  if (!cap) return { ok: false, err: 'no Capacitor' };
  let plugin = cap.Plugins && cap.Plugins.LocalNotifications;
  if (!plugin && typeof cap.registerPlugin === 'function') {
    try { plugin = cap.registerPlugin('LocalNotifications'); } catch (e) {}
  }
  if (plugin) {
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
    const at = new Date(Date.now() + 12000);
    await plugin.schedule({
      notifications: [{
        id: 900001,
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
    return { ok: true, via: 'plugin', perm, at: at.toISOString() };
  }
  if (typeof cap.nativePromise === 'function') {
    const call = (m, o = {}) => cap.nativePromise('LocalNotifications', m, o);
    const at = new Date(Date.now() + 12000).toISOString();
    try {
      await call('createChannel', {
        id: 'bloomora-alarms',
        name: 'Alarmas de Bloomora',
        importance: 5,
        visibility: 1,
        vibration: true,
        lights: true,
        sound: 'default',
      });
    } catch (e) {}
    const perm = await call('requestPermissions', {});
    await call('schedule', {
      notifications: [{
        id: 900001,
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
    return { ok: true, via: 'nativePromise', perm, at };
  }
  return { ok: false, err: 'no plugin', keys: Object.keys(cap.Plugins || {}) };
})()
`

ws.on('open', () => {
  ws.send(
    JSON.stringify({
      id: id++,
      method: 'Runtime.evaluate',
      params: {
        expression: expr,
        awaitPromise: true,
        returnByValue: true,
      },
    }),
  )
})

ws.on('message', (data) => {
  const msg = JSON.parse(data.toString())
  if (msg.id) {
    console.log(JSON.stringify(msg.result || msg, null, 2))
    ws.close()
    process.exit(msg.result?.result?.value?.ok ? 0 : 1)
  }
})

setTimeout(() => {
  console.error('timeout')
  process.exit(1)
}, 25000)
