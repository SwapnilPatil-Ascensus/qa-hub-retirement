(function () {
  'use strict';

  var state = {
    cfg: null,
    catalog: null,
    bookmarks: null,
    gaps: null,
    media: null,
    istData: null,
    istForm: {
      ccId: '23',
      installationType: 'Startup',
      planType: '',
      managedAccountProvider: '',
      storyId: '',
      businessName: '',
      advisorFirstName: 'Swapnil',
      advisorLastName: 'Patil',
      advisorEmailAddress: 'swapnil.patil@ascensus.com'
    },
    storyTab: 'current',
    storyProd: 'all',
    storyVerdict: 'all',
    storyQuery: '',
    activeRoute: '#/home',
    ttsUtterance: null,
    ttsPlaying: false
  };

  function $(sel, root) { return (root || document).querySelector(sel); }
  function $$(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }
  function esc(s) {
    return String(s == null ? '' : s)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
  }
  function enc(p) { return String(p || '').split('/').map(encodeURIComponent).join('/'); }
  function jget(u) { return fetch(u).then(function (r) { if (!r.ok) throw new Error('HTTP ' + r.status); return r.json(); }); }
  function tget(u) { return fetch(u).then(function (r) { if (!r.ok) throw new Error('HTTP ' + r.status); return r.text(); }); }
  function jpost(u, body, extraHeaders) {
    var headers = Object.assign({ 'Content-Type': 'application/json' }, extraHeaders || {});
    return fetch(u, { method: 'POST', headers: headers, body: JSON.stringify(body) }).then(function (r) { return r.json(); });
  }

  function toast(msg) {
    var t = $('#toast');
    t.textContent = msg;
    t.classList.add('on');
    clearTimeout(toast._t);
    toast._t = setTimeout(function () { t.classList.remove('on'); }, 1800);
  }

  function copyText(txt, label) {
    if (navigator.clipboard && navigator.clipboard.writeText) {
      navigator.clipboard.writeText(txt).then(function () { toast(label || 'Copied to clipboard'); });
    } else {
      toast('Clipboard unavailable');
    }
  }

  /* ---------- Theme, Scale, Reader & Listen ---------- */
  function initPreferences() {
    var theme = localStorage.getItem('qahub_theme') || 'cream';
    var scale = localStorage.getItem('qahub_scale') || 'm';
    var reader = localStorage.getItem('qahub_reader') === '1';
    applyTheme(theme);
    applyScale(scale);
    if (reader) document.body.classList.add('reader-mode');
    syncPrefButtons();

    $$('[data-theme-set]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        applyTheme(btn.getAttribute('data-theme-set'));
        syncPrefButtons();
      });
    });
    $$('[data-scale-set]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        applyScale(btn.getAttribute('data-scale-set'));
        syncPrefButtons();
      });
    });
    $('#btn-reader').addEventListener('click', function () {
      document.body.classList.toggle('reader-mode');
      localStorage.setItem('qahub_reader', document.body.classList.contains('reader-mode') ? '1' : '0');
      syncPrefButtons();
    });
    $('#btn-sidebar').addEventListener('click', function () {
      document.body.classList.toggle('side-collapsed');
    });
    $('#btn-listen-toggle').addEventListener('click', function () {
      $('#listen-bar').classList.toggle('hidden');
    });
    $('#tts-close').addEventListener('click', function () {
      stopTts();
      $('#listen-bar').classList.add('hidden');
    });
    $('#tts-play').addEventListener('click', playArticleTts);
    $('#tts-pause').addEventListener('click', function () {
      if (!window.speechSynthesis) return;
      if (window.speechSynthesis.paused) { window.speechSynthesis.resume(); $('#tts-status').textContent = 'Reading...'; }
      else if (window.speechSynthesis.speaking) { window.speechSynthesis.pause(); $('#tts-status').textContent = 'Paused'; }
    });
    $('#tts-stop').addEventListener('click', stopTts);
    populateTtsVoices();
    if (window.speechSynthesis) {
      window.speechSynthesis.onvoiceschanged = populateTtsVoices;
    }
  }

  function scoreVoice(v) {
    var n = (v.name || '') + ' ' + (v.lang || '');
    var score = 0;
    if (/en-US/i.test(v.lang)) score += 50;
    else if (/^en(-|_)/i.test(v.lang)) score += 30;
    if (/natural/i.test(n)) score += 40;
    if (/neural/i.test(n)) score += 35;
    if (/aria|jenny|guy|sara|andrew|emma|michelle|ryan/i.test(n)) score += 25;
    if (/microsoft/i.test(n)) score += 10;
    if (/google/i.test(n)) score += 5;
    if (v.localService) score += 2;
    return score;
  }

  function populateTtsVoices() {
    var sel = $('#tts-voice');
    if (!sel || !window.speechSynthesis) return;
    var voices = (window.speechSynthesis.getVoices() || []).slice().sort(function (a, b) {
      return scoreVoice(b) - scoreVoice(a);
    });
    var saved = localStorage.getItem('qahub_tts_voice') || '';
    var html = '<option value="">Auto (smoothest Natural/Neural)</option>';
    voices.forEach(function (v, i) {
      var id = String(i) + '|' + v.name + '|' + v.lang;
      var label = v.name + ' · ' + v.lang + (scoreVoice(v) >= 80 ? ' ★' : '');
      html += '<option value="' + id.replace(/"/g, '') + '">' + label.replace(/</g, '') + '</option>';
    });
    sel.innerHTML = html;
    if (saved) {
      for (var j = 0; j < sel.options.length; j++) {
        if (sel.options[j].value.indexOf('|' + saved + '|') >= 0 || sel.options[j].value.endsWith('|' + saved) || sel.options[j].text.indexOf(saved) === 0) {
          sel.selectedIndex = j;
          break;
        }
      }
    }
    sel.onchange = function () {
      var v = sel.value.split('|')[1] || '';
      localStorage.setItem('qahub_tts_voice', v);
    };
  }

  function pickTtsVoice() {
    if (!window.speechSynthesis) return null;
    var voices = window.speechSynthesis.getVoices() || [];
    var sel = $('#tts-voice');
    if (sel && sel.value) {
      var parts = sel.value.split('|');
      var byName = voices.find(function (v) { return v.name === parts[1] && v.lang === parts[2]; });
      if (byName) return byName;
    }
    return voices.slice().sort(function (a, b) { return scoreVoice(b) - scoreVoice(a); })[0] || null;
  }

  function applyTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('qahub_theme', theme);
  }
  function applyScale(scale) {
    document.documentElement.setAttribute('data-scale', scale);
    localStorage.setItem('qahub_scale', scale);
  }
  function syncPrefButtons() {
    var t = document.documentElement.getAttribute('data-theme');
    var s = document.documentElement.getAttribute('data-scale');
    $$('[data-theme-set]').forEach(function (b) { b.classList.toggle('on', b.getAttribute('data-theme-set') === t); });
    $$('[data-scale-set]').forEach(function (b) { b.classList.toggle('on', b.getAttribute('data-scale-set') === s); });
    $('#btn-reader').classList.toggle('on', document.body.classList.contains('reader-mode'));
  }

  function collectReadableText(root) {
    var clone = root.cloneNode(true);
    $$('[aria-hidden="true"], pre, .mermaid, script, style, button, .tabs, .row.no-read', clone).forEach(function (el) { el.remove(); });
    return (clone.innerText || clone.textContent || '').replace(/\s+/g, ' ').trim();
  }

  function stopTts() {
    if (window.speechSynthesis) window.speechSynthesis.cancel();
    state.ttsPlaying = false;
    $('#tts-status').innerHTML = 'Stopped · Edge Read Aloud shortcut: <strong>Ctrl+Shift+U</strong>';
  }

  function playArticleTts() {
    if (!window.speechSynthesis) {
      $('#tts-status').textContent = 'Browser Speech API unavailable — use Edge Ctrl+Shift+U';
      return;
    }
    stopTts();
    var art = $('#hub-article');
    var txt = collectReadableText(art);
    if (!txt) { $('#tts-status').textContent = 'Nothing readable on screen'; return; }
    var u = new SpeechSynthesisUtterance(txt.slice(0, 12000));
    u.rate = parseFloat($('#tts-rate').value || '1');
    u.pitch = 1;
    try {
      var prefer = pickTtsVoice();
      if (prefer) u.voice = prefer;
      $('#tts-status').textContent = 'Reading with ' + (prefer ? prefer.name : 'default') + '... (Edge Ctrl+Shift+U is smoother)';
    } catch (e) {
      $('#tts-status').textContent = 'Reading current section aloud...';
    }
    u.onend = function () { state.ttsPlaying = false; $('#tts-status').textContent = 'Finished reading section'; };
    u.onerror = function () { state.ttsPlaying = false; $('#tts-status').textContent = 'Playback stopped'; };
    state.ttsPlaying = true;
    window.speechSynthesis.speak(u);
  }

  /* ---------- Lightbox ---------- */
  function openLightbox(src, caption) {
    $('#lb-img').src = src;
    $('#lb-img').alt = caption || 'Preview';
    $('#lb-caption').textContent = caption || '';
    $('#lb-open').href = src;
    $('#lightbox').classList.remove('hidden');
  }
  function closeLightbox() { $('#lightbox').classList.add('hidden'); $('#lb-img').src = ''; }
  $('#lb-close').addEventListener('click', closeLightbox);
  $('#lightbox').addEventListener('click', function (e) { if (e.target.id === 'lightbox') closeLightbox(); });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') closeLightbox();
    if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') { e.preventDefault(); $('#q').focus(); }
  });

  /* ---------- Mermaid Rendering ---------- */
  function initMermaid() {
    if (window.mermaid) {
      window.mermaid.initialize({
        startOnLoad: false,
        theme: 'base',
        securityLevel: 'loose',
        themeVariables: {
          primaryColor: '#e7f0fa',
          primaryTextColor: '#182c42',
          primaryBorderColor: '#245b8f',
          lineColor: '#4b5565',
          secondaryColor: '#fdf1d6',
          tertiaryColor: '#dff3e8',
          fontFamily: 'Verdana, Segoe UI, sans-serif'
        }
      });
    }
  }

  function renderMermaids(root) {
    if (!window.mermaid) return;
    var nodes = $$('.mermaid', root || document);
    if (!nodes.length) return;
    nodes.forEach(function (n, idx) {
      if (!n.getAttribute('data-processed')) {
        var code = n.textContent;
        var id = 'mmd-' + Date.now() + '-' + idx;
        try {
          window.mermaid.render(id, code).then(function (res) {
            n.innerHTML = res.svg;
            n.setAttribute('data-processed', '1');
            n.setAttribute('aria-hidden', 'true');
          }).catch(function () {
            n.innerHTML = '<pre><code>' + esc(code) + '</code></pre>';
          });
        } catch (err) {
          // fallback for older mermaid signature
          try {
            window.mermaid.init(undefined, n);
          } catch (e2) { }
        }
      }
    });
  }

  function diagramFigure(title, code, caption) {
    return '<figure class="diagram-card">' +
      '<div class="diagram-title">' + esc(title) + '</div>' +
      '<div class="mermaid" aria-hidden="true">' + esc(code) + '</div>' +
      '<figcaption><strong>Plain-English Summary (Read Aloud):</strong> ' + esc(caption) + '</figcaption>' +
      '</figure>';
  }

  /* ---------- Markdown Renderer ---------- */
  function norm(base, rel) {
    rel = String(rel || '').replace(/\\/g, '/').split('#')[0];
    var parts = (rel.charAt(0) === '/' ? [] : String(base || '').split('/').filter(Boolean)).concat(rel.split('/'));
    var out = [];
    parts.forEach(function (s) { if (s === '..') out.pop(); else if (s && s !== '.') out.push(s); });
    return out.join('/');
  }

  function isImg(p) { return /\.(png|jpe?g|gif|svg|webp)$/i.test(p); }

  function resolveHref(u, ctx) {
    if (/^https?:/i.test(u)) return { href: u, ext: true };
    if (u.charAt(0) === '#') return { href: u, ext: false };
    if (/^[a-z]:/i.test(u) || /^mailto:/i.test(u)) return { href: '#', ext: false };
    var p = norm(ctx.dir, decodeURIComponent(u));
    if (/\.(html?|pdf|docx|xlsx|mp4|webm)$/i.test(p)) return { href: '/f/' + ctx.root + '/' + enc(p), ext: true };
    return { href: '#/view/' + ctx.root + '/' + enc(p), ext: false };
  }

  function inlineMd(s, ctx) {
    var codes = [];
    s = String(s || '').replace(/`([^`]+)`/g, function (m, c) { codes.push(c); return '\u0001' + (codes.length - 1) + '\u0001'; });
    s = esc(s);
    s = s.replace(/!\[([^\]]*)\]\(([^)\s]+)\)/g, function (m, a, u) {
      var src = /^https?:/i.test(u) ? u : '/f/' + ctx.root + '/' + enc(norm(ctx.dir, decodeURIComponent(u.replace(/&amp;/g, '&'))));
      return '<img alt="' + a + '" src="' + src + '" data-lightbox="1">';
    });
    s = s.replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, function (m, t, u) {
      var r = resolveHref(u.replace(/&amp;/g, '&'), ctx);
      return '<a href="' + r.href + '"' + (r.ext ? ' target="_blank" rel="noopener"' : '') + '>' + t + '</a>';
    });
    s = s.replace(/(^|[\s>(])(https?:\/\/[^\s<)]+[^\s<).,;])/g, '$1<a href="$2" target="_blank" rel="noopener">$2</a>');
    s = s.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
    s = s.replace(/\u0001(\d+)\u0001/g, function (m, i) {
      var v = codes[+i];
      return '<code class="copyable" title="Click to copy" data-copy-val="' + esc(v) + '" role="button" tabindex="0">' + esc(v) + '</code>';
    });
    return s;
  }

  function mdToHtml(text, ctx) {
    var L = String(text || '').replace(/\r/g, '').split('\n'), o = [], i = 0, list = [];
    function closeLists(to) { while (list.length > to) o.push('</' + list.pop() + '>'); }
    while (i < L.length) {
      var ln = L[i];
      var mFence = ln.match(/^```(\w*)/);
      if (mFence) {
        closeLists(0);
        var lang = (mFence[1] || '').toLowerCase();
        var b = []; i++;
        while (i < L.length && !/^```/.test(L[i])) { b.push(L[i]); i++; }
        i++;
        if (lang === 'mermaid') {
          o.push('<figure class="diagram-card"><div class="mermaid" aria-hidden="true">' + esc(b.join('\n')) + '</div></figure>');
        } else {
          o.push('<pre aria-hidden="true"><button type="button" class="copy-btn" data-copy-pre="1">Copy</button><code>' + esc(b.join('\n')) + '</code></pre>');
        }
        continue;
      }
      if (/^\s*\|/.test(ln)) {
        closeLists(0);
        var rows = [];
        while (i < L.length && /^\s*\|/.test(L[i])) { rows.push(L[i]); i++; }
        var cells = function (r) { return r.trim().replace(/^\||\|$/g, '').split('|').map(function (c) { return c.trim(); }); };
        var h = cells(rows[0]);
        var body = rows.slice(1).filter(function (r) { return !/^\s*\|\s*:?-/.test(r); });
        o.push('<div class="tw"><table><thead><tr>' + h.map(function (c) { return '<th>' + inlineMd(c, ctx) + '</th>'; }).join('') + '</tr></thead><tbody>' +
          body.map(function (r) { return '<tr>' + cells(r).map(function (c) { return '<td>' + inlineMd(c, ctx) + '</td>'; }).join('') + '</tr>'; }).join('') +
          '</tbody></table></div>');
        continue;
      }
      var mh = ln.match(/^(#{1,4})\s+(.+)/);
      if (mh) { closeLists(0); var n = mh[1].length; o.push('<h' + n + '>' + inlineMd(mh[2], ctx) + '</h' + n + '>'); i++; continue; }
      if (/^\s*---+\s*$/.test(ln)) { closeLists(0); o.push('<hr>'); i++; continue; }
      if (/^\s*>\s?/.test(ln)) {
        closeLists(0); var bq = [];
        while (i < L.length && /^\s*>\s?/.test(L[i])) { bq.push(L[i].replace(/^\s*>\s?/, '')); i++; }
        o.push('<div class="callout info">' + bq.map(function (x) { return inlineMd(x, ctx); }).join('<br>') + '</div>');
        continue;
      }
      var mu = ln.match(/^(\s*)[-*]\s+(.+)/), mo = ln.match(/^(\s*)\d+\.\s+(.+)/);
      if (mu || mo) {
        var tag = mu ? 'ul' : 'ol', ind = (mu || mo)[1].length, txt = (mu || mo)[2];
        var d = Math.floor(ind / 2) + 1;
        while (list.length > d) o.push('</' + list.pop() + '>');
        if (list.length < d || list[list.length - 1] !== tag) { closeLists(d - 1); list.push(tag); o.push('<' + tag + '>'); }
        var chk = txt.match(/^\[( |x|X)\]\s+(.*)/);
        o.push(chk ? '<li>' + (chk[1] !== ' ' ? '&#9745; ' : '&#9744; ') + inlineMd(chk[2], ctx) + '</li>' : '<li>' + inlineMd(txt, ctx) + '</li>');
        i++; continue;
      }
      if (!ln.trim()) { closeLists(0); i++; continue; }
      closeLists(0);
      var p = [];
      while (i < L.length && L[i].trim() && !/^(```|#{1,4}\s|\s*\||\s*[-*]\s|\s*\d+\.\s|\s*>\s|\s*---+\s*$)/.test(L[i])) {
        p.push(L[i].trim()); i++;
      }
      o.push('<p>' + inlineMd(p.join(' '), ctx) + '</p>');
    }
    closeLists(0);
    return o.join('');
  }

  function wireArticleInteractions(root) {
    $$('pre .copy-btn[data-copy-pre]', root).forEach(function (b) {
      b.addEventListener('click', function () {
        var code = b.parentElement.querySelector('code');
        copyText(code ? code.textContent : '', 'Code copied');
      });
    });
    $$('img[data-lightbox], .shot-card img, .panel img', root).forEach(function (img) {
      img.addEventListener('click', function () { openLightbox(img.src, img.alt || img.title || 'Image Preview'); });
    });
    $$('[data-copy-val]', root).forEach(function (b) {
      b.addEventListener('click', function (e) { e.stopPropagation(); copyText(b.getAttribute('data-copy-val'), 'Copied'); });
      b.addEventListener('keydown', function (e) {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          copyText(b.getAttribute('data-copy-val'), 'Copied');
        }
      });
    });
    $$('[data-expand-all]', root).forEach(function (b) {
      b.addEventListener('click', function () {
        $$('details.acc', root).forEach(function (d) { d.open = true; });
      });
    });
    $$('[data-collapse-all]', root).forEach(function (b) {
      b.addEventListener('click', function () {
        $$('details.acc', root).forEach(function (d) { d.open = false; });
      });
    });
    renderMermaids(root);
  }

  /* ---------- Navigation ---------- */
  function buildNav() {
    var html = '' +
      '<div class="nav-sec">Workspace</div>' +
      navLink('#/home', 'Home & Stories', '') +
      navLink('#/doe/overview', 'DOE Hub', 'doe') +
      navLink('#/ist/overview', 'IST Hub', 'ist') +
      navLink('#/logrocket/overview', 'LogRocket Hub', 'lr') +
      navLink('#/manual/overview', 'Manual regression (Ravens)', 'tpl') +
      '<div class="nav-sec">Architecture & KB</div>' +
      navLink('#/systems', 'Systems, APIs & DBs', 'sys') +
      navLink('#/recordings', 'Recordings & Gaps', 'kb') +
      navLink('#/access', 'Access & Bookmarks', 'doe') +
      '<div class="nav-sec">Standards & Recovery</div>' +
      navLink('#/standards', 'Templates & AI Rebuild', 'tpl') +
      navLink('#/explorer/kb/', 'Knowledge Base Files', 'kb') +
      navLink('#/view/kb/onboarding-kb/LEARN.md', 'Learn path (step-by-step)', 'kb') +
      navLink('#/view/kb/onboarding-kb/INDEX.md', 'Onboarding KB (weekend)', 'kb');
    $('#navlinks').innerHTML = html;
  }

  function navLink(hash, label, dotClass) {
    return '<a class="nav-link" href="' + hash + '" data-nav="' + hash + '"><span class="dot ' + dotClass + '" aria-hidden="true"></span><span>' + esc(label) + '</span></a>';
  }

  function markActiveNav(hash) {
    var top = hash.split('/').slice(0, 2).join('/');
    $$('.nav-link').forEach(function (a) {
      var target = a.getAttribute('data-nav');
      var on = (hash === target) || (top === '#/doe' && target.indexOf('#/doe') === 0) ||
        (top === '#/ist' && target.indexOf('#/ist') === 0) ||
        (top === '#/logrocket' && target.indexOf('#/logrocket') === 0) ||
        (top === '#/explorer' && target.indexOf('#/explorer') === 0) ||
        (top === '#/manual' && target.indexOf('#/manual') === 0);
      a.classList.toggle('on', on);
    });
  }

  function updateTopStatus() {
    var c = state.cfg;
    if (!c) return;
    var istUp = false;
    (c.products || []).forEach(function (p) {
      (p.apps || []).forEach(function (a) { if (a.id === 'ist-studio') istUp = a.up; });
    });
    var domPill = c.domainBound
      ? '<a class="status-pill ok" href="' + esc(c.domainUrl || ('http://' + c.domain)) + '/" target="_blank" rel="noopener">http://' + esc(c.domain) + ' ACTIVE</a>' +
        '<a class="status-pill info" href="' + esc(c.localhostUrl || ('http://localhost:' + c.port)) + '/" target="_blank" rel="noopener">localhost:' + c.port + '</a>'
      : '<span class="status-pill info" title="Run Setup-QaHubDomain.ps1 once as Admin to enable http://qahub.localhost">localhost:' + c.port + ' (pool 5090-5095) · qahub.localhost Admin setup ready</span>';
    var istPill = istUp
      ? '<span class="status-pill ok">IST link service :5088 UP</span>'
      : '<span class="status-pill warn">IST link service :5088 OFF</span>';
    $('#env-status').innerHTML = domPill + istPill;
  }

  /* ---------- HOME & STORIES HUB ---------- */
  function renderHome() {
    var art = $('#hub-article');
    art.innerHTML = '<div class="hero"><h1>QA Hub — Retirement QA Home</h1>' +
      '<p>One calm, dyslexia-friendly portal for DOE, IST, LogRocket, Systems Knowledge Base, KT Recordings, and Story Lifecycle tracking. QA Only — Never open PRO or touch TFS.</p>' +
      '<div class="hero-badges" aria-hidden="true">' +
      '<span class="hbadge">Unified Repo: C:\\Development\\workspace\\qa-hub</span>' +
      '<span class="hbadge">Edge Read Aloud: Ctrl+Shift+U</span>' +
      '<span class="hbadge">Word Reports: Header + Page X of Y</span>' +
      '</div></div><div id="home-body"><p>Loading dashboard...</p></div>';

    Promise.all([
      jget('/api/stories/catalog'),
      jget('/api/bookmarks'),
      jget('/api/gaps')
    ]).then(function (res) {
      state.catalog = res[0];
      state.bookmarks = res[1];
      state.gaps = res[2];
      drawHomeBody();
    }).catch(function (err) {
      $('#home-body').innerHTML = '<div class="callout bad">Failed loading dashboard data: ' + esc(err.message) + '</div>';
    });
  }

  function drawHomeBody() {
    var cat = state.catalog || [];
    var currentCount = cat.filter(function (s) { return !s.archived; }).length;
    var archCount = cat.filter(function (s) { return s.archived; }).length;
    var openGaps = (state.gaps || []).filter(function (g) { return g.status !== 'Resolved'; }).length;

    var istStudio = null;
    (state.cfg.products || []).forEach(function (p) {
      (p.apps || []).forEach(function (a) { if (a.id === 'ist-studio') istStudio = a; });
    });

    var domainCallout = state.cfg.domainBound ? '' :
      '<div class="callout info"><strong>Enable Custom Domain http://' + esc(state.cfg.domain) + ':</strong> ' +
      'Right-click PowerShell -> <em>Run as Administrator</em> once, then execute <code>cd C:\\Development\\workspace\\qa-hub; .\\Setup-QaHubDomain.ps1</code>. Afterwards <code>.\\Start-QaHub.ps1</code> opens <code>http://qahub.localhost/</code> automatically.</div>';

    var html = domainCallout +
      '<div class="kpi-strip">' +
        '<div class="kpi"><div class="val">' + currentCount + '</div><div class="lbl">Current Stories</div></div>' +
        '<div class="kpi"><div class="val">' + archCount + '</div><div class="lbl">Archived Stories</div></div>' +
        '<div class="kpi"><div class="val">314 / 65</div><div class="lbl">IST Command Center / Shapes</div></div>' +
        '<div class="kpi"><div class="val">1,552</div><div class="lbl">Confluence & KB Docs</div></div>' +
        '<div class="kpi"><div class="val">' + openGaps + '</div><div class="lbl">Open Scrum KT Questions</div></div>' +
      '</div>';

    // Product Launcher Cards
    html += '<h2>Product Workspaces & Launchers</h2><div class="cards">' +
      '<div class="card tone-blue"><h3>DOE (Group 1, 2 & 2.2)</h3>' +
      '<p>Individual(k), BAML, ShareBuilder, Sales Portal, SQL Plan States & OTP, DocuSign, Template A/B Welcome emails.</p>' +
      '<div class="row no-read"><a class="btn pri sm" href="#/doe/overview">Open DOE Hub</a>' +
      '<a class="btn sm" href="#/doe/qalinks">QA Apps</a><a class="btn sm" href="#/doe/sql">Live SQL</a>' +
      '<a class="btn sm" href="#/doe/road-to-pro">Road to PRO data</a></div></div>' +

      '<div class="card tone-purple"><h3>IST (Investment Selection Tool)</h3>' +
      '<p>Create and track QA IST links inside QA Hub, using the command center as the baseline. Partner-dashboard notes and key IST docs live in the same tab set.</p>' +
      '<div class="row no-read"><a class="btn pri sm" href="#/ist/overview">Open IST Hub</a>' +
      '<a class="btn sm" href="#/ist/links">Create &amp; Links</a>' +
      '<a class="btn sm" href="#/ist/road-to-pro">Road to PRO data</a>' +
      '<a class="btn sm" href="#/ist/knowledge">Knowledge</a>' +
      (istStudio && !istStudio.up ? '<button type="button" class="btn sm" id="btn-start-studio">Start IST link service</button>' : '') +
      '</div></div>' +

      '<div class="card tone-amber"><h3>LogRocket PII Masking</h3>' +
      '<p>Verify <code>smallbusinessonboarding-qa</code> replays for Masked (███), Empty/Blank observation, or Cleartext failures.</p>' +
      '<div class="row no-read"><a class="btn pri sm" href="#/logrocket/overview">Open LogRocket Hub</a>' +
      '<a class="btn sm" href="https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions" target="_blank" rel="noopener">Open LogRocket QA</a></div></div>' +

      '<div class="card tone-green"><h3>Learn path (step-by-step)</h3>' +
      '<p>Picture-first onboarding KB: why the apps exist, IST then DOE atlases, glossary, Road to PRO packs. One page at a time with Next links.</p>' +
      '<div class="row no-read"><a class="btn pri sm" href="#/view/kb/onboarding-kb/LEARN.md">Start Learn path</a>' +
      '<a class="btn sm" href="#/view/kb/onboarding-kb/INDEX.md">Full KB index</a></div></div>' +

      '<div class="card tone-blue"><h3>Manual regression (Team Ravens)</h3>' +
      '<p>Group 1 landings, G2 portals, Sales Portal combination matrix, IST CC23 — browse cases, QA links, reference screenshots. TFS paste copies strip private-repo paths.</p>' +
      '<div class="row no-read"><a class="btn pri sm" href="#/manual/overview">Open manual suite</a>' +
      '<a class="btn sm" href="#/manual/tfs-pack">File in TFS (exports)</a>' +
      '<a class="btn sm" href="#/manual/index">All cases</a></div></div>' +
    '</div>';

    // Quick Environment Bookmarks Accordion
    html += '<details class="acc" open><summary>Quick Bookmarks by Environment (QA · DEV · Tools · PRO Swapnil Only)</summary>' +
      '<div class="acc-body">' + renderQuickBookmarks() + '</div></details>';

    // Stories Registry with Current / Archived Tabs
    html += '<h2>Stories & Release Lifecycle Registry</h2>' +
      '<p class="note">Every story ends in a tabbed HTML report + Word <code>.docx</code> (running header &amp; Page X of Y) + TFS draft. Archive implemented stories to keep Current clean. <a href="/stories-home" target="_blank" rel="noopener">Open Standalone Stories Page</a></p>' +
      '<div class="tabs no-read">' +
        '<button type="button" class="tab-btn ' + (state.storyTab === 'current' ? 'on' : '') + '" data-stab="current">Current Stories (' + currentCount + ')</button>' +
        '<button type="button" class="tab-btn ' + (state.storyTab === 'archived' ? 'on' : '') + '" data-stab="archived">Archived (' + archCount + ')</button>' +
      '</div>' +
      '<div class="row no-read">' +
        '<input class="f" id="st-q" placeholder="Filter by story #, title, sprint, summary..." value="' + esc(state.storyQuery) + '">' +
        '<select class="f" id="st-prod"><option value="all">All Products</option><option value="DOE">DOE</option><option value="DOE Prod Checkout">DOE Prod Checkout</option><option value="IST">IST</option><option value="LogRocket">LogRocket</option></select>' +
        '<select class="f" id="st-verd"><option value="all">All Verdicts</option><option value="PASS">PASS</option><option value="FAIL">FAIL</option><option value="OBS">OBS</option><option value="IN PROGRESS">IN PROGRESS</option><option value="NOT RUN">NOT RUN</option></select>' +
      '</div>' +
      '<div id="stories-list"></div>';

    var body = $('#home-body');
    body.innerHTML = html;
    $('#st-prod').value = state.storyProd;
    $('#st-verd').value = state.storyVerdict;

    if ($('#btn-start-studio')) {
      $('#btn-start-studio').addEventListener('click', function () {
        jpost('/api/start', { product: 'ist', app: 'ist-studio' }).then(function (r) {
          toast(r.message || 'Starting IST Studio...');
          setTimeout(refreshConfig, 4000);
        });
      });
    }

    $$('[data-stab]').forEach(function (b) {
      b.addEventListener('click', function () {
        state.storyTab = b.getAttribute('data-stab');
        drawHomeBody();
      });
    });
    $('#st-q').addEventListener('input', function (e) { state.storyQuery = e.target.value; drawStoriesList(); });
    $('#st-prod').addEventListener('change', function (e) { state.storyProd = e.target.value; drawStoriesList(); });
    $('#st-verd').addEventListener('change', function (e) { state.storyVerdict = e.target.value; drawStoriesList(); });

    drawStoriesList();
    wireArticleInteractions(body);
  }

  function renderQuickBookmarks() {
    var groups = (state.bookmarks && state.bookmarks.groups) || [];
    var quickHtml = '<div class="cards">';
    groups.forEach(function (g) {
      var tone = g.env === 'QA' ? 'tone-blue' : g.env === 'DEV' ? 'tone-amber' : g.env === 'PRO' ? 'tone-red' : 'tone-green';
      quickHtml += '<div class="card ' + tone + '"><h3>' + esc(g.title) + ' <span class="pill">' + esc(g.env) + '</span></h3>' +
        '<p class="note">' + esc(g.note) + '</p><div class="row no-read">';
      g.links.slice(0, 6).forEach(function (l) {
        if (g.env === 'PRO') {
          quickHtml += '<span class="pill bad" title="PRO: Open manually only on release day">' + esc(l.name) + '</span>';
        } else {
          quickHtml += '<a class="btn sm" href="' + esc(l.url) + '" target="_blank" rel="noopener">' + esc(l.name) + '</a>';
        }
      });
      quickHtml += '</div></div>';
    });
    quickHtml += '</div><p class="note">See every link &amp; copyable FreshService access tickets under <a href="#/access">Access &amp; Bookmarks</a>.</p>';
    return quickHtml;
  }

  function drawStoriesList() {
    var listEl = $('#stories-list');
    if (!listEl) return;
    var q = (state.storyQuery || '').trim().toLowerCase();
    var filtered = (state.catalog || []).filter(function (s) {
      if (state.storyTab === 'archived' && !s.archived) return false;
      if (state.storyTab === 'current' && s.archived) return false;
      if (state.storyProd !== 'all' && s.product !== state.storyProd) return false;
      if (state.storyVerdict !== 'all' && s.verdict !== state.storyVerdict) return false;
      if (q) {
        var hay = [s.key, s.taskId, s.product, s.title, s.summary, s.sprint, s.verdictNote].join(' ').toLowerCase();
        if (hay.indexOf(q) < 0) return false;
      }
      return true;
    });

    if (!filtered.length) {
      listEl.innerHTML = '<div class="callout">No stories match this filter under <strong>' + esc(state.storyTab) + '</strong>.</div>';
      return;
    }

    var cards = '<div class="cards">';
    filtered.forEach(function (s) {
      var tone = s.verdict === 'PASS' ? 'tone-green' : s.verdict === 'FAIL' ? 'tone-red' : s.verdict === 'OBS' ? 'tone-amber' : 'tone-blue';
      var vClass = s.verdict === 'PASS' ? 'ok' : s.verdict === 'FAIL' ? 'bad' : s.verdict === 'OBS' ? 'obs' : 'info';
      cards += '<div class="card ' + tone + '">' +
        '<div class="row" style="justify-content:space-between;margin:0 0 6px">' +
          '<div><span class="pill info">' + esc(s.product) + '</span> <span class="pill">' + esc(s.sprint) + '</span></div>' +
          '<span class="pill ' + vClass + '">' + esc(s.verdict) + '</span>' +
        '</div>' +
        '<h3>Story ' + esc(s.key) + ' — ' + esc(s.title) + '</h3>' +
        '<p>' + esc(s.summary) + '</p>' +
        '<p class="note"><strong>Task:</strong> ' + esc(s.taskId || '—') + ' · <strong>Created:</strong> ' + esc(s.created || '—') +
          ' · <strong>Last Tested:</strong> ' + esc(s.lastTested || '—') + ' · <strong>Evidence:</strong> ' + (s.evidence || 0) + ' files</p>' +
        (s.verdictNote ? '<p class="note"><strong>Result Note:</strong> ' + esc(s.verdictNote) + '</p>' : '') +
        (s.archived && s.archiveNote ? '<p class="note"><strong>Archived (' + esc(s.archivedAt) + '):</strong> ' + esc(s.archiveNote) + '</p>' : '') +
        '<div class="row no-read">' +
          (s.reportHtml ? '<a class="btn pri sm" href="/f/hub/' + enc(s.reportHtml) + '" target="_blank" rel="noopener">HTML Report</a>' : '') +
          (s.reportDocx ? '<a class="btn sm" href="/f/hub/' + enc(s.reportDocx) + '" target="_blank" rel="noopener">Word .docx</a>' : '') +
          (s.commentHtml ? '<a class="btn sm" href="/f/hub/' + enc(s.commentHtml) + '" target="_blank" rel="noopener">TFS Draft</a>' : '') +
          (s.readme ? '<a class="btn sm" href="#/view/hub/' + enc(s.readme) + '">README</a>' : '') +
          '<button type="button" class="btn sm ' + (s.archived ? 'restore-btn' : 'archive-btn') + '" data-toggle-arch="' + esc(s.folder) + '" data-story-key="' + esc(s.key) + '" data-next="' + (s.archived ? '0' : '1') + '">' +
            (s.archived ? 'Restore to Current' : 'Archive Story') +
          '</button>' +
        '</div></div>';
    });
    cards += '</div>';
    listEl.innerHTML = cards;

    $$('[data-toggle-arch]', listEl).forEach(function (b) {
      b.addEventListener('click', function () {
        var folder = b.getAttribute('data-toggle-arch');
        var skey = b.getAttribute('data-story-key');
        var nextArch = b.getAttribute('data-next') === '1';
        var note = '';
        if (nextArch) {
          note = window.prompt('Optional archive note (e.g., Deployed in TrakIT / Sprint):', 'Implemented & verified in PROD.');
          if (note === null) return;
        }
        jpost('/api/stories/status', { key: skey, folder: folder, archived: nextArch, archiveNote: note }, { 'X-QaHub': '1' }).then(function (r) {
          if (r.ok) {
            toast(nextArch ? 'Archived ' + folder + ' & refreshed stories-home.html' : 'Restored ' + folder + ' to Current');
            jget('/api/stories/catalog').then(function (c) { state.catalog = c; drawHomeBody(); });
          } else {
            toast(r.error || 'Update failed');
          }
        });
      });
    });
  }

  /* ---------- DOE HUB ---------- */
  function renderDoe(tab) {
    tab = tab || 'overview';
    var tabs = [
      ['overview', 'Business & Workflows'],
      ['walkthrough', 'Page-by-Page Screenshots'],
      ['qalinks', 'QA Apps Launcher'],
      ['sql', 'Live SQL Plan States'],
      ['road-to-pro', 'Road to PRO test data'],
      ['stories', 'DOE Stories'],
      ['docs', 'Docs & Prod Standard']
    ];
    var hdr = '<div class="hero"><h1>DOE — Digital Onboarding Experience</h1>' +
      '<p>Group 1 (8 Partner Individual(k) landings), Group 2 (BAML &amp; ShareBuilder), and Group 2.2 (Sales Portal). End-to-end Unqork, DocuSign, ARK, PAS, Cliff, Chorus &amp; Welcome Mail flows. QA Only.</p></div>' +
      '<div class="tabs no-read">' + tabs.map(function (t) {
        return '<a class="tab-btn ' + (tab === t[0] ? 'on' : '') + '" href="#/doe/' + t[0] + '">' + esc(t[1]) + '</a>';
      }).join('') + '</div><div id="sub-body"></div>';
    $('#hub-article').innerHTML = hdr;
    var sub = $('#sub-body');

    if (tab === 'overview') {
      var m1 = 'flowchart LR\n  A[Advisor Start<br/>Partner Landing / Sales Portal] --> B[InitializePlanDesign<br/>ARK Plan ID Created]\n  B --> C[Sponsor Invite Mail<br/>OTP / Sign-in]\n  C --> D[Business / EIN / Owners<br/>InitializePlanEstablishment]\n  D --> E[InitializePlanDocuments<br/>PAS -> DocuSign]\n  E --> F[InitiatePlanInstallation<br/>Cliff + Chorus + Welcome Mail]';
      var m2 = 'flowchart TB\n  G{Entry Group} -->|Group 1: 8 Partners| B1[Public Partner Landing<br/>Welcome = Template B + Fax]\n  G -->|Group 2: BAML / ShareBuilder| B2[secure-qa / partner-site<br/>CommandState Sagas + DCA]\n  G -->|Group 2.2: Sales Portal| B3[Unqork Employee Login<br/>Dynamic:Ascensus · Welcome = Template A]';
      sub.innerHTML =
        '<div class="row no-read"><a class="btn pri" href="/f/doe/Docs/guides/DOE-BUSINESS-GUIDE.html" target="_blank" rel="noopener">Open Full DOE in Pictures Guide</a>' +
        '<button type="button" class="btn sm" data-expand-all="1">Expand All</button><button type="button" class="btn sm" data-collapse-all="1">Collapse All</button></div>' +
        diagramFigure('DOE 6-Stage End-to-End Lifecycle', m1,
          'An onboarding moves through six stages: Advisor submits partner or business details, the InitializePlanDesign saga generates an ARK Plan ID, Sponsor receives an invite link and verifies via OTP, Sponsor finishes tax and owner screens, PAS generates the adoption and fee forms for DocuSign signature, and InitiatePlanInstallation indexes the signed PDFs in Cliff, opens Chorus installation work items, and dispatches the Welcome email.') +
        diagramFigure('Group 1 vs Group 2 vs Group 2.2 Differences', m2,
          'Group 1 covers eight public Individual(k) partner landings and sends Welcome Email Template B with the fax line. Group 2 handles BAML Individual(k) and Group plus ShareBuilder via secure-qa and CommandState sagas. Group 2.2 starts in the authenticated Sales Portal using Dynamic:Ascensus and sends Welcome Email Template A.') +
        '<details class="acc" open><summary>Key QA Rules &amp; Gotchas (Learned From Runs &amp; KTs)</summary><div class="acc-body"><ul>' +
        '<li><strong>Unique EIN in QA:</strong> Reusing an existing EIN triggers "Is this the right EIN?" and blocks progression.</li>' +
        '<li><strong>CRD Auto-Fill:</strong> Entering a valid CRD populates Advisor Name, Email, and Phone and may lock Name. Verify both CRD lookup and manual entry paths.</li>' +
        '<li><strong>DocuSign Demo:</strong> Click every "Required - Sign Here" tab (commonly 4 tabs), then Finish -> Ready to Finish? -> Finish so redirect arrives with <code>event=signing_complete</code>.</li>' +
        '<li><strong>Template A vs B:</strong> Group 1 uses Template B (<code>Dear Name</code>, fax 218-855-6010, no Next Steps). Group 2.2 uses Template A (Next Steps with Fort Washington addresses, no fax).</li>' +
        '</ul></div></details>' +
        '<details class="acc"><summary>Live Markdown Preview: DOE State of Work &amp; Plan Ledger</summary><div class="acc-body" id="doe-sow">Loading...</div></details>';
      wireArticleInteractions(sub);
      Promise.all([tget('/f/doe/Docs/STATE-OF-WORK.md'), tget('/f/doe/Docs/PLAN-LEDGER.md')]).then(function (r) {
        $('#doe-sow').innerHTML = mdToHtml(r[0] + '\n\n---\n\n' + r[1], { root: 'doe', dir: 'Docs' });
        wireArticleInteractions($('#doe-sow'));
      }).catch(function () { $('#doe-sow').textContent = 'Unable to load STATE-OF-WORK.md'; });
    } else if (tab === 'walkthrough') {
      sub.innerHTML = '<p>Page-by-page reference screenshots captured across Group 1, Group 2, and Group 2.2 QA environments. Click any screenshot to zoom.</p><div id="doe-shots">Loading gallery...</div>';
      getMedia().then(function (m) {
        var shots = m.doeScreenshots || [];
        if (!shots.length) { $('#doe-shots').innerHTML = '<div class="callout">No DOE screenshots found.</div>'; return; }
        var g = '<div class="gallery">';
        shots.forEach(function (s) {
          var nice = s.name.replace(/\.png$/i, '').replace(/-/g, ' ');
          g += '<figure class="shot-card"><img src="' + s.url + '" alt="' + esc(nice) + '" loading="lazy"><figcaption class="cap"><strong>' + esc(nice) + '</strong></figcaption></figure>';
        });
        g += '</div>';
        $('#doe-shots').innerHTML = g;
        wireArticleInteractions($('#doe-shots'));
      });
    } else if (tab === 'qalinks') {
      sub.innerHTML = '<p>Every DOE QA entry point from <code>products/doe/qa-links.md</code>. Never open PRO from automated sessions.</p><div id="qa-links-tbl">Loading...</div>';
      jget('/api/qalinks').then(function (rows) {
        var t = '<div class="tw"><table><thead><tr><th>Group</th><th>App / Partner</th><th>QA URL</th><th>Action</th></tr></thead><tbody>';
        rows.forEach(function (r) {
          t += '<tr><td><span class="pill info">Group ' + esc(r.group) + '</span></td><td><strong>' + esc(r.app) + '</strong></td>' +
            '<td><code>' + esc(r.url) + '</code></td><td><a class="btn pri sm" href="' + esc(r.url) + '" target="_blank" rel="noopener">Open QA</a></td></tr>';
        });
        t += '</tbody></table></div>';
        $('#qa-links-tbl').innerHTML = t;
      });
    } else if (tab === 'sql') {
      sub.innerHTML = '<div class="row no-read"><button type="button" class="btn pri" id="btn-sql-refresh">Query QA SQL (Msvc_Onboarding Read-Only)</button>' +
        '<span class="note">Server: <code>RDRE1-QDBBEC02,5100</code> · Windows Auth · Zero OTPs or PII displayed</span></div><div id="sql-out"><p class="note">Click above to check SQL connectivity and recent 15 onboarding states.</p></div>';
      var runSql = function () {
        $('#sql-out').innerHTML = '<p>Querying RDRE1-QDBBEC02,5100...</p>';
        jget('/api/sql/status').then(function (res) {
          if (!res.ok) {
            $('#sql-out').innerHTML = '<div class="callout bad">SQL Error: ' + esc(res.error) + '</div>';
            return;
          }
          var t = '<div class="callout ok"><strong>Connected:</strong> ' + esc(res.server) + ' / ' + esc(res.database) + '</div>' +
            '<div class="tw"><table><thead><tr><th>Onboarding ID</th><th>Plan ID</th><th>Type</th><th>Offering</th><th>State</th><th>Docs</th><th>Updated</th></tr></thead><tbody>';
          (res.plans || []).forEach(function (p) {
            var badge = p.state === 'Final' ? 'ok' : (p.state.indexOf('Fail') >= 0 ? 'bad' : 'obs');
            t += '<tr><td><code>' + esc(p.onboardingId) + '</code></td><td><strong>' + esc(p.planId || '—') + '</strong></td><td>' + esc(p.planType || '—') + '</td>' +
              '<td>' + esc(p.offering || '—') + '</td><td><span class="pill ' + badge + '">' + esc(p.state) + '</span></td><td>' + p.docs + '</td><td>' + esc(p.updated) + '</td></tr>';
          });
          t += '</tbody></table></div>';
          $('#sql-out').innerHTML = t;
        });
      };
      $('#btn-sql-refresh').addEventListener('click', runSql);
      runSql();
    } else if (tab === 'road-to-pro') {
      sub.innerHTML =
        '<div class="callout info">Click any <code>backtick value</code> to copy. Change release code <strong>MMDD</strong> for each release day. Agents never open PRO — Swapnil runs PRO manually.</div>' +
        '<div class="row no-read" style="margin:0.5rem 0 1rem">' +
        '<a class="btn sm" href="#/ist/road-to-pro">Open IST Road to PRO pack</a>' +
        '<a class="btn sm" href="#/view/doe/Docs/PROD-TEST-DATA-STANDARD.md">Naming rules (standard)</a>' +
        '</div>' +
        '<div id="doe-road-box">Loading Road to PRO pack...</div>';
      tget('/f/doe/Docs/ROAD-TO-PRO-TEST-DATA.md').then(function (md) {
        $('#doe-road-box').innerHTML = '<div class="panel">' + mdToHtml(md, { root: 'doe', dir: 'Docs' }) + '</div>';
        wireArticleInteractions($('#doe-road-box'));
      }).catch(function () {
        $('#doe-road-box').innerHTML = '<div class="callout bad">Could not load ROAD-TO-PRO-TEST-DATA.md</div>';
      });
    } else if (tab === 'stories') {
      renderProductStories('DOE', sub, 'doe');
    } else if (tab === 'docs') {
      sub.innerHTML = '<div id="doe-docs-box">Loading...</div>';
      Promise.all([
        tget('/f/doe/Docs/PROD-TEST-DATA-STANDARD.md'),
        tget('/f/doe/Docs/DOE-LINKS-DEV-QA-PRO.md')
      ]).then(function (r) {
        $('#doe-docs-box').innerHTML = '<div class="panel">' + mdToHtml(r[0] + '\n\n---\n\n' + r[1], { root: 'doe', dir: 'Docs' }) + '</div>';
        wireArticleInteractions($('#doe-docs-box'));
      });
    }
  }

  /* ---------- IST HUB ---------- */
  function ensureIstData(force) {
    if (state.istData && !force) return Promise.resolve(state.istData);
    return Promise.all([
      jget('/api/commandcenter'),
      jget('/api/ist/links').catch(function () { return []; }),
      jget('/f/ist/IstStudio/App_Data/partner-dashboard.json'),
      jget('/f/ist/IstStudio/App_Data/dashboard-profile.json').catch(function () { return { missing: true }; }),
      jget('/f/ist/IstStudio/App_Data/dashboard-snapshot.json').catch(function () { return { count: 0, plans: [], missing: true }; }),
      jget('/f/ist/IstStudio/App_Data/command-center-reference.json').catch(function () { return { missing: true }; }),
      jget('/api/ist/registry').catch(function () { return { investments: [] }; })
    ]).then(function (res) {
      var snapMap = {};
      ((res[4] && res[4].plans) || []).forEach(function (p) { snapMap[String(p.proposalId)] = p; });
      state.istData = { rows: res[0] || [], links: Array.isArray(res[1]) ? res[1] : [], dashboard: res[2], profile: res[3], snapshot: res[4], snapshotMap: snapMap, reference: res[5], registry: res[6] || { investments: [] } };
      return state.istData;
    });
  }

  function istRowById(id) {
    var rows = (state.istData && state.istData.rows) || [];
    return rows.filter(function (r) { return String(r.id) === String(id); })[0] || null;
  }

  function istIsSpent(run) { return run && (run.status === 'Submitted' || run.status === 'Abandoned'); }

  function istDashboardBadge(run) {
    var p = state.istData && state.istData.snapshotMap ? state.istData.snapshotMap[String(run.salesProposalId)] : null;
    if (!p) return '<span class="pill">Not in export</span>';
    var cls = p.status === 'Complete' ? 'ok' : (p.status === 'Error' ? 'bad' : (p.status === 'Disabled' ? 'obs' : 'info'));
    return '<span class="pill ' + cls + '">' + esc(p.status) + '</span>';
  }

  function istLinkServiceBox() {
    var up = false;
    (state.cfg.products || []).forEach(function (p) {
      (p.apps || []).forEach(function (a) { if (a.id === 'ist-studio') up = a.up; });
    });
    if (up) return '<div class="callout ok"><strong>IST link service is running.</strong> QA Hub is using the local service behind the scenes to create links and keep this machine\'s link history.</div>';
    return '<div class="callout bad"><strong>IST link service is down.</strong> Start it once and then stay in QA Hub. <button type="button" class="btn sm" id="btn-start-ist-service">Start IST link service</button></div>';
  }

  function renderIstOverview(sub) {
    var p = state.istData.profile || {};
    var html = istLinkServiceBox() +
      '<div class="cards">' +
      '<div class="card tone-purple"><h3>Create and reuse QA links</h3><p>Use the same command center baseline we already trust. Proposal ids are generated locally. Reuse links that are still open; mark them Submitted or Abandoned when they are spent.</p><div class="row no-read"><a class="btn pri sm" href="#/ist/links">Open Create &amp; Links</a></div></div>' +
      '<div class="card tone-blue"><h3>Partner dashboard baseline</h3><p>The business creates records on the Partner Dashboard. We copied the form, statuses and export profile into QA Hub so you do not have to leave this app to understand it.</p><div class="row no-read"><a class="btn sm" href="#/ist/knowledge">Open Knowledge</a></div></div>' +
      '<div class="card tone-green"><h3>Command center stays the source of truth</h3><p>The workbook drives the combinations. QA Hub shows the 314 rows, the glossary, the partner notes and the imported workbook reference sheets in one place.</p><div class="row no-read"><a class="btn sm" href="#/ist/cc">Open Command center</a></div></div>' +
      '</div>' +
      '<div class="kpi-strip">' +
      '<div class="kpi"><div class="val">' + (((state.istData && state.istData.rows) || []).length) + '</div><div class="lbl">Command Center Rows</div></div>' +
      '<div class="kpi"><div class="val">' + (((state.istData && state.istData.links) || []).length) + '</div><div class="lbl">Links Stored On This Machine</div></div>' +
      '<div class="kpi"><div class="val">' + esc(p.planCount || '—') + '</div><div class="lbl">Plans In Last Dashboard Export</div></div>' +
      '<div class="kpi"><div class="val">' + esc(p.completedWithPlanId || '—') + '</div><div class="lbl">Export Rows With Plan ID</div></div>' +
      '</div>' +
      '<details class="acc" open><summary>What matters for IST testing</summary><div class="acc-body"><ul>' +
      '<li><strong>Do not click Submit</strong> on Review unless the case is supposed to finish the investment.</li>' +
      '<li><strong>Command center is the baseline</strong>. Product, channel, fiduciary and compensation come from the row.</li>' +
      '<li><strong>Partner dashboard is the business path</strong>. Swagger or this hub are our QA creation paths.</li>' +
      '<li><strong>First-open defects need a fresh link</strong>. Reopening the same token resumes the saved session.</li>' +
      '</ul></div></details>' +
      '<details class="acc"><summary>State of work</summary><div class="acc-body" id="ist-sow">Loading...</div></details>';
    sub.innerHTML = html;
    if ($('#btn-start-ist-service')) {
      $('#btn-start-ist-service').addEventListener('click', function () {
        jpost('/api/start', { product: 'ist', app: 'ist-studio' }).then(function (r) {
          toast(r.message || 'Starting IST link service...');
          setTimeout(function () { refreshConfig().then(function () { renderIst('overview'); }); }, 4000);
        });
      });
    }
    tget('/f/ist/Docs/STATE-OF-WORK.md').then(function (txt) {
      $('#ist-sow').innerHTML = mdToHtml(txt, { root: 'ist', dir: 'Docs' });
      wireArticleInteractions($('#ist-sow'));
    });
    wireArticleInteractions(sub);
  }

  function renderIstLinks(sub) {
    var row = istRowById(state.istForm.ccId) || ((state.istData.rows || [])[0]);
    if (row && !state.istForm.ccId) state.istForm.ccId = String(row.id);
    var links = state.istData.links || [];
    var openHits = row ? links.filter(function (run) { return !istIsSpent(run) && String(run.commandCenterCode) === String(row.id); }) : [];
    var managedValues = ['','None','Creative Planning','Goldman Sachs Managed Advice','Newport Managed Accounts','NGC','Personalized Portfolios','Prime Managed Advice','Target Date Plus'];
    var historyRows = links.map(function (run) {
      var status = run.status || 'Created';
      return '<tr>' +
        '<td>' + esc((run.createdAt || '').replace('T', ' ').slice(0, 16)) + '</td>' +
        '<td><code>' + esc(run.salesProposalId || '') + '</code></td>' +
        '<td>' + esc(run.businessName || '') + '</td>' +
        '<td><button type="button" class="btn sm" data-ist-fill="' + esc(run.commandCenterCode || '') + '">CC ' + esc(run.commandCenterCode || '') + '</button></td>' +
        '<td><select class="f ist-status" data-investment-id="' + esc(run.investmentId) + '">' +
        ['Created','Opened','Walking','Submitted','Abandoned'].map(function (s) { return '<option value="' + s + '"' + (s === status ? ' selected' : '') + '>' + s + '</option>'; }).join('') +
        '</select></td>' +
        '<td>' + istDashboardBadge(run) + '</td>' +
        '<td class="no-read"><div class="row" style="margin:0">' +
          (run.portalLink ? '<a class="btn pri sm" href="' + esc(run.portalLink) + '" target="_blank" rel="noopener">Open</a>' : '') +
          (run.portalLink ? '<button type="button" class="btn sm" data-copy-val="' + esc(run.portalLink) + '">Copy</button>' : '') +
        '</div></td></tr>';
    }).join('');
    var formHtml = istLinkServiceBox() +
      '<div class="cards">' +
      '<div class="card tone-purple"><h3>Create new IST record for plan</h3>' +
      '<p class="note">Partner-style entry, but the command center row stays the baseline so we do not invent illegal combinations.</p>' +
      '<div class="ist-form-grid">' +
        '<div><label>Story ID<input class="f" id="ist-story-id" value="' + esc(state.istForm.storyId || '') + '" placeholder="for example 893804"></label></div>' +
        '<div><label>Business name (optional)<input class="f" id="ist-business-name" value="' + esc(state.istForm.businessName || '') + '" placeholder="Blank uses QA &lt;story&gt; C&lt;row&gt;"></label></div>' +
        '<div><label>Command center row<input class="f" id="ist-cc-id" list="ist-cc-list" value="' + esc(state.istForm.ccId || '') + '" placeholder="23"></label><datalist id="ist-cc-list">' +
          (state.istData.rows || []).slice(0, 314).map(function (r) { return '<option value="' + esc(r.id) + '">' + esc(r.id + ' · ' + r.productName + ' · ' + r.channel + ' · ' + (r.advisorCompensationModel || '')) + '</option>'; }).join('') +
        '</datalist></div>' +
        '<div><label>Installation type<select class="f" id="ist-installation"><option' + (state.istForm.installationType === 'Startup' ? ' selected' : '') + '>Startup</option><option' + (state.istForm.installationType === 'Transfer' ? ' selected' : '') + '>Transfer</option></select></label></div>' +
        '<div><label>Plan type override<select class="f" id="ist-plan-type"><option value="">Use row default</option>' +
          ['401(k)','403(b) ERISA','403(b) Non-ERISA','Cash Balance','401(a)','457(b)'].map(function (v) { return '<option value="' + esc(v) + '"' + (state.istForm.planType === v ? ' selected' : '') + '>' + esc(v) + '</option>'; }).join('') +
        '</select></label></div>' +
        '<div><label>Managed account override<select class="f" id="ist-managed"><option value="">Use row default</option>' +
          managedValues.filter(function (x) { return x; }).map(function (v) { return '<option value="' + esc(v) + '"' + (state.istForm.managedAccountProvider === v ? ' selected' : '') + '>' + esc(v) + '</option>'; }).join('') +
        '</select></label></div>' +
        '<div><label>Advisor first name<input class="f" id="ist-first" value="' + esc(state.istForm.advisorFirstName || '') + '"></label></div>' +
        '<div><label>Advisor last name<input class="f" id="ist-last" value="' + esc(state.istForm.advisorLastName || '') + '"></label></div>' +
        '<div class="span-2"><label>Advisor email<input class="f" id="ist-email" value="' + esc(state.istForm.advisorEmailAddress || '') + '"></label></div>' +
      '</div>' +
      '<div class="row no-read"><button type="button" class="btn pri" id="btn-ist-create">Create QA link</button><button type="button" class="btn sm" id="btn-ist-refresh">Refresh links</button></div>' +
      (openHits.length ? '<div class="callout info"><strong>Reuse before creating another:</strong> ' + openHits.slice(0, 4).map(function (run) { return run.portalLink ? '<a href="' + esc(run.portalLink) + '" target="_blank" rel="noopener">' + esc(run.salesProposalId) + '</a>' : esc(run.salesProposalId); }).join(' · ') + '</div>' : '') +
      '<div id="ist-create-result"></div></div>' +
      '<div class="card tone-blue"><h3>Command center row ' + esc(row ? row.id : '—') + '</h3>' +
      (row ? '<div class="tw"><table><tbody>' +
        '<tr><th>Product</th><td>' + esc(row.productName || '') + '</td></tr>' +
        '<tr><th>Channel</th><td>' + esc(row.channel || '') + '</td></tr>' +
        '<tr><th>Plan type</th><td>' + esc(row.planType || 'blank on row') + '</td></tr>' +
        '<tr><th>Fiduciary</th><td>' + esc((row.fiduciaryServiceType || '') + ' ' + (row.fiduciaryServiceProvider || '')) + '</td></tr>' +
        '<tr><th>Managed account</th><td>' + esc(row.managedAccountProvider || 'blank on row') + '</td></tr>' +
        '<tr><th>Compensation</th><td>' + esc(row.advisorCompensationModel || '') + '</td></tr>' +
        '<tr><th>Fund list</th><td>' + esc(row.fundListName || row.fundListCrm || '') + '</td></tr>' +
        '<tr><th>Experiences</th><td>' + esc([row.fundListExperience, row.modelExperience, row.planDefaultExperience].filter(Boolean).join(' · ')) + '</td></tr>' +
      '</tbody></table></div>' : '<p>Pick a command center row.</p>') +
      '<p class="note">Product, channel, fiduciary and compensation come from the row. Use overrides only for the few fields the sheet leaves blank or the story explicitly changes.</p></div>' +
      '</div>' +
      '<div class="card"><h3>Links created on this machine</h3><p class="note">These links stay in the local runs store. Mark one Submitted when it was actually finished. Dashboard status comes from the last imported CSV export.</p>' +
      '<div class="tw"><table><thead><tr><th>When</th><th>Proposal</th><th>Business</th><th>CC</th><th>Tracker</th><th>Dashboard</th><th>Open</th></tr></thead><tbody>' + historyRows + '</tbody></table></div></div>' +
      (function () {
        var reg = (state.istData && state.istData.registry && state.istData.registry.investments) || [];
        if (!reg.length) return '';
        var regRows = reg.slice().reverse().slice(0, 40).map(function (row) {
          return '<tr><td>' + esc(row.scenarioKey || '') + '</td><td>' + esc(row.commandCenterCode != null ? row.commandCenterCode : '') + '</td><td><code>' + esc(row.proposalId || '') + '</code></td><td><code>' + esc(row.investmentId || '') + '</code></td><td>' + esc(row.purpose || '') + '</td>' +
            '<td class="no-read"><div class="row" style="margin:0">' +
            (row.loadingPageUrl ? '<a class="btn pri sm" href="' + esc(row.loadingPageUrl) + '" target="_blank" rel="noopener">Loading</a>' : '') +
            (row.fundLineupUrl ? '<a class="btn sm" href="' + esc(row.fundLineupUrl) + '" target="_blank" rel="noopener">Lineup</a>' : '') +
            (row.loadingPageUrl ? '<button type="button" class="btn sm" data-copy-val="' + esc(row.loadingPageUrl) + '">Copy</button>' : '') +
            '</div></td></tr>';
        }).join('');
        return '<div class="card tone-green"><h3>Reusable QA investments (registry)</h3><p class="note">No portal tokens. From <code>products/ist/Docs/qa-investment-registry.json</code>. Prefer loadingpage deep links on retsupport-qax.</p>' +
          '<div class="tw"><table><thead><tr><th>Key</th><th>CC</th><th>Proposal</th><th>Investment</th><th>Purpose</th><th>Open</th></tr></thead><tbody>' + regRows + '</tbody></table></div></div>';
      })();
    sub.innerHTML = formHtml;
    if ($('#btn-start-ist-service')) {
      $('#btn-start-ist-service').addEventListener('click', function () {
        jpost('/api/start', { product: 'ist', app: 'ist-studio' }).then(function (r) {
          toast(r.message || 'Starting IST link service...');
          setTimeout(function () { refreshConfig().then(function () { renderIst('links'); }); }, 4000);
        });
      });
    }
    function syncIstForm() {
      state.istForm.storyId = $('#ist-story-id').value;
      state.istForm.businessName = $('#ist-business-name').value;
      state.istForm.ccId = $('#ist-cc-id').value;
      state.istForm.installationType = $('#ist-installation').value;
      state.istForm.planType = $('#ist-plan-type').value;
      state.istForm.managedAccountProvider = $('#ist-managed').value;
      state.istForm.advisorFirstName = $('#ist-first').value;
      state.istForm.advisorLastName = $('#ist-last').value;
      state.istForm.advisorEmailAddress = $('#ist-email').value;
    }
    ['ist-story-id','ist-business-name','ist-installation','ist-plan-type','ist-managed','ist-first','ist-last','ist-email'].forEach(function (id) {
      $( '#' + id ).addEventListener('input', syncIstForm);
      $( '#' + id ).addEventListener('change', syncIstForm);
    });
    $('#ist-cc-id').addEventListener('change', function () { syncIstForm(); renderIst('links'); });
    $('#btn-ist-refresh').addEventListener('click', function () { ensureIstData(true).then(function () { renderIst('links'); }); });
    $('#btn-ist-create').addEventListener('click', function () {
      syncIstForm();
      $('#ist-create-result').innerHTML = '<div class="callout info">Creating the QA link...</div>';
      jpost('/api/ist/links', {
        combinationId: state.istForm.ccId,
        installationType: state.istForm.installationType,
        planType: state.istForm.planType || null,
        managedAccountProvider: state.istForm.managedAccountProvider || null,
        businessName: state.istForm.businessName || null,
        advisorFirstName: state.istForm.advisorFirstName || null,
        advisorLastName: state.istForm.advisorLastName || null,
        advisorEmailAddress: state.istForm.advisorEmailAddress || null,
        storyId: state.istForm.storyId || null
      }, { 'X-QaHub': '1' }).then(function (r) {
        if (r.ok) {
          $('#ist-create-result').innerHTML = '<div class="callout ok"><strong>QA link created.</strong> Proposal <code>' + esc(r.run.salesProposalId) + '</code> · Investment <code>' + esc(r.run.investmentId) + '</code><div class="row no-read"><a class="btn pri sm" href="' + esc(r.run.portalLink) + '" target="_blank" rel="noopener">Open link</a><button type="button" class="btn sm" id="copy-ist-link">Copy link</button></div></div>';
          $('#copy-ist-link').addEventListener('click', function () { copyText(r.run.portalLink, 'Portal link copied'); });
          ensureIstData(true).then(function () { renderIst('links'); });
        } else {
          $('#ist-create-result').innerHTML = '<div class="callout bad">Could not create the link: ' + esc(r.error || 'Unknown error') + '</div>';
        }
      });
    });
    $$('[data-ist-fill]', sub).forEach(function (b) {
      b.addEventListener('click', function () {
        state.istForm.ccId = b.getAttribute('data-ist-fill');
        renderIst('links');
      });
    });
    $$('.ist-status', sub).forEach(function (sel) {
      sel.addEventListener('change', function () {
        jpost('/api/ist/linkstatus', { investmentId: sel.getAttribute('data-investment-id'), status: sel.value }, { 'X-QaHub': '1' }).then(function (r) {
          if (r.ok) { ensureIstData(true).then(function () { renderIst('links'); }); }
          else { toast(r.error || 'Status update failed'); }
        });
      });
    });
    wireArticleInteractions(sub);
  }

  function renderIstCommandCenter(sub) {
    var rows = state.istData.rows || [];
    sub.innerHTML = '<div class="row no-read"><input class="f" id="cc-q" placeholder="Filter command center rows by product, channel, fiduciary, fund list..." value=""></div><div id="cc-tbl"></div>';
    var keys = rows.length ? ['id','productName','channel','planType','fiduciaryServiceType','fiduciaryServiceProvider','managedAccountProvider','advisorCompensationModel','fundListExperience','modelExperience'] : [];
    function draw() {
      var q = ($('#cc-q').value || '').toLowerCase();
      var flt = rows.filter(function (r) { return !q || JSON.stringify(r).toLowerCase().indexOf(q) >= 0; }).slice(0, 150);
      var t = '<p class="note">Showing ' + flt.length + ' of ' + rows.length + ' rows. Use the Create &amp; Links tab to make a link from one of these rows.</p><div class="tw"><table><thead><tr>' +
        keys.map(function (k) { return '<th>' + esc(k) + '</th>'; }).join('') + '<th>Use</th></tr></thead><tbody>' +
        flt.map(function (r) { return '<tr>' + keys.map(function (k) { return '<td>' + esc(r[k] == null ? '' : r[k]) + '</td>'; }).join('') + '<td><a class="btn sm" href="#/ist/links" data-cc-pick="' + esc(r.id) + '">Use row ' + esc(r.id) + '</a></td></tr>'; }).join('') +
        '</tbody></table></div>';
      $('#cc-tbl').innerHTML = t;
      $$('[data-cc-pick]', $('#cc-tbl')).forEach(function (a) {
        a.addEventListener('click', function () { state.istForm.ccId = a.getAttribute('data-cc-pick'); });
      });
    }
    $('#cc-q').addEventListener('input', draw);
    draw();
  }

  function renderIstKnowledge(sub) {
    var p = state.istData.profile || {};
    var ref = state.istData.reference || {};
    var gapCount = ((ref && ref.checklist) || []).reduce(function (n, x) { return n + (((x.items || []).filter(function (i) { return /PENDING/i.test(i.rule || i.column || ''); }).length) || 0); }, 0);
    sub.innerHTML = '<div class="cards">' +
      '<div class="card tone-blue"><h3>Partner dashboard notes</h3><p>How the business creates an IST record, what the Create Plan modal contains, what the statuses mean, and which combinations only fail on QA.</p><div class="row no-read"><a class="btn pri sm" href="#/view/ist/Docs/PARTNER-DASHBOARD.md">Open in hub</a><a class="btn sm" href="/f/ist/Docs/PARTNER-DASHBOARD.md" target="_blank" rel="noopener">Raw markdown</a></div></div>' +
      '<div class="card tone-purple"><h3>Command center guide</h3><p>The workbook is still the baseline. This guide explains which payload fields match which columns and how to rebuild the indexed JSON when the workbook changes.</p><div class="row no-read"><a class="btn pri sm" href="#/view/ist/Docs/COMMAND-CENTER-GUIDE.md">Open in hub</a></div></div>' +
      '<div class="card tone-green"><h3>Glossary</h3><p>Short definitions for Fixed, Pick One, Custom, ML, 3(21), 3(38), QDIA, AFCA and more. This is the page to keep expanding as we learn the business terms.</p><div class="row no-read"><a class="btn pri sm" href="#/view/ist/Docs/IST-GLOSSARY.md">Open in hub</a></div></div>' +
      '<div class="card tone-amber"><h3>Access verification</h3><p>The access/onboarding page is part of the hub too, so the login checks and app availability stay easy to find.</p><div class="row no-read"><a class="btn pri sm" href="/onboarding-access" target="_blank" rel="noopener">Open onboarding access page</a><a class="btn sm" href="#/access">Access tab</a></div></div>' +
      '</div>' +
      '<div class="kpi-strip">' +
      '<div class="kpi"><div class="val">' + esc(p.planCount || '—') + '</div><div class="lbl">Rows In Last Dashboard Export</div></div>' +
      '<div class="kpi"><div class="val">' + esc(((p.commandCenterRowsNoDashboardPlan || []).length) || '—') + '</div><div class="lbl">Command Center Rows With No Dashboard Plan</div></div>' +
      '<div class="kpi"><div class="val">' + esc(((ref.modelSets || []).length) || '—') + '</div><div class="lbl">Model Sets Imported From Workbook</div></div>' +
      '<div class="kpi"><div class="val">' + esc(gapCount || 0) + '</div><div class="lbl">Workbook Lines Still Marked PENDING</div></div>' +
      '</div>' +
      '<details class="acc" open><summary>What we copied from the command center workbook</summary><div class="acc-body"><ul>' +
      '<li><strong>CommandCenter</strong>: 314 indexed rows used to create links.</li>' +
      '<li><strong>Checklist_Procedures</strong>: field-by-field column rules for adding a row.</li>' +
      '<li><strong>modelSets</strong>: grouped model sets per fund list.</li>' +
      '<li><strong>modelsAgeBased</strong>: age-band rows tied to a fund list.</li>' +
      '<li><strong>satelliteFunds</strong>: satellite tickers tied to a fund list.</li>' +
      '</ul><p class="note">The workbook itself still says the instructions for <code>modelsAgeBased</code>, <code>modelSets</code> and <code>satelliteFunds</code> are pending.</p></div></details>';
    wireArticleInteractions(sub);
  }

  function renderIst(tab) {
    tab = tab || 'overview';
    $('#hub-article').innerHTML = '<div class="hero"><h1>IST — Investment Selection Tool</h1>' +
      '<p>Create and track QA IST links inside QA Hub, keep the command center as the baseline, and keep the partner-dashboard notes and reference docs together in one place.</p></div>' +
      '<div class="tabs no-read">' +
        '<a class="tab-btn ' + (tab === 'overview' ? 'on' : '') + '" href="#/ist/overview">Overview</a>' +
        '<a class="tab-btn ' + (tab === 'links' ? 'on' : '') + '" href="#/ist/links">Create &amp; Links</a>' +
        '<a class="tab-btn ' + (tab === 'cc' ? 'on' : '') + '" href="#/ist/cc">Command Center</a>' +
        '<a class="tab-btn ' + (tab === 'road-to-pro' ? 'on' : '') + '" href="#/ist/road-to-pro">Road to PRO test data</a>' +
        '<a class="tab-btn ' + (tab === 'knowledge' ? 'on' : '') + '" href="#/ist/knowledge">Knowledge</a>' +
        '<a class="tab-btn ' + (tab === 'stories' ? 'on' : '') + '" href="#/ist/stories">Stories</a>' +
      '</div><div id="sub-body"><p>Loading IST data...</p></div>';
    var sub = $('#sub-body');
    if (tab === 'road-to-pro') {
      sub.innerHTML =
        '<div class="callout info">Click any <code>backtick value</code> to copy. Fresh proposal every run. Stop before <strong>Submit</strong> unless the release lead says finish.</div>' +
        '<div class="row no-read" style="margin:0.5rem 0 1rem">' +
        '<a class="btn sm" href="#/doe/road-to-pro">Open DOE Road to PRO pack</a>' +
        '<a class="btn sm" href="http://localhost:5088" target="_blank" rel="noopener">IST Studio</a>' +
        '</div>' +
        '<div id="ist-road-box">Loading Road to PRO pack...</div>';
      tget('/f/ist/Docs/ROAD-TO-PRO-TEST-DATA.md').then(function (md) {
        $('#ist-road-box').innerHTML = '<div class="panel">' + mdToHtml(md, { root: 'ist', dir: 'Docs' }) + '</div>';
        wireArticleInteractions($('#ist-road-box'));
      }).catch(function () {
        $('#ist-road-box').innerHTML = '<div class="callout bad">Could not load ROAD-TO-PRO-TEST-DATA.md</div>';
      });
      return;
    }
    ensureIstData().then(function () {
      if (tab === 'overview') renderIstOverview(sub);
      else if (tab === 'links') renderIstLinks(sub);
      else if (tab === 'cc') renderIstCommandCenter(sub);
      else if (tab === 'knowledge') renderIstKnowledge(sub);
      else if (tab === 'stories') renderProductStories('IST', sub, 'ist');
      else renderIstOverview(sub);
    }).catch(function (err) {
      sub.innerHTML = '<div class="callout bad">Could not load IST data: ' + esc(err.message) + '</div>';
    });
  }

  /* ---------- LOGROCKET HUB ---------- */
  function renderLogRocket(tab) {
    tab = tab || 'overview';
    $('#hub-article').innerHTML = '<div class="hero"><h1>LogRocket — Privacy &amp; PII Masking Audit</h1>' +
      '<p>Audit session replays in <code>zid8eq/smallbusinessonboarding-qa</code>. Every typed field must be judged: Masked (███ = PASS), Blank/Empty (Observation), or Cleartext (FAIL).</p></div>' +
      '<div class="tabs no-read">' +
        '<a class="tab-btn ' + (tab === 'overview' ? 'on' : '') + '" href="#/logrocket/overview">Rules &amp; Audit Matrix</a>' +
        '<a class="tab-btn ' + (tab === 'stories' ? 'on' : '') + '" href="#/logrocket/stories">LogRocket Stories (879035)</a>' +
      '</div><div id="sub-body"></div>';
    var sub = $('#sub-body');

    if (tab === 'overview') {
      var m1 = 'flowchart LR\n  D[Run DOE or IST in QA] --> L[Session Captured<br/>smallbusinessonboarding-qa]\n  L --> J{Check Replay Fields}\n  J -->|Hatched / Masked| P[PASS]\n  J -->|Typed Field Blank| O[OBS / Warning]\n  J -->|Readable SSN/Bank/Token| F[FAIL · CLEARTEXT]';
      sub.innerHTML = diagramFigure('LogRocket PII Masking Audit Flow', m1,
        'First create a real QA onboarding session in DOE or IST and record the time and business name. Open smallbusinessonboarding-qa in LogRocket using Edge. Judge every field you typed: hatched masks pass, blank typed fields are logged as developer observations, and readable sensitive values fail.') +
        '<div class="cards">' +
          '<div class="card tone-green"><h3>PASS — Masked (███)</h3><p>SSN, DOB, bank/routing numbers, EIN, auth inputs and secrets appear hatched or blurred in DOM replay.</p></div>' +
          '<div class="card tone-amber"><h3>OBS — Blank / Empty</h3><p>Typed or dropdown-selected field shows blank in replay (e.g., CRD / State). Log for developer review.</p></div>' +
          '<div class="card tone-red"><h3>FAIL — Cleartext PII</h3><p>Readable sensitive input or token visible in replay or network payload. Screenshot as <code>*CLEARTEXT*.png</code> and never paste sensitive text.</p></div>' +
        '</div>' +
        '<details class="acc" open><summary>LogRocket State of Work (Story 879035 Status)</summary><div class="acc-body" id="lr-sow">Loading...</div></details>';
      wireArticleInteractions(sub);
      tget('/f/logrocket/STATE-OF-WORK.md').then(function (txt) {
        $('#lr-sow').innerHTML = mdToHtml(txt, { root: 'logrocket', dir: '' });
        wireArticleInteractions($('#lr-sow'));
      });
    } else {
      renderProductStories('LogRocket', sub, 'logrocket');
    }
  }

  /* ---------- SYSTEMS, APIs & DBs ---------- */
  function renderSystems() {
    var m1 = 'flowchart TB\n  UI[Unqork Forms<br/>G1 · G2 · G2.2 · IST] --> GW[Kong Gateway]\n  GW --> API[Onboarding.Api &amp; Sales.Api]\n  API --> RMQ[(RabbitMQ / MassTransit Sagas)]\n  RMQ --> SP[Onboarding.Setup.Plan]\n  SP --> ARK[(Sybase ARK<br/>bps_test)]\n  SP --> PAS[PAS DocGen]\n  PAS --> DS[DocuSign]\n  API --> SQL[(SQL Server<br/>Msvc_Onboarding)]\n  RMQ --> SF[Salesforce CRM]\n  RMQ --> CL[Cliff EDMS]\n  RMQ --> CH[Chorus SS&amp;C]\n  CL --> DCA[(DCA Edb..DcPlan)]';
    var sysCards = [
      ['Unqork & Kong Gateway', 'tone-blue', 'UI forms host DOE G1/G2.2 & IST (`retsupport-qax.unqork.io`). Kong handles API routing, IP whitelisting, and SecureAuth token exchange before hitting `.NET` microservices.'],
      ['Microservices (`Onboarding.Api`, `Sales.Api`, `Workflow`, `Messaging`, `Setup.Plan`)', 'tone-purple', 'Core `.NET 8` BFF and integration APIs. `Onboarding.Messaging.Api` hosts MassTransit Sagas + Retry endpoint; `Onboarding.Setup.Plan` bridges ARK and PAS with a live Plan Creation Status Dashboard.'],
      ['MassTransit / RabbitMQ Sagas', 'tone-amber', '8 orchestrating Sagas: `InitializePlanDesign`, `UpdateBusinessInformation`, `InitiatePlanTransfer`, `InitiateStartupPlan`, `InitializePlanEstablishment`, `InitializePlanDocuments`, `InitiatePlanInstallation`, `PrefillSponsorEmail`. Supports `mockConfig` for safe QA failure testing.'],
      ['SQL Server `Msvc_Onboarding` (`RDRE1-QDBBEC02,5100`)', 'tone-green', 'Core tables: `Onboarding`, `OnboardingState`, `CommandState`, `CommandSharedData`, `Document`, `OTP`, CQRS masked `DataWriteModel`/`DataReadModel`, encrypted `DataSecureModel`, and `investments.*`.'],
      ['Sybase ARK (`bps_test`) & EDB (`Edb..DcPlan`)', 'tone-blue', 'ARK creates 6-digit Plan IDs and establishes recordkeeping plans. Hangfire/PDX syncs signed Cliff PDFs into DCA `Edb..DcPlan` (`EnterpriseDocument`) for sponsor portal viewing.'],
      ['PAS, DocuSign, Cliff EDMS, Chorus & Salesforce', 'tone-purple', 'PAS stages Adoption/Fee PDFs to `\\nt1.rsd.crumprsd.com`; DocuSign demo captures signatures (`event=signing_complete`); Cliff archives PEK (`DOCUMENT_MANAGEMENT`); Chorus creates `INSTLRTMNT` work items; Salesforce updates Opportunities & Contacts.'],
      ['Test BOSS, Partner Dashboard, TrakIT & LogRocket', 'tone-amber', 'Test BOSS impersonates Test Sponsors into Newport Partner Dashboard -> Digital IST Plans; TrakIT tracks release tickets (`29415`); Kibana/Jaeger/Hangfire monitor jobs & logs.']
    ];

    var html = '<div class="hero"><h1>Systems, APIs, Sagas &amp; Databases</h1>' +
      '<p>End-to-end technical and business knowledge consolidated from Team White, Team Ravens, and QA investigations. Read smoothly in order or expand specific systems below.</p></div>' +
      '<div class="row no-read"><button type="button" class="btn sm" data-expand-all="1">Expand All</button><button type="button" class="btn sm" data-collapse-all="1">Collapse All</button>' +
      '<a class="btn pri sm" href="#/view/hub/docs/SYSTEMS-AND-INTEGRATIONS.md">Open Full Systems Markdown Reference</a></div>' +
      diagramFigure('Retirement Onboarding Ecosystem Architecture', m1,
        'Unqork forms communicate through Kong Gateway to Onboarding.Api and Sales.Api. Commands publish onto RabbitMQ where MassTransit Sagas coordinate Onboarding.Setup.Plan, Sybase ARK, PAS Document Generation, DocuSign signatures, Salesforce Opportunities, Cliff document archiving, Chorus work items, and DCA synchronization while persisting state in SQL Server Msvc_Onboarding.') +
      '<div class="cards">' + sysCards.map(function (c) {
        return '<div class="card ' + c[1] + '"><h3>' + inlineMd(c[0], { root: 'hub', dir: 'docs' }) + '</h3><p>' + inlineMd(c[2], { root: 'hub', dir: 'docs' }) + '</p></div>';
      }).join('') + '</div>' +
      '<details class="acc" open><summary>Complete Systems, Tables &amp; Saga Reference Document</summary><div class="acc-body" id="sys-doc">Loading...</div></details>';

    $('#hub-article').innerHTML = html;
    wireArticleInteractions($('#hub-article'));
    tget('/f/hub/docs/SYSTEMS-AND-INTEGRATIONS.md').then(function (txt) {
      $('#sys-doc').innerHTML = mdToHtml(txt, { root: 'hub', dir: 'docs' });
      wireArticleInteractions($('#sys-doc'));
    });
  }

  /* ---------- RECORDINGS, KB & KNOWLEDGE GAPS ---------- */
  function renderRecordings() {
    $('#hub-article').innerHTML = '<div class="hero"><h1>KT Recordings, Transcripts &amp; Scrum Gaps</h1>' +
      '<p>Watch recorded Knowledge Transfer sessions inline, read clean structured transcripts with Edge Read Aloud, and track open questions for upcoming Scrum meetings.</p></div>' +
      '<div id="rec-body">Loading recordings &amp; gaps...</div>';

    Promise.all([getMedia(), jget('/api/gaps')]).then(function (res) {
      var recs = res[0].recordings || [];
      var gaps = res[1] || [];
      state.gaps = gaps;

      var h = '<h2>Recorded Knowledge Transfer Sessions (.mp4 + Clean Transcripts)</h2>';
      recs.forEach(function (r) {
        h += '<div class="video-card"><h3>' + esc(r.title) + ' <span class="pill info">' + esc(r.product) + '</span></h3>' +
          '<p class="note"><strong>Speakers:</strong> ' + esc(r.speaker) + ' · <strong>Date:</strong> ' + esc(r.date) + '</p>' +
          '<video controls preload="metadata" src="' + r.videoUrl + '"></video>' +
          '<div class="row no-read"><a class="btn pri sm" href="#/view/' + esc(r.transcriptRoot) + '/' + enc(r.transcriptPath) + '">Read Structured Notes &amp; Full Transcript</a>' +
          '<a class="btn sm" href="' + r.videoUrl + '" target="_blank" rel="noopener">Open Video File</a></div></div>';
      });

      h += '<h2>Open Questions &amp; Upcoming KT Agenda</h2>' +
        '<p class="note">Use this board during Scrum &amp; KT scheduling so every unknown (Test BOSS, TrakIT, Partner/Advisor CRD, PRO SQL) gets captured into QA Hub.</p>' +
        '<div class="card"><div class="row no-read">' +
          '<input class="f" id="gap-topic" placeholder="New question topic (e.g. TrakIT Rollback)">' +
          '<input class="f" id="gap-who" placeholder="Ask who (e.g. Aashay / Russ)">' +
          '<input class="f" id="gap-q" placeholder="Question detail..." style="flex:1">' +
          '<button type="button" class="btn pri" id="btn-add-gap">Add Question</button>' +
        '</div></div><div id="gaps-list"></div>';

      $('#rec-body').innerHTML = h;
      drawGapsList(gaps);

      $('#btn-add-gap').addEventListener('click', function () {
        var topic = $('#gap-topic').value.trim();
        var q = $('#gap-q').value.trim();
        if (!topic || !q) { toast('Enter topic and question first'); return; }
        jpost('/api/gaps', { topic: topic, askWho: $('#gap-who').value.trim() || 'Team', system: 'KT', status: 'Open', question: q }, { 'X-QaHub': '1' }).then(function () {
          toast('Question added to KT agenda');
          renderRecordings();
        });
      });
    });
  }

  function drawGapsList(gaps) {
    var html = '<div class="cards">';
    gaps.forEach(function (g) {
      var tone = g.status === 'Resolved' ? 'tone-green' : g.status === 'Pending Access' ? 'tone-amber' : 'tone-blue';
      var pill = g.status === 'Resolved' ? 'ok' : g.status === 'Pending Access' ? 'obs' : 'info';
      html += '<div class="card ' + tone + '">' +
        '<div class="row" style="justify-content:space-between;margin:0 0 6px"><span class="pill purp">' + esc(g.system) + '</span><span class="pill ' + pill + '">' + esc(g.status) + '</span></div>' +
        '<h3>' + esc(g.topic) + '</h3>' +
        '<p>' + esc(g.question) + '</p>' +
        '<p class="note"><strong>Ask / Owner:</strong> ' + esc(g.askWho) + '</p>' +
        '<div class="row no-read"><button type="button" class="btn sm" data-gap-toggle="' + esc(g.id) + '" data-next-st="' + (g.status === 'Resolved' ? 'Open' : 'Resolved') + '">' +
          (g.status === 'Resolved' ? 'Re-open' : 'Mark Resolved') + '</button></div></div>';
    });
    html += '</div>';
    $('#gaps-list').innerHTML = html;
    $$('[data-gap-toggle]', $('#gaps-list')).forEach(function (b) {
      b.addEventListener('click', function () {
        jpost('/api/gaps', { id: b.getAttribute('data-gap-toggle'), status: b.getAttribute('data-next-st') }, { 'X-QaHub': '1' }).then(function () {
          toast('Updated gap status');
          renderRecordings();
        });
      });
    });
  }

  /* ---------- ACCESS & BOOKMARKS ---------- */
  function renderAccess() {
    $('#hub-article').innerHTML = '<div class="hero"><h1>Bookmarks, Environments &amp; Access Tickets</h1>' +
      '<p>Environments are strictly separated: QA and DEV links open here; PRO links are listed strictly for Swapnil on release day and disabled for agents.</p></div>' +
      '<div class="row no-read"><a class="btn pri sm" href="/onboarding-access" target="_blank" rel="noopener">Open Onboarding Access Page</a><a class="btn sm" href="/f/hub/docs/ONBOARDING-ACCESS.md" target="_blank" rel="noopener">Open Access Markdown</a></div><div id="acc-body">Loading bookmarks &amp; access guide...</div>';

    Promise.all([jget('/api/bookmarks'), tget('/f/hub/docs/ACCESS-AND-LOGINS.md')]).then(function (res) {
      var groups = (res[0] && res[0].groups) || [];
      var h = '';
      groups.forEach(function (g) {
        var isPro = g.env === 'PRO';
        var tone = isPro ? 'bad' : g.env === 'DEV' ? 'obs' : 'info';
        h += '<details class="acc" open><summary>' + esc(g.title) + ' <span class="pill ' + tone + '">' + esc(g.env) + '</span></summary>' +
          '<div class="acc-body"><p class="note">' + esc(g.note) + '</p>' +
          '<div class="tw"><table><thead><tr><th>Name</th><th>URL / Target</th><th>Auth</th><th>Notes</th><th>Open</th></tr></thead><tbody>';
        g.links.forEach(function (l) {
          h += '<tr><td><strong>' + esc(l.name) + '</strong></td><td><code>' + esc(l.url) + '</code></td><td>' + esc(l.auth) + '</td><td>' + esc(l.note) + '</td>' +
            '<td class="no-read">' + (isPro ? '<span class="pill bad">PRO — Swapnil Manual Only</span>' : '<a class="btn pri sm" href="' + esc(l.url) + '" target="_blank" rel="noopener">Open</a>') + '</td></tr>';
        });
        h += '</tbody></table></div></div></details>';
      });
      h += '<details class="acc" open><summary>Access Verification Matrix &amp; FreshService Ticket Templates</summary><div class="acc-body">' +
        mdToHtml(res[1], { root: 'hub', dir: 'docs' }) + '</div></details>';
      $('#acc-body').innerHTML = h;
      wireArticleInteractions($('#acc-body'));
    });
  }

  /* ---------- STANDARDS, TEMPLATES, AGENTS & AI REBUILD ---------- */
  function renderStandards(tab) {
    tab = tab || 'blueprint';
    var docs = [
      ['blueprint', 'AI Rebuild Blueprint', 'docs/AI-REBUILD-BLUEPRINT.md'],
      ['agents', 'Dedicated Agents Directory', 'docs/AGENTS-DIRECTORY.md'],
      ['history', 'Agent History & Lessons', 'docs/AGENT-HISTORY-AND-LESSONS.md'],
      ['report', 'HTML + Word Report Standard', 'templates/REPORT-STANDARD.md'],
      ['prompts', 'Copy-Paste Agent Prompts', 'docs/PROMPTS.md'],
      ['release', 'Release Process & Lifecycle', 'docs/RELEASE-PROCESS.md'],
      ['nav', 'Architecture & Troubleshooting', 'docs/ARCHITECTURE-AND-NAVIGATION.md']
    ];
    $('#hub-article').innerHTML = '<div class="hero"><h1>Templates, Standards &amp; AI Disaster Recovery</h1>' +
      '<p>Authoritative report standards (HTML + Word Page X of Y), reusable templates, agent prompts, and the complete AI Rebuild Blueprint so QA Hub can always be recreated from markdown.</p></div>' +
      '<div class="tabs no-read">' + docs.map(function (d) {
        return '<a class="tab-btn ' + (tab === d[0] ? 'on' : '') + '" href="#/standards/' + d[0] + '">' + esc(d[1]) + '</a>';
      }).join('') + '</div><div class="panel" id="std-panel">Loading...</div>';
    var chosen = docs.filter(function (d) { return d[0] === tab; })[0] || docs[0];
    tget('/f/hub/' + enc(chosen[2])).then(function (txt) {
      $('#std-panel').innerHTML = mdToHtml(txt, { root: 'hub', dir: chosen[2].split('/').slice(0, -1).join('/') });
      wireArticleInteractions($('#std-panel'));
    });
  }

  /* ---------- PRODUCT STORIES HELPER ---------- */
  function renderProductStories(prodLabel, container, rootId) {
    container.innerHTML = '<p>Loading ' + esc(prodLabel) + ' stories...</p>';
    jget('/api/stories/catalog').then(function (cat) {
      var mine = cat.filter(function (s) { return s.product === prodLabel || (prodLabel === 'DOE' && s.product.indexOf('DOE') === 0); });
      if (!mine.length) { container.innerHTML = '<div class="callout">No stories indexed yet for ' + esc(prodLabel) + '.</div>'; return; }
      var h = '<div class="cards">';
      mine.forEach(function (s) {
        var vClass = s.verdict === 'PASS' ? 'ok' : s.verdict === 'FAIL' ? 'bad' : s.verdict === 'OBS' ? 'obs' : 'info';
        h += '<div class="card"><h3>Story ' + esc(s.key) + ' — ' + esc(s.title) + ' <span class="pill ' + vClass + '">' + esc(s.verdict) + '</span>' +
          (s.archived ? ' <span class="pill">Archived</span>' : '') + '</h3>' +
          '<p>' + esc(s.summary) + '</p>' +
          '<p class="note">' + esc(s.sprint) + ' · Last tested: ' + esc(s.lastTested || '—') + ' · Evidence: ' + (s.evidence || 0) + '</p>' +
          '<div class="row no-read">' +
            (s.reportHtml ? '<a class="btn pri sm" href="/f/hub/' + enc(s.reportHtml) + '" target="_blank" rel="noopener">HTML Report</a>' : '') +
            (s.reportDocx ? '<a class="btn sm" href="/f/hub/' + enc(s.reportDocx) + '" target="_blank" rel="noopener">Word .docx</a>' : '') +
            (s.readme ? '<a class="btn sm" href="#/view/hub/' + enc(s.readme) + '">README</a>' : '') +
          '</div></div>';
      });
      h += '</div>';
      container.innerHTML = h;
    });
  }

  /* ---------- MANUAL REGRESSION (RAVENS) ---------- */
  function getManualManifest() {
    if (state.manualManifest) return Promise.resolve(state.manualManifest);
    return jget('/f/test/manual/manifest.json').then(function (m) {
      state.manualManifest = m;
      return m;
    });
  }

  function stripTextForTfs(text) {
    var t = String(text || '');
    t = t.replace(/\[([^\]]+)\]\((?:\.\.\/)+[^)]+\)/g, '$1');
    t = t.replace(/\[([^\]]+)\]\(\/?f\/(?:test|hub|kb|ist|doe)\/[^)]+\)/g, '$1');
    t = t.replace(/!\[[^\]]*\]\((?:\.\.\/)+[^)]+\)\s*/g, '');
    t = t.replace(/^.*_shared\/reference-screens.*$/gm, '');
    t = t.replace(/^.*knowledge\/(?:team-ravens|onboarding-kb).*$/gm, '');
    t = t.replace(/^.*products\/ist.*$/gm, '');
    t = t.replace(/\r?\n## Reference[^\n]*\r?\n[\s\S]*?(?=\r?\n## |$)/g, '');
    t = t.replace(/^.*_shared\/.*\.md.*\r?\n/gm, '');
    return t.trim();
  }

  function renderManualGroupCards(sub, groupId, manifest) {
    var g = (manifest.groups || []).filter(function (x) { return x.id === groupId; })[0];
    if (!g || !g.cases.length) {
      sub.innerHTML = '<div class="callout">No cases in this group yet.</div>';
      return;
    }
    var h = '<p class="note">' + g.cases.length + ' cases · <a href="#/manual/index">All groups</a></p><div class="cards">';
    g.cases.forEach(function (c) {
      h += '<div class="card"><h3>' + esc(c.id) + '</h3>' +
        '<p class="note">' + esc(c.path) + '</p>' +
        '<div class="row no-read">' +
        '<a class="btn pri sm" href="#/view/test/' + enc(c.path) + '">Open case</a>' +
        '<button type="button" class="btn sm" data-tfs-case="test/' + enc(c.path) + '">Copy for TFS</button>' +
        '</div></div>';
    });
    h += '</div>';
    sub.innerHTML = h;
    $$('[data-tfs-case]', sub).forEach(function (btn) {
      btn.addEventListener('click', function () {
        var p = decodeURIComponent(btn.getAttribute('data-tfs-case').replace(/^test\//, ''));
        tget('/f/test/' + enc(p)).then(function (txt) {
          copyText(stripTextForTfs(txt), 'TFS-safe steps copied (no repo paths)');
        });
      });
    });
  }

  function renderManual(tab) {
    tab = tab || 'overview';
    var tabs = [
      ['overview', 'Start here'],
      ['index', 'All cases'],
      ['g1', 'Group 1'],
      ['g2', 'Group 2'],
      ['g22', 'Group 2.2'],
      ['g22-matrix', '2.2 matrix'],
      ['ist', 'IST'],
      ['tfs', 'TFS export rules'],
      ['tfs-pack', 'File in TFS']
    ];
    $('#hub-article').innerHTML = '<div class="hero"><h1>Manual regression — Team Ravens Unqork</h1>' +
      '<p>Group 1 landings and flows, Group 2 portals (when secure-qa works), Sales Portal <strong>combination matrix</strong>, IST CC23. Browse here; paste into TFS using <strong>Copy for TFS</strong> (no private-repo links).</p></div>' +
      '<div class="tabs no-read">' + tabs.map(function (t) {
        return '<a class="tab-btn ' + (tab === t[0] ? 'on' : '') + '" href="#/manual/' + t[0] + '">' + esc(t[1]) + '</a>';
      }).join('') + '</div><div id="manual-body"></div>';
    var sub = $('#manual-body');

    if (tab === 'overview') {
      sub.innerHTML = '<div class="panel" id="manual-landing">Loading...</div>';
      tget('/f/test/manual/HUB-LANDING.md').then(function (txt) {
        $('#manual-landing').innerHTML = mdToHtml(txt, { root: 'test', dir: 'manual' });
        wireArticleInteractions($('#manual-landing'));
      });
      getManualManifest().then(function (m) {
        var extra = '<div class="kpi-strip">' +
          '<div class="kpi"><div class="val">' + (m.total || 0) + '</div><div class="lbl">Total cases</div></div>' +
          (m.groups || []).map(function (g) {
            return '<div class="kpi"><div class="val">' + g.count + '</div><div class="lbl">' + esc(g.label) + '</div></div>';
          }).join('') + '</div>';
        $('#manual-landing').insertAdjacentHTML('beforebegin', extra);
      });
    } else if (tab === 'tfs-pack') {
      sub.innerHTML = '<p>Loading TFS filing pack...</p>';
      Promise.all([
        jget('/f/test/manual/team-ravens-unqork/_tfs-export/tfs-filing-manifest.json'),
        tget('/f/test/manual/team-ravens-unqork/_tfs-export/TFS-FILING-GUIDE.md'),
        jget('/f/test/manual/team-ravens-unqork/_tfs-export/tfs-plan-record.json').catch(function () { return null; })
      ]).then(function (res) {
        var m = res[0];
        var rec = res[2];
        var guideHtml = mdToHtml(res[1], { root: 'test', dir: 'manual/team-ravens-unqork/_tfs-export' });
        var planLine = (m.tfsPlanUrl || (rec && rec.planUrl))
          ? '<a href="' + esc(m.tfsPlanUrl || rec.planUrl) + '" target="_blank" rel="noopener"><strong>Open filed test plan</strong></a> · '
          : '';
        var links = '<div class="callout info"><strong>TFS filing</strong> — push via <code>test/scripts/Push-TfsManualRegression.ps1</code> after approval; or paste manually. ' +
          planLine +
          'Each export is self-contained, no private git paths. ' +
          '<a href="' + esc(m.tfsNewPlan) + '" target="_blank" rel="noopener">Test plans</a> · ' +
          '<a href="' + esc(m.tfsTestHub) + '" target="_blank" rel="noopener">Hub</a></div>' +
          '<div class="kpi-strip"><div class="kpi"><div class="val">' + m.caseCount + '</div><div class="lbl">Cases to file</div></div>' +
          '<div class="kpi"><div class="val">' + esc(m.planName) + '</div><div class="lbl">Plan name</div></div></div>';
        var bySuite = {};
        (m.cases || []).forEach(function (c) {
          if (!bySuite[c.suite]) bySuite[c.suite] = [];
          bySuite[c.suite].push(c);
        });
        var tbl = '<h2>Paste-ready exports by suite</h2>';
        Object.keys(bySuite).sort().forEach(function (suite) {
          tbl += '<h3>' + esc(suite) + '</h3><div class="tw"><table><thead><tr><th>Case id</th><th>Open</th><th>Copy</th></tr></thead><tbody>';
          bySuite[suite].forEach(function (c) {
            tbl += '<tr><td><code>' + esc(c.id) + '</code></td>' +
              '<td class="no-read"><a class="btn sm" href="#/view/test/' + enc(c.tfsExport) + '">View</a> ' +
              '<a class="btn sm" href="' + esc(c.tfsUrl) + '" target="_blank" rel="noopener">Raw</a></td>' +
              '<td class="no-read"><button type="button" class="btn pri sm" data-tfs-url="' + esc(c.tfsUrl) + '">Copy for TFS</button></td></tr>';
          });
          tbl += '</tbody></table></div>';
        });
        tbl += '<h2>Shared steps (create once in TFS)</h2><ul>';
        (m.sharedSteps || []).forEach(function (s) {
          tbl += '<li><strong>' + esc(s.title) + '</strong> — <a href="#/view/test/' + enc(s.file) + '">Open module</a></li>';
        });
        tbl += '</ul>';
        sub.innerHTML = links + '<div class="panel">' + guideHtml + '</div>' + tbl;
        $$('[data-tfs-url]', sub).forEach(function (btn) {
          btn.addEventListener('click', function () {
            var u = btn.getAttribute('data-tfs-url');
            tget(u).then(function (txt) { copyText(stripTextForTfs(txt), 'Copied for TFS'); });
          });
        });
        wireArticleInteractions(sub);
      }).catch(function (err) {
        sub.innerHTML = '<div class="callout bad">Could not load filing pack. Run .\\test\\scripts\\Export-AllTfsManualCases.ps1 — ' + esc(err.message) + '</div>';
      });
    } else if (tab === 'tfs' || tab === 'g22-matrix') {
      var rel = tab === 'tfs'
        ? 'manual/team-ravens-unqork/_tfs-export/TFS-EXPORT-STANDARD.md'
        : 'manual/team-ravens-unqork/03-doe-group-2-2-sales-portal/G22-SALES-PORTAL-MATRIX.md';
      sub.innerHTML = '<div class="panel" id="manual-md">Loading...</div>';
      tget('/f/test/' + enc(rel)).then(function (txt) {
        var dir = rel.split('/').slice(0, -1).join('/');
        $('#manual-md').innerHTML = mdToHtml(txt, { root: 'test', dir: dir });
        wireArticleInteractions($('#manual-md'));
      });
    } else if (tab === 'index') {
      sub.innerHTML = '<p>Loading catalog...</p>';
      getManualManifest().then(function (m) {
        var h = '<div class="cards">';
        (m.groups || []).forEach(function (g) {
          h += '<div class="card"><h3>' + esc(g.label) + '</h3><p>' + g.count + ' cases</p>' +
            '<a class="btn pri sm" href="#/manual/' + esc(g.id === 'g22' ? 'g22-matrix' : g.id) + '">Open group</a></div>';
        });
        h += '</div><h2>Every case</h2><div class="tw"><table><thead><tr><th>Id</th><th>Open</th></tr></thead><tbody>';
        (m.groups || []).forEach(function (g) {
          g.cases.forEach(function (c) {
            h += '<tr><td><code>' + esc(c.id) + '</code></td><td><a href="#/view/test/' + enc(c.path) + '">Open</a></td></tr>';
          });
        });
        h += '</tbody></table></div>';
        sub.innerHTML = h;
      });
    } else if (tab === 'g1' || tab === 'g2' || tab === 'g22' || tab === 'ist') {
      sub.innerHTML = '<p>Loading...</p>';
      getManualManifest().then(function (m) { renderManualGroupCards(sub, tab, m); });
    } else {
      renderManual('overview');
    }
  }

  /* ---------- FILE EXPLORER & VIEWER ---------- */
  function renderExplorer(rootId, relPath) {
    rootId = rootId || 'kb';
    relPath = relPath || '';
    var roots = [
      ['hub', 'Hub Root (Docs & Templates)'],
      ['test', 'Manual regression (Ravens)'],
      ['doe', 'DOE Product'],
      ['ist', 'IST Product'],
      ['logrocket', 'LogRocket Product'],
      ['kb', 'Knowledge Base']
    ];
    $('#hub-article').innerHTML = '<div class="hero"><h1>Repository &amp; Knowledge File Explorer</h1>' +
      '<p>Browse every markdown document, Confluence MTP page, HTML report, PDF, screenshot, and script inside QA Hub safely.</p></div>' +
      '<div class="tabs no-read">' + roots.map(function (r) {
        return '<a class="tab-btn ' + (rootId === r[0] ? 'on' : '') + '" href="#/explorer/' + r[0] + '/">' + esc(r[1]) + '</a>';
      }).join('') + '</div><div class="panel" id="dir-box">Loading directory...</div>';

    jget('/api/dir?p=' + encodeURIComponent(rootId) + '&path=' + encodeURIComponent(relPath)).then(function (items) {
      var segs = relPath ? relPath.split('/').filter(Boolean) : [];
      var crumbs = '<div class="crumbs no-read"><a href="#/explorer/' + esc(rootId) + '/">' + esc(rootId) + '</a>';
      var acc = [];
      segs.forEach(function (s) {
        acc.push(s);
        crumbs += ' / <a href="#/explorer/' + esc(rootId) + '/' + enc(acc.join('/')) + '">' + esc(s) + '</a>';
      });
      crumbs += '</div>';

      var t = crumbs + '<div class="tw"><table><thead><tr><th>Name</th><th>Type</th><th>Size</th><th>Modified</th></tr></thead><tbody>';
      items.forEach(function (it) {
        var href = it.type === 'dir' ? '#/explorer/' + rootId + '/' + enc(it.path)
          : (/\.(html?|pdf|docx|xlsx|mp4|webm|png|jpe?g|gif|svg)$/i.test(it.name) ? '/f/' + rootId + '/' + enc(it.path) : '#/view/' + rootId + '/' + enc(it.path));
        var ext = it.type === 'file' && /\.(html?|pdf|docx|xlsx|mp4|webm|png|jpe?g|gif|svg)$/i.test(it.name);
        t += '<tr><td><a href="' + href + '"' + (ext ? ' target="_blank" rel="noopener"' : '') + '>' + (it.type === 'dir' ? '&#128193; ' : '&#128196; ') + esc(it.name) + '</a></td>' +
          '<td>' + esc(it.type) + '</td><td>' + (it.size ? Math.round(it.size / 1024) + ' KB' : '—') + '</td><td>' + esc(it.modified) + '</td></tr>';
      });
      t += '</tbody></table></div>';
      $('#dir-box').innerHTML = t;
    }).catch(function () { $('#dir-box').innerHTML = '<div class="callout bad">Folder not found or restricted.</div>'; });
  }

  function renderFileView(rootId, relPath) {
    var dir = relPath.split('/').slice(0, -1).join('/');
    $('#hub-article').innerHTML = '<div class="row no-read"><button type="button" class="btn sm" onclick="history.back()">&#8592; Back</button>' +
      '<a class="btn sm" href="#/explorer/' + esc(rootId) + '/' + enc(dir) + '">Open Parent Folder</a>' +
      '<a class="btn sm" href="/f/' + esc(rootId) + '/' + enc(relPath) + '" target="_blank" rel="noopener">Open Raw</a></div>' +
      '<div class="panel" id="file-panel">Loading ' + esc(relPath) + '...</div>';

    if (isImg(relPath)) {
      var u = '/f/' + rootId + '/' + enc(relPath);
      $('#file-panel').innerHTML = '<img src="' + u + '" alt="' + esc(relPath) + '" data-lightbox="1">';
      wireArticleInteractions($('#file-panel'));
      return;
    }

    tget('/f/' + rootId + '/' + enc(relPath)).then(function (txt) {
      var tfsBtn = (rootId === 'test' && /RAV-/.test(relPath))
        ? '<button type="button" class="btn pri sm" id="btn-copy-tfs">Copy for TFS (no repo links)</button>'
        : '';
      if (/\.md$/i.test(relPath)) {
        $('#file-panel').innerHTML = tfsBtn + mdToHtml(txt, { root: rootId, dir: dir });
      } else {
        $('#file-panel').innerHTML = '<pre><code>' + esc(txt) + '</code></pre>';
      }
      if ($('#btn-copy-tfs')) {
        $('#btn-copy-tfs').addEventListener('click', function () {
          copyText(stripTextForTfs(txt), 'TFS-safe steps copied');
        });
      }
      wireArticleInteractions($('#file-panel'));
    }).catch(function (err) {
      $('#file-panel').innerHTML = '<div class="callout bad">Unable to open file: ' + esc(err.message) + '</div>';
    });
  }

  /* ---------- GLOBAL SEARCH ---------- */
  function renderSearch(q) {
    $('#hub-article').innerHTML = '<div class="hero"><h1>Search Results: &ldquo;' + esc(q) + '&rdquo;</h1>' +
      '<p>Searching Hub docs, DOE, IST, LogRocket, Knowledge Base, and Confluence MTP pages.</p></div><div id="sr-box">Searching...</div>';
    jget('/api/search?q=' + encodeURIComponent(q)).then(function (hits) {
      if (!hits.length) { $('#sr-box').innerHTML = '<div class="callout">No matching markdown documents found for "' + esc(q) + '".</div>'; return; }
      var h = '<p class="note">' + hits.length + ' matches found.</p><div class="cards">';
      hits.forEach(function (x) {
        h += '<div class="card"><span class="pill info">' + esc(x.productName) + '</span>' +
          '<h3><a href="#/view/' + esc(x.product) + '/' + enc(x.path) + '">' + esc(x.path) + '</a></h3>' +
          '<p class="note">' + esc(x.snippet) + '</p></div>';
      });
      h += '</div>';
      $('#sr-box').innerHTML = h;
    });
  }

  function getMedia() {
    if (state.media) return Promise.resolve(state.media);
    return jget('/api/media').then(function (m) { state.media = m; return m; });
  }

  function refreshConfig() {
    return jget('/api/config').then(function (c) {
      state.cfg = c;
      updateTopStatus();
      return c;
    });
  }

  /* ---------- ROUTER ---------- */
  function route() {
    stopTts();
    var hash = location.hash || '#/home';
    state.activeRoute = hash;
    markActiveNav(hash);
    var parts = hash.replace(/^#\/?/, '').split('/');
    var head = parts[0] || 'home';

    if (head === 'home') renderHome();
    else if (head === 'doe') renderDoe(parts[1] || 'overview');
    else if (head === 'ist') renderIst(parts[1] || 'overview');
    else if (head === 'logrocket') renderLogRocket(parts[1] || 'overview');
    else if (head === 'manual') renderManual(parts[1] || 'overview');
    else if (head === 'systems') renderSystems();
    else if (head === 'recordings') renderRecordings();
    else if (head === 'access') renderAccess();
    else if (head === 'standards') renderStandards(parts[1] || 'blueprint');
    else if (head === 'explorer') renderExplorer(parts[1] || 'kb', decodeURIComponent(parts.slice(2).join('/')));
    else if (head === 'view') renderFileView(parts[1] || 'hub', decodeURIComponent(parts.slice(2).join('/')));
    else if (head === 'search') renderSearch(decodeURIComponent(parts.slice(1).join('/')));
    else renderHome();
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }

  /* ---------- BOOT ---------- */
  initPreferences();
  initMermaid();
  buildNav();
  $('#q').addEventListener('keydown', function (e) {
    if (e.key === 'Enter' && this.value.trim().length >= 2) {
      location.hash = '#/search/' + encodeURIComponent(this.value.trim());
    }
  });
  refreshConfig().then(function () {
    route();
    window.addEventListener('hashchange', route);
  });
})();
