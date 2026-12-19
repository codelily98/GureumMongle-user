# 구름몽글 Starter · Windows 사용자 배포판

**[Windows용 setup.bat 받기](https://raw.githubusercontent.com/codelily98/GureumMongle-user/main/setup.bat)**

구름몽글 Starter로 **Spring Boot 기반 Maven 프로젝트**를 만들 수 있습니다. Eclipse 마법사나 명령줄에서 필요한 기능을 고르면 앱 소스, 설정, 테스트와 사용 안내가 함께 생성됩니다. 만들어진 프로젝트에서 업무에 맞게 코드를 수정하세요.

## 처음 설치하기

1. 위 링크에서 **`setup.bat` 한 파일**을 다운로드 폴더에 저장합니다. 코드가 화면에 보이면 링크를 우클릭해 **다른 이름으로 링크 저장**을 선택합니다. 파일 이름이 `setup.bat.txt`로 끝나지 않는지 확인하세요.
2. 다운로드한 `setup.bat`을 더블클릭합니다. **Enter**를 누르면 기본 폴더 `%LOCALAPPDATA%\GureumMongle-user`에 설치합니다. 원하는 위치가 있으면 `D:\GM`처럼 새 폴더나 빈 폴더의 경로를 입력하세요.
3. 설치 프로그램이 [최신 배포 정보](https://raw.githubusercontent.com/codelily98/GureumMongle-user/main/latest.json)에서 버전을 확인합니다. ZIP을 내려받아 SHA-256과 파일 목록을 검사하고 JDK와 Eclipse를 준비합니다.
4. Eclipse가 열리면 **File → New → Other… → GureumMongle → 구름몽글 Starter**를 선택합니다. 업무 프로젝트는 `C:\work`처럼 설치 폴더 밖에 저장합니다.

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
.\starter.cmd --name order-api --package kr.example.order --modules web --db h2 --output "C:\work"
.\build.cmd -f "C:\work\order-api\pom.xml" verify
.\build.cmd -f "C:\work\order-api\pom.xml" spring-boot:run
```

`C:\work\order-api`에 H2와 MyBatis를 사용하는 웹 API 앱이 생깁니다. 서버가 시작되면 브라우저에서 `http://127.0.0.1:8080/api/hello?name=Mongle`을 여세요. `안녕하세요, Mongle!`이 표시되면 성공입니다. 서버를 중지하려면 **Ctrl+C**를 누릅니다.

### Spring Security를 사용하려면

기본 프로젝트는 Spring Boot와 Maven을 사용합니다. **Spring Security는 로그인이나 권한 검사가 필요한 모듈을 선택할 때 포함됩니다.**

| `--modules` 선택 | 생성 결과 |
| --- | --- |
| `web` | 로그인 없이 사용할 수 있는 인사 API |
| `security` | Spring Security 세션 로그인 API, 역할과 권한 검사 |
| `login-ui` | 로그인·로그아웃 화면과 `security` |
| `help` | 도움말 및 사용자 매뉴얼, 메뉴 권한 관리, Spring Security 등 관련 기능 |
| `help,login-ui` | 브라우저에서 로그인해 도움말을 사용하는 업무 포털 |

예를 들어 다음 명령으로 도움말과 로그인 화면을 함께 만듭니다.

```powershell
.\starter.cmd --name work-portal --package kr.example.portal --modules "help,login-ui" --db h2 --output "C:\work"
.\build.cmd -f "C:\work\work-portal\pom.xml" verify
```

첫 실행 때 `admin` 계정에 사용할 비밀번호를 지정합니다. 기본 비밀번호는 없습니다. 8자 이상, UTF-8 기준 72바이트 이하로 입력하세요.

```powershell
$env:GM_ADMIN_PASSWORD = [System.Net.NetworkCredential]::new('', (Read-Host '최초 관리자 비밀번호' -AsSecureString)).Password
try {
    .\build.cmd -f "C:\work\work-portal\pom.xml" spring-boot:run
} finally {
    Remove-Item Env:GM_ADMIN_PASSWORD -ErrorAction SilentlyContinue
}
```

브라우저에서 `http://127.0.0.1:8080/login.html`을 열고 `admin`으로 로그인한 뒤 `/help.html`을 엽니다. 기능별 설정은 생성한 앱의 `README.md`를 참고하세요.

## 최신판으로 업데이트하기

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
