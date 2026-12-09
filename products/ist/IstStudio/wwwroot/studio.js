const state = {
  page: "create",
  catalog: null,
  center: null,
  rows: [],
  selected: null,
  query: "",
  openList: false,
  run: null,
  runs: [],
  busy: false,
  error: "",
  fundQuery: "VFIAX",
  fundHit: "",
  favorites: "",
  shapeFilter: "all",
  caseFilter: "all",
  story: "",
  dashboard: null,
  profile: null,
  snapshot: {},
  snapshotInfo: null,
  storyId: ""
};

const pages = {
  create: ["Create a link", "Make a portal link.", "One click creates a QA investment and returns the IST link. The shape comes from a Command Center row, not from a made-up product mix."],
  map: ["Screens and flow", "What the advisor walks.", "This is the Custom path, confirmed on the Ascensus fee-based row. Other rows drop or lock screens. Read the flags before you write a bug."],
  shapes: ["Command center", "314 ways the screens change.", "Each row is one IST shape. installationType is not in this sheet. The studio still sends Startup or Transfer."],
  cases: ["Test plan", "What to run, and what finished means.", "P1 is the path you can defend. P2 is the shape you only run when the story is about that flag."],
  desk: ["Story desk", "Draft the note. Do not post it.", "Paste a TFS link if you want the id in the draft. This page does not call TFS."],
  dashboard: ["Partner dashboard", "How the business makes IST plans.", "The company Partner Dashboard (Digital IST Plans) is where partners create IST records. This page explains its form, what the statuses mean, and what the real QA plans look like."],
  knowledge: ["Knowledge base", "What every word and column means.", "Glossary, the workbook's column rules, fund lists with their models, the Swagger operations, and the notes from the KT sessions. The command center workbook is the baseline for everything here."],
  reference: ["API and rules", "The two calls, and the lines we do not cross.", "Swagger is the contract. This studio is the shortcut for those two calls plus the record they return."]
};

function esc(value) {
  return String(value ?? "").replace(/[&<>"']/g, (ch) => ({
    "&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;", "'": "&#39;"
  }[ch]));
}

async function load() {
  const [catalog, center, runs, health, dashboard, profile, snapshot] = await Promise.all([
    fetch("/catalog.json").then((r) => r.json()),
    fetch("/api/combinations").then((r) => r.json()),
    fetch("/api/links").then((r) => r.json()).catch(() => []),
    fetch("/api/health").then((r) => r.json()).catch(() => ({ ok: false })),
    fetch("/api/partner-dashboard").then((r) => r.json()).catch(() => null),
    fetch("/api/dashboard-profile").then((r) => r.json()).catch(() => null),
    fetch("/api/dashboard-snapshot").then((r) => r.json()).catch(() => null)
  ]);
  state.catalog = catalog;
  state.dashboard = dashboard && !dashboard.missing ? dashboard : null;
  state.profile = profile && !profile.missing ? profile : null;
  state.snapshotInfo = snapshot && !snapshot.missing ? { generatedOn: snapshot.generatedOn, count: snapshot.count } : null;
  state.snapshot = {};
  ((snapshot && snapshot.plans) || []).forEach((plan) => { state.snapshot[String(plan.proposalId)] = plan; });
  state.center = center;
  state.rows = center.rows || [];
  state.runs = Array.isArray(runs) ? runs : [];
  state.selected = state.rows.find((row) => row.id === "23") || state.rows[0] || null;
  const pill = document.getElementById("health");
  pill.className = "pill " + (health.ok ? "ok" : "bad");
  pill.querySelector("span").textContent = health.ok
    ? "QA API reachable"
    : "QA API not reachable. Corporate network, not a login form.";
  render();
}

function selectedLabel(row) {
  if (!row) return "";
  return `${row.id} · ${row.productName} · ${row.channel || "no channel"} · ${row.advisorCompensationModel || "no compensation"} · ${row.fiduciaryServiceType || "no fiduciary"}`;
}

function flagClass(value) {
  const v = (value || "").toLowerCase();
  if (v === "fixed") return "flag fixed";
  if (v === "pickone") return "flag pick";
  if (v === "notallowed" || v === "notapplicable" || v === "no") return "flag no";
  return "flag";
}

function flagsHtml(row) {
  const pairs = [
    ["Funds", row.fundListExperience],
    ["Models", row.modelExperience],
    ["Default", row.planDefaultExperience],
    ["Forfeiture", row.planElectionExperienceFFR],
    ["AFCA", row.planElectionExperienceAFCA],
    ["Satellite", row.satelliteFundExperience],
    ["Mapping", row.mappingAllowed]
  ];
  return `<div class="flags">${pairs.map(([name, value]) =>
    `<span class="${flagClass(value)}">${esc(name)} ${esc(value || "blank")}</span>`).join("")}</div>`;
}

function render() {
  const [eyebrow, title, lede] = pages[state.page];
  document.getElementById("eyebrow").textContent = eyebrow;
  document.getElementById("title").textContent = title;
  document.getElementById("lede").textContent = lede;
  document.querySelectorAll("#nav button").forEach((button) => {
    button.classList.toggle("active", button.dataset.page === state.page);
  });
  const host = document.getElementById("page");
  host.innerHTML = ({
    create: viewCreate,
    map: viewMap,
    shapes: viewShapes,
    cases: viewCases,
    desk: viewDesk,
    dashboard: viewDashboard,
    knowledge: viewKnowledge,
    reference: viewReference
  })[state.page]();
  bind();
}

function viewCreate() {
  const row = state.selected;
  const matches = filterRows(state.query).slice(0, 12);
  const blankPlan = row && !row.planType;
  const asset = row && row.estimatedAssets;
  return `
    <div class="layout">
      <form class="card" id="create-form">
        <h3>Investment</h3>
        <div class="grid-2">
          <label class="span-2 combo">Command center row
            <input id="combo" autocomplete="off" value="${esc(state.query)}" placeholder="${esc(row ? selectedLabel(row) : "Search product, channel, or id")}" />
            ${state.openList ? `<div class="combo-list">${matches.map((item) =>
              `<button type="button" data-pick="${esc(item.id)}"><strong>${esc(item.id)}</strong> ${esc(item.productName)}<small>${esc(item.channel || "")} · ${esc(item.advisorCompensationModel || "")} · ${esc(item.fiduciaryServiceType || "")} · ${esc(item.fundListName || "")}</small></button>`
            ).join("") || "<button type='button'>No row</button>"}</div>` : ""}
          </label>
          <label>Installation
            <select id="installation">
              <option>Startup</option>
              <option>Transfer</option>
            </select>
          </label>
          <label>Plan type ${blankPlan ? "(blank on this row)" : ""}
            <select id="planType">
              ${["401(k)", "403(b) ERISA", "403(b) Non-ERISA", "Cash Balance", "401(a)", "457(b)"].map((item) =>
                `<option ${((row && row.planType) || "401(k)") === item ? "selected" : ""}>${esc(item)}</option>`).join("")}
            </select>
          </label>
          <label>Managed account ${row && !row.managedAccountProvider ? "(blank on this row)" : ""}
            <select id="managed">
              <option value="">Blank — send null</option>
              ${["None", "Creative Planning", "Goldman Sachs Managed Advice", "Newport Managed Accounts", "NGC", "Personalized Portfolios", "Prime Managed Advice", "Target Date Plus"].map((item) =>
                `<option ${managedDefault(row) === item ? "selected" : ""}>${esc(item)}</option>`).join("")}
            </select>
          </label>
          <label>Story id (names the plan QA &lt;story&gt; C&lt;row&gt;)
            <input id="storyId" value="${esc(state.storyId)}" placeholder="for example 893804" />
          </label>
          <label>Business name (optional)
            <input id="business" value="" placeholder="Blank: QA &lt;story&gt; C${esc(row ? row.id : "?")}" />
          </label>
          <label>Advisor email
            <input id="email" value="swapnil.patil@ascensus.com" />
          </label>
          <label>First name
            <input id="first" value="Swapnil" />
          </label>
          <label>Last name
            <input id="last" value="Patil" />
          </label>
        </div>
        ${row ? `<p style="margin:14px 0 0"><strong>${esc(row.fundListName || "No fund list name")}</strong><br><span style="color:var(--muted)">${esc(row.eligibleFundListPath || "No eligible file on the row")}</span></p>${flagsHtml(row)}` : ""}
        ${blankPlan && row && row.id === "23" ? `<div class="callout" style="margin-top:12px">Row 23 leaves plan type and managed account blank. The payload that already created command center 23 still sends 401(k) and None. Leave those unless you are testing a different shape.</div>` : ""}
        ${asset ? `<div class="callout" style="margin-top:12px">This row is split by asset band “${esc(asset)}”. The create API wants a number and the sheet has a label. The studio will not invent the number. Expect a reject until we know the value QA wants.</div>` : ""}
        ${unspentHtml(row)}
        <div class="actions">
          <button class="primary" type="submit" ${state.busy ? "disabled" : ""}>${state.busy ? "Creating the QA investment…" : "Create QA link"}</button>
        </div>
        <p style="color:var(--muted);font-size:13px">The proposal id is generated. It is appended to the business name. Advisor fields stay as shown unless you change them.</p>
      </form>
      <section class="card" id="result">
        ${state.error ? `<div class="callout hard">${esc(state.error)}</div>` : ""}
        ${state.run ? resultHtml(state.run) : `<h3>No link yet</h3><p>A click writes a real QA investment. It returns the portal URL for that investment. Open it when you are ready to spend the first session.</p><div class="callout">Do not click Submit on Review the plan unless the story says to finish the investment. Walking the screens auto-saves.</div>`}
      </section>
    </div>
    <section class="card" style="margin-top:22px">
      <h3>Links from this machine</h3>
      ${state.runs.length ? historyTable(state.runs) : "<p>None yet.</p>"}
    </section>`;
}

function managedDefault(row) {
  if (!row) return "None";
  if (row.managedAccountProvider) return row.managedAccountProvider;
  return row.id === "23" ? "None" : "";
}

function resultHtml(run) {
  const warn = (run.warnings || []).map((item) => `<div class="callout">${esc(item)}</div>`).join("");
  return `
    ${warn}
    <div class="callout good">Command center ${esc(run.commandCenterCode)} · ${esc(run.istStatus)} · ${esc(run.completeInvestmentStatus)}</div>
    <dl class="meta">
      <dt>Business</dt><dd>${esc(run.businessName)}</dd>
      <dt>Proposal</dt><dd>${esc(run.salesProposalId)}</dd>
      <dt>Investment</dt><dd>${esc(run.investmentId)}</dd>
      <dt>Fund list</dt><dd>${esc(run.fundListName)}<br>${esc(run.eligibleFundListPath)}</dd>
    </dl>
    ${flagsHtml(run)}
    <p class="k">Portal link</p>
    <div class="link-box" id="portal">${esc(run.portalLink || "GET did not return a portal link.")}</div>
    <p class="k">Unqork QA</p>
    <div class="link-box">${esc(unqorkLink(run, UNQORK_QA) || "No investment id.")}</div>
    <p class="k">Unqork Dev (same investment, Dev host)</p>
    <div class="link-box">${esc(unqorkLink(run, UNQORK_DEV) || "No investment id.")}</div>
    <div class="actions">
      <a class="primary" style="text-decoration:none" href="${esc(run.portalLink || "#")}" target="_blank" rel="noopener">Open IST</a>
      <button class="ghost" type="button" id="copy">Copy link</button>
      <button class="ghost" type="button" id="fav">Load favorites</button>
    </div>
    <div class="grid-2" style="margin-top:12px">
      <label>Fund lookup
        <input id="fundQuery" value="${esc(state.fundQuery)}" />
      </label>
      <label>&nbsp;
        <button class="ghost" type="button" id="lookup">Look up ticker</button>
      </label>
    </div>
    <p id="lookup-out">${esc(state.fundHit)}</p>
    <p id="fav-out">${esc(state.favorites)}</p>
    <p class="k">Payload sent</p>
    <pre class="json">${esc(JSON.stringify(run.request, null, 2))}</pre>`;
}

// Same Unqork redirect target the portal link lands on. Only the host differs between QA and Dev.
const UNQORK_QA = "retsupport-qax.unqork.io";
const UNQORK_DEV = "retsupport-devx.unqork.io";

function unqorkLink(run, host) {
  if (!run || !run.investmentId) return "";
  return `https://${host}/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=${run.investmentId}&userRole=Advisor`;
}

const STATUSES = ["Created", "Opened", "Walking", "Submitted", "Abandoned"];

function isSpent(run) {
  return run.status === "Submitted" || run.status === "Abandoned";
}

function dashboardCell(run) {
  const plan = state.snapshot[String(run.salesProposalId)];
  if (!plan) return state.snapshotInfo ? `<span class="k">not in export</span>` : "";
  return esc(plan.status);
}

function unspentHtml(row) {
  if (!row) return "";
  const hits = state.runs.filter((run) => !isSpent(run) && String(run.commandCenterCode) === String(row.id));
  if (!hits.length) return "";
  return `<div class="callout" style="margin-top:12px"><strong>${hits.length} unspent link${hits.length === 1 ? "" : "s"} already exist for command center ${esc(row.id)}.</strong> Reuse one instead of making another: ${hits.slice(0, 4).map((run) => run.portalLink ? `<a href="${esc(run.portalLink)}" target="_blank" rel="noopener">${esc(run.salesProposalId)}</a>` : esc(run.salesProposalId)).join(" · ")}</div>`;
}

function historyTable(runs) {
  const rows = runs.map((run) => {
    const qa = unqorkLink(run, UNQORK_QA);
    const dev = unqorkLink(run, UNQORK_DEV);
    const status = run.status || "Created";
    return `<tr class="${isSpent(run) ? "spent" : ""}">
      <td>${esc((run.createdAt || "").replace("T", " ").slice(0, 16))}</td>
      <td>${esc(run.salesProposalId)}</td>
      <td>${esc(run.businessName)}</td>
      <td>${esc(run.commandCenterCode)}</td>
      <td><select data-status="${esc(run.investmentId)}">${STATUSES.map((s) => `<option ${s === status ? "selected" : ""}>${s}</option>`).join("")}</select></td>
      <td>${dashboardCell(run)}</td>
      <td>${run.portalLink ? `<a href="${esc(run.portalLink)}" target="_blank" rel="noopener">Open</a>` : ""}</td>
      <td>${qa ? `<a href="${esc(qa)}" target="_blank" rel="noopener">QA</a>` : ""}</td>
      <td>${dev ? `<a href="${esc(dev)}" target="_blank" rel="noopener">Dev</a>` : ""}</td>
    </tr>`;
  }).join("");
  const open = runs.filter((run) => !isSpent(run)).length;
  return `<p class="k">${runs.length} links from this machine, ${open} not spent yet. Mark a link Submitted when the IST was finished, so it is not reused by mistake. Portal opens the token link. Unqork opens the app without it. The Dashboard column comes from the last CSV import${state.snapshotInfo ? " (" + esc(state.snapshotInfo.generatedOn) + ")" : " (none yet)"}.</p>
  <div class="history"><table><thead><tr><th>When</th><th>Proposal</th><th>Business</th><th>Center</th><th>Tracker</th><th>Dashboard</th><th>Portal (QA)</th><th>Unqork QA</th><th>Unqork Dev</th></tr></thead><tbody>${rows}</tbody></table></div>`;
}

function viewMap() {
  const screens = state.catalog.screens;
  return `
    <div class="flow">
      <div><strong>1. Sale shape</strong><span>Command Center row becomes the JSON.</span></div>
      <div><strong>2. QA API</strong><span>POST /investments, then GET the id.</span></div>
      <div><strong>3. Token</strong><span>secure-qa portal link. No password.</span></div>
      <div><strong>4. Unqork IST</strong><span>retsupport-qax. Advisor walks, then stops before Submit.</span></div>
    </div>
    <div class="steps">
      ${screens.map((screen, index) => `
        <div class="step">
          <div class="step-rail"><div class="num">${screen.n}</div>${index < screens.length - 1 ? "<div class='stem'></div>" : ""}</div>
          <article>
            <h3>${esc(screen.name)}</h3>
            <p><span class="k">Do</span><br>${esc(screen.action)}</p>
            <p><span class="k">When</span><br>${esc(screen.when)}</p>
            <p><span class="k">Under it</span><br>${esc(screen.saves)}</p>
          </article>
        </div>`).join("")}
    </div>
    <section class="card">
      <h3>What the flags change</h3>
      <table><thead><tr><th>Flag</th><th>Values</th><th>What it means</th></tr></thead><tbody>
        ${state.catalog.flags.map((flag) => `<tr><td>${esc(flag.flag)}</td><td>${esc(flag.values)}</td><td>${esc(flag.means)}</td></tr>`).join("")}
      </tbody></table>
    </section>`;
}

function viewShapes() {
  const filters = ["all", "Custom", "Fixed", "PickOne", "NotAllowed"];
  const rows = state.rows.filter((row) => {
    if (state.shapeFilter === "all") return true;
    return [row.fundListExperience, row.modelExperience, row.planDefaultExperience].includes(state.shapeFilter);
  });
  const q = state.query.toLowerCase();
  const shown = rows.filter((row) => !q || JSON.stringify(row).toLowerCase().includes(q)).slice(0, 40);
  return `
    <div class="filters">
      ${filters.map((item) => `<button type="button" data-shape="${item}" class="${state.shapeFilter === item ? "on" : ""}">${item}</button>`).join("")}
      <input id="shape-search" placeholder="Filter the loaded rows" value="${esc(state.query)}" />
    </div>
    <p>${shown.length} shown of ${rows.length}. The file has ${state.rows.length} rows. Search is local.</p>
    <div class="card" style="padding:8px 16px">
      <table><thead><tr><th>Id</th><th>Product</th><th>Channel</th><th>Compensation</th><th>Fiduciary</th><th>Experiences</th></tr></thead><tbody>
        ${shown.map((row) => `<tr>
          <td><button class="ghost" type="button" data-use="${esc(row.id)}">${esc(row.id)}</button></td>
          <td>${esc(row.productName)}<br><small>${esc(row.fundListName || "")}</small></td>
          <td>${esc(row.channel)}</td>
          <td>${esc(row.advisorCompensationModel)} ${esc(row.levelCompensationBPS || "")}</td>
          <td>${esc(row.fiduciaryServiceType)}<br><small>${esc(row.fiduciaryServiceProvider || "")}</small></td>
          <td>${flagsHtml(row)}</td>
        </tr>`).join("")}
      </tbody></table>
    </div>`;
}

function viewCases() {
  const areas = ["all", ...new Set(state.catalog.cases.map((item) => item.area))];
  const cases = state.catalog.cases.filter((item) => state.caseFilter === "all" || item.area === state.caseFilter);
  return `
    <div class="callout hard">Exit for a story is not “we clicked around.” It is: the screen in the story matches the command center flags, the expected text is there or it is not, and Submit was not clicked unless the story said to finish.</div>
    <div class="filters">
      ${areas.map((area) => `<button type="button" data-area="${esc(area)}" class="${state.caseFilter === area ? "on" : ""}">${esc(area)}</button>`).join("")}
    </div>
    ${cases.map((item) => `<article class="case">
      <div class="id">${esc(item.id)} · ${esc(item.area)} · ${esc(item.priority)}</div>
      <h3>${esc(item.name)}</h3>
      <p><strong>Do.</strong> ${esc(item.steps)}</p>
      <p><strong>Pass.</strong> ${esc(item.expect)}</p>
    </article>`).join("")}
    <section class="card">
      <h3>Out of this plan</h3>
      <p>PRO, UAT, and DEV. Unqork Designer edits. Writing the Excel-to-JSON generator their team already has. Calling write-funds-to-ARK or send-documents. Updating a TFS item from here. Downloading all 10,000 funds. Those are later, or they are someone else’s system.</p>
    </section>`;
}

function viewDesk() {
  const id = (state.story.match(/\d{5,}/) || ["(no id yet)"])[0];
  const draft = `Story ${id}

Environment: QA, IST Studio, command center (fill the id), investment (fill after create).

Setup
1. Create a new investment in IST Studio. Keep the proposal id and investment id.
2. Open the portal link once. First open matters for 888041-style defects.

Steps
1. Let's do it.
2. 
3. 

Expected

Actual

Submit was not clicked.
I am not moving this work item. Swapnil pastes this.`;
  return `
    <div class="desk card">
      <h3>Work item</h3>
      <textarea id="story" placeholder="Paste the TFS URL. Nothing is sent.">${esc(state.story)}</textarea>
      <div class="actions"><button class="ghost" type="button" id="draft">Refresh the draft</button></div>
      <p class="k">Hand this over. Do not post it yourself.</p>
      <div class="skeleton" id="draft-text">${esc(draft)}</div>
    </div>
    <section class="card" style="margin-top:16px">
      <h3>Before you call it a bug</h3>
      <p>Check the returned command center code and the experience flags. A missing AFCA field on a NotApplicable row is not a defect. A missing error on the first open of a deleted target-date fund is a defect, because the second open already shows the error. Say which open you used.</p>
    </section>`;
}

function viewReference() {
  return `
    <div class="layout">
      <section class="card">
        <h3>Calls this studio makes</h3>
        <p><strong>POST</strong> /onboarding/api/investments<br>Creates the record. Returns investmentId, istStatus, businessName, salesProposalId.</p>
        <p><strong>GET</strong> /onboarding/api/investments/{id}<br>portalLink is inside data, with the command center code and the experience flags. The OpenAPI schema on the response object does not list portalLink at the top. It is in the data blob. Trust the live GET.</p>
        <p><strong>GET</strong> /investments/{id}/favorites<br><strong>GET</strong> /investments/{id}/funds/quicksearch?search=&amp;isTicker=true</p>
        <p>Swagger: <a href="https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html" target="_blank" rel="noopener">QA onboarding API</a></p>
        <p>From this network on 2026-11-13 those calls succeeded with no Authorization header. If that becomes 401 or 403, stop and ask. Do not scrape a browser cookie to keep going.</p>
      </section>
      <section class="card">
        <h3>Hard lines</h3>
        ${(state.catalog.doNot || []).map((line) => `<div class="callout hard" style="margin-bottom:8px">${esc(line)}</div>`).join("")}
      </section>
    </div>
    <section class="card" style="margin-top:16px">
      <h3>Where the data sits</h3>
      <p>The API text names investments.CommandCenter, investments.CommandCenterUpdates, and investments.Funds. The investment itself is a read model plus a data blob. I do not have the database, so I will not invent columns past what GET returns and what the workbook stores.</p>
      <p>The workbook sheets besides CommandCenter are modelSets, modelsAgeBased, satelliteFunds, and Checklist_Procedures. The fund upload template has a single column, Ticker, with instructions above it. Sample tickers in that file are LIYIX, LIWIX, LIZIX, LIVIX. Eligibility is per product. VFIAX is on the Ascensus fee-based list. A sample ticker is not a universal ticker.</p>
      <p>IST’s screens are an Unqork application. The token URL is https://secure-qa.ascensus.com/onboarding/portal/investments?token=… and it redirects to retsupport-qax.unqork.io. Designer access is a different login. You do not need Designer to test the advisor portal. I do not have a path that grants Designer, and I am not going to pretend a portal session is Designer.</p>
    </section>`;
}

function filterRows(query) {
  const q = query.trim().toLowerCase();
  if (!q) return state.rows.slice(0, 12);
  return state.rows.filter((row) =>
    `${row.id} ${row.productName} ${row.channel} ${row.advisorCompensationModel} ${row.fiduciaryServiceType} ${row.fundListName}`.toLowerCase().includes(q));
}

function bind() {
  document.getElementById("create-form")?.addEventListener("submit", onCreate);
  const combo = document.getElementById("combo");
  combo?.addEventListener("focus", () => {
    if (state.openList) return;
    state.openList = true;
    const current = combo.value;
    render();
    const next = document.getElementById("combo");
    if (!next) return;
    next.focus();
    next.value = current;
  });
  combo?.addEventListener("input", (event) => {
    state.query = event.target.value;
    state.openList = true;
    const caret = event.target.selectionStart;
    render();
    const next = document.getElementById("combo");
    if (!next) return;
    next.focus();
    next.setSelectionRange(caret, caret);
  });
  document.querySelectorAll("[data-pick]").forEach((button) => button.addEventListener("click", () => {
    state.selected = state.rows.find((row) => row.id === button.dataset.pick);
    state.query = "";
    state.openList = false;
    render();
  }));
  document.getElementById("copy")?.addEventListener("click", async () => {
    const link = state.run?.portalLink;
    if (link) await navigator.clipboard.writeText(link);
  });
  document.querySelectorAll("[data-status]").forEach((select) => select.addEventListener("change", async () => {
    const response = await fetch(`/api/links/${select.dataset.status}/status`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ status: select.value })
    });
    if (response.ok) {
      const run = state.runs.find((item) => item.investmentId === select.dataset.status);
      if (run) run.status = select.value;
      render();
    }
  }));
  if (typeof bindKnowledge === "function") bindKnowledge();
  document.getElementById("lookup")?.addEventListener("click", lookupFund);
  document.getElementById("fav")?.addEventListener("click", loadFavorites);
  document.querySelectorAll("[data-shape]").forEach((button) => button.addEventListener("click", () => {
    state.shapeFilter = button.dataset.shape;
    render();
  }));
  document.getElementById("shape-search")?.addEventListener("input", (event) => {
    state.query = event.target.value;
    render();
    const input = document.getElementById("shape-search");
    if (input) { input.focus(); input.setSelectionRange(input.value.length, input.value.length); }
  });
  document.querySelectorAll("[data-use]").forEach((button) => button.addEventListener("click", () => {
    state.selected = state.rows.find((row) => row.id === button.dataset.use);
    state.page = "create";
    state.query = "";
    render();
  }));
  document.querySelectorAll("[data-area]").forEach((button) => button.addEventListener("click", () => {
    state.caseFilter = button.dataset.area;
    render();
  }));
  document.getElementById("draft")?.addEventListener("click", () => {
    state.story = document.getElementById("story").value;
    render();
  });
}

async function onCreate(event) {
  event.preventDefault();
  const body = {
    combinationId: state.selected?.id,
    installationType: document.getElementById("installation").value,
    planType: document.getElementById("planType").value,
    managedAccountProvider: document.getElementById("managed").value,
    businessName: document.getElementById("business").value,
    storyId: document.getElementById("storyId").value,
    advisorFirstName: document.getElementById("first").value,
    advisorLastName: document.getElementById("last").value,
    advisorEmailAddress: document.getElementById("email").value
  };
  state.storyId = document.getElementById("storyId").value;
  state.busy = true;
  state.error = "";
  state.fundHit = "";
  state.favorites = "";
  state.openList = false;
  render();
  try {
    const response = await fetch("/api/links", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body)
    });
    const payload = await response.json();
    if (!response.ok || payload.ok === false) {
      state.error = `${payload.step || "Create"} failed (${payload.status || response.status}). ${typeof payload.body === "string" ? payload.body : payload.error || ""}`.slice(0, 1800);
    } else {
      state.run = payload.run;
      state.runs = [payload.run, ...state.runs];
    }
  } catch (error) {
    state.error = error.message;
  }
  state.busy = false;
  render();
}

async function lookupFund() {
  if (!state.run) return;
  const search = document.getElementById("fundQuery").value.trim();
  state.fundQuery = search;
  const response = await fetch(`/api/investments/${state.run.investmentId}/funds?search=${encodeURIComponent(search)}&isTicker=true`);
  const text = await response.text();
  state.fundHit = response.ok ? text : `Lookup failed ${response.status}: ${text}`;
  const out = document.getElementById("lookup-out");
  if (out) out.textContent = state.fundHit;
}

async function loadFavorites() {
  if (!state.run) return;
  const response = await fetch(`/api/investments/${state.run.investmentId}/favorites`);
  const text = await response.text();
  state.favorites = response.ok ? text : `Favorites failed ${response.status}: ${text}`;
  const out = document.getElementById("fav-out");
  if (out) out.textContent = state.favorites;
}

document.getElementById("nav").addEventListener("click", (event) => {
  const button = event.target.closest("button");
  if (!button) return;
  state.page = button.dataset.page;
  state.openList = false;
  state.query = "";
  render();
});

load();
