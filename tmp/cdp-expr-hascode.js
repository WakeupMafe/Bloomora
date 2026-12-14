(() => {
  const scripts = [...document.scripts].map(s => s.src).filter(Boolean);
  const has = scripts.some(s => s.includes('PomodoroPage') || s.includes('index-'));
  return JSON.stringify({
    href: location.href,
    scripts: scripts.filter(s => /Pomodoro|bloomoraPush|index-/.test(s)).slice(0, 20),
    hasPomodoroSessionApi: typeof localStorage !== 'undefined',
  });
})()
