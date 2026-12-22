/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
(function () {
  var KEY = 'fc-theme', root = document.documentElement, btn;
  var SUN = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/></svg>';
  var MOON = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z"/></svg>';
  function cur() { return root.getAttribute('data-theme') === 'light' ? 'light' : 'dark'; }
  function save(m) { try { localStorage.setItem(KEY, m); } catch (e) {} }
  function paint() {
    var light = cur() === 'light';
    btn.innerHTML = (light ? MOON : SUN) + '<span>' + (light ? 'Dark' : 'Light') + '</span>';
    btn.setAttribute('aria-label', 'Switch to ' + (light ? 'dark' : 'light') + ' mode');
    btn.title = 'Switch to ' + (light ? 'dark' : 'light') + ' mode';
  }
  function toggle() {
    var next = cur() === 'light' ? 'dark' : 'light';
    root.classList.add('fc-t');
    root.setAttribute('data-theme', next);
    save(next); paint();
    btn.classList.remove('spin'); void btn.offsetWidth; btn.classList.add('spin');
    setTimeout(function () { root.classList.remove('fc-t'); }, 450);
  }
  function init() {
    btn = document.createElement('button');
    btn.type = 'button'; btn.className = 'fc-tgl';
    var host = document.querySelector('.nav-links');
    if (host) host.appendChild(btn); else { btn.classList.add('float'); document.body.appendChild(btn); }
    paint();
    btn.addEventListener('click', toggle);
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init);
  else init();
})();