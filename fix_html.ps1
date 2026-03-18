$filePath = 'C:\Users\USER\Downloads\ekodrix Brochure\ekodrix-brochure1.html'
$content = [System.IO.File]::ReadAllText($filePath)
$endTag = '</html>'
$idx = $content.IndexOf($endTag)
if ($idx -ge 0) {
    $truncated = $content.Substring(0, $idx + $endTag.Length) + "`r`n"
    [System.IO.File]::WriteAllText($filePath, $truncated)
    Write-Host "Done. Truncated at index $idx. New length: $($truncated.Length)"
} else {
    Write-Host "Tag not found"
}
