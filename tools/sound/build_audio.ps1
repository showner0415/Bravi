# A02b C1: builds game audio from the samples folder per tools/sound/audio_table.txt (plan A02b 6185~6195).
# ASCII only: Windows PowerShell 5.1 reads BOM-less files as ANSI, so no Korean text or paths in here.
# Only table rows with state=in are built. Rows: sfx / voice -> 16-bit mono 44.1 kHz WAV (6186);
# loop / amb -> OGG Vorbis stereo with an equal-power loop seam (6187); sting -> OGG, no loop.
# Same source + same args = same bytes (6195): fixed decoder args, no metadata, bitexact flags, no dates in game files.
# Table columns (tab separated): out kind src axis target len_ms fade_ms xfade_ms in_s out_s state.
# in_s / out_s are absolute seconds in the decoded source (blank = auto trim at -60 dBFS).
param(
	[string]$Samples = 'C:\godot\bravi-sound-samples',
	[string]$Ffmpeg = 'C:\Users\shown\AppData\Local\Microsoft\WinGet\Packages\Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-9.1-full_build\bin\',
	[string[]]$Only = @('*'),
	[string]$SeamDir = '',
	[string]$ManifestOut = ''
)

$ErrorActionPreference = 'Stop'
$inv = [Globalization.CultureInfo]::InvariantCulture
$ascii = New-Object System.Text.ASCIIEncoding
$repo = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$tablePath = Join-Path $PSScriptRoot 'audio_table.txt'
$measuredPath = Join-Path $PSScriptRoot 'measured.txt'
if ($SeamDir -eq '') { $SeamDir = Join-Path $Samples 'A02b\seams' }

$ffDir = $Ffmpeg
if (Test-Path -LiteralPath $Ffmpeg -PathType Leaf) { $ffDir = Split-Path -Parent $Ffmpeg }
$ffmpegExe = Join-Path $ffDir 'ffmpeg.exe'
$ffprobeExe = Join-Path $ffDir 'ffprobe.exe'

Add-Type -TypeDefinition @'
using System;
using System.IO;
using System.Text;
public static class BuildAudioTool
{
	public const int Rate = 44100;

	public static float[] ReadF32(string path, out int channels)
	{
		byte[] b = File.ReadAllBytes(path);
		int pos = 12;
		channels = 0;
		int dataPos = -1;
		int dataLen = 0;
		while (pos + 8 <= b.Length)
		{
			string id = Encoding.ASCII.GetString(b, pos, 4);
			int len = BitConverter.ToInt32(b, pos + 4);
			if (id == "fmt ") { channels = BitConverter.ToInt16(b, pos + 10); }
			else if (id == "data")
			{
				dataPos = pos + 8;
				dataLen = len;
				if (dataPos + dataLen > b.Length || dataLen < 0) { dataLen = b.Length - dataPos; }
				break;
			}
			pos += 8 + len + (len & 1);
		}
		if (dataPos < 0 || channels <= 0) { throw new Exception("not a float wav: " + path); }
		float[] d = new float[dataLen / 4];
		Buffer.BlockCopy(b, dataPos, d, 0, d.Length * 4);
		return d;
	}

	static void Header(BinaryWriter w, int dataBytes, short tag, int ch, int bits)
	{
		w.Write(Encoding.ASCII.GetBytes("RIFF"));
		w.Write(36 + dataBytes);
		w.Write(Encoding.ASCII.GetBytes("WAVE"));
		w.Write(Encoding.ASCII.GetBytes("fmt "));
		w.Write(16);
		w.Write(tag);
		w.Write((short)ch);
		w.Write(Rate);
		w.Write(Rate * ch * bits / 8);
		w.Write((short)(ch * bits / 8));
		w.Write((short)bits);
		w.Write(Encoding.ASCII.GetBytes("data"));
		w.Write(dataBytes);
	}

	public static void WriteF32(string path, float[] d, int ch)
	{
		using (BinaryWriter w = new BinaryWriter(File.Create(path)))
		{
			Header(w, d.Length * 4, 3, ch, 32);
			byte[] raw = new byte[d.Length * 4];
			Buffer.BlockCopy(d, 0, raw, 0, raw.Length);
			w.Write(raw);
		}
	}

	public static void WritePcm16Mono(string path, short[] s)
	{
		using (BinaryWriter w = new BinaryWriter(File.Create(path)))
		{
			Header(w, s.Length * 2, 1, 1, 16);
			byte[] raw = new byte[s.Length * 2];
			Buffer.BlockCopy(s, 0, raw, 0, raw.Length);
			w.Write(raw);
		}
	}

	public static float PeakOf(float[] d)
	{
		float p = 0f;
		for (int i = 0; i < d.Length; i++) { float a = Math.Abs(d[i]); if (a > p) { p = a; } }
		return p;
	}

	public static int PeakOf16(short[] s)
	{
		int p = 0;
		for (int i = 0; i < s.Length; i++) { int a = Math.Abs((int)s[i]); if (a > p) { p = a; } }
		return p;
	}

	public static int FirstOver16(short[] s, double thr)
	{
		for (int i = 0; i < s.Length; i++) { if (Math.Abs((double)s[i]) >= thr) { return i; } }
		return -1;
	}

	// 6186: mono source -> trimmed, faded, peak-normalised 16-bit samples. range[0..1] = used source samples.
	public static short[] ProcessSfx(float[] x, double targetDb, int capMs, int fadeOutMs, int[] range)
	{
		float p = PeakOf(x);
		if (x.Length == 0 || p <= 0f) { return null; }
		double thrStart = p * Math.Pow(10.0, -40.0 / 20.0);
		double thrEnd = p * Math.Pow(10.0, -50.0 / 20.0);
		int first = 0;
		while (first < x.Length && Math.Abs(x[first]) < thrStart) { first++; }
		int s = Math.Max(0, first - (Rate * 3 / 1000));
		int last = x.Length - 1;
		while (last > 0 && Math.Abs(x[last]) < thrEnd) { last--; }
		int e = last + 1;
		if (capMs > 0)
		{
			int cap = (int)((long)capMs * Rate / 1000);
			if (e - s > cap) { e = s + cap; }
		}
		if (e <= s) { return null; }
		int n = e - s;
		float[] seg = new float[n];
		Array.Copy(x, s, seg, 0, n);
		int fi = Math.Min(n, Rate * 2 / 1000);
		for (int i = 0; i < fi; i++) { seg[i] *= (float)i / (float)fi; }
		int fo = Math.Min(n, (int)((long)fadeOutMs * Rate / 1000));
		for (int i = 0; i < fo; i++) { seg[n - fo + i] *= (float)(fo - i) / (float)fo; }
		float p2 = PeakOf(seg);
		if (p2 <= 0f) { return null; }
		double g = Math.Pow(10.0, targetDb / 20.0) / p2;
		short[] o = new short[n];
		for (int i = 0; i < n; i++)
		{
			double v = Math.Round(seg[i] * g * 32768.0);
			if (v > 32767.0) { v = 32767.0; }
			if (v < -32768.0) { v = -32768.0; }
			o[i] = (short)v;
		}
		range[0] = s;
		range[1] = e;
		return o;
	}

	// kept region [from, to) in frames of an interleaved buffer; -1 for from / to = auto trim below -60 dBFS.
	public static void KeptRange(float[] x, int ch, int from, int to, int[] range)
	{
		int frames = x.Length / ch;
		double thr = Math.Pow(10.0, -60.0 / 20.0);
		int a = from;
		if (a < 0)
		{
			a = 0;
			while (a < frames && !LoudFrame(x, ch, a, thr)) { a++; }
		}
		int b = to;
		if (b < 0)
		{
			b = frames;
			while (b > a && !LoudFrame(x, ch, b - 1, thr)) { b--; }
		}
		if (b > frames) { b = frames; }
		range[0] = a;
		range[1] = b;
	}

	static bool LoudFrame(float[] x, int ch, int f, double thr)
	{
		for (int c = 0; c < ch; c++) { if (Math.Abs(x[f * ch + c]) > thr) { return true; } }
		return false;
	}

	// 6187: tail X frames crossfaded (equal power) into the head X frames and put first; file end = old tail start, so end -> start is continuous.
	public static float[] LoopSeam(float[] x, int ch, int a, int b, int xf)
	{
		int n = b - a;
		if (xf <= 0 || n <= 2 * xf) { return null; }
		int outFrames = n - xf;
		float[] o = new float[outFrames * ch];
		for (int i = 0; i < xf; i++)
		{
			double t = (Math.PI / 2.0) * ((double)i / (double)xf);
			float wTail = (float)Math.Cos(t);
			float wHead = (float)Math.Sin(t);
			for (int c = 0; c < ch; c++)
			{
				float tail = x[(a + n - xf + i) * ch + c];
				float head = x[(a + i) * ch + c];
				o[i * ch + c] = tail * wTail + head * wHead;
			}
		}
		for (int i = xf; i < outFrames; i++)
		{
			for (int c = 0; c < ch; c++) { o[i * ch + c] = x[(a + i) * ch + c]; }
		}
		return o;
	}

	public static float[] Slice(float[] x, int ch, int a, int b)
	{
		int n = b - a;
		float[] o = new float[n * ch];
		Array.Copy(x, a * ch, o, 0, n * ch);
		return o;
	}

	// short sting: keep the natural tail, cap at maxSec with a fadeMs fade-out.
	public static float[] CapWithFade(float[] x, int ch, double maxSec, int fadeMs)
	{
		int frames = x.Length / ch;
		int cap = (int)(maxSec * Rate);
		if (frames <= cap) { return x; }
		float[] o = Slice(x, ch, 0, cap);
		int fo = Math.Min(cap, (int)((long)fadeMs * Rate / 1000));
		for (int i = 0; i < fo; i++)
		{
			float w = (float)(fo - i) / (float)fo;
			for (int c = 0; c < ch; c++) { o[(cap - fo + i) * ch + c] *= w; }
		}
		return o;
	}

	public static float[] Seam(float[] x, int ch, int sec)
	{
		int frames = x.Length / ch;
		int len = Math.Min(frames, sec * Rate);
		float[] tailPart = Slice(x, ch, frames - len, frames);
		float[] headPart = Slice(x, ch, 0, len);
		float[] o = new float[tailPart.Length + headPart.Length];
		Array.Copy(tailPart, 0, o, 0, tailPart.Length);
		Array.Copy(headPart, 0, o, tailPart.Length, headPart.Length);
		return o;
	}

	public static void Gain(float[] x, double db)
	{
		float g = (float)Math.Pow(10.0, db / 20.0);
		for (int i = 0; i < x.Length; i++) { x[i] *= g; }
	}
}
'@

function Invoke-Native([string]$exe, [string[]]$arguments) {
	$quoted = @()
	foreach ($a in $arguments) { $quoted += ('"' + $a + '"') }
	$psi = New-Object System.Diagnostics.ProcessStartInfo
	$psi.FileName = $exe
	$psi.Arguments = ($quoted -join ' ')
	$psi.UseShellExecute = $false
	$psi.RedirectStandardOutput = $true
	$psi.RedirectStandardError = $true
	$psi.CreateNoWindow = $true
	$p = [System.Diagnostics.Process]::Start($psi)
	$errTask = $p.StandardError.ReadToEndAsync()
	$out = $p.StandardOutput.ReadToEnd()
	$p.WaitForExit()
	return [pscustomobject]@{ Code = $p.ExitCode; Out = $out; Err = $errTask.Result }
}

function Invoke-Ffmpeg([string[]]$arguments) {
	$r = Invoke-Native $ffmpegExe (@('-y', '-v', 'error', '-nostdin') + $arguments)
	if ($r.Code -ne 0) { throw ('ffmpeg failed: ' + $r.Err.Trim()) }
}

# ebur128 summary: integrated LUFS and true peak dBTP (strings, "-inf" allowed; null when not parsed).
function Measure-Loudness([string]$file) {
	$r = Invoke-Native $ffmpegExe @('-hide_banner', '-nostats', '-nostdin', '-i', $file, '-af', 'ebur128=peak=true', '-f', 'null', '-')
	if ($r.Code -ne 0) { throw ('ebur128 failed: ' + $r.Err.Trim()) }
	$i = [regex]::Matches($r.Err, 'I:\s+(-?[0-9.]+|-inf)\s+LUFS')
	$t = [regex]::Matches($r.Err, 'Peak:\s+(-?[0-9.]+|-inf)\s+dBFS')
	$lufs = $null
	$tp = $null
	if ($i.Count -gt 0) { $lufs = $i[$i.Count - 1].Groups[1].Value }
	if ($t.Count -gt 0) { $tp = $t[$t.Count - 1].Groups[1].Value }
	return [pscustomobject]@{ Lufs = $lufs; Tp = $tp }
}

function Format-Db($text) {
	if ($null -eq $text) { return 'n/a' }
	if ($text -eq '-inf') { return '-inf' }
	return [string]::Format($inv, '{0:0.00}', [double]::Parse($text, $inv))
}

function Format-Num([double]$v) { return [string]::Format($inv, '{0:0.00}', $v) }

function Get-DefaultCapMs([string]$kind, [string]$out) {
	if ($kind -eq 'voice') { return 105 }
	$leaf = [IO.Path]::GetFileNameWithoutExtension($out)
	if ($leaf -match '^(closing_chapter_page|closing_next_day)(_[0-9]+)?$') { return 800 }
	if ($leaf -like 'duel_*') { return 1000 }
	return 600
}

function Read-Table {
	$rows = New-Object System.Collections.Generic.List[object]
	$lines = [IO.File]::ReadAllLines($tablePath)
	$n = 0
	foreach ($line in $lines) {
		$n++
		if ($n -eq 1 -or $line.Trim() -eq '') { continue }
		$f = $line.Split("`t")
		if ($f.Count -ne 11) { throw ("table line $n has $($f.Count) fields (want 11)") }
		$rows.Add([pscustomobject]@{ Out = $f[0]; Kind = $f[1]; Src = $f[2]; Axis = $f[3]; Target = $f[4]; LenMs = $f[5]; FadeMs = $f[6]; XfadeMs = $f[7]; InS = $f[8]; OutS = $f[9]; State = $f[10] })
	}
	return $rows
}

function Read-Keyed([string]$path, [string]$prefix) {
	$d = @{}
	if (-not (Test-Path -LiteralPath $path)) { return $d }
	foreach ($line in [IO.File]::ReadAllLines($path)) {
		if ($line -eq '' -or $line.StartsWith('out' + "`t")) { continue }
		if ($prefix -eq '') { $key = $line.Split("`t")[0] }
		else {
			if (-not $line.StartsWith('| `')) { continue }
			$key = 'assets/' + $line.Substring(3, $line.IndexOf('`', 3) - 3)
		}
		$d[$key] = $line
	}
	return $d
}

function Write-Import([string]$outRel, [string]$kind) {
	$path = Join-Path $repo ($outRel + '.import')
	if (Test-Path -LiteralPath $path) { return }
	$src = 'res://' + $outRel
	if ($outRel.EndsWith('.wav')) {
		$text = "[remap]`n`nimporter=`"wav`"`ntype=`"AudioStreamWAV`"`n`n[deps]`n`nsource_file=`"$src`"`n`n[params]`n`nforce/8_bit=false`nforce/mono=false`nforce/max_rate=false`nforce/max_rate_hz=44100`nedit/trim=false`nedit/normalize=false`nedit/loop_mode=1`nedit/loop_begin=0`nedit/loop_end=-1`ncompress/mode=0`n"
	}
	else {
		$loop = 'true'
		if ($kind -eq 'sting') { $loop = 'false' }
		$text = "[remap]`n`nimporter=`"oggvorbisstr`"`ntype=`"AudioStreamOggVorbis`"`n`n[deps]`n`nsource_file=`"$src`"`n`n[params]`n`nloop=$loop`nloop_offset=0`nbpm=0`nbeat_count=0`nbar_beats=4`n"
	}
	[IO.File]::WriteAllText($path, $text, $ascii)
}

$table = Read-Table
$todo = New-Object System.Collections.Generic.List[object]
foreach ($row in $table) {
	if ($row.State -ne 'in') { continue }
	$hit = $false
	foreach ($pat in $Only) { if ($row.Out -like $pat -or ([IO.Path]::GetFileName($row.Out) -like $pat)) { $hit = $true } }
	if ($hit) { $todo.Add($row) }
}

$measuredNew = @{}
$manifestNew = @{}
$built = 0
$failed = 0
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('build_audio_' + $PID)

if ($todo.Count -gt 0) {
	if (-not (Test-Path -LiteralPath $ffmpegExe)) { throw "ffmpeg not found: $ffmpegExe" }
	New-Item -ItemType Directory -Force $tmp | Out-Null
}

foreach ($row in $todo) {
	try {
		$srcPath = Join-Path $Samples $row.Src
		if (-not (Test-Path -LiteralPath $srcPath)) { throw "source missing: $srcPath" }
		$target = [double]::Parse($row.Target, $inv)
		$outPath = Join-Path $repo $row.Out
		New-Item -ItemType Directory -Force (Split-Path -Parent $outPath) | Out-Null
		$srcDate = (Get-Item -LiteralPath $srcPath).LastWriteTime.ToString('yyyy-MM-dd')
		$srcLeaf = [IO.Path]::GetFileName($srcPath)
		$isSfx = ($row.Kind -eq 'sfx' -or $row.Kind -eq 'voice')
		$decoded = Join-Path $tmp 'decoded.wav'
		if (Test-Path -LiteralPath $decoded) { Remove-Item -LiteralPath $decoded -Force }
		$chOut = 2
		if ($isSfx) { $chOut = 1 }
		Invoke-Ffmpeg @('-i', $srcPath, '-vn', '-ac', [string]$chOut, '-ar', '44100', '-c:a', 'pcm_f32le', '-map_metadata', '-1', $decoded)
		$ch = 0
		$x = [BuildAudioTool]::ReadF32($decoded, [ref]$ch)

		if ($isSfx) {
			$cap = Get-DefaultCapMs $row.Kind $row.Out
			if ($row.LenMs -ne '') { $cap = [int]$row.LenMs }
			$fade = 20
			if ($row.Kind -eq 'voice') { $fade = 15 }
			if ($row.FadeMs -ne '') { $fade = [int]$row.FadeMs }
			$range = New-Object 'int[]' 2
			$pcm = [BuildAudioTool]::ProcessSfx($x, $target, $cap, $fade, $range)
			if ($null -eq $pcm) { throw 'source is silent or empty' }
			[BuildAudioTool]::WritePcm16Mono($outPath, $pcm)
			$peak16 = [BuildAudioTool]::PeakOf16($pcm)
			$peakDb = 20.0 * [Math]::Log10($peak16 / 32768.0)
			$leadIdx = [BuildAudioTool]::FirstOver16($pcm, $peak16 * [Math]::Pow(10.0, -40.0 / 20.0))
			$leadMs = [int][Math]::Round($leadIdx * 1000.0 / 44100.0)
			$lenMs = [int][Math]::Round($pcm.Length * 1000.0 / 44100.0)
			$loud = Measure-Loudness $outPath
			$used = (Format-Num ($range[0] / 44100.0)) + '-' + (Format-Num ($range[1] / 44100.0))
			$measuredNew[$row.Out] = ($row.Out, [string]$lenMs, (Format-Num $peakDb), [string]$leadMs, (Format-Db $loud.Lufs), (Format-Db $loud.Tp), $used) -join "`t"
			$model = 'ElevenLabs eleven_text_to_sound_v3'
			$detail = "used $used s; lead 3 ms; fade in 2 ms, out $fade ms; peak $target dBFS; cap $cap ms"
		}
		else {
			$xf = 3000
			if ($row.Kind -eq 'amb') { $xf = 1500 }
			if ($row.XfadeMs -ne '') { $xf = [int]$row.XfadeMs }
			$inF = -1
			$outF = -1
			if ($row.InS -ne '') { $inF = [int][Math]::Round([double]::Parse($row.InS, $inv) * 44100.0) }
			if ($row.OutS -ne '') { $outF = [int][Math]::Round([double]::Parse($row.OutS, $inv) * 44100.0) }
			$range = New-Object 'int[]' 2
			[BuildAudioTool]::KeptRange($x, $ch, $inF, $outF, $range)
			$used = (Format-Num ($range[0] / 44100.0)) + '-' + (Format-Num ($range[1] / 44100.0))
			if ($row.Kind -eq 'sting') {
				$fade = 300
				if ($row.FadeMs -ne '') { $fade = [int]$row.FadeMs }
				$seg = [BuildAudioTool]::Slice($x, $ch, $range[0], $range[1])
				$pre = [BuildAudioTool]::CapWithFade($seg, $ch, 15.0, $fade)
				$shape = "short, no loop; cap 15 s fade $fade ms"
			}
			else {
				$pre = [BuildAudioTool]::LoopSeam($x, $ch, $range[0], $range[1], [int]($xf * 44100 / 1000))
				if ($null -eq $pre) { throw 'kept region is not longer than twice the crossfade' }
				$shape = "loop point 0; xfade $xf ms"
			}
			$preWav = Join-Path $tmp 'pre.wav'
			[BuildAudioTool]::WriteF32($preWav, $pre, $ch)
			$m0 = Measure-Loudness $preWav
			if ($null -eq $m0.Lufs -or $m0.Lufs -eq '-inf') { throw 'could not measure source loudness' }
			$gainDb = $target - [double]::Parse($m0.Lufs, $inv)
			$note = ''
			if ($null -ne $m0.Tp -and $m0.Tp -ne '-inf') {
				$tp0 = [double]::Parse($m0.Tp, $inv)
				if ($tp0 + $gainDb -gt -1.0) { $gainDb = -1.0 - $tp0; $note = '; gain limited by -1 dBTP' }
			}
			[BuildAudioTool]::Gain($pre, $gainDb)
			$postWav = Join-Path $tmp 'post.wav'
			[BuildAudioTool]::WriteF32($postWav, $pre, $ch)
			if (Test-Path -LiteralPath $outPath) { Remove-Item -LiteralPath $outPath -Force }
			Invoke-Ffmpeg @('-fflags', '+bitexact', '-i', $postWav, '-map_metadata', '-1', '-fflags', '+bitexact', '-flags:a', '+bitexact', '-c:a', 'libvorbis', '-q:a', '6', '-ar', '44100', '-ac', '2', $outPath)
			$probe = Invoke-Native $ffprobeExe @('-v', 'error', '-show_entries', 'format=duration', '-of', 'default=nw=1:nk=1', $outPath)
			if ($probe.Code -ne 0) { throw ('ffprobe failed: ' + $probe.Err.Trim()) }
			$lenMs = [int][Math]::Round([double]::Parse($probe.Out.Trim(), $inv) * 1000.0)
			$loud = Measure-Loudness $outPath
			$back = Join-Path $tmp 'back.wav'
			if (Test-Path -LiteralPath $back) { Remove-Item -LiteralPath $back -Force }
			Invoke-Ffmpeg @('-i', $outPath, '-vn', '-ac', '2', '-ar', '44100', '-c:a', 'pcm_f32le', $back)
			$bch = 0
			$bx = [BuildAudioTool]::ReadF32($back, [ref]$bch)
			$peakDb = 20.0 * [Math]::Log10([BuildAudioTool]::PeakOf($bx))
			$measuredNew[$row.Out] = ($row.Out, [string]$lenMs, (Format-Num $peakDb), 'n/a', (Format-Db $loud.Lufs), (Format-Db $loud.Tp), $used) -join "`t"
			$model = 'Eleven Music'
			$detail = "used $used s; $shape; $target LUFS (gain $(Format-Num $gainDb) dB$note); Vorbis q6"
			if ($row.Kind -eq 'loop' -or $row.Kind -eq 'amb') {
				New-Item -ItemType Directory -Force $SeamDir | Out-Null
				$seamWav = Join-Path $tmp 'seam.wav'
				[BuildAudioTool]::WriteF32($seamWav, [BuildAudioTool]::Seam($pre, $ch, 4), $ch)
				$seamName = [IO.Path]::GetFileNameWithoutExtension($row.Out) + '-seam.mp3'
				Invoke-Ffmpeg @('-i', $seamWav, '-c:a', 'libmp3lame', '-q:a', '4', (Join-Path $SeamDir $seamName))
			}
		}
		Write-Import $row.Out $row.Kind
		$m = $measuredNew[$row.Out].Split("`t")
		$size = (Format-Num ([double]$m[1] / 1000.0)) + ' s'
		$rel = $row.Out.Substring('assets/'.Length)
		$manifestNew[$row.Out] = '| `' + $rel + '` |  | ' + $size + ' | generated | ' + $model + '; ' + $srcLeaf + ' ' + $srcDate + '; ' + $detail + ' | ' + $row.Axis + ' |  |'
		Write-Output ('OK   ' + $row.Out + ' ' + $m[1] + ' ms')
		$built++
	}
	catch {
		Write-Output ('FAIL ' + $row.Out + ' : ' + $_.Exception.Message)
		$failed++
	}
}

if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force }

# measured.txt: header + one fixed-format row per built file, in table order; -Only keeps the other rows (6195).
if ($built -gt 0 -or -not (Test-Path -LiteralPath $measuredPath)) {
	$old = Read-Keyed $measuredPath ''
	$lines = New-Object System.Collections.Generic.List[string]
	$lines.Add("out`tlen_ms`tpeak_dbfs`tlead_ms`tlufs`ttp_dbtp`tused_s")
	foreach ($row in $table) {
		if ($measuredNew.ContainsKey($row.Out)) { $lines.Add($measuredNew[$row.Out]) }
		elseif ($old.ContainsKey($row.Out)) { $lines.Add($old[$row.Out]) }
	}
	[IO.File]::WriteAllText($measuredPath, (($lines -join "`n") + "`n"), $ascii)
}

if ($ManifestOut -ne '' -and $built -gt 0) {
	$oldM = Read-Keyed $ManifestOut 'm'
	$lines = New-Object System.Collections.Generic.List[string]
	foreach ($row in $table) {
		if ($manifestNew.ContainsKey($row.Out)) { $lines.Add($manifestNew[$row.Out]) }
		elseif ($oldM.ContainsKey($row.Out)) { $lines.Add($oldM[$row.Out]) }
	}
	[IO.File]::WriteAllText($ManifestOut, (($lines -join "`n") + "`n"), $ascii)
}

if ($todo.Count -eq 0) { Write-Output 'nothing to build (no table row with state=in matches)' }
Write-Output "BUILT $built FAIL $failed"
if ($failed -gt 0) { exit 1 }
