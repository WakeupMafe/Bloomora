import WebSocket from 'ws'

const pages = await fetch('http://127.0.0.1:9222/json').then((r) => r.json())
const page = pages.find((p) => String(p.url || '').includes('localhost')) || pages[0]
const ws = new WebSocket(page.webSocketDebuggerUrl)

const value = await new Promise((resolve, reject) => {
  const t = setTimeout(() => reject(new Error('timeout')), 10000)
  ws.on('open', () => {
    ws.send(
      JSON.stringify({
        id: 1,
        method: 'Runtime.evaluate',
        params: {
          expression:
            "({title:document.title, hasAlarm:!!document.querySelector('[role=alertdialog]'), alarmText:(document.querySelector('[role=alertdialog]')||{}).innerText||null, url:location.href})",
          returnByValue: true,
        },
      }),
    )
  })
  ws.on('message', (data) => {
    const msg = JSON.parse(data.toString())
    if (msg.id === 1) {
      clearTimeout(t)
      ws.close()
      resolve(msg.result?.result?.value || msg)
    }
  })
  ws.on('error', reject)
})

console.log(JSON.stringify(value, null, 2))
