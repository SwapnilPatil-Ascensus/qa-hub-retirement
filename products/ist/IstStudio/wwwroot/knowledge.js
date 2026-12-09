// Knowledge page for IST Studio: the reference material that used to live only in Docs and the workbook.
// Uses state, esc(), render() from studio.js. Data: /api/reference, /api/knowledge, /api/knowledge/{key}, /api/openapi-summary.

const kb = { tab: "columns", docs: null, cache: {}, reference: null, openapi: null, loading: {}, fundQuery: "", apiQuery: "" };

function kbInline(text) {
  let s = esc(text);
  s = s.replace(/`([^`]+)`/g, "<code>$1</code>");
  s = s.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>");
  s = s.replace(/\[([^\]]+)\]\((https?:[^)\s]+)\)/g, '<a href="$2" target="_blank" rel="noopener">$1</a>');
  return s;
}

function kbMarkdown(md) {
  const lines = md.replace(/\r/g, "").split("\n");
  const out = [];
  let i = 0;
  if (lines[0] === "---") { i = lines.indexOf("---", 1) + 1; }
  while (i < lines.length) {
    const line = lines[i];
    if (/^```/.test(line)) {
      const code = [];
      i++;
      while (i < lines.length && !/^```/.test(lines[i])) code.push(lines[i++]);
      i++;
      out.push(`<pre class="kb-code">${esc(code.join("\n"))}</pre>`);
    } else if (/^#{1,4}\s/.test(line)) {
      const level = Math.min(line.match(/^#+/)[0].length + 1, 5);
      out.push(`<h${level} class="kb-h">${kbInline(line.replace(/^#+\s*/, ""))}</h${level}>`);
      i++;
    } else if (/^\s*\|/.test(line) && i + 1 < lines.length && /^\s*\|[\s:|-]+\|\s*$/.test(lines[i + 1])) {
      const cells = (row) => row.trim().replace(/^\||\|$/g, "").split("|").map((c) => c.trim());
      const head = cells(line);
      i += 2;
      const body = [];
      while (i < lines.length && /^\s*\|/.test(lines[i])) body.push(cells(lines[i++]));
      out.push(`<div class="history kb-table"><table><thead><tr>${head.map((h) => `<th>${kbInline(h)}</th>`).join("")}</tr></thead><tbody>${body.map((r) => `<tr>${r.map((c) => `<td>${kbInline(c)}</td>`).join("")}</tr>`).join("")}</tbody></table></div>`);
    } else if (/^\s*([-*]|\d+\.)\s/.test(line)) {
      const ordered = /^\s*\d+\./.test(line);
      const items = [];
      while (i < lines.length && /^\s*([-*]|\d+\.)\s/.test(lines[i])) items.push(lines[i++].replace(/^\s*([-*]|\d+\.)\s+/, ""));
      out.push(`<${ordered ? "ol" : "ul"}>${items.map((x) => `<li>${kbInline(x)}</li>`).join("")}</${ordered ? "ol" : "ul"}>`);
    } else if (!line.trim()) {
      i++;
    } else {
      const para = [];
      while (i < lines.length && lines[i].trim() && !/^(#{1,4}\s|```|\s*\||\s*([-*]|\d+\.)\s)/.test(lines[i])) para.push(lines[i++]);
      out.push(`<p>${kbInline(para.join(" "))}</p>`);
    }
  }
  return out.join("\n");
}

async function kbLoad() {
  if (!kb.docs) {
    kb.docs = await fetch("/api/knowledge").then((r) => r.json()).catch(() => []);
  }
  if (!kb.reference) {
    kb.reference = await fetch("/api/reference").then((r) => r.json()).catch(() => ({ missing: true }));
  }
  render();
}

async function kbOpenTab(tab) {
  kb.tab = tab;
  if (tab === "swagger" && !kb.openapi) {
    kb.openapi = await fetch("/api/openapi-summary").then((r) => r.json()).catch(() => ({ missing: true }));
  } else if (kb.docs && kb.docs.some((d) => d.key === tab) && !(tab in kb.cache)) {
    const response = await fetch(`/api/knowledge/${tab}`);
    kb.cache[tab] = response.ok ? await response.text() : "";
  }
  render();
}

function kbColumns() {
  const ref = kb.reference;
  if (!ref || ref.missing) {
    return `<section class="card"><p>No reference file yet. Run <code>products\\ist\\scripts\\Export-CommandCenterReference.ps1</code>.</p></section>`;
  }
  const sections = (ref.checklist || []).map((section) => {
    const items = section.items || [];
    if (!items.length) return `<p class="k">${esc(section.title)}</p>`;
    return `<h4 class="kb-h">${esc(section.title)}</h4>
      <div class="history kb-table"><table><thead><tr><th>Column</th><th>Rule</th></tr></thead><tbody>
      ${items.map((x) => `<tr><td>${x.column ? `<code>${esc(x.column)}</code>` : ""}</td><td>${esc(x.rule)}</td></tr>`).join("")}
      </tbody></table></div>`;
  }).join("");
  return `<section class="card">
      <h3>What each command center column means</h3>
      <p>This is the Checklist_Procedures sheet of the workbook, the instructions the product team wrote for adding a row. A column in code is shown in <code>code</code>. The workbook still says <strong>PENDING INSTRUCTIONS</strong> for the modelsAgeBased, modelSets and satelliteFunds tabs.</p>
      ${sections}
    </section>`;
}

function kbFundLists() {
  const ref = kb.reference || {};
  const lists = {};
  const get = (name) => (lists[name] = lists[name] || { name, rows: [], experience: new Set(), file: "", sets: [], satellite: [], age: 0 });
  state.rows.forEach((row) => {
    if (!row.fundListName) return;
    const entry = get(row.fundListName);
    entry.rows.push(row.id);
    if (row.fundListExperience) entry.experience.add(row.fundListExperience);
    if (row.eligibleFundListPath) entry.file = row.eligibleFundListPath;
  });
  (ref.modelSets || []).forEach((set) => get(set.fundListName).sets.push(set));
  (ref.satelliteFunds || []).forEach((sat) => (get(sat.fundListName).satellite = sat.tickers));
  (ref.modelsAgeBased || []).forEach((row) => { get(row.fundListName).age++; });
  const names = Object.keys(lists).sort((a, b) => a.localeCompare(b));
  const rows = names.map((name) => {
    const l = lists[name];
    const models = l.sets.map((set) => esc(`${set.modelSetName} (${set.rebalance || "?"}): ${set.models.map((m) => m.modelName).join(", ")}`)).join("<br>");
    return `<tr data-kbrow="${esc((name + " " + l.file).toLowerCase())}">
      <td><strong>${esc(name)}</strong></td>
      <td>${esc([...l.experience].join(", "))}</td>
      <td>${l.rows.slice(0, 8).map((id) => `<button class="ghost" type="button" data-use="${esc(id)}">${esc(id)}</button>`).join(" ")}${l.rows.length > 8 ? ` <small>+${l.rows.length - 8}</small>` : ""}</td>
      <td>${esc(l.file)}</td>
      <td>${models}${l.age ? `<br><small>${l.age} age-based model bands</small>` : ""}</td>
      <td>${l.satellite.length ? esc(l.satellite.join(", ")) : ""}</td></tr>`;
  });
  return `<section class="card">
      <h3>Fund lists, models and satellite funds</h3>
      <p>${names.length} fund lists from the command center rows and the workbook tabs. A fund list is the key that joins a row to its model sets (modelSets), age-based bands (modelsAgeBased) and satellite funds (satelliteFunds). The eligible file is the list kept by Trades. The buttons open that row in Create a link.</p>
      <input id="kb-fund-search" placeholder="Filter by fund list name or file" value="${esc(kb.fundQuery)}" />
      <div class="history kb-table" style="margin-top:10px"><table><thead><tr><th>Fund list</th><th>Fund list experience</th><th>Command center rows</th><th>Eligible file</th><th>Model sets</th><th>Satellite funds</th></tr></thead><tbody id="kb-fund-body">${rows.join("")}</tbody></table></div>
    </section>`;
}

function kbSwagger() {
  const data = kb.openapi;
  if (!data) return `<p class="loading">Reading the QA OpenAPI copy.</p>`;
  if (data.missing) return `<section class="card"><p>The OpenAPI copy is missing from Docs.</p></section>`;
  const rows = data.items.map((x) => `<tr data-kbrow="${esc((x.method + " " + x.path + " " + x.summary + " " + x.tag).toLowerCase())}"><td><code>${esc(x.method)}</code></td><td><code>${esc(x.path)}</code></td><td>${esc(x.tag)}</td><td>${esc(x.summary)}</td></tr>`);
  return `<section class="card">
      <h3>Swagger: what the QA onboarding API offers</h3>
      <p>${data.count} operations from the saved OpenAPI copy. Live Swagger: <a href="https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html" target="_blank" rel="noopener">QA onboarding API</a>. The business uses the Partner Dashboard to create plans. We use Swagger or this Studio, with the command center as the baseline. Most <code>/admin</code> calls change data. Read them, do not call them.</p>
      <input id="kb-api-search" placeholder="Filter, for example investments or admin" value="${esc(kb.apiQuery)}" />
      <div class="history kb-table" style="margin-top:10px"><table><thead><tr><th>Method</th><th>Path</th><th>Group</th><th>What it says</th></tr></thead><tbody id="kb-api-body">${rows.join("")}</tbody></table></div>
    </section>`;
}

function kbDoc(key) {
  if (!(key in kb.cache)) return `<p class="loading">Reading the document.</p>`;
  const doc = kb.docs.find((d) => d.key === key);
  if (!kb.cache[key]) return `<section class="card"><h3>${esc(doc.title)}</h3><p>This file is not written yet: <code>${esc(doc.path)}</code>.</p></section>`;
  return `<section class="card kb-doc"><p class="k">${esc(doc.path)}</p>${kbMarkdown(kb.cache[key])}</section>`;
}

function viewKnowledge() {
  if (!kb.docs || !kb.reference) {
    kbLoad();
    return `<p class="loading">Loading the knowledge base.</p>`;
  }
  const tabs = [["columns", "Column rules"], ["funds", "Fund lists and models"], ["swagger", "Swagger"]]
    .concat(kb.docs.filter((d) => d.exists).map((d) => [d.key, d.title]));
  const intro = kb.docs.find((d) => d.key === kb.tab);
  let body;
  if (kb.tab === "columns") body = kbColumns();
  else if (kb.tab === "funds") body = kbFundLists();
  else if (kb.tab === "swagger") body = kbSwagger();
  else body = kbDoc(kb.tab);
  return `<div class="kb-tabs">${tabs.map(([key, label]) => `<button type="button" class="${key === kb.tab ? "active" : ""}" data-kbtab="${esc(key)}">${esc(label)}</button>`).join("")}</div>
    ${intro ? `<p class="k">${esc(intro.about)}</p>` : ""}
    ${body}`;
}

function bindKnowledge() {
  document.querySelectorAll("[data-kbtab]").forEach((button) => button.addEventListener("click", () => kbOpenTab(button.dataset.kbtab)));
  const wire = (inputId, bodyId, key) => {
    const input = document.getElementById(inputId);
    if (!input) return;
    const apply = () => {
      kb[key] = input.value;
      const q = input.value.trim().toLowerCase();
      document.querySelectorAll(`#${bodyId} tr`).forEach((tr) => { tr.style.display = !q || tr.dataset.kbrow.includes(q) ? "" : "none"; });
    };
    input.addEventListener("input", apply);
    apply();
  };
  wire("kb-fund-search", "kb-fund-body", "fundQuery");
  wire("kb-api-search", "kb-api-body", "apiQuery");
}
