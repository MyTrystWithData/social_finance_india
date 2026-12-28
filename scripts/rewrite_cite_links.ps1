$projectRoot = Split-Path -Parent $PSScriptRoot
$reportDir   = Join-Path $projectRoot "docs\report"
if (-not (Test-Path $reportDir)) { exit 0 }

Get-ChildItem -Path $reportDir -Filter "*.html" | ForEach-Object {
  $html = Get-Content -LiteralPath $_.FullName -Raw -Encoding UTF8
  $updated = [regex]::Replace(
    $html,
    '<a\b([^>]*?)href="#(ref-[^"]+)"([^>]*)>',
    {
      param($m)
      $before = $m.Groups[1].Value
      $target = $m.Groups[2].Value
      $after  = $m.Groups[3].Value
      $tag = "<a${before}href=`"../references.html#$target`"${after}>"
      if ($tag -notmatch '\bclass="') {
        $tag = $tag -replace '>$', ' class="cite-link">'
      }
      return $tag
    }
  )
  if ($updated -ne $html) {
    Set-Content -LiteralPath $_.FullName -Value $updated -NoNewline -Encoding UTF8
  }
}

# Remove empty trailing References sections/headings in section HTML files
$updated = [regex]::Replace(
  $updated,
  '(?is)<section[^>]*class="[^"]*level[2-4][^"]*"[^>]*>\s*<h[2-4][^>]*>\s*References\s*<a[^>]*></a>\s*</h[2-4]>\s*(?:<div[^>]*id="refs"[^>]*>.*?</div>\s*)?</section>',
  ''
)
