# 구름몽글 Starter · Windows 사용자 배포판

**[Windows 일반판 설치 파일 받기](https://raw.githubusercontent.com/codelily98/GureumMongle-user/main/setup.bat)** · [폐쇄망 통합판 설치](#폐쇄망-통합판-설치)

구름몽글 Starter로 **Spring Boot 기반 Maven 프로젝트**를 만들 수 있습니다. Eclipse 마법사나 명령줄에서 필요한 기능을 고르면 앱 소스, 설정, 테스트와 사용 안내가 함께 생성됩니다. 만들어진 프로젝트에서 업무에 맞게 코드를 수정하세요.

**File → New → Other… → Spring Boot → Spring Starter Project**에서 Spring 의존성을 고릅니다. Java 25 MVC에서는 **Finish**로 기본 기능을 생성하거나 **Next**로 업무 모듈을 추가합니다. Java 17·21과 WebFlux 전용 앱은 기존 Spring 전용 경로를 사용합니다.

[설치](#처음-설치하기) · [홈페이지 만들기](#홈페이지-만들고-수정하기) · [목적별 추천 조합](#목적별-추천-조합) · [DB와 로그](#db와-요청-로그-고르기) · [전체 모듈](#모듈별-기능과-자동-포함-관계) · [첫 API 실행](#첫-spring-boot-앱-만들기) · [로그인과 포털 실행](#로그인과-포털-실행하기) · [업데이트](#최신판으로-업데이트하기)

## 폐쇄망 통합판 설치

위 설치 파일로는 인터넷을 통해 일반판을 받습니다. 폐쇄망용 ZIP은 별도로 배포하며 JDK, Eclipse, Tomcat과 전용 Maven 저장소가 들어 있습니다.

| 파일 | Spring Starter Project 선택 항목 |
| --- | --- |
| `GureumMongle-offline-0.2.3-standard.zip` | 공개 **205종**. 압축 해제 후 `GureumMongle.exe`로 Eclipse 시작 |
| `GureumMongle-offline-0.2.2-standard.zip` | 공개 **205종**. JDK 25에서 Spring Boot 의존성과 구름몽글 기능을 한 마법사에서 선택 |
| `GureumMongle-offline-0.2.1-standard.zip` | 공개 **205종**. Boot 4.2.1에서 187종, 4.1.4에서 200종, 4.0.11에서 198종. 고위험 의존성 패치와 선택 항목별 잔여 위험 목록 포함 |
| `GureumMongle-offline-0.2.0-standard.zip` | 공개 **205종**. Boot 4.2.1에서 187종, 4.1.4에서 200종, 4.0.11에서 198종. 잔여 위험 검토 필요 |
| `GureumMongle-offline-0.2.0-secure.zip` | **189종**. Boot 4.2.1에서 175종, 4.1.4에서 184종, 4.0.11에서 182종. POM 포함 검사 |
| `GureumMongle-offline-0.1.37-review.zip` | 일반판과 같은 199종 |
| `GureumMongle-offline-0.1.38-transfer-review.zip` | Hazelcast, Spring Session for Hazelcast, Testcontainers, Milvus를 제외한 195종. Spring Boot 4.2.1에서 180종, 4.1.4에서 190종, 4.0.11에서 188종 |
| `GureumMongle-offline-0.1.39-airgap.zip` | 0.1.38에서 Cassandra 계열 5종과 Azure Cosmos DB를 추가로 제외한 **189종**. Spring Boot 4.2.1에서 175종, 4.1.4에서 184종, 4.0.11에서 182종 |
| `GureumMongle-offline-0.1.40-airgap.zip` | 0.1.39와 동일한 **189종**. 오프라인 Maven 저장소의 POM 파일에 대한 보안 검사 결과를 추가로 제공합니다. |
| `GureumMongle-offline-0.1.41-airgap.zip` | 0.1.40과 동일한 **189종**. DGS·Vaadin·REST Docs에서 과거 버전의 POM을 찾는 경고를 해소하기 위해 플러그인 설정을 조정하고 오프라인 Maven 경고 검사를 추가했습니다. |
| `GureumMongle-offline-0.1.42-airgap.zip` | **189종**. Eclipse m2e와 JVM의 경고 검사, REST Docs용 JRuby 10.1.3.1, 빌드 프로세스별 호환 옵션을 적용합니다. |
| `GureumMongle-offline-0.1.43-airgap.zip` | **189종**. 도메인 기능 40개를 함께 선택해 Eclipse의 Problems와 애플리케이션 경고까지 검사합니다. |
| `GureumMongle-offline-0.1.44-airgap.zip` | **189종**. 새 프로젝트에서 파일 요청 로그를 선택하면 JDK와 기존 Jackson으로 인덱스를 만듭니다. |

**0.2.3 Standard**는 짧고 쓰기 가능한 새 폴더에 압축을 푼 후 `GureumMongle.exe`를 실행합니다. 첫 실행에 동봉된 JDK, Eclipse, Tomcat, Maven 저장소를 준비합니다. 설치·빌드용 스크립트를 직접 실행할 필요가 없습니다. **Spring Starter Project**로 새 앱을 만든 다음 `pom.xml`을 수정하고 프로젝트 우클릭 → **Run As → Maven clean + build**를 실행하세요. 추가할 버전의 POM, JAR, 상위·전이 의존성과 플러그인이 설치 폴더의 `.tools\home\.m2\repository`에 있어야 합니다. 프로젝트에서 **Run As → Spring Boot App**으로 실행하세요. 반입 전 `security/standard-findings.md`의 미해결 항목을 검토하세요.

**0.2.2 Standard**는 공개 의존성 205종과 통합 Starter를 제공합니다. 설치 폴더의 `setup.bat`으로 JDK 25, Eclipse, Tomcat과 오프라인 Maven 저장소를 준비하세요. **Spring Starter Project**의 의존성 화면의 **Finish**와 Java 25에서 **Next**로 이동하는 기능 선택을 지원합니다. 개발용 Eclipse의 JVM과 m2e 호환 옵션은 IDE 프로세스에만 적용됩니다. 반입 전 `security/2026-12-25-standard-022.md`와 해당 ZIP의 검사 자료를 확인하세요. 아래 0.2.1의 검사 결과는 이전 판 기준입니다.

**0.2.1 Standard**는 공개 205종을 유지하면서 선택 의존성과 빌드 플러그인까지 Critical·High 패치 범위를 넓혔습니다. 설치 ZIP의 `security/standard-by-dependency.md`에서 사용할 항목과 공통 도구의 잔여 위험을 검토하세요. **Critical·High 0건이 필수인 환경에서는 이 판을 반입하지 마세요.** 이전 설치와 분리된 새 경로에 압축을 풀고 `setup.bat`을 실행하세요. 기존 프로젝트의 POM은 자동 변경되지 않습니다.

- Vaadin은 개발 모드를 유지하고 구버전 LZ4를 포함한 Copilot Java 부가 도구를 제외했습니다.
- JTE는 Java 템플릿을 지원합니다. Kotlin 컴파일러는 포함하지 않습니다.
- Azure Support는 Azure 자동 설정과 BOM을 제공합니다. 외부 Azure Container Apps 배포 플러그인은 제외했습니다. 클라우드 배포는 별도로 승인된 배포 환경에서 진행하세요.

**0.2.0은 반입 기준에 따라 한 판을 선택하세요.** Standard와 Secure의 설치 폴더, Eclipse 작업 공간과 Maven 저장소를 분리하세요. 기존 설치 위에 덮어쓰면 다른 판의 라이브러리가 섞일 수 있습니다. 두 판 모두 상용 Tanzu 8종은 포함하지 않습니다.

- **Standard**는 공개 205종 중 핵심·주요 26종을 중점 관리하고, 나머지는 Spring Initializr의 기본 의존성과 플러그인 구성을 따릅니다. 설치 전에 ZIP의 `security/standard-findings.md`와 별도 심사 자료의 경고 목록을 확인하세요. CVE 0건이 반입 조건이면 Standard를 사용하지 마세요.
- **Secure**는 0.1.44의 189종과 선별한 플러그인 설정을 유지합니다. 반입 전 `security/2026-12-25-editions.md`와 해당 ZIP의 검사 결과를 확인하세요. 두 판 모두 새 파일 요청 로그에는 JDK와 Jackson을 사용합니다.

0.1.38~0.1.44와 0.2.0 Secure는 Spring Modulith의 API·APT·Moments만 지원합니다. Vaadin의 Copilot Java 의존성을 제외했고 JTE는 Java 전용입니다. Eclipse의 Gradle 연동과 플러그인 개발용 PDE UI도 제외했습니다.

**반입 전** 해당 ZIP의 `OFFLINE.md`에서 설치 조건을 확인한 뒤 다음 문서에서 검사 범위와 결과를 확인하세요.

- **0.1.44**는 새 요청 로그 인덱스에 `lucene-core`와 Vector 경고 변환 설정을 사용하지 않습니다. 기존 Lucene 인덱스는 자동으로 읽거나 이전하지 않습니다. 이전 요청은 별도 환경에서 0.1.43 앱으로 조회하세요. `security/2026-12-25-airgap-index.md`에서 변경 사항과 검사 범위를 확인하세요.
- **0.1.43**은 새 JPA 프로젝트에 `spring.jpa.open-in-view=false`를 적용합니다. 화면과 응답에 필요한 데이터는 트랜잭션 안에서 조회하세요. Eclipse 실행 시 Git용 HOME이 비어 있으면 해당 프로세스에서 Windows 사용자 프로필을 사용합니다. `security/2026-12-25-airgap-warnings.md`에 세부 조치와 검사 범위가 있습니다.
- **0.1.42**는 `security/2026-12-25-airgap-jvm.md`에서 경고의 원인과 공식 호환 옵션 적용 범위를 확인하세요. 기존 프로젝트의 POM은 바꾸지 않습니다. 새 경로에 설치하고 프로젝트를 생성하세요.
- **0.1.41**은 `security/2026-12-25-airgap-maven.md`에서 검사 범위와 결과를 확인하세요. 오프라인 검증에서 Maven이 출력하는 모든 `[WARNING]`을 검사합니다. JVM이 표준 오류에 직접 출력하는 메시지는 별도로 구분합니다.
- **0.1.40**은 `security/2026-12-25-airgap-pom.md`에 POM을 포함한 검사 범위를 설명합니다. `security/pom-inventory.json`에 파일별 목록, `security/pom.cdx.json`에 검사한 구성 요소, `security/pom-report.json`에 POM 검사 결과가 있습니다.
- **0.1.39**는 `security/2026-12-25-airgap.md`와 `security/transfer-risks.json`을 확인하세요.

0.1.38 검토판에 남아 있는 Guava의 [CVE-2026-102554](https://github.com/advisories/GHSA-xxph-c9ww-hj94)는 해당 ZIP의 `security/transfer-risks.json`에 기록돼 있습니다. CVE 0건이 반입 조건이면 0.1.37과 0.1.38은 반입하지 마세요.

승인받은 ZIP의 SHA-256을 배포처가 제공한 값과 대조하고 전체를 새 폴더에 푸세요. 필요하면 [설치 전 점검](#설치-전후-진단하기)으로 누락 파일을 확인하세요. 해당 판의 안내에 따라 `GureumMongle.exe` 또는 `setup.bat`을 실행하세요. 이전 설치 폴더나 Maven 캐시를 재사용하지 마세요. 갱신할 때도 심사를 마친 ZIP을 별도 경로에 설치하세요.

<!-- starter-selection -->
## 설치 전후 진단하기

새 배포본의 두 진단 도구는 설치 파일과 프로젝트를 읽기만 합니다. 설치 폴더에서 PowerShell을 열고 필요한 명령을 실행하세요.

**설치 전**에는 JDK 없이 Windows PowerShell 5.1로 `.\scripts\diagnose-offline.ps1`을 실행할 수 있습니다. 기본 검사는 폴더 구조, 여유 공간, 파일 누락과 필수 파일의 SHA-256을 확인합니다. 대형 ZIP을 포함한 배포 목록 전체를 대조하려면 `-Full`을 추가하세요. 이전 배포본은 최신 스크립트에 `-Home`으로 압축을 푼 폴더를 지정합니다.

```powershell
.\scripts\diagnose-offline.ps1 -Home 'D:\GM-old' -Full
```

**설치 후**에는 `.\starter.cmd --diagnose`로 JDK, Maven Wrapper와 저장소를 확인합니다. 다음 옵션은 따로 또는 함께 사용할 수 있습니다.

| 옵션 | 확인하는 내용 |
| --- | --- |
| `--project "C:\work\demo"` | 앱의 POM, 직접 의존성·플러그인 캐시, 생성 기록과 로컬 변경 |
| `--verify-pack ".\GureumMongle-maven-repository.zip"` | Maven 저장소 팩과 설치 캐시 대조. ZIP 옆에 같은 이름 뒤에 `.sha256`을 붙인 파일도 필요합니다. |
| `--build-log "C:\work\build.log"` | 빌드 로그의 마지막 4 MiB에서 오류 원인 확인. UTF-8 또는 BOM이 있는 UTF-16을 사용하세요. |

자동화할 때는 설치 전 명령에 `-Json -Strict`, 설치 후 명령에 `--json --strict`를 붙이세요. JSON 출력과 엄격 모드는 각각 선택할 수 있습니다. 기본 종료 코드는 오류가 있으면 `1`, 그 외에는 `0`입니다. 엄격 모드에서는 경고만 있어도 `1`입니다. 전이 의존성까지 확인하려면 앱 폴더에서 `.\mvnw.cmd -o clean verify`를 실행하세요.

## 앱 배포와 인수인계

새로 만든 앱의 `pom.xml`이 있는 폴더에서 실행하세요. 선택한 JAR 또는 WAR를 Maven으로 다시 빌드하고 검증한 뒤 새 폴더나 ZIP에 담습니다.

```powershell
.\ops\New-AppRelease.ps1 -Destination .\releases\r1.zip -Offline
```

전달받는 쪽은 별도로 받은 ZIP의 SHA-256과 신뢰하는 검증 도구를 사용합니다.

```powershell
$hash = Read-Host '별도로 받은 ZIP의 SHA-256'
.\ops\Test-AppRelease.ps1 -Path .\releases\r1.zip -ExpectedSha256 $hash
```

인수인계 보고서 `HANDOVER.md`에 빌드 결과와 배포·복구 점검 항목이 있습니다. 실제 운영 서버에 자동으로 반영하지 않습니다. 기존 앱은 업데이트로 도구를 추가할 수 있습니다. 자세한 옵션과 홈페이지 전용 절차는 생성 앱의 `ops/APP-RELEASE.md`를 확인하세요.

교체 전에 `ops/Save-AppRelease.ps1`로 검증한 이전 배포본을 보관하고, 보관 폴더의 `release.json` 해시를 별도로 기록하세요. `ops/Compare-AppRelease.ps1`로 두 버전을 비교하고 `ops/Test-AppRollback.ps1`로 새 폴더에 복원해 파일별로 검증합니다. `-Report`로 Markdown이나 JSON 보고서를 남길 수 있습니다. 운영 서비스와 DB는 바뀌지 않습니다.

`ops/Test-AppDeployment.ps1`에 배포 전에는 `-Phase Before`, 배포 후에는 `-Phase After`와 `-BaseUrl`을 지정하세요. 두 단계 모두 현재·이전 배포본의 SHA-256과 롤백 준비 상태를 확인합니다. 배포 후에는 `monitoring`의 생존·준비 상태 또는 `-CheckPath`로 지정한 공개 경로의 HTTP 응답도 보고서에 기록합니다. 판정이 `PASS`일 때만 다음 작업으로 넘어가려면 `-Strict`를 사용하고 종료 코드가 0인지 확인하세요.

같은 운영 환경의 배포·롤백·점검 JSON과 운영 모니터링 화면에서 저장한 보고서를 `releases/reports` 폴더에 모으세요. 앱 폴더에서 `.\ops\Get-AppHistory.ps1 -Path .\releases\reports -Report .\releases\history.md`를 실행하면 배포 검사와 장애·복구 기록을 시간순으로 확인할 수 있습니다. 기간과 버전별 조회는 앱의 `ops/APP-RELEASE.md`를 참고하세요.

## Eclipse에서 오프라인 빌드하기

프로젝트를 우클릭해 **Run As → Maven clean + build**를 선택하면 Eclipse의 Maven이 `clean verify`를 오프라인으로 실행합니다. 별도 스크립트가 필요 없습니다. 정리만 하려면 **Maven clean**, 다른 목표를 지정하려면 **Maven build…**를 사용하세요.

`pom.xml`에 의존성을 추가해 저장한 뒤 **Maven → Update Project…**(Alt+F5)로 클래스 경로를 갱신할 수 있습니다. Starter 선택 목록과 관계없이 현재 설치 폴더의 `.tools\home\.m2\repository`를 사용합니다. 의존성의 해당 버전 JAR·POM, 상위 POM, 전이 의존성과 빌드 플러그인이 모두 있어야 합니다. 빠진 파일은 오프라인으로 내려받을 수 없으므로 저장소에 준비한 뒤 다시 빌드하세요.

## 목적별 추천 조합

아래에서 만들려는 앱과 가장 가까운 행을 고르세요. Eclipse에서는 [모듈 표](#모듈별-기능과-자동-포함-관계)에서 ID에 해당하는 항목을 체크합니다. PowerShell에서는 쉼표로 구분한 ID를 `--modules "board,login-ui"`처럼 한 쌍의 따옴표 안에 넣습니다. DB와 요청 로그 저장소는 별도 항목입니다. **자동**은 명령줄에서 해당 옵션을 생략하는 뜻입니다.

| 만들고 싶은 앱 | 모듈 ID | DB와 요청 로그 | 처음 확인할 기능 |
| --- | --- | --- | --- |
| [공개 홈페이지와 관리 화면](#홈페이지-만들고-수정하기) | `website` | 둘 다 자동 | 방문자는 회사소개·사업안내·공지사항 열람과 문의 접수, 관리자는 `/admin/website.html`에서 페이지·공지·문의 관리 |
| 홈페이지에 메일 발송 코드 추가 | `website,mail` | 둘 다 자동 | `SmtpTransportTest`에서 실제 발송 없이 메일 제목과 본문 확인 |
| DB 없이 SMTP 메일 발송 | `mail` | 둘 다 자동 | `SmtpTransport.sendText`로 수신자 한 명에게 보낼 메일 작성 |
| 기본 프로젝트 | 선택 안 함 | 둘 다 자동 | Spring MVC와 공통 응답·예외 처리, Spring Security, Log4j2, 테스트 |
| 인사 API | 선택 안 함 | 둘 다 자동 | `GET /api/hello`와 입력값 검증 |
| [API 명세 생성과 변경 검사](#api-명세-만들고-변경-검사하기) | `api-docs` | 둘 다 자동 | OpenAPI 문서와 HTTP 요청 예제 생성, GET 응답과 기준 명세 확인 |
| [운영 상태 점검과 보고서 저장](#운영-상태-점검하기) | `monitoring,login-ui` | 둘 다 자동 | 앱 준비 상태 점검, 관리자 로그인 후 `/admin/monitoring.html`에서 오류와 지연 확인 |
| PostgreSQL을 쓰는 JSON API | 선택 안 함 | `--db postgresql` | 공통 응답·예외 처리와 MyBatis 매퍼 |
| 자체 프런트엔드가 있는 회원 서비스 | `security` | `--db h2` | DB 회원·세션 인증 API. 로그인 화면은 직접 구현 |
| 로그인과 회원·역할 관리 | `admin-ui,login-ui` | 둘 다 자동 | `/login.html`에서 로그인 후 `/admin/index.html` |
| 역할별 메뉴가 있는 관리자 앱 | `menu,login-ui` | 둘 다 자동 | 메뉴 등록과 역할별 노출·접근 설정 |
| 테이블에서 업무 화면 만들기 | `crud` | 둘 다 자동 | 생성 앱 README의 고객 관리 실습으로 화면과 테스트 생성 |
| 신청 양식과 단계별 승인 절차 만들기 | `workflow` | 둘 다 자동 | `/workflow.html`에서 양식을 설계하고 게시한 뒤 다른 계정으로 신청 |
| DB 버전과 배포 SQL 관리 | `db-migration` | 둘 다 자동 | `.\ops\Invoke-Database.ps1 plan`으로 미적용 파일 확인 |
| 다국어 관리자 앱 | `i18n,login-ui` | 둘 다 자동 | 브라우저별 언어 선택, `/i18n.html`에서 번역 사전 관리 |
| 조직도와 부서 자료실 | `organization,login-ui` | 둘 다 자동 | `/organization.html`에서 소속 발령과 부서 자료 공유 |
| 첨부파일이 있는 사내 공지 게시판 | `board,login-ui` | 둘 다 자동 | 공지 등록, 첨부, 게시글·댓글 관리 |
| 부서별 전자결재 | `approval,login-ui` | 둘 다 자동 | 조직·조회 범위 설정, 결재선 지정과 상신 |
| 결재 후속 업무까지 추적하는 팀 포털 | `task,login-ui` | 둘 다 자동 | 업무 배정과 칸반, 결재 문서 연결 |
| 팀 일정과 업무 위젯을 함께 쓰는 포털 | `task,calendar,dashboard,login-ui` | 둘 다 자동 | 할 일과 마감 일정을 확인하고 위젯 배치 변경 |
| 게시글과 댓글에 알림이 있는 게시판 | `board,notification,login-ui` | 둘 다 자동 | 게시글과 공지, 받은 알림 확인 |
| 계정별 시작 화면과 메뉴 즐겨찾기 | `preference,login-ui` | 둘 다 자동 | `/preferences.html`에서 시작 메뉴 지정과 최근 메뉴 관리 |
| 여러 서버의 요청 로그를 한곳에서 조회 | `login-ui` | `--db postgresql --log-store db` | 관리자로 `/admin/logs.html`에서 요청 검색 |
| 다국어 도움말 센터 | `help,login-ui` | 둘 다 자동 | `/help.html`에서 검색하고 `/help-admin.html`에서 발행 |
| 도움말 원문 즐겨찾기와 통합검색 | `help,preference,search,login-ui` | 둘 다 자동 | 통합검색이 허용한 발행본의 별표로 즐겨찾기 추가 |

### 생성한 앱에서 기능을 배우고 바꾸기

Eclipse의 **Package Explorer**에서 앱의 `pom.xml` 옆에 있는 `README.md`를 더블클릭합니다. 하단의 **Markdown Source** 탭에서 원문을 편집하고 **Preview** 탭에서 저장 전 변경 사항까지 확인할 수 있습니다. **Ctrl+S**로 저장하세요. 두 탭이 보이지 않으면 문서를 닫고 파일을 우클릭해 **Open With → GureumMongle Markdown Editor**를 선택하세요.

**Preview**에서 **실행 방법**을 눌러 기본 동작을 확인합니다. **기능별 실습** 표에는 직접 선택한 기능과 자동 포함된 기능, 함께 적용된 연동이 구분되어 있습니다. 기능 이름을 눌러 해당 실습으로 이동하거나 **Markdown Source**에서 **Ctrl+F**로 검색하세요. 표의 파일 경로는 앱에 생성된 소스와 테스트를 가리킵니다.

| 해 볼 일 | 어느 실습에서 확인하나요? |
| --- | --- |
| 인사 API가 6자까지 받고 7자부터 거절하게 만들기 | `web`의 입력 길이 제한과 HTTP 테스트 |
| 홈페이지에 길 안내를 추가하고 공개 범위 확인하기 | `website`의 홈페이지 관리와 공개 페이지 |
| 관리자로만 읽을 수 있는 FAQ 발행하기 | `help`의 도움말 관리와 일반 회원 조회 |

관리자에서 바꿀 수 있는 항목은 실습용 데이터로 먼저 확인하세요. 코드를 고칠 때는 앱의 `src`를 수정하고 **수정하고 검증하기**의 개별 테스트와 전체 검사를 차례대로 실행합니다. 설치본을 업데이트해도 기존 앱은 그대로입니다. 필요한 기능은 [기존 앱에 모듈 추가하기](#기존-앱에-모듈-추가하기)를 따라 반영하세요.

### 홈페이지 만들고 수정하기

일반 기업과 제조업체·병원·교육기관·공공기관이 모두 `website` 하나를 사용합니다. **고객사마다 별도 프로젝트와 DB**를 사용하세요. 처음에는 일반 기업으로 열립니다.

설치 폴더에서 PowerShell을 열고 아래 명령을 차례로 실행하세요. `website`를 선택하면 로그인 화면과 회원 관리가 포함되고, 홈페이지 내용과 계정은 H2 데이터베이스 파일에 저장됩니다.

```powershell
.\starter.cmd --name company-site --package kr.example.company --modules website --output "C:\work"
.\build.cmd -f "C:\work\company-site\pom.xml" verify
```

Eclipse에서 만들려면 **Spring Boot → Spring Starter Project**를 열고 **Java 25**를 선택하세요. 이름에 `company-site`, 패키지에 `kr.example.company`를 입력하고 **Use default location**을 해제한 뒤 **Location**에 `C:\work\company-site`를 넣습니다. **Next**로 의존성 화면을 열고 선택을 비운 뒤 다시 **Next**를 눌러 **홈페이지 및 콘텐츠 관리**만 선택하세요. **Finish**로 생성했다면 위의 두 번째 명령부터 실행합니다.

**BUILD SUCCESS**를 확인한 뒤 같은 창에서 다음 명령을 실행합니다. 첫 실행 때 등록할 `admin` 계정의 비밀번호는 8자 이상, UTF-8 기준 72바이트 이하로 입력하세요. 이미 등록된 계정의 비밀번호는 이 명령으로 바뀌지 않습니다.

```powershell
$env:GM_ADMIN_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host '최초 관리자 비밀번호' -AsSecureString)).Password
try {
    .\build.cmd -f "C:\work\company-site\pom.xml" spring-boot:run
} finally {
    Remove-Item Env:GM_ADMIN_PASSWORD -ErrorAction SilentlyContinue
}
```

1. 시크릿 창에서 [홈페이지](http://127.0.0.1:8080/)를 열고 [회사소개](http://127.0.0.1:8080/website/about), [사업안내](http://127.0.0.1:8080/website/services)를 확인합니다. 이 창은 방문자용으로 열어 두세요.
2. 일반 창의 [로그인 화면](http://127.0.0.1:8080/login.html)에서 `admin`으로 로그인합니다. 왼쪽 **시스템 관리 → [홈페이지 관리](http://127.0.0.1:8080/admin/website.html) → 기본 정보·페이지**를 엽니다. 사이트명을 `나무건축`으로 바꾸고 **회사소개**와 **사업안내**를 눌러 요약과 본문을 고칩니다. **브랜드·배너**에서 로고와 대표 사진을 올리고 강조색을 바꿉니다. **미리보기 → 모바일**로 확인한 뒤 **저장 후 공개**를 누르고 방문자 창에서 새로고침합니다.
3. 관리자의 **공지사항 → 공지 작성**에서 제목 `토요일 설계 상담 예약 안내`와 본문을 입력하고 **공개**를 켠 뒤 **공지 저장**을 누릅니다. 방문자 창의 첫 화면과 [공지사항 목록](http://127.0.0.1:8080/company/notices)에서 공지를 열어 보세요. 공개를 끄고 다시 저장하면 기존 글 주소도 404를 반환합니다.
4. 방문자 창의 [문의하기](http://127.0.0.1:8080/company/contact)에서 실습용 이름·이메일·제목·내용을 입력하고 동의 후 **문의 보내기**를 누릅니다. 관리자의 **문의함**에서 해당 제목을 눌러 **처리 중**으로 바꾸고 내부 메모를 저장하세요. 답장은 이메일 링크로 직접 보냅니다. 상태 변경 시 메일이 자동 발송되지는 않습니다.
5. 실습용 문의를 삭제하고 홈페이지의 메뉴 순서와 레이아웃도 바꿔 보세요. 작업을 마치면 PowerShell에서 **Ctrl+C**로 서버를 중지합니다. 로그인한 직원만 쓰는 사내 게시판은 `board`를 추가로 선택하세요. 사내 공지는 홈페이지에 공개되지 않습니다.

고객사 담당자에게는 **회원 및 권한 관리 → 회원 추가**에서 `WEBSITE_EDITOR` 역할만 부여하세요. 로그인하면 홈페이지 관리로 이동하며 회원 관리 권한은 주어지지 않습니다.

**이전 버전 → 불러오기**로 최근 10개 구성 중 하나를 확인할 수 있습니다. **저장 후 공개**를 눌러야 복원됩니다. 공지와 문의는 그대로 유지됩니다. 관리자에서 3단계 메뉴, 몽글 에디터 본문, 검색 제목과 설명, 예약 배너·팝업도 수정할 수 있습니다. 화면 구조는 `src/main/resources/templates/website/`의 `home.html`(첫 화면)과 `page.html`(상세 화면)에서 수정합니다. 파일을 바꾼 뒤 위의 `verify`와 `spring-boot:run`을 다시 실행하세요. 자세한 수정 방법은 `C:\work\company-site\README.md` 상단의 **홈페이지 및 콘텐츠 관리**에서 확인하세요.

#### 업종별 홈페이지 만들기

새 프로젝트의 **홈페이지 관리 → 기본 정보·페이지 → 업종**에서 업종을 고르고 **업종별 예제 불러오기**를 누르세요. 편집 중인 사이트 정보·디자인·메뉴와 페이지가 통째로 바뀝니다. **미리보기**를 확인하고 **저장 후 공개**해야 적용됩니다. 예제 불러오기와 이전 버전 복원은 공지·문의·접수 내역을 유지합니다.

| 업종 | 방문자 확인 | 담당자 작업 |
| --- | --- | --- |
| 제조업체 | 제품 규격, 카탈로그 다운로드, 견적 문의 | 제품별 접수 설정, PDF 첨부, 견적 처리 |
| 병원 | 의료진과 진료안내, 날짜와 시간 선택 | 의료진별 일시 추가, 예약 확정·취소 |
| 교육기관 | 과정 소개, 수강 신청, 자료실 | 정원 설정, 수강생 확인, 수업 자료 교체 |
| 공공기관 | 3단계 메뉴, 알림마당 제목 검색 | 시설 안내 수정, 공지 발행·비공개 |

생성한 프로젝트의 `README.md`에서 **업종별 예제로 시작하기**를 찾으세요. 네 프로젝트를 따로 만드는 명령, 실습용 PDF 만들기, 신청·마감·취소 확인, 개발자가 기본 정원과 배경색을 바꾸는 방법이 있습니다. 담당자는 **접수 관리**에서 신청을 처리하고, **문의함**에서 일반 문의에 답합니다. 안내 메일은 담당자가 직접 보냅니다.

#### 홈페이지 납품과 운영 실습

Windows와 PostgreSQL로 배포하려면 아래 명령으로 전용 앱을 만듭니다. 이미 같은 이름이 있다면 다른 출력 폴더를 지정하세요. H2 실습용 DB는 그대로 유지됩니다.

```powershell
.\starter.cmd --name marun-site --package kr.example.marun --modules website,audit --db postgresql --output 'C:\work\source'
```

1. 생성한 앱의 `README.md`에서 **홈페이지 운영과 인계**를 엽니다. `ops/DEPLOY.md`에 따라 테스트를 통과한 JAR로 배포 폴더를 만드세요. 개발·검증·운영 DB는 서로 분리합니다.
2. 서버의 별도 비공개 폴더에 접속 설정과 인증서를 둡니다. 새 DB를 처음 한 번만 준비합니다. HTTPS 실행 후 공개 화면과 비로그인 관리자 API 차단, 재시작 후 저장 내용을 확인하세요.
3. `ops/BACKUP.md`를 보고 별도 빈 DB에 복구합니다. `OPERATOR.md`의 인계 항목을 채우고 홈페이지 담당자 전용 계정으로 공지·접수를 처리합니다.
4. 설치본을 업데이트할 때는 `ops/PROJECT.json`의 선택 사항과 `ops/UPDATE.md`의 비교 명령을 사용하세요. 기존 프로젝트와 DB를 유지한 상태로 변경분을 검토할 수 있습니다.

생성한 홈페이지에 제품·지점·시공 실적 목록을 추가할 때는 앱 폴더의 `FEATURES.md`를 따르세요. `ops/New-Feature.ps1`로 필요한 기능을 생성하고 입력 항목과 검증 규칙을 변경할 수 있습니다. 고객사 담당자는 **홈페이지 관리 → 기능 관리**에서 등록·수정·공개·검색·엑셀 다운로드를 처리합니다.

앱의 `CMS.md`를 따라 첫 화면과 본문에 글·사진·FAQ·PDF·바로가기·사진 모음을 배치하고, 보관함을 활용해 공유 초안을 저장하거나 한국 시간으로 발행을 예약하세요.

### Starter가 만드는 프로젝트

- **기본 구성** — Spring Boot Maven 프로젝트입니다. `pom.xml`, Maven Wrapper, `Application.java`, 설정 파일, 기동 테스트와 사용 안내를 생성합니다. 앱 폴더에서 `.\mvnw.cmd spring-boot:run`으로 시작할 수 있습니다.
- **IDE에서 바로 실행** — 일반 Eclipse와 STS에서는 **Existing Maven Projects**로 가져오고 IntelliJ IDEA에서는 앱 폴더를 엽니다. 일반 Eclipse에서는 `ops` 폴더의 공유 실행 설정을 사용할 수 있습니다.
- **Eclipse Servers** — 구름몽글 Eclipse의 **Add and Remove…**로 웹 앱을 관리하고 **Start / Debug**로 실행합니다. 기존 Spring MVC와 Java EE 웹 앱용으로 설치 시 Apache Tomcat 9, 10.1, 11을 별도로 내려받습니다.
- **WAS 선택** — 자동이면 웹 앱에 내장 Tomcat을 구성합니다. JEUS를 쓰려면 **Java 25**와 **Packaging → War**를 고르고 구름몽글 기능 화면에서 **WAS → JEUS**를 선택합니다. 명령줄에서는 `--spring --java 25 --packaging war --was jeus`로 지정합니다. Java 21 대상 WAR를 빌드하고 개발 중에는 내장 Tomcat으로 실행합니다. 배포에는 Servlet 6.1을 지원하는 JEUS 11과 공급사의 최신 보안 패치가 필요합니다.
- **선택 기능** — Eclipse 마법사와 `starter.cmd`는 같은 생성기를 사용합니다. 선택한 기능의 소스, 화면, SQL과 테스트가 앱에 들어갑니다. Spring 의존성과 모듈이 함께 요구하는 의존성은 `pom.xml`에 한 번만 선언합니다.
- **공통 라이브러리** — MyBatis를 쓰는 앱에는 설치 버전의 `gureummongle-spring-boot-starter` 의존성도 추가됩니다. 생성한 앱은 설치 폴더 밖에서 수정하세요.

### 마법사와 명령줄에서 같은 앱 만들기

아래 두 방법은 같은 사내 게시판 앱을 만듭니다. **Eclipse와 PowerShell 중 한 가지**를 사용하세요. 같은 이름의 폴더가 있으면 생성이 중단됩니다.

1. Eclipse에서 **File → New → Other… → Spring Boot → Spring Starter Project**를 열고 **Java 25**를 선택합니다.
2. **Name**에 `team-board`, **Package name**에 `kr.example.board`를 입력합니다. **Use default location**을 해제하고 **Location**에 `C:\work\team-board`처럼 폴더 이름까지 입력하세요. 프로젝트 이름은 영문으로 시작하고 영문·숫자·하이픈·밑줄을 씁니다. 패키지는 각 부분을 영문 소문자로 시작하고 Java 예약어를 피하세요.
3. **Next**에서 **Spring Web**과 **H2 Database**를 선택하고 다시 **Next**를 누릅니다.
4. **구름몽글 기본 기능과 업무 모듈**에서 **공통 게시판 및 공지사항 관리**와 **로그인 화면**을 체크합니다. WAS·DB·요청 로그는 **자동**으로 두고 **Finish**를 누르면 `C:\work\team-board`를 만들고 Eclipse에 가져옵니다.

Java 25 MVC 앱은 **Back**으로 의존성 화면에 돌아가 **Finish**를 눌러도 기본 기능을 포함합니다. 다음 화면의 업무 모듈 선택은 적용하지 않습니다.

PowerShell에서는 **설치 폴더**에서 아래 명령을 실행하세요. `--output`은 프로젝트가 생길 상위 폴더입니다. 사용자용 설치 폴더 밖으로 지정하세요.

```powershell
.\starter.cmd --spring --name team-board --package kr.example.board --java 25 --dependencies web,h2 --modules board,login-ui --output "C:\work"
.\build.cmd -f "C:\work\team-board\pom.xml" verify
```

`.\starter.cmd --spring --list`는 Spring 의존성 ID를, `.\starter.cmd --list`는 구름몽글 모듈 ID를 표시합니다. `--spring` 명령에 `--plan`을 덧붙이면 파일을 만들기 전에 선택한 의존성과 자동 포함 모듈, WAS, DB, 요청 로그 저장소를 확인할 수 있습니다. `.\starter.cmd`만 실행하면 이름, 패키지, 상위 폴더와 구름몽글 기능을 차례로 묻습니다.

빌드에서 **BUILD SUCCESS**가 보이면 [로그인과 포털 실행하기](#로그인과-포털-실행하기)의 안내에 따라 관리자 계정을 준비하고 `team-board`를 실행하세요.

### 기존 앱에 모듈 추가하기

앞에서 만든 `company-site`에 SMTP 메일 발송을 추가해 봅니다. 설치 폴더에서 PowerShell을 열고 개발 프로젝트를 지정하세요. 구름몽글 기능을 포함한 프로젝트에는 `ops/PROJECT.json`에 생성 옵션이, `ops/BASELINE.sha256`에 생성 파일별 기준값이 들어 있습니다. 두 파일 모두 소스와 함께 보관하세요. `--add`와 `--upgrade`는 함께 선택했던 Spring Boot 버전, 의존성, Maven 좌표와 패키징을 유지합니다.

```powershell
$app = 'C:\work\company-site'
.\starter.cmd --project "$app" --add mail --dry-run
```

미리보기는 프로젝트를 변경하지 않습니다. **`--add`는 현재 설치본의 업데이트도 함께 반영합니다.** 추가할 파일과 변경·제거할 파일, 자동 포함 모듈을 확인하세요. 기존 소스와 충돌이 있으면 적용이 중단됩니다. 이전 설치본으로 만든 앱에 기준값이 없거나 충돌한 파일을 비교해야 한다면 설치 폴더의 `starter\README.md`에서 기존 앱을 업데이트하는 방법을 먼저 확인하세요.

변경을 적용하려면 실행 중인 앱을 종료하고 아래 명령을 한 줄씩 실행하세요. 첫 명령이 성공한 뒤 두 번째 명령으로 테스트합니다.

```powershell
.\starter.cmd --project "$app" --add mail
.\build.cmd -f "$app\pom.xml" verify
```

변경 전 파일은 프로젝트 옆에 백업되며 경로가 출력됩니다. 테스트에서 `SmtpTransportTest`가 통과하는지 확인하세요. 메일은 기본적으로 꺼져 있습니다. 생성된 앱의 `README.md`에서 **SMTP 메일 발송**을 찾아 설정과 호출 예시를 확인하세요.

모듈 추가 없이 설치본과의 차이만 확인할 때는 `.\starter.cmd --project "$app" --status`를 사용하세요. 검토한 변경을 적용하려면 `--status`를 `--upgrade`로 바꿉니다. SQL 변경이 있으면 운영에 적용하기 전에 별도의 테스트 DB로 검증하세요.

### 선택 범위를 정하는 법

새 프로젝트에서는 사용할 업무 모듈을 직접 고르세요. **자동 포함** 열에는 각 모듈이 직접 요구하는 기능을 표시합니다. 예를 들어 `notification`은 공통코드·첨부파일·편집기를 추가합니다. 게시글이나 댓글에 대한 알림이 필요하면 `board,notification`을 선택합니다. 공통으로 필요한 회원·메뉴 관리는 한 번만 생성됩니다.

`website`, `crud`, `workflow`에는 로그인 화면이 포함됩니다. 다른 예제에서 구름몽글 로그인 화면을 사용하려면 아래 조합에 `login-ui`를 추가하세요.

| 원하는 연동 | 함께 고를 모듈 |
| --- | --- |
| 부서별 게시판과 일정, 대시보드에서 알림 확인 | `organization,board,calendar,dashboard`. 역할별 조회 범위도 설정하려면 `organization` 대신 `data-scope`를 고릅니다. |
| 결재 기한과 승인된 휴가를 캘린더에 표시 | `approval,calendar`. 결재 후속 업무와 마감 일정까지 관리하려면 `task,calendar`를 고릅니다. |
| 신청 절차에 전자결재와 업무 배정 연결 | `workflow,task`. `task`가 `approval`과 `notification`을 함께 가져옵니다. 결재까지만 필요하면 `workflow,approval`, 내부 단계에 알림만 추가하려면 `workflow,notification`을 고릅니다. |
| 업무·배치·리포트를 통합검색하고 위젯 표시 | `report,search,dashboard`. `report`가 `scheduler`, `task`, `board`를 포함합니다. |
| 계정별 표시 언어와 업무별 기본값 | `i18n,preference`로 언어를 저장합니다. 업무별 기본값은 해당 업무와 `system-config`를 추가합니다. 예를 들어 검색 정렬은 `preference,search,system-config`입니다. |
| 도움말 센터에서 문서 즐겨찾기와 최근 발행 위젯 사용 | `help,preference,search,dashboard`. 문서 즐겨찾기는 통합검색 권한과 검색 대상 설정을 따릅니다. |
| 관리자 포털에서 운영 상태 확인 | `monitoring,admin-ui,login-ui`. 화면별 도움말도 필요하면 `help`를 추가합니다. |
| 문서 메일 발송과 리포트 정기 발송 | `document,messaging,report`. 문서만 작성·출력한다면 `document`로 충분합니다. |
| 외부 API 연계와 관리 화면에서의 정책 변경 | `integration,system-config`. 예약 실행에는 자동으로 포함되는 `scheduler`를 사용합니다. |

**전체 업무 기능을 시험할 때** 아래 명령은 39개 선택 모듈과 파일 방식 요청 로그를 포함합니다. 파일 저장소와 외부 발송 등을 실제로 사용하기 전에는 [별도 설정](#선택-후-별도-준비가-필요한-기능)을 확인하세요.

```powershell
.\starter.cmd --name full-portal --package kr.example.full --modules "api-docs,calendar,crud,dashboard,document,file-s3,help,integration,messaging,monitoring,preference,report,search,system-config,utils,website,workflow" --log-store file --output "C:\work"
```

기존 앱에 `--add` 또는 `--upgrade`를 적용하면 이전에 자동 포함되었던 모듈이 선택 기능으로 바뀌어도 유지됩니다. [기존 앱에 모듈 추가하기](#기존-앱에-모듈-추가하기)에서 먼저 변경 목록을 확인하세요.

## DB와 요청 로그 고르기

| 데이터베이스 | 선택 기준 | 생성 결과와 준비 사항 |
| --- | --- | --- |
| 자동 | 구름몽글 MyBatis가 필요할 때 | Spring 의존성에서 고른 외부 드라이버 사용, 없으면 H2 |
| H2 · `--db h2` | 별도 DB 서버 없이 로컬 실습 | 회원 관리나 대용량 엑셀 작업이 있으면 `./data/`에 저장. 그 외에는 종료 시 사라지는 메모리 DB |
| Oracle · `--db oracle` | 기존 Oracle 환경 | 기본 접속 대상 `localhost:1521/FREEPDB1` |
| MySQL · `--db mysql` | 기존 MySQL 환경 | 기본 접속 대상 `localhost:3306/framework` |
| PostgreSQL · `--db postgresql` | 기존 PostgreSQL 환경 | 기본 접속 대상 `localhost:5432/framework` |

자동 선택은 Oracle·MySQL·PostgreSQL 중 한 가지를 고른 경우 H2를 함께 선택했어도 외부 DB를 사용합니다. 외부 드라이버를 두 개 이상 골랐다면 그중 하나를 **데이터베이스** 또는 `--db`에서 지정하세요.

DB를 직접 지정하면 `mybatis`와 해당 JDBC 드라이버가 들어갑니다. 예를 들어 `login-ui`만 고르면 실행할 때마다 메모리에 계정을 만듭니다. 여기에 `--db h2`를 추가하면 계정과 역할을 파일 DB에 보관합니다. `grid`와 MyBatis를 함께 쓰면 대용량 엑셀 작업을 DB에 접수해 비동기로 처리할 수 있습니다.

외부 DB는 서버와 빈 DB 또는 스키마를 먼저 준비하고, 실행 환경에 `DB_USERNAME`과 `DB_PASSWORD`를 지정하세요. 기본 주소가 다르면 `DB_URL`에 JDBC URL을 넣습니다. `verify`는 H2로 테스트하므로 실제 DB 연결은 앱을 실행해 확인하세요.

| 필요한 기록 | 선택 방법 | 어디서 확인하나요? |
| --- | --- | --- |
| 앱 실행과 오류 로그 | 기본 제공 | Log4j2 콘솔·파일, Trace ID와 MyBatis 개발 환경 SQL 진단 |
| 누가 로그인하고 메뉴를 사용했는지 | `audit` | 회원 DB에 남긴 활동 이력과 통계, `/admin/audit.html` |
| 한 서버에서 요청별 소요 시간과 오류 추적 | 파일 · `--log-store file` | 서버별 파일 인덱스, `/admin/logs.html` |
| 여러 서버의 요청을 같은 DB에서 조회 | DB · `--log-store db` | 업무 DB에 모은 요청 기록, `/admin/logs.html` |

요청 이력 저장소를 지정하면 `audit`, 회원·메뉴 관리까지 추가됩니다. 저장소를 생략하면 별도 검색 인덱스는 생성하지 않습니다. 기존 `logging` 직접 선택과 `audit` 조합은 파일 방식을 유지합니다.

0.1.44 이후 생성한 앱은 파일 요청 로그를 `<GM_LOG_INDEX_PATH>/<환경>/<노드>/index-v1`에 시간대별 ZIP 파일로 나눠 저장합니다. 파일 하나에 최대 512건이 들어갑니다. 이전 Lucene 인덱스를 계속 조회해야 한다면 0.1.43 앱과 기존 저장소를 별도로 보관하세요.

## 모듈별 기능과 자동 포함 관계

[API와 화면](#api와-화면-구성) · [인증과 관리자](#인증과-관리자-기능) · [업무와 협업](#업무-화면과-협업) · [운영과 외부 연동](#운영과-외부-연동) · [추가 설정](#선택-후-별도-준비가-필요한-기능)

`web`·`api`·`logging`·`core-security`는 기본 제공되며 `mybatis`는 DB와 관련 의존성에 따라 적용됩니다. 나머지 39개 항목은 선택형입니다. **자동 포함** 열을 따라가면 선행 모듈을 확인할 수 있습니다. 앱의 기본 주소는 `http://127.0.0.1:8080`입니다.

### API와 화면 구성

| ID | Eclipse 선택 항목 | 제공 기능 | 자동 포함 |
| --- | --- | --- | --- |
| `website` | 홈페이지 및 콘텐츠 관리 | 반응형 회사소개·사업안내, 공지사항 발행, 비회원 문의 접수와 관리자 문의함, [실행 예제](#홈페이지-만들고-수정하기) | `admin-ui`, `login-ui`, `editor` |
| `web` | 웹 API | Spring MVC, 요청값 검증, `GET /api/hello` | — |
| `api` | 공통 API 응답 및 예외 처리 | JSON 응답 형식, 업무 오류 코드, API와 화면 예외 처리 분리 | `web` |
| `api-docs` | API 명세 및 테스트 자동화 | [OpenAPI 명세와 HTML 문서 생성](#api-명세-만들고-변경-검사하기), HTTP 요청 예제, GET 응답 검사와 변경 비교 | — |
| `mybatis` | 구름몽글 MyBatis | JDBC 연결, XML 매퍼, DB별 SQL과 날짜 조회 예제 | — |
| `db-migration` | DB 버전 및 변경 관리 | 모듈별 버전 SQL 계획·검증·적용, 기존 DB 기준과 변경 이력 | `mybatis` |
| `crud` | 업무 화면 자동 생성기 | Eclipse에서 열 순서·입력 폭 미리보기와 편집, 테이블에서 목록·검색·등록·수정·삭제, 메뉴 권한, 엑셀과 테스트 생성 | `menu`, `login-ui`, `db-migration` |
| `utils` | 구름몽글 유틸 | 날짜·JSON·자료형 변환, 숫자·연락처 서식, 개인정보 마스킹 | — |
| `thymeleaf` | Thymeleaf | 서버에서 HTML 렌더링, 재사용할 화면 조각 | `web` |
| `style` | 공통 스타일 (SCSS) | 반응형 레이아웃, 테마 변수, 표·폼·모달 스타일과 SCSS 빌드 | `web` |
| `javascript` | 공통 JavaScript | Fetch 요청, 폼 검증, 모달·알림·확인창, 페이지 이동 | `web` |
| `grid` | 공통 Grid | 표 정렬·페이징·행 선택·편집, 엑셀 업로드와 다운로드 | `javascript`, `style` |
| `editor` | Mongle Editor (WYSIWYG Editor) | 문서·HTML 편집, 표·수식·이미지 삽입과 문서 변환, `/mongle-editor/index.html` | `web` |
| `logging` | 기본 로그 관리 (Log4j2) | 환경별 출력·보관, Trace ID, 민감 정보 마스킹 | — |
| `core-security` | 기본 Spring Security | 인증과 권한 검사, CSRF, API와 HTML 실패 응답 | `api` |

### 인증과 관리자 기능

| ID | Eclipse 선택 항목 | 제공 기능과 화면 | 자동 포함 |
| --- | --- | --- | --- |
| `security` | 로그인 및 권한 관리 | Spring Security 세션 로그인, 역할과 업무 권한 검사. MyBatis와 함께 쓰면 DB 회원 API | `core-security` |
| `login-ui` | 로그인 화면 | 로그인·로그아웃, `/login.html` | `security`, `thymeleaf`, `style`, `javascript` |
| `admin-ui` | 관리자용 회원·권한 관리 화면 | 회원 검색·등록·수정과 역할 부여, `/admin/index.html` | `security`, `mybatis`, `thymeleaf`, `grid` |
| `menu` | 메뉴 관리 | 메뉴 트리와 역할별 노출·접근·기능 권한, `/admin/menus.html`과 `/menus.html` | `admin-ui` |
| `audit` | 접속 및 사용자 활동 이력 | 로그인·메뉴 접근·기능 사용 이력과 통계, `/admin/audit.html` | `menu` |
| `monitoring` | 운영 모니터링 | [앱 상태 점검](#운영-상태-점검하기), 관리자용 요청·오류·자원 현황과 상태 변경 이력, `/admin/monitoring.html` | `security` |

### 업무 화면과 협업

| ID | Eclipse 선택 항목 | 제공 기능과 화면 | 자동 포함 |
| --- | --- | --- | --- |
| `common-code` | 공통코드 관리 | 코드 그룹·상하위 코드·추가 속성, 폼과 Grid 선택값, `/common-codes.html` | `audit` |
| `file` | 공통 파일 및 첨부파일 관리 | 자료실, 임시 업로드·문서 연결, 미리보기와 ZIP, 로컬·NAS 저장, `/files.html` | `audit` |
| `file-s3` | S3 호환 파일 저장소 | 첨부파일을 Amazon S3 또는 호환 버킷에 보관 | `file` |
| `board` | 공통 게시판 및 공지사항 관리 | 비밀글·댓글·첨부·상단 고정·예약 게시, `/board.html`과 `/notices.html` | `common-code`, `file`, `editor` |
| `notification` | 공통 알림 및 메시지 관리 | 앱 내 알림함, 개인·단체·예약 메시지와 선택한 게시판의 알림, `/messages.html` | `common-code`, `file`, `editor` |
| `dashboard` | 공통 대시보드 및 위젯 관리 | 개인별 위젯 배치, 역할별 노출과 선택한 업무의 위젯, `/dashboard.html`과 `/widgets.html` | `common-code`, `file`, `editor` |
| `calendar` | 공통 일정 및 캘린더 관리 | 월·주·목록 보기, 초대·공유·첨부와 일정 알림, `/calendar.html` | `notification`, `editor` |
| `organization` | 공통 조직 및 부서 관리 | 회사·사업장·부서·팀, 주 소속·겸직, 부서 자료실과 선택한 업무의 부서별 공유, `/organization.html` | `common-code`, `file` |
| `data-scope` | 공통 데이터 접근 권한 및 조회 범위 관리 | 본인·부서·하위 부서·전체 조회 범위, 역할 정책과 회원 예외, `/data-scope.html` | `organization` |
| `approval` | 공통 전자결재 및 승인 관리 | 결재선, 기안·회수·승인·반려·재기안, 순차·병렬 결재와 대결, `/approval.html` | `data-scope`, `notification`, `editor` |
| `task` | 공통 업무 및 할 일 관리 | 개인·부서 업무 배정, 하위 업무·체크리스트·칸반, 결재 후속 업무, `/tasks.html` | `approval`, `editor` |
| `workflow` | 업무 프로세스 설계 및 처리 | 신청 양식과 조건별 승인·처리 단계 설계, 버전별 게시, 신청과 진행 이력 확인, `/workflow.html` | `menu`, `login-ui` |
| `search` | 공통 통합검색 관리 | 설치한 업무의 원문 권한을 적용한 검색, 대상 관리와 검색 조건 저장, `/search.html` | `data-scope` |

### 운영과 외부 연동

| ID | Eclipse 선택 항목 | 제공 기능과 화면 | 자동 포함 |
| --- | --- | --- | --- |
| `scheduler` | 공통 배치 및 스케줄 관리 | 즉시·예약 실행, 처리 건수·이력, 재시도와 장시간 실행 알림, `/scheduler.html` | `approval` |
| `report` | 공통 통계 및 리포트 관리 | 업무·결재·게시판·배치 통계, 기간·부서별 차트, 엑셀·PDF와 정기 리포트, `/reports.html` | `scheduler`, `task`, `board` |
| `system-config` | 공통 시스템 환경설정 관리 | 전체·부서·개인 설정, 정책 변경 결재, 예약 적용과 복원, `/system-config.html` | `scheduler` |
| `mail` | SMTP 메일 발송 | 텍스트·HTML과 첨부파일을 수신자 한 명에게 직접 발송 | — |
| `messaging` | 공통 메일 및 외부 메시지 발송 관리 | 메일·문자·알림톡, 수신 설정, 양식·예약·정기 발송과 실패 재처리, `/messaging.html` | `scheduler`, `mail` |
| `document` | 공통 양식 및 문서 출력 관리 | 문서 작성·발급·버전 비교, PDF·Word·엑셀·인쇄, 공유와 열람 이력, `/documents.html` | `approval`, `editor` |
| `integration` | 공통 API 및 외부 시스템 연계 관리 | 외부 API 호출, 송수신 웹훅, 정기 연계와 재처리, `/integrations.html` | `scheduler` |
| `preference` | 공통 사용자 개인설정 및 즐겨찾기 관리 | 시작 메뉴, 화면 기본값, 즐겨찾기 폴더와 최근 메뉴, `/preferences.html` | `menu` |
| `i18n` | 공통 다국어 및 메시지 관리 | 한국어·영어 사전, 브라우저별 언어, 화면·메뉴·오류 문구 번역과 누락 점검, `/i18n.html` | `menu` |
| `help` | 공통 도움말 및 사용자 매뉴얼 관리 | 화면별 도움말, 매뉴얼·가이드·FAQ 검색과 다국어 발행, `/help.html`과 `/help-admin.html` | `i18n`, `common-code`, `editor` |

### 운영 상태 점검하기

**운영 모니터링**(`monitoring`)을 선택하면 `security`가 자동으로 포함됩니다. 기본 앱에는 점검 경로가 없습니다. 실행 중인 앱의 `GET /api/monitoring/live`와 `GET /api/monitoring/ready`는 로그인 없이 앱이 살아 있는지와 요청을 처리할 준비가 됐는지 각각 알려 줍니다. 두 응답은 `status` 값으로 `UP` 또는 `DOWN`만 공개합니다. 공개 점검 경로를 끄려면 앱 시작 전에 `GM_MONITOR_PROBES=false`를 설정하세요.

생성한 앱 폴더에서 다음 명령을 실행하면 두 주소를 5초 간격으로 세 번 확인합니다. 배포한 서버를 점검할 때는 `-BaseUrl`을 해당 앱의 주소로 바꾸세요.

```powershell
.\ops\Test-AppHealth.ps1 -BaseUrl 'http://127.0.0.1:8080' -Count 3 -IntervalSeconds 5 -Report .\health-01.json -Json
```

`-Report`에는 새 JSON 파일명을 지정하세요. `-Json`은 콘솔에도 JSON을 출력합니다. 한 번이라도 `DOWN`이면 종료 코드 1을 반환합니다. 응답 지연 경고(`WARNING`)에도 실패하려면 `-Strict`를 추가하세요.

관리자 계정으로 로그인해 `/admin/monitoring.html`에서 최근 60초의 요청 수·5xx 비율·응답 시간, JVM 힙·가동 시간·스레드 수, 디스크와 사용 중인 DB 상태를 확인하세요. `login-ui`가 없다면 같은 브라우저에서 세션 로그인 API로 먼저 로그인합니다. 화면과 `GET /api/admin/monitoring`은 `ROLE_ADMIN`과 `admin:read`가 모두 필요합니다. 상태 변경 이력은 앱을 재시작하면 사라지므로 필요한 보고서는 미리 저장하세요.

**장애 대응**에서는 같은 증상이 두 번 연속 감지되면 장애를 등록하고 정상 두 번으로 복구합니다. 중복 알림은 억제하며 `incident:manage` 권한이 있는 관리자는 장애 확인과 조치 메모를 기록할 수 있습니다. 서버 로그와 화면에 표시되며, 알림함으로도 받으려면 `notification`을 함께 선택하고 `GM_MONITOR_RECIPIENT`에 활성 관리자 아이디를 지정하세요. **보고서 저장**에는 진행 중인 장애와 최근 복구 50건이 포함됩니다.

앱이 중단되는 경우까지 감시하려면 별도 관리 PC에서 `.\ops\Watch-AppHealth.ps1 -BaseUrl https://host/app -StatePath .\watch-state.json -Json`을 주기적으로 실행하세요. 대상마다 로컬 상태 파일 한 개를 유지합니다. 장애와 복구가 확정될 때만 `events`에 알림이 생깁니다. 실제 운영 주소를 사용하고 간격과 감지 기준은 생성 앱의 README에서 확인하세요.

### API 명세 만들고 변경 검사하기

**API 명세 및 테스트 자동화**(`api-docs`)를 선택하고 생성한 앱의 `pom.xml`이 있는 폴더에서 `.\ops\Export-Api.ps1`을 실행하세요. 오프라인 의존성이 준비되어 있으면 `-Offline`을 덧붙입니다. 테스트가 로컬 임시 포트에서 앱을 실행하므로 서버를 미리 시작할 필요가 없습니다. 운영 앱에는 문서 조회 경로가 추가되지 않습니다.

1. `target/api-docs/index.html`에서 `GET /api/hello`를 찾습니다. 같은 폴더의 `openapi.json`은 OpenAPI 명세이고 `requests.http`는 직접 실행할 요청 예제입니다.
2. `src/test/resources/apidocs/checks.json`에 자동 실행할 GET 요청과 기대하는 상태 코드·JSON 값을 지정합니다. 기본 예제는 `/api/hello?name=API`의 상태 코드가 `200`이고 `/data/message`가 `안녕하세요, API!`인지 확인합니다. 이름에 공백만 보낸 경우에는 `400`을 확인합니다.
3. 첫 명세를 검토한 뒤 `.\ops\Export-Api.ps1 -SaveBaseline`으로 `ops/api-baseline.json`을 저장하고 앱 소스와 함께 버전 관리하세요.
4. API를 수정한 뒤 기본 명령을 다시 실행하면 `target/api-docs/changes.txt`에 차이가 표시됩니다. `.\ops\Export-Api.ps1 -Check`는 기준 파일이 없거나 API에 차이가 있으면 실패합니다. 변경을 검토하고 기준을 교체할 때만 `-SaveBaseline -Force`를 함께 사용하세요.

### 선택 후 별도 준비가 필요한 기능

- **업무 프로세스** — `workflow`를 고르고 관리자로 `/workflow.html`에서 **프로세스 설계**를 엽니다. 신청 양식과 담당자별 단계를 정한 뒤 **초안 저장 → 게시**를 누르세요. 승인자와 다른 계정으로 **내 업무 → 새 신청**을 열어 진행하세요. `notification`이 있으면 배정과 처리 결과를 알림함에서도 확인할 수 있습니다.
- **전자결재·업무 관리 연동** — 첫 단계가 전자결재나 업무 관리 연동이면 신청과 동시에 결재 문서나 업무가 생성됩니다. 이후 연동 단계에서는 신청자가 **내 신청**에서 해당 건을 열고 **연동 건 생성**을 누릅니다. 업무 관리에서는 담당자가 처리한 업무를 신청자가 완료로 바꿉니다. 결재나 업무가 끝나면 신청자가 **처리 결과 확인**을 눌러 결과를 반영합니다.
- **Eclipse에서 화면 배치 편집** — `crud` 앱을 빌드하고 중지한 뒤 프로젝트를 우클릭해 **구름몽글 → 업무 화면 생성**을 엽니다. 테이블을 선택하고 행을 끌거나 `Alt+↑`, `Alt+↓`로 순서를 바꿉니다. 미리보기에서 항목을 선택해 **목록 표시**와 **입력 폭**을 조정하세요. DB와 엑셀의 열 순서는 유지됩니다.
- **업무 화면** — `crud`를 고르고 앱의 README에 따라 빌드와 DB 연결을 준비합니다. `.\ops\New-Screen.ps1 -Table customer -Title '고객 관리' -Preview`로 확인하고 `-Preview`를 빼면 소스가 생성됩니다. 단독으로 표를 만들려면 `grid`를, 대용량 엑셀 작업 큐까지 쓰려면 `grid,mybatis`를 고르세요.
- **DB 변경 관리** — `db-migration`의 `New-Migration.ps1`로 버전 SQL을 만들고 `Invoke-Database.ps1 plan`으로 순서를 확인합니다. 적용에는 `apply -ConfirmChange`가 필요합니다. 앱 시작이나 모듈 업데이트 시 버전 SQL은 자동 실행되지 않습니다.
- **저장소** — `file`의 기본값은 로컬입니다. NAS는 마운트 경로를 지정합니다. `file-s3`를 추가해도 버킷을 사용하려면 `GM_FILES_STORAGE=s3`와 버킷·리전·접근 권한을 설정해야 합니다.
- **발송** — 앱 내 알림은 `notification`, 코드에서 직접 보낼 메일은 `mail`, 수신 설정·예약·재처리가 필요하면 `messaging`을 선택하세요. 외부 발송은 기본적으로 꺼져 있습니다. `website,mail`을 선택하면 메일 발송 함수를 사용할 수 있습니다. 문의 접수나 상태 변경 시 자동 발송하려면 업무 코드에서 직접 호출하세요. `messaging`에서는 SMTP 또는 SOLAPI 연결과 수신자의 연락처·채널 동의가 필요합니다.
- **외부 API** — 내 앱의 JSON 응답을 통일하려면 `api`를 사용합니다. 다른 시스템과 데이터를 주고받는 `integration`은 서버에 허용 대상과 인증 방식을 등록한 뒤 `GM_INTEGRATION_ENABLED=true`로 켭니다.
- **출력과 번역** — 한글 PDF에는 서버에서 사용할 수 있는 한글 글꼴이 필요합니다. `i18n`은 브라우저 쿠키에 언어를 저장합니다. `preference`를 함께 선택하면 로그인한 계정의 언어 설정이 우선합니다. 사전에 등록한 문구를 표시하며 사용자가 작성한 업무 본문은 자동 번역하지 않습니다.

### 생성한 프로젝트에서 수정할 곳

| 바꾸고 싶은 내용 | 프로젝트 안의 위치 |
| --- | --- |
| 실행 예제와 필요한 환경 변수 확인 | `README.md` |
| 라이브러리 버전과 빌드 설정 | `pom.xml` |
| 업무 처리 로직과 자동화 테스트 | `src/main/java`, `src/test` |
| 서버 포트와 DB 설정 | `src/main/resources/application.yml` |
| Thymeleaf 화면과 정적 리소스 | `src/main/resources/templates`, `src/main/resources/static` |
| MyBatis SQL | `src/main/resources/mapper` |

<!-- /starter-selection -->

## 처음 설치하기

아래 절차는 인터넷을 사용할 수 있는 일반판용입니다.

1. [Windows용 setup.bat](https://raw.githubusercontent.com/codelily98/GureumMongle-user/main/setup.bat) 한 파일을 다운로드 폴더에 저장합니다. 코드가 화면에 보이면 링크를 우클릭해 **다른 이름으로 링크 저장**을 선택합니다. 파일 이름이 `setup.bat.txt`로 끝나지 않는지 확인하세요.
2. 다운로드한 `setup.bat`을 더블클릭합니다. **Enter**를 누르면 기본 폴더 `%LOCALAPPDATA%\GureumMongle-user`에 설치합니다. 원하는 위치가 있으면 `D:\GM`처럼 새 폴더나 빈 폴더의 경로를 입력하세요.
3. 설치 프로그램이 [최신 배포 정보](https://raw.githubusercontent.com/codelily98/GureumMongle-user/main/latest.json)에서 버전을 확인합니다. ZIP을 내려받아 SHA-256과 파일 목록을 검사하고 JDK와 Eclipse를 준비합니다.
4. Eclipse가 열리면 **File → New → Other… → Spring Boot → Spring Starter Project**를 선택합니다. 업무 프로젝트는 `C:\work\order-api`처럼 설치 폴더 밖에 저장합니다.

Windows 10/11 x64에서 쓰기 가능한 짧은 로컬 경로를 사용하세요. 처음 설치하고 빌드할 때 JDK 25, Eclipse, Maven과 의존성을 인터넷에서 내려받습니다. Git 설치나 GitHub 로그인은 필요 없습니다.

다음부터는 설치 폴더의 **GureumMongle Starter** 바로가기를 엽니다. 처음에는 빈 워크스페이스가 열립니다. 기존 앱은 **File → Import → Maven → Existing Maven Projects**에서 업무 프로젝트의 `pom.xml`이 있는 폴더를 지정해 가져옵니다.

### 명령줄 설치 옵션

**다운로드 폴더**에서 PowerShell을 열고 목적에 맞는 명령 하나를 실행하세요.

| 목적 | 명령 |
| --- | --- |
| 설치 경로를 지정하고 Eclipse 시작 | `.\setup.bat -InstallPath "D:\GM"` |
| IDE 검증까지 마친 뒤 작업 화면을 열지 않고 종료 | `.\setup.bat -InstallPath "D:\GM" -CheckOnly` |
| Eclipse 없이 명령줄 환경 준비 | `.\setup.bat -InstallPath "D:\GM" -NoIde` |

## 첫 Spring Boot 앱 만들기

아래 예시는 `D:\GM`에 설치한 경우입니다. 기본 위치에 설치했다면 첫 줄 대신 `Set-Location "$env:LOCALAPPDATA\GureumMongle-user"`를 실행하세요. 한 줄씩 실행하고 각 단계에서 오류가 없는지 확인합니다.

```powershell
Set-Location 'D:\GM'
.\starter.cmd --list
.\starter.cmd --spring --name order-api --package kr.example.order --java 25 --dependencies web,validation,h2 --modules web,mybatis --output "C:\work"
.\build.cmd -f "C:\work\order-api\pom.xml" verify
.\build.cmd -f "C:\work\order-api\pom.xml" spring-boot:run
```

`C:\work\order-api`에 H2와 MyBatis를 사용하는 웹 API 앱이 생깁니다. 서버가 시작되면 브라우저에서 `http://127.0.0.1:8080/api/hello?name=Mongle`을 여세요. `안녕하세요, Mongle!`이 표시되면 성공입니다. 서버를 중지하려면 **Ctrl+C**를 누릅니다.

## 로그인과 포털 실행하기

처음부터 도움말과 로그인 화면이 있는 포털을 만들려면 설치 폴더에서 아래 명령을 실행하세요. 도움말 원문 즐겨찾기도 필요하면 모듈 값을 `help,preference,search,login-ui`로 바꾸세요. 앞에서 `team-board`를 만들었다면 생성 단계는 건너뛰고 아래 실행 명령에서 `work-portal`을 `team-board`로 바꾸세요. 먼저 실행한 서버는 종료합니다.

```powershell
.\starter.cmd --name work-portal --package kr.example.portal --modules "help,login-ui" --db h2 --output "C:\work"
.\build.cmd -f "C:\work\work-portal\pom.xml" verify
```

첫 실행 전에 `admin` 계정에 사용할 비밀번호를 지정합니다. 기본 비밀번호는 없습니다. 8자 이상, UTF-8 기준 72바이트 이하로 입력하세요. Eclipse에서는 **Run Configurations → Environment**에서 `GM_ADMIN_PASSWORD`를 지정하고 `Application.java`를 실행합니다. 비밀번호를 소스나 공유 실행 설정에 저장하지 마세요.

```powershell
$env:GM_ADMIN_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host '최초 관리자 비밀번호' -AsSecureString)).Password
try {
    .\build.cmd -f "C:\work\work-portal\pom.xml" spring-boot:run
} finally {
    Remove-Item Env:GM_ADMIN_PASSWORD -ErrorAction SilentlyContinue
}
```

1. `http://127.0.0.1:8080/login.html`에서 `admin`으로 로그인합니다. DB에 계정이 이미 있으면 기존 비밀번호를 사용합니다. 환경 변수를 바꿔도 기존 비밀번호는 바뀌지 않습니다.
2. 포털에서는 `/help.html`에서 도움말을 검색하고, `/help-admin.html`에서 문서를 편집해 보세요. 게시판 예제에서는 `/board.html`에 글을 등록하고 `/notices.html`에서 공지를 확인합니다.
3. 서버는 **Ctrl+C**로 종료합니다. 일반 사용자도 필요하면 첫 실행 전에 `GM_USER_PASSWORD`로 `user` 계정을 만들거나 관리자 화면에서 회원을 등록하세요.

## 기존 프로젝트 관리하기

새 마법사가 포함된 설치본에서는 Eclipse에서 기존 Starter 프로젝트 하나를 우클릭해 **구름몽글** 메뉴를 엽니다.

- **개발 환경 진단**으로 JDK·Maven 캐시·생성 기록과 로컬 변경을 확인합니다. 명령줄에서는 `.\starter.cmd --diagnose --project C:\work\company-site`를 실행합니다.
- **모듈 관리 및 프로젝트 업데이트**로 추가 모듈을 고르고 파일 차이와 SQL을 검토합니다. 충돌은 파일별로 처리하고 독립적인 YAML·POM 변경은 병합할 수 있습니다. 원하면 적용 후 오프라인 Maven 검증을 실행합니다.
- **업무 화면 생성**은 `crud`를 포함해 빌드한 앱에서 사용합니다. 앱을 중지한 뒤 개발 DB에 연결해 테이블을 고르고 입력·검색·목록과 초기 권한을 설정하세요. **변경 이력·복원 및 동시 수정 방지**를 선택하면 자료별 변경 전후를 비교하고 삭제한 행도 복원할 수 있습니다. 전자결재 모듈이 있으면 복원 전 승인을 요구할 수 있습니다. 화면과 파일 차이를 확인한 뒤 적용합니다. `ops/screens`에 저장되는 설정도 소스와 함께 관리하세요. 다시 빌드하고 앱을 시작하면 새 메뉴가 등록됩니다.
- **업데이트 백업 복원**은 원래 프로젝트에서 만든 `RESTORE.txt`가 있는 백업으로 파일을 복원합니다. DB 변경은 포함되지 않습니다. 설치본을 교체하는 절차는 아래를 참고하세요.

## 최신판으로 업데이트하기

일반판에서만 아래 절차를 사용하세요. [폐쇄망 통합판](#폐쇄망-통합판-설치)은 별도 경로에 설치합니다.

실행 중인 앱과 Eclipse를 닫은 뒤 **설치 폴더의 `update.bat`을 더블클릭**합니다. 다운로드한 설치 파일을 다시 실행해 기존 설치 경로를 선택해도 됩니다.

| 파일 위치 | 용도 |
| --- | --- |
| 다운로드 폴더의 `setup.bat` | 최신판 설치 또는 지정한 경로의 사용자 설치본 업데이트 |
| 설치 폴더의 `update.bat` | 현재 폴더를 최신판으로 업데이트 |
| 설치 폴더의 `setup.bat` | 현재 버전의 설치를 다시 실행하거나 검증 |

- **예전 ZIP으로 설치했다면** 다운로드한 `setup.bat`을 실행하고 기존 `user-kit.json`이 있는 폴더를 지정합니다. 설치 폴더 안의 같은 이름의 파일을 덮어쓰지 마세요.
- **같은 경로에서 업데이트하면** `.workspace-user`, `.tools`, 이전 버전의 Maven 라이브러리와 업무 앱을 유지합니다. 기존 앱 소스, DB, `pom.xml`의 의존성 버전은 자동 변경되지 않습니다.
- **변경한 배포 파일이 있으면** 덮어쓰지 않고 중단합니다. 수정한 템플릿을 백업해 두고 같은 버전의 원본을 복원하거나 새 경로에 설치합니다. 설치된 버전보다 낮은 버전으로 덮어쓰는 작업도 차단됩니다.
- **업데이트 도중 실패하면** 설치 창의 오류와 복구 결과를 확인합니다. 기존 설치 폴더와 복구 파일을 보존한 상태에서 원인을 해결하고 외부 설치 파일을 다시 실행합니다.

설치 폴더의 `README.md`에는 버전별 사용 안내가, `starter\README.md`에는 모듈 선택과 실행 예제가 들어 있습니다.

## 라이선스와 공유 방법

구름몽글은 **codelily98의 독점 라이선스**로 배포됩니다. 자세한 이용 조건은 [LICENSE](LICENSE)를 확인하세요.

- **허용** — 업무 앱을 개발하고 상용으로 배포할 수 있습니다. 해당 앱에 포함된 구름몽글 런타임과 생성 소스를 앱과 함께 배포할 수 있습니다.
- **공유 방법** — 다른 개발자에게는 [공식 배포 페이지](https://github.com/codelily98/GureumMongle-user)를 안내하거나 [공식 설치용 setup.bat](https://raw.githubusercontent.com/codelily98/GureumMongle-user/main/setup.bat) 원본 한 파일을 전달하세요. 권리자의 별도 허락 없이 프레임워크나 템플릿 자체를 재배포할 수 없습니다.
- **외부 구성 요소** — [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md)에 안내된 각 구성 요소의 라이선스가 적용됩니다. 생성한 앱에는 `GUREUMMONGLE-LICENSE.txt`와 `THIRD-PARTY-NOTICES.md`가 동봉됩니다.

[GitHub 이용약관](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service#d-user-generated-content)이 허용하는 공개 저장소 열람과 포크 범위는 그대로 유지됩니다.
