function Get-VisualReviewHtml {
  $html = @'
<style>
.ann-legend{background:#fffbeb;border:1px solid #f59e0b;border-radius:8px;padding:10px 14px;margin:10px 0 14px 0;font-size:10pt}
.email-check{background:#eff6ff;border:1px solid #93c5fd;border-radius:8px;padding:10px 14px;margin:10px 0}
</style>
'@
  $html += (H3 'Files under test (both with sponsor data)')
  $html += (Tbl @('Role', 'File', 'Pages') @(
    @('PROD current', '<code>evidence/pdf/PROD_WithData_Sep2026_Brochure.pdf</code>', '92'),
    @('Jan 4 2027 release', '<code>evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf</code>', '94')
  ) '18%,62%,20%')

  $html += (H3 'Story 908357 — what must change')
  $html += @'
<div class="email-check"><ol style="margin:6px 0 0 18px;font-size:10pt">
<li><b>ADV brochure cover (PDF p.42)</b> — <b>September 18, 2026</b> (PROD) → <b>January 4, 2027</b> (release).</li>
<li><b>Item 2 (p.43)</b> — interim bullets: Support Fees / old Analytics (PROD) → FSA incentive + new Analytics tiers (release).</li>
<li><b>History (p.44+)</b> — release adds <b>September 18, 2026 Brochure Update</b> section.</li>
<li><b>Field mapping</b> — same six fields; sponsor <i>values</i> may differ by plan (see Field mapping tab).</li>
<li><b>Must not change</b> — RCMA agreement / 408(b)(2) / CRS legal substance (aside from merge data and DocuSign chrome on PROD).</li>
</ol></div>
'@

  $html += (H3 'Sertifi stamp field')
  $html += (Para '<code>SertifiSStamp_1</code> is the template sign/stamp slot on pages 4, 21, 39. Unsigned QA PDFs may still show <code>[[SertifiSStamp_1]]</code>. Signed PROD shows fiduciary name + date — expected.')

  $html += @'
<div class="ann-legend"><b>Annotated figures (from PDF renders)</b><br>
<span style="color:#059669">Green</span> = merge-field mapping bands ·
<span style="color:#dc2626">Red</span> = PROD brochure content ·
<span style="color:#1d4ed8">Blue</span> = Jan 2027 changes ·
<span style="color:#7c3aed">Purple</span> = signature stamp slot
</div>
'@
  return $html
}