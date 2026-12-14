(async () => {
  const cap = window.Capacitor;
  const at = Date.now() + 20000;
  const id = 2912002;
  const res = await cap.nativePromise('BloomoraAlarm', 'armTimer', {
    id,
    at,
    title: 'Pomodoro en curso',
    body: 'Prueba 20s',
    endTitle: 'FIN POMODORO',
    endBody: 'Alarma final OK',
    kind: 'pomodoro',
    url: '/app/pomodoro',
  });
  return JSON.stringify({ res, id, at, atIso: new Date(at).toISOString(), now: Date.now() });
})()
