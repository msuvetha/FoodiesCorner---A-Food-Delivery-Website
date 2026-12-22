/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
(function () {
  var OWNER = 'Suvetha';
  var IMG = 'images/';
  function u(n) { return IMG + encodeURI(n); }
  var calm = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches;
  var HERO = [['cheese burst pizza.jpg','Cheese Burst Pizza','\u20B9349'],['masala dosa.jpg','Crispy Masala Dosa','\u20B9129'],['chicken biryani.jpg','Dum Chicken Biryani','\u20B9329'],['chocolate brownie.jpg','Chocolate Brownie','\u20B999'],['butter chicken naan.jpg','Butter Chicken & Naan','\u20B9349'],['sushi platter.jpg','Sushi Platter','\u20B9499']];
  var OFFERS = [
    {tag:'LIVE OFFER', t:'Flat 50% off', s:'On pizzas, burgers & more', cta:'See the deals', sk:'from \u20B975', img:'cheese burst pizza.jpg', g:['#ff5a00','#ff2e63'], code:'Use code FOODIE50', half:1,
     items:[['cheese burst pizza.jpg','Cheese Burst Pizza','Italian',349],['margherita pizza.jpg','Margherita Pizza','Italian',299],['cheeseburger.jpg','Cheeseburger','Fast Food',199],['tacos.jpg','Loaded Tacos','Mexican',179],['shawarma.jpg','Chicken Shawarma','Fast Food',149],['french fries.jpg','Peri Peri Fries','Fast Food',119]]},
    {tag:'FREE DELIVERY', t:'Zero delivery fee', s:'On orders above \u20B9299', cta:'Browse feasts', sk:'above \u20B9299', img:'chicken biryani.jpg', g:['#7c4dff','#3b82f6'], code:'Applied automatically at checkout', badge:'FREE DELIVERY',
     items:[['chicken biryani.jpg','Chicken Biryani','Indian',329],['butter chicken naan.jpg','Butter Chicken & Naan','Indian',349],['mutton korma -seekh kebab.jpg','Mutton Korma & Seekh Kebab','Indian',399],['Indian thali.jpg','Royal Indian Thali','Indian',319],['tandoori chicken.jpg','Tandoori Chicken','Indian',359],['Kerala fish curry appam.jpg','Kerala Fish Curry Appam','Indian',339]]},
    {tag:'SWEET DEAL', t:'Sweet tooth deals', s:'Desserts & shakes from \u20B999', cta:'Treat yourself', sk:'from \u20B999', img:'chocolate brownie.jpg', g:['#ff9a00','#ffc233'], code:'Special prices, no code needed', badge:'SWEET DEAL',
     items:[['chocolate brownie.jpg','Chocolate Brownie','Desserts',99],['ice cream scoops.jpg','Ice Cream Scoops','Desserts',119],['waffles.jpg','Belgian Waffles','Desserts',149],['cake slice.jpg','Cake Slice','Desserts',129],['assorted desserts.jpg','Dessert Platter','Desserts',199],['bubble tea.jpg','Bubble Tea','Beverages',129]]}
  ];
  var active = 'All', cards = [];

  function showcase(hero) {
    var st = document.createElement('div'); st.className = 'fc-show';
    st.innerHTML = '<div class="fc-feat">' + HERO.map(function (d, i) { return '<img alt="' + d[1] + '" class="' + (i ? '' : 'on') + '" src="' + u(d[0]) + '">'; }).join('') + '<div class="fc-cap"></div></div><div class="fc-thumbs">' + HERO.map(function (d, i) { return '<button type="button" class="th' + (i ? '' : ' on') + '" aria-label="' + d[1] + '"><img alt="" src="' + u(d[0]) + '"></button>'; }).join('') + '</div>';
    hero.appendChild(st);
    var im = st.querySelectorAll('.fc-feat img'), tb = st.querySelectorAll('.th'), cap = st.querySelector('.fc-cap'), k = 0, t = null;
    function show(n) {
      k = n;
      im.forEach(function (x, i) { x.classList.toggle('on', i === n); });
      tb.forEach(function (x, i) { x.classList.toggle('on', i === n); });
      cap.innerHTML = HERO[n][1] + '<em>' + HERO[n][2] + '</em>';
    }
    function start() { if (!calm) t = setInterval(function () { show((k + 1) % HERO.length); }, 4000); }
    function stop() { clearInterval(t); }
    show(0); start();
    tb.forEach(function (b, i) { b.addEventListener('click', function () { show(i); }); });
    st.addEventListener('mouseenter', stop); st.addEventListener('mouseleave', function () { stop(); start(); });
  }

  function trust(hero) {
    var n = document.querySelectorAll('.restaurant-card').length;
    var T = [['\u2605', n ? n + ' restaurants' : 'Top restaurants', 'Handpicked near you'], ['\u2713', 'Quality checked', 'Fresh and hygienic'], ['\u20B9', 'Easy payments', 'UPI, cards and cash'], ['\u27A4', 'Fast delivery', 'Hot food at your door']];
    var d = document.createElement('div'); d.className = 'fc-trust';
    d.innerHTML = '<div class="in">' + T.map(function (t) { return '<div class="it"><i>' + t[0] + '</i><div><b>' + t[1] + '</b><span>' + t[2] + '</span></div></div>'; }).join('') + '</div>';
    hero.parentNode.insertBefore(d, hero.nextSibling);
  }

  function lab(c) { return c.textContent.replace(/[^A-Za-z ]/g, '').trim(); }
  function readCards() {
    cards = [].slice.call(document.querySelectorAll('.restaurant-card')).map(function (c) {
      var cu = ''; c.querySelectorAll('p').forEach(function (p) { var b = p.querySelector('b'); if (b && /cuisine/i.test(b.textContent)) cu = p.textContent.replace(/^.*?Cuisine:/i, ''); });
      return { el: c, cu: cu.toLowerCase().trim(), all: c.textContent.toLowerCase() };
    });
  }
  function apply() {
    var input = document.querySelector('.search input');
    var q = input ? input.value.toLowerCase().trim() : '', a = active.toLowerCase(), n = 0;
    cards.forEach(function (o) {
      var ok = (a === 'all' || o.cu.indexOf(a) > -1) && (!q || o.all.indexOf(q) > -1);
      var was = o.el.classList.contains('fc-hide');
      o.el.classList.toggle('fc-hide', !ok);
      if (ok) { n++; if (was) { o.el.classList.remove('fc-wait', 'fc-in'); o.el.classList.add('fc-swap'); } }
    });
    var e = document.querySelector('.fc-empty');
    if (e) { e.classList.toggle('show', n === 0); e.textContent = 'No restaurants found for "' + (q || active) + '". Try another cuisine.'; }
  }
  function setChip(label) {
    active = label;
    document.querySelectorAll('.category').forEach(function (c) { c.classList.toggle('fc-on', lab(c) === label); });
    apply();
  }

  function offers() {
    var sh = document.querySelector('.section-heading'); if (!sh) return;
    var wrap = document.createElement('section'); wrap.className = 'fc-offers';
    OFFERS.forEach(function (o, i) {
      var d = document.createElement('div'); d.className = 'fc-offer'; d.tabIndex = 0;
      d.style.setProperty('--g1', o.g[0]); d.style.setProperty('--g2', o.g[1]);
      d.innerHTML = '<img alt="" src="' + u(o.img) + '"><em>' + o.tag + '</em><b>' + o.t + '</b><span>' + o.s + '</span><i>' + o.cta + '</i><u>' + o.sk + '</u>';
      d.addEventListener('click', function () { openModal(i); });
      d.addEventListener('keydown', function (e) { if (e.key === 'Enter') openModal(i); });
      wrap.appendChild(d);
    });
    sh.parentNode.insertBefore(wrap, sh);
    var grid = document.querySelector('.restaurant-grid');
    var em = document.createElement('div'); em.className = 'fc-empty';
    if (grid) grid.parentNode.insertBefore(em, grid.nextSibling);
  }

  var modal;
  function openModal(i) {
    var o = OFFERS[i];
    if (!modal) {
      modal = document.createElement('div'); modal.className = 'fc-modal';
      modal.addEventListener('click', function (e) { if (e.target === modal) closeModal(); });
      document.addEventListener('keydown', function (e) { if (e.key === 'Escape') closeModal(); });
      document.body.appendChild(modal);
    }
    var items = o.items.map(function (it, n) {
      var price = o.half ? '<b>\u20B9' + Math.round(it[3] / 2) + '</b><s>\u20B9' + it[3] + '</s>' : '<b>\u20B9' + it[3] + '</b>';
      return '<div class="fc-item" style="animation-delay:' + (n * 50) + 'ms"><div class="ph"><img alt="' + it[1] + '" src="' + u(it[0]) + '"><u>' + (o.half ? '50% OFF' : o.badge) + '</u></div><div class="bd"><h4>' + it[1] + '</h4><div class="pr">' + price + '</div><button type="button" class="go" data-c="' + it[2] + '">Find ' + it[2] + ' places</button></div></div>';
    }).join('');
    modal.innerHTML = '<div class="fc-sheet" style="--g1:' + o.g[0] + ';--g2:' + o.g[1] + '"><div class="fc-sh-head"><button type="button" class="fc-x" aria-label="Close">\u00D7</button><h3>' + o.t + '</h3><p>' + o.s + '</p><span class="code">' + o.code + '</span></div><div class="fc-items">' + items + '</div><p class="fc-note">Sample prices for this showcase. Actual prices are on each restaurant menu.</p></div>';
    modal.querySelector('.fc-x').addEventListener('click', closeModal);
    modal.querySelectorAll('.go').forEach(function (b) {
      b.addEventListener('click', function () {
        closeModal();
        var inp = document.querySelector('.search input'); if (inp) inp.value = '';
        setChip(b.getAttribute('data-c'));
        var g = document.querySelector('.section-heading'); if (g) g.scrollIntoView({ behavior: 'smooth', block: 'start' });
      });
    });
    requestAnimationFrame(function () { modal.classList.add('open'); });
    document.body.style.overflow = 'hidden';
  }
  function closeModal() { if (modal) { modal.classList.remove('open'); document.body.style.overflow = ''; } }

  function mosaic() {
    var h = document.querySelector('.menu-heading'), imgs = document.querySelectorAll('.menu-card .food-photo');
    if (!h || !imgs.length) return;
    var m = document.createElement('div'); m.className = 'fc-mosaic';
    for (var i = 0; i < Math.min(5, imgs.length); i++) { var t = document.createElement('div'); t.style.backgroundImage = 'url("' + imgs[i].getAttribute('src') + '")'; m.appendChild(t); }
    h.insertBefore(m, h.firstChild);
  }

  function copyright(fixed) {
    var txt = '\u00A9 ' + new Date().getFullYear() + ' <b>Foodies Corner</b>. Designed and developed by <b>' + OWNER + '</b>. All rights reserved.';
    var done = false;
    document.querySelectorAll('.copyright').forEach(function (c) { c.innerHTML = txt; done = true; });
    document.querySelectorAll('footer').forEach(function (f) {
      if (f.querySelector('.copyright')) return;
      if (f.textContent.indexOf('\u00A9') > -1) { f.innerHTML = '<p>' + txt + '</p>'; done = true; }
    });
    if (!done) { var d = document.createElement('div'); d.className = 'fc-foot' + (fixed ? ' fix' : ''); d.innerHTML = txt; document.body.appendChild(d); }
  }

  function init() {
    var nav = document.querySelector('.navbar');
    if (nav) { var f = function () { nav.classList.toggle('fc-scrolled', window.scrollY > 10); }; f(); window.addEventListener('scroll', f, { passive: true }); }
    var hero = document.querySelector('.hero');
    if (hero) { showcase(hero); trust(hero); offers(); }
    mosaic();
    var auth = !!document.querySelector('.login-container,.register-container,.edit-container,.profile-container,.confirmation-container,.success-container');
    copyright(auth);

    readCards();
    document.querySelectorAll('.category').forEach(function (c) {
      c.setAttribute('role', 'button'); c.tabIndex = 0;
      if (lab(c) === 'All') c.classList.add('fc-on');
      var go = function () { var i = document.querySelector('.search input'); if (i) i.value = ''; setChip(lab(c)); };
      c.addEventListener('click', go);
      c.addEventListener('keydown', function (e) { if (e.key === 'Enter') go(); });
    });
    var inp = document.querySelector('.search input');
    if (inp) inp.addEventListener('input', apply);

    var els = document.querySelectorAll('.restaurant-card,.menu-card,.restaurant-group,.checkout-card,.cart-item,.fc-offer');
    if ('IntersectionObserver' in window && !calm) {
      var io = new IntersectionObserver(function (entries) {
        var n = 0;
        entries.forEach(function (e) {
          if (!e.isIntersecting) return;
          e.target.style.animationDelay = (n++ * 45) + 'ms';
          e.target.classList.remove('fc-wait'); e.target.classList.add('fc-in'); io.unobserve(e.target);
        });
      }, { threshold: 0.06, rootMargin: '0px 0px -20px 0px' });
      els.forEach(function (el) { el.classList.add('fc-wait'); io.observe(el); });
    }
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init); else init();
})();