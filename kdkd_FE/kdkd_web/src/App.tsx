import Lottie from "lottie-react";
import { useEffect, useState } from "react";
import downloadAnimation from "./assets/Download and Open morphing animation.json";
import image1111 from "./assets/images/1111.png";
import image2222 from "./assets/images/2222.png";
import backgroundImage from "./assets/images/background.png";
type Meta = {
  buildNumber: number;
  versionName: string;
  versionCode: number;
  fileName: string;
  sha256: string;
  size: number;
  url: string;
  latestUrl: string;
  uploadedAt: string;
};

export default function DownloadPage() {
  const [meta, setMeta] = useState<Meta | null>(null);
  const [isMobile, setIsMobile] = useState(false);

  useEffect(() => {
    fetch("/downloads/metadata.json", { cache: "no-store" })
      .then((r) => (r.ok ? r.json() : Promise.reject()))
      .then(setMeta)
      .catch(() => setMeta(null));
  }, []);

  useEffect(() => {
    const checkMobile = () => {
      setIsMobile(window.innerWidth <= 768);
    };

    checkMobile();
    window.addEventListener("resize", checkMobile);

    return () => window.removeEventListener("resize", checkMobile);
  }, []);

  const fmtSize = (b: number) =>
    b > 1e6
      ? (b / 1e6).toFixed(1) + " MB"
      : b > 1e3
        ? (b / 1e3).toFixed(1) + " KB"
        : b + " B";

  const href =
    meta?.latestUrl ?? "https://j13e106.p.ssafy.io/downloads/app-latest.apk";

  const qrData =
    (typeof window !== "undefined" ? window.location.origin : "") + href;
  const qrImg =
    "https://api.qrserver.com/v1/create-qr-code/?size=160x160&data=" +
    encodeURIComponent(qrData);

  return (
    <>
      <div
        style={{
          backgroundImage: `url(${backgroundImage})`,
          backgroundSize: "cover",
          backgroundPosition: "top center",
          backgroundRepeat: "no-repeat",
          minHeight: "100vh",
          position: "relative",
        }}
      >
        <div
          style={{
            position: "absolute",
            top: 0,
            left: 0,
            right: 0,
            bottom: 0,
            backgroundColor: "rgba(0, 0, 0, 0.2)",
            zIndex: 1,
          }}
        ></div>
        <main
          style={{
            maxWidth: 1200,
            margin: "0 auto",
            padding: "6rem 1rem 0",
            position: "relative",
            zIndex: 2,
            display: "flex",
            flexDirection: "column",
            justifyContent: "center",
            minHeight: "100vh",
          }}
        >
          <h1
            style={{
              fontSize: isMobile ? "24px" : "4rem",
              textAlign: "center",
              letterSpacing: "-1px",
              fontWeight: "bold",
              color: "#FFD93D",
            }}
          >
            키득키득에 대해 알아봐요
          </h1>

          <h5
            style={{
              fontSize: isMobile ? "14px" : "2rem",
              textAlign: "center",
              letterSpacing: "-1px",
              fontWeight: "regular",
              color: "#FFD93D",
            }}
          >
            부모와 자녀가 함께 금융 습관을 만들 수 있는 금융앱
          </h5>
        </main>
      </div>

      {/* Content section with spacing and description */}
      <section
        style={{
          maxWidth: 1200,
          margin: "0 auto",
          padding: "500px 1rem 2rem",
          textAlign: "center",
          backgroundColor: "white",
        }}
      >
        <a
          href={href}
          download
          type="application/vnd.android.package-archive"
          style={{
            display: "inline-block",
            textDecoration: "none",
          }}
        >
          <Lottie
            animationData={downloadAnimation}
            loop={true}
            autoplay={true}
            style={{ width: 200, height: 200 }}
          />
        </a>
        <p>앱을 다운로드 해보세요!</p>

        <p
          style={{
            fontSize: isMobile ? "16px" : "24px",
            color: "#333",
            marginTop: "500px",
            lineHeight: 1.6,
            letterSpacing: "-1px",
          }}
        >
          키득키득 프로젝트는 부모와 자녀가 함께 <br />
          금융 습관을 만들 수 있는 금융앱 입니다.
        </p>

        {/* <div style={{ marginTop: 16, display: "flex", flexDirection: "column", alignItems: "center" }}>
        <div style={{ fontSize: 13, color: "#666", marginBottom: 8 }}>
          QR코드로 설치
        </div>
        <img alt="QR for APK download" width={120} height={120} src={qrImg} />
      </div> */}

        {meta && (
          <section style={{ marginTop: 24, fontSize: 14, color: "#333" }}>
            <div>
              버전: {meta.versionName} (code {meta.versionCode})
            </div>
            <div>빌드: #{meta.buildNumber}</div>
            <div>용량: {fmtSize(meta.size)}</div>
            <div>업로드: {new Date(meta.uploadedAt).toLocaleString()}</div>
            <div style={{ wordBreak: "break-all" }}>SHA-256: {meta.sha256}</div>
            <div style={{ marginTop: 8 }}>
              직접 링크: <a href={meta.url}>{meta.fileName}</a>
            </div>
          </section>
        )}
      </section>
      <main style={{ maxWidth: 1200, margin: "0 auto", padding: "0 1rem" }}>
        <div style={{ marginTop: "31rem" }}>
          <p
            style={{
              fontSize: "16px",
              color: "#007AFF",
              letterSpacing: "-1px",
              fontWeight: "extraLight",
            }}
          >
            Parent
          </p>
          <p
            style={{
              fontSize: "36px",
              color: "#007AFF",
              letterSpacing: "-1px",
              fontWeight: "bold",
              paddingBottom: "27px",
            }}
          >
            부모화면→
          </p>
          <div
            style={{
              display: "flex",
              flexDirection: isMobile ? "column" : "row",
              justifyContent: "space-between",
            }}
          >
            <div>
              <p
                style={{
                  fontSize: "38px",
                  color: "#454545",
                  letterSpacing: "-1px",
                  fontWeight: "bold",
                  paddingBottom: "42px",
                }}
              >
                용돈 계좌를 만들 수 있어요
              </p>
              <p
                style={{
                  fontSize: "28px",
                  color: "#454545",
                  letterSpacing: "-1px",
                  paddingBottom: "187px",
                }}
              >
                용돈 계좌를 만들 수 있어요 부모님은 자녀의 <br />
                용돈금액을 설정하면 매월 자동이체 돼요. <br />
                자녀의 용돈 잔액과 사용내역을 볼 수 있어요.
              </p>
              <img
                src={image1111}
                alt="1111"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                }}
              />
            </div>
            <div
              style={{
                display: "flex",
                flexDirection: "column",
                justifyContent: "space-between",
                height: "98rem",
              }}
            >
              <img
                src={image2222}
                alt="2222"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                }}
              />
              <div>
                <p
                  style={{
                    fontSize: "38px",
                    color: "#454545",
                    letterSpacing: "-1px",
                    fontWeight: "bold",
                    paddingBottom: "42px",
                  }}
                >
                  용돈 계좌를 만들 수 있어요
                </p>
                <p
                  style={{
                    fontSize: "28px",
                    color: "#454545",
                    letterSpacing: "-1px",
                    paddingBottom: "187px",
                  }}
                >
                  용돈 계좌를 만들 수 있어요 부모님은 자녀의 <br />
                  용돈금액을 설정하면 매월 자동이체 돼요. <br />
                  자녀의 용돈 잔액과 사용내역을 볼 수 있어요.
                </p>
              </div>
            </div>
          </div>
        </div>
      </main>
    </>
  );
}
