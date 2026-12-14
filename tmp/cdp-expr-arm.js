(async () => {
  const cap = window.Capacitor;
  const out = {};
  try {
    const at = Date.now() + 35000;
    const id = 2911001;
    const res = await cap.nativePromise('BloomoraAlarm', 'armTimer', {
      id,
      at,
      title: 'Pomodoro en curso',
      body: 'Prueba FGS 35s — cierra la app deslizando',
      endTitle: 'Enfoque terminado',
      endBody: 'Si ves esto con la app cerrada, funcionó',
      kind: 'pomodoro',
      url: '/app/pomodoro',
    });
    out.res = res;
    out.id = id;
    out.at = new Date(at).toISOString();
  } catch (e) {
    out.error = String(e && e.message || e);
  }
  return JSON.stringify(out);
})()
