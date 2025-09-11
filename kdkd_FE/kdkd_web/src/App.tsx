import { useEffect, useState } from "react";

type Meta = {
  buildNumber: number;
  versionName: string;
  versionCode: number;
  fileName: string;
  sha256: string;
  size: number;          // bytes
  url: string;           // versioned file
  latestUrl: string;     // stable symlink
  uploadedAt: string;    // ISO
};

export default function DownloadPage() {
  const [meta, setMeta] = useState<Meta | null>(null);

  useEffect(() => {
    fetch("/downloads/metadata.json", { cache: "no-store" })
      .then(r => r.ok ? r.json() : Promise.reject())
      .then(setMeta)
      .catch(() => setMeta(null));
  }, []);

  const fmtSize = (b: number) =>
    b > 1e6 ? (b/1e6).toFixed(1) + " MB" :
    b > 1e3 ? (b/1e3).toFixed(1) + " KB" :
    b + " B";

  const href = meta?.latestUrl ?? "/downloads/app-latest.apk";

  return (
    <main style={{maxWidth: 720, margin: "6rem auto", padding: "0 1rem", fontFamily: "system-ui, sans-serif"}}>
      <h1 style={{fontSize: "2rem", marginBottom: 8}}>키득키득kdkd 앱 다운로드</h1>

      <a href={href} download
         style={{display: "inline-block", padding: "12px 18px", borderRadius: 12, textDecoration: "none", border: "1px solid #ddd"}}>
        다운로드
      </a>

      {meta && (
        <section style={{marginTop: 24, fontSize: 14, color:"#333"}}>
          <div>버전: {meta.versionName} (code {meta.versionCode})</div>
          <div>빌드: #{meta.buildNumber}</div>
          <div>용량: {fmtSize(meta.size)}</div>
          <div>업로드: {new Date(meta.uploadedAt).toLocaleString()}</div>
          <div style={{wordBreak:"break-all"}}>SHA-256: {meta.sha256}</div>
          <div style={{marginTop:8}}>
            직접 링크: <a href={meta.url}>{meta.fileName}</a>
          </div>
        </section>
      )}
    </main>
  );
}