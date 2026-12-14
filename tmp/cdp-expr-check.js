(async () => {
  const out = {};
  try {
    // Trigger schedule via dynamic import of the same path the app uses is hard.
    // Instead inspect whether starting would have our code by reading localStorage keys
    // and by scheduling through Capacitor LocalNotifications like the app does.
    out.localStorageKeys = Object.keys(localStorage).filter(k => k.includes('pomodoro') || k.includes('bloomora'));
    out.session = localStorage.getItem('bloomora:pomodoroSession');
    out.settings = localStorage.getItem('bloomora:pomodoroSettings');

    // Mimic scheduleNativeGroup for pomodoro using the same plugins the app uses
    const cap = window.Capacitor;
    const LN = cap.Plugins && cap.Plugins.LocalNotifications
      ? cap.Plugins.LocalNotifications
      : (cap.registerPlugin ? cap.registerPlugin('LocalNotifications') : null);

    const at = Date.now() + 20000;
    const id = 2000000 + 12345;
    if (LN) {
      await LN.createChannel({
        id: 'bloomora-alarms-v3',
        name: 'Alarmas de Bloomora',
        description: 'test',
        importance: 5,
        visibility: 1,
        vibration: true,
        lights: true,
        lightColor: '#C2417A',
      }).catch(() => {});
      await LN.schedule({
        notifications: [{
          id,
          title: 'Enfoque terminado',
          body: 'Prueba via LocalNotifications 20s',
          channelId: 'bloomora-alarms-v3',
          schedule: { at: new Date(at).toISOString(), allowWhileIdle: true },
          extra: { kind: 'pomodoro', tag: 'bloomora-pomodoro', url: '/app/pomodoro' },
          autoCancel: true,
          foreground: true,
        }],
      });
      out.lnScheduled = true;
    }
    await cap.nativePromise('BloomoraAlarm', 'schedule', {
      alarms: [{
        id,
        at,
        title: 'Enfoque terminado',
        body: 'Prueba via AlarmManager 20s',
        url: '/app/pomodoro',
        kind: 'pomodoro',
      }],
    });
    out.alarmScheduled = true;
    out.at = new Date(at).toISOString();
    out.id = id;
  } catch (e) {
    out.error = String(e && e.message || e);
    out.stack = e && e.stack;
  }
  return JSON.stringify(out);
})()
