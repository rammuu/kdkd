import Lottie from "lottie-react";
import { useEffect, useRef, useState } from "react";
import "./App.css";
import downloadAnimation from "./assets/Download and Open morphing animation.json";
import financeAnimation from "./assets/Finance.json";
import image1111 from "./assets/images/1111.png";
import image2222 from "./assets/images/2222.png";
import image3333 from "./assets/images/3333.png";
import image4444 from "./assets/images/4444.png";
import image5555 from "./assets/images/5555.png";
import image6666 from "./assets/images/6666.png";
import image7777 from "./assets/images/7777.png";
import image8888 from "./assets/images/8888.png";
import backgroundImage from "./assets/images/background.png";
import phoneGridGif from "./assets/images/Phone Grid Showcase _ Diagonal (4).gif";
import phoneVerticalGif from "./assets/images/Phone Grid Showcase _ Vertical.gif";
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
  const downloadTextRef = useRef<HTMLParagraphElement>(null);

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


  useEffect(() => {
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add("show");
          }
        });
      },
      { threshold: 0.1 }
    );

    const elements = document.querySelectorAll(".fade-up");
    elements.forEach((el) => observer.observe(el));

    return () => {
      elements.forEach((el) => observer.unobserve(el));
    };
  }, []);


  const href =
    meta?.latestUrl ?? "https://j13e106.p.ssafy.io/downloads/app-latest.apk";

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
            style={{ width: 300, height: 300 }}
          />
        </a>
        <p
          ref={downloadTextRef}
          className="fade-up"
          style={{
            marginBottom: "650px",
            fontSize: isMobile ? "14px" : "16px",
            letterSpacing: "-0.5px",
          }}
        >
          앱을 다운로드 해보세요!
        </p>

        <div
          style={{
            maxWidth: 1200,
            margin: "0 auto",
            padding: "0 1rem",
            display: "flex",
            marginBottom: "5rem",
            flexDirection: "column",
            alignItems: "center",
          }}
        >
          <Lottie
            className="fade-up"
            animationData={financeAnimation}
            loop={true}
            autoplay={true}
            style={{ width: 400, height: 400 }}
          />
          <p
            className="fade-up"
            style={{
              fontSize: isMobile ? "16px" : "24px",
              color: "#333",
              lineHeight: 1.6,
              letterSpacing: "-1px",
              marginBottom: "650px",
            }}
          >
            키득키득 프로젝트는 부모와 자녀가 함께 <br />
            금융 습관을 만들 수 있는 금융앱 입니다.
          </p>
        </div>
      </section>
      <main style={{ maxWidth: 1200, margin: "0 auto", padding: "0 1rem" }}>
        <div>
          <div
            style={{
              display: "flex",
              justifyContent: "space-between",
              alignItems: "center",
              marginBottom: "5rem",
              flexDirection: isMobile ? "column" : "row",
              gap: isMobile ? "2rem" : "0",
            }}
          >
            <div
              style={{
                display: "flex",
                flexDirection: "column",
                flex: isMobile ? "none" : "1",
                height: isMobile ? "auto" : "295px",
                textAlign: isMobile ? "center" : "left",
              }}
            >
              <p
                className="fade-up"
                style={{
                  fontSize: isMobile ? "28px" : "36px",
                  color: "#007AFF",
                  letterSpacing: "-1px",
                  fontWeight: "bold",
                }}
              >
                태깅으로 간편한 송금
              </p>
              <p
                className="fade-up"
                style={{
                  letterSpacing: "-1px",
                  fontSize: isMobile ? "14px" : "24px",
                  color: "#454545",
                }}
              >
                직관적이고 빠른 가족 간 송금 <br />
                복잡한 계좌번호 입력 없이 태그만으로 즉시 전송
              </p>
            </div>
            <div style={{ position: "relative", width: 640, height: 360 }}>
              <img
                className="fade-up"
                src={phoneGridGif}
                alt="Phone Grid Showcase"
                style={{
                  // width: isMobile ? "90%" : "55%",
                  // height: "auto",
                  display: "block",
                  width: 640,
                  height: 360,
                }}
              />
              <div
                className="fade-up"
                style={{
                  position: "absolute",
                  bottom: "0",
                  right: "0",
                  width: "170px",
                  height: "40px",
                  backgroundColor: "#F5F8FF",
                }}
              />
            </div>
          </div>

          <div style={{ marginTop: "20rem" }}></div>

          <div
            style={{
              display: "flex",
              justifyContent: "space-between",
              alignItems: "center",
              marginBottom: "5rem",
              flexDirection: isMobile ? "column" : "row",
              gap: isMobile ? "2rem" : "0",
            }}
          >
            <div style={{ position: "relative", width: 640, height: 360 }}>
              <img
                className="fade-up"
                src={phoneVerticalGif}
                alt="Phone Vertical Showcase"
                style={{
                  display: "block",
                  width: 640,
                  height: 360,
                }}
              />
              <div
                className="fade-up"
                style={{
                  position: "absolute",
                  bottom: "0",
                  right: "0",
                  width: "170px",
                  height: "40px",
                  backgroundColor: "#F5F8FF",
                }}
              />
            </div>
            <div
              style={{
                display: "flex",
                flexDirection: "column",
                flex: isMobile ? "none" : "1",
                height: isMobile ? "auto" : "295px",
                textAlign: isMobile ? "center" : "right",
              }}
            >
              <p
                className="fade-up"
                style={{
                  fontSize: isMobile ? "28px" : "36px",
                  color: "#007AFF",
                  letterSpacing: "-1px",
                  fontWeight: "bold",
                }}
              >
                QR 결제
              </p>
              <p
                className="fade-up"
                style={{
                  letterSpacing: "-1px",
                  fontSize: isMobile ? "14px" : "24px",
                  color: "#454545",
                }}
              >
                청소년 전용 QR 코드 결제 시스템 <br />
                실시간 부모 알림 및 잔액 확인
                <br />
                안전하고 투명한 소비 관리
              </p>
            </div>
          </div>
        </div>
        <div style={{ marginTop: "31rem" }}>
          <p
            className="fade-up"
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
            className="fade-up"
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
          {/* 1 components */}
          <div
            style={{
              display: "flex",
              flexDirection: isMobile ? "column" : "row",
              justifyContent: "space-between",
              marginBottom: "650px",
            }}
          >
            <div>
              <p
                className="fade-up"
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
                className="fade-up"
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
                className="fade-up"
                src={image1111}
                alt="1111"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                  marginBottom: isMobile ? "6rem" : "0",
                }}
              />
            </div>
            <div
              style={{
                display: "flex",
                flexDirection: isMobile ? "column-reverse" : "column",
                justifyContent: "space-between",
                height: "98rem",
              }}
            >
              <img
                className="fade-up"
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
                  className="fade-up"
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
                  className="fade-up"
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
          <div
            style={{
              display: "flex",
              flexDirection: isMobile ? "column" : "row",
              justifyContent: "space-between",
              marginBottom: "650px",
            }}
          >
            <div>
              <p
                className="fade-up"
                style={{
                  fontSize: "38px",
                  color: "#454545",
                  letterSpacing: "-1px",
                  fontWeight: "bold",
                  paddingBottom: "42px",
                }}
              >
                미션등록
              </p>
              <p
                className="fade-up"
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
            <div
              style={{
                display: "flex",
                flexDirection: isMobile ? "column-reverse" : "column",
              }}
            >
              <img
                src={image3333}
                alt="3333"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                }}
              />
            </div>
          </div>
        </div>
      </main>
      {/* 자녀화면 */}
      <main style={{ maxWidth: 1200, margin: "0 auto", padding: "0 1rem" }}>
        <div style={{ marginTop: "31rem" }}>
          <p
            className="fade-up"
            style={{
              fontSize: "16px",
              color: "#007AFF",
              letterSpacing: "-1px",
              fontWeight: "extraLight",
            }}
          >
            Child
          </p>
          <p
            className="fade-up"
            style={{
              fontSize: "36px",
              color: "#007AFF",
              letterSpacing: "-1px",
              fontWeight: "bold",
              paddingBottom: "27px",
            }}
          >
            자녀화면→
          </p>
          {/* 1 components */}
          <div
            style={{
              display: "flex",
              flexDirection: isMobile ? "column" : "row",
              justifyContent: "space-between",
              marginBottom: "650px",
            }}
          >
            <div>
              <p
                className="fade-up"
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
                className="fade-up"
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
            <div
              style={{
                display: "flex",
                flexDirection: isMobile ? "column-reverse" : "column",
                justifyContent: "space-between",
              }}
            >
              <img
                className="fade-up"
                src={image7777}
                alt="7777"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                }}
              />
            </div>
          </div>

          {/* 2 components */}
          <div
            style={{
              display: "flex",
              flexDirection: isMobile ? "column" : "row",
              justifyContent: "space-between",
              marginBottom: "350px",
            }}
          >
            <div>
              <p
                className="fade-up"
                style={{
                  fontSize: "38px",
                  color: "#454545",
                  letterSpacing: "-1px",
                  fontWeight: "bold",
                  paddingBottom: "42px",
                }}
              >
                모으기 상자
              </p>
              <p
                className="fade-up"
                style={{
                  fontSize: "28px",
                  color: "#454545",
                  letterSpacing: "-1px",
                  paddingBottom: "187px",
                }}
              >
                한 계좌에서 여러 목표별 저축 계좌를 생성할 수 있어요. <br />
                용돈 수령 시 자동 분할 저축을 할 수 있어 <br />
                목적이 있는 체계적 저축 습관 형성할 수 있어요. :)
              </p>
              <img
                className="fade-up"
                src={image5555}
                alt="5555"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                  marginBottom: isMobile ? "6rem" : "0",
                  paddingBottom: isMobile ? "6rem" : "0",
                }}
              />
            </div>
            <div
              style={{
                display: "flex",
                flexDirection: isMobile ? "column-reverse" : "column",
                justifyContent: "space-between",
                height: "98rem",
                marginTop: isMobile ? "6rem" : "0",
              }}
            >
              <img
                className="fade-up"
                src={image4444}
                alt="4444"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                  width: "28rem",
                }}
              />
              <div>
                <p
                  className="fade-up"
                  style={{
                    fontSize: "38px",
                    color: "#454545",
                    letterSpacing: "-1px",
                    fontWeight: "bold",
                    paddingBottom: "42px",
                  }}
                >
                  모으기 상자 상세 화면
                </p>
                <p
                  className="fade-up"
                  style={{
                    fontSize: "28px",
                    color: "#454545",
                    letterSpacing: "-1px",
                    // paddingBottom: "187px",
                  }}
                >
                  목표별로 나눠서 저축할 수 있는 세이프박스 <br />
                  기능이에요. 용돈을 받을 때마다 자동으로 일정 <br />
                  금액이 각 목표 통장에 저축되고, 진행률을 <br />
                  확인하며 성취감을 느낄 수 있어요. 뉴발란스 <br />
                  운동화처럼 구체적인 목표를 설정하면 저축이 <br />더 재미있고
                  의미있게 느껴집니다.
                </p>
              </div>
            </div>
          </div>
          <div>
            <p
              className="fade-up"
              style={{
                fontSize: "38px",
                color: "#454545",
                letterSpacing: "-1px",
                fontWeight: "bold",
                paddingBottom: "5rem",
              }}
            >
              저축할 금액을 <br />
              미리 설정하는 기능이에요
            </p>
            <div
              style={{
                display: "flex",
                justifyContent: "center",
                marginBottom: "650px",
              }}
            >
              <img
                className="fade-up"
                src={image6666}
                alt="6666"
                style={{
                  filter:
                    "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.44))",
                  width: "28rem",
                }}
              />
            </div>
            <div
              style={{
                display: "flex",
                flexDirection: isMobile ? "column" : "row",
                justifyContent: "space-between",
                marginBottom: "650px",
              }}
            >
              <div>
                <p
                  className="fade-up"
                  style={{
                    fontSize: "38px",
                    color: "#454545",
                    letterSpacing: "-1px",
                    fontWeight: "bold",
                    paddingBottom: "42px",
                  }}
                >
                  미션기능
                </p>
                <p
                  className="fade-up"
                  style={{
                    fontSize: "28px",
                    color: "#454545",
                    letterSpacing: "-1px",
                    paddingBottom: "187px",
                  }}
                >
                  부모님이 등록한 미션을 완료하면 보상금을 받을 수 있는 <br />
                  기능이에요. 집안일이나 공부 등의 미션을 수행하면
                  <br />
                  추가 용돈을 벌 수 있어서 좋은 습관도 기르고 <br />
                  용돈도 늘릴 수 있습니다.
                </p>
              </div>
              <div
                style={{
                  display: "flex",
                  flexDirection: isMobile ? "column-reverse" : "column",
                }}
              >
                <img
                  className="fade-up"
                  src={image8888}
                  alt="8888"
                  style={{
                    filter:
                      "drop-shadow(-22px 23px 46.9px rgba(158, 158, 158, 0.22))",
                    width: "28rem",
                  }}
                />
              </div>
            </div>
          </div>
        </div>
      </main>
    </>
  );
}
