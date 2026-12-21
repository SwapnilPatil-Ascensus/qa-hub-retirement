/* Team Ravens SharePoint guides — render all Mermaid diagrams on load */
(function () {
  if (typeof mermaid === 'undefined') return;
  mermaid.initialize({
    startOnLoad: false,
    theme: 'base',
    securityLevel: 'loose',
    flowchart: { useMaxWidth: false, htmlLabels: true, curve: 'basis', diagramPadding: 12 },
    sequence: { useMaxWidth: false, wrap: true },
    state: { useMaxWidth: false },
    themeVariables: {
      fontFamily: 'Verdana, Tahoma, "Segoe UI", sans-serif',
      fontSize: '16px',
      primaryColor: '#fffdf8',
      primaryBorderColor: '#17324d',
      secondaryColor: '#e5f0fb',
      secondaryBorderColor: '#1d4f82',
      tertiaryColor: '#e3f6eb',
      tertiaryBorderColor: '#14633b',
      lineColor: '#17324d',
      primaryTextColor: '#1c2430',
      noteBkgColor: '#fff1d6',
      noteTextColor: '#1c2430'
    }
  });
  function renderAll() {
    var nodes = document.querySelectorAll('pre.mermaid:not([data-processed])');
    if (nodes.length) {
      mermaid.run({ nodes: nodes });
    }
  }
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', renderAll);
  } else {
    renderAll();
  }
})();