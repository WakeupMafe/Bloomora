(async () => {
  const cap = window.Capacitor;
  const out = {
    isNative: !!(cap && cap.nativePromise),
    platform: cap && cap.getPlatform && cap.getPlatform(),
  };
  try {
    const at = Date.now() + 25000;
    const id = 2900001;
    const result = await cap.nativePromise('BloomoraAlarm', 'schedule', {
      alarms: [{
        id,
        at,
        title: 'Prueba Pomodoro',
        body: 'Alarma nativa 25s — cierra la app',
        url: '/app/pomodoro',
        kind: 'pomodoro'
      }]
    });
    out.scheduleResult = result;
    out.at = new Date(at).toISOString();
    out.id = id;
  } catch (e) {
    out.error = String(e && e.message || e);
  }
  return JSON.stringify(out);
})()
