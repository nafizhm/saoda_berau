<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8">
    <title>SPR - {{ $spr->nama }}</title>
    <style>
        body { margin: 0; background: #eee; font-family: Arial, sans-serif; }
        .toolbar { width: 210mm; margin: 12px auto; text-align: right; }
        .toolbar a, .toolbar button { font-size: 10pt; }
        .note { width: 210mm; margin: 0 auto 12px; color: #555; font-size: 9pt; text-align: center; }
        iframe { display: block; width: 210mm; height: 85vh; margin: 0 auto 16px; border: 0; background: #fff; box-shadow: 0 1px 6px #bbb; }
        @media print { .toolbar, .note { display: none !important; } }
    </style>
</head>
<body>
    <div class="toolbar">
        <a href="{{ route('spr.word', $spr->id) }}">Unduh Word</a> &nbsp;
        <button type="button" onclick="document.getElementById('spr-doc').contentWindow.focus(); document.getElementById('spr-doc').contentWindow.print();">Cetak</button>
    </div>
    <p class="note">Pratinjau adalah PDF hasil render Word atas file SPR yang terisi data — isinya persis file Word-nya.</p>
    <iframe id="spr-doc" title="Pratinjau SPR" src="{{ route('spr.preview-pdf', $spr->id) }}"></iframe>
</body>
</html>
