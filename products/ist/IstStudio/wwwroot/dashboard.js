// Partner dashboard page for IST Studio.
// Data: /api/partner-dashboard (what the company form looks like), /api/dashboard-profile (aggregates of the CSV export).
// Uses state and esc() from studio.js.

function dashTable(headers, rows) {
  return `<div class="history"><table><thead><tr>${headers.map((h) => `<th>${esc(h)}</th>`).join("")}</tr></thead><tbody>${rows.join("")}</tbody></table></div>`;
}

function countRows(list, limit) {
  return (list || []).slice(0, limit || 12).map((item) => `<tr><td>${esc(item.value)}</td><td>${esc(item.count)}</td></tr>`);
}

function viewDashboard() {
  const info = state.dashboard;
  const profile = state.profile;
  if (!info) {
    return `<section class="card"><h3>No dashboard notes found</h3><p>App_Data/partner-dashboard.json is missing.</p></section>`;
  }
  const steps = info.howToGetThere.map((s) => `<li>${esc(s)}</li>`).join("");
  const fieldRows = info.createForm.fields.map((f) => `<tr>
      <td><strong>${esc(f.label)}</strong></td>
      <td><code>${esc(f.api)}</code></td>
      <td>${f.required ? "Yes" : "No"}</td>
      <td>${f.options && f.options.length ? `<details><summary>${f.options.length} option${f.options.length === 1 ? "" : "s"}</summary>${f.options.map((o) => esc(o)).join("<br>")}</details>` : "Free text"}</td>
      <td>${esc(f.note || "")}</td></tr>`);
  const notIn = info.createForm.notInTheForm.map((n) => `<li><code>${esc(n.api)}</code>: ${esc(n.where)}</li>`).join("");
  const statusRows = info.statuses.map((s) => `<tr><td><strong>${esc(s.status)}</strong></td><td>${esc(s.meaning)}</td><td>${esc(s.seen)}</td></tr>`);

  let profileHtml = `<section class="card" style="margin-top:22px"><h3>What real QA plans look like</h3><p>No CSV has been imported yet. In the dashboard open Digital IST Plans, click Export All Data to CSV, then run <code>products\\ist\\scripts\\Import-IstPlanExport.ps1 -Csv &lt;file&gt;</code>.</p></section>`;
  if (profile) {
    const top = (profile.topCombinations || []).filter((c) => c.product).slice(0, 15);
    const comboRows = top.map((c) => {
      const rows = c.commandCenterRows || [];
      const first = rows[0];
      return `<tr>
        <td>${esc(c.product)}</td><td>${esc(c.planType || "")}</td><td>${esc(c.installation || "")}</td><td>${esc(c.channel || "")}</td>
        <td>${esc(c.fiduciaryType || "")} ${esc(c.fiduciaryProvider || "")}</td><td>${esc(c.managedAccount || "")}</td><td>${esc(c.compensation || "")}</td>
        <td>${esc(c.total)}</td><td>${esc(c.complete)}</td><td>${esc(c.error)}</td>
        <td>${first ? `<button class="ghost" type="button" data-use="${esc(first)}">Use CC ${esc(first)}</button>${rows.length > 1 ? ` <small>(+${rows.length - 1} more)</small>` : ""}` : "<small>no row</small>"}</td></tr>`;
    });
    const errRows = (profile.errorOnlyCombinations || []).slice(0, 8).map((c) => `<tr><td>${esc(c.product)}</td><td>${esc(c.planType || "")}</td><td>${esc(c.installation || "")}</td><td>${esc(c.channel || "")}</td><td>${esc(c.fiduciaryType || "")} ${esc(c.fiduciaryProvider || "")}</td><td>${esc(c.managedAccount || "")}</td><td>${esc(c.error)}</td></tr>`);
    const usageRows = (profile.commandCenterUsage || []).slice(0, 12).map((u) => `<tr><td><button class="ghost" type="button" data-use="${esc(u.commandCenterId)}">CC ${esc(u.commandCenterId)}</button></td><td>${esc(u.product)}</td><td>${esc(u.channel)}</td><td>${esc(u.fiduciary || "None")}</td><td>${esc(u.planType || "")}</td><td>${esc(u.models)}</td><td>${esc(u.plansThatCouldLandHere)}</td></tr>`);
    profileHtml = `
    <section class="card" style="margin-top:22px">
      <h3>What real QA plans look like</h3>
      <p>${esc(profile.planCount)} plans exported ${esc(profile.generatedOn)}, started ${esc(profile.firstStart)} to ${esc(profile.lastStart)}. Only ${esc(profile.completedWithPlanId)} have a Plan ID and ${esc(profile.fundsWrittenToArk)} had funds written to ARK, so almost nobody takes a plan all the way through on QA.</p>
      <div class="grid-2">
        <div><p class="k">Status</p>${dashTable(["Status", "Plans"], countRows(profile.byStatus))}</div>
        <div><p class="k">Installation type</p>${dashTable(["Installation", "Plans"], countRows(profile.byInstallationType))}</div>
        <div><p class="k">Channel</p>${dashTable(["Channel", "Plans"], countRows(profile.byChannel))}</div>
        <div><p class="k">Fiduciary service type</p>${dashTable(["Type", "Plans"], countRows(profile.byFiduciaryServiceType))}</div>
        <div><p class="k">Product (top 12)</p>${dashTable(["Product", "Plans"], countRows(profile.byProduct, 12))}</div>
        <div><p class="k">Managed account</p>${dashTable(["Managed account", "Plans"], countRows(profile.byManagedAccount))}</div>
        <div><p class="k">Plan type</p>${dashTable(["Plan type", "Plans"], countRows(profile.byPlanType))}</div>
        <div><p class="k">Managed account type (QDIA)</p>${dashTable(["Type", "Plans"], countRows(profile.byManagedAccountType))}</div>
      </div>
    </section>
    <section class="card" style="margin-top:22px">
      <h3>The 15 most common combinations</h3>
      <p>Each line is one mix of dropdown values that partners really used. The Use button picks the first command center row that fits it. The real code always comes back from the API.</p>
      ${dashTable(["Product", "Plan type", "Install", "Channel", "Fiduciary", "Managed", "Comp", "Plans", "Complete", "Error", "Studio"], comboRows)}
    </section>
    <section class="card" style="margin-top:22px">
      <h3>Command center rows partners hit most</h3>
      <p>Counts are plans that could land on the row (lenient match). ${esc((profile.commandCenterRowsNoDashboardPlan || []).length)} of ${esc(state.rows.length)} rows have no dashboard plan at all. Those are the ones nobody has exercised on QA yet.</p>
      ${dashTable(["Row", "Product", "Channel", "Fiduciary", "Plan type", "Models", "Plans"], usageRows)}
    </section>
    <section class="card" style="margin-top:22px">
      <h3>Combinations that only ever ended in Error</h3>
      <p>These mixes have no command center row, which is the likely reason the record has no fund list and no advisor login. Good negative-test ideas. Do not expect a working link.</p>
      ${dashTable(["Product", "Plan type", "Install", "Channel", "Fiduciary", "Managed", "Errors"], errRows)}
    </section>`;
  }

  return `
    <section class="card">
      <h3>How to get there</h3>
      <ol>${steps}</ol>
      <p>${esc(info.naming)}</p>
    </section>
    <section class="card" style="margin-top:22px">
      <h3>${esc(info.createForm.name)}</h3>
      <p>${esc(info.createForm.note)}</p>
      ${dashTable(["Field", "API field", "Required", "Options", "Note"], fieldRows)}
      <p class="k">Not in the form, but in the data</p>
      <ul>${notIn}</ul>
    </section>
    <section class="card" style="margin-top:22px">
      <h3>Statuses</h3>
      ${dashTable(["Status", "Meaning", "Seen"], statusRows)}
      <p class="k">The View dialog shows</p>
      <ul>${info.viewDialog.shows.map((s) => `<li>${esc(s)}</li>`).join("")}</ul>
      <div class="callout hard"><strong>Never click in the View dialog:</strong> ${info.viewDialog.actionsNeverClick.map((s) => esc(s)).join("; ")}.</div>
      <ul>${info.rules.map((s) => `<li>${esc(s)}</li>`).join("")}</ul>
    </section>
    ${profileHtml}`;
}
