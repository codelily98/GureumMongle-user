# 구름몽글 외부 구성요소 안내

구름몽글 고유 코드에 적용되는 독점 라이선스와 별도로 아래 구성요소에는 각각의 라이선스가 적용됩니다. 업무 앱의 실제 의존성은 선택한 모듈과 앱의 `pom.xml`에 따라 달라집니다.

- [Apache Maven Wrapper](https://github.com/apache/maven-wrapper)에는 [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0)이 적용됩니다. 설치본의 `mvnw.cmd`에는 설치별 JDK와 Maven 저장소를 지정하는 변경이, 생성 앱에는 필요한 경우 설치본의 JDK를 사용할 수 있도록 한 변경이 포함됩니다.
- [MyBatis](https://github.com/mybatis/mybatis-3) 관련 라이선스와 고지는 사용자 배포 ZIP의 `third-party/mybatis/LICENSE`와 `third-party/mybatis/NOTICE`에 있습니다. Apache License 2.0 전문도 이 경로에서 확인할 수 있습니다.
- Mongle Editor는 [jsoup](https://jsoup.org/license)의 HTML 파서와 허용 목록 필터를 Maven 의존성으로 사용합니다. jsoup에는 MIT 라이선스가 적용됩니다. 편집기에 글꼴 파일은 포함되지 않습니다.
- Mongle Editor의 문서 변환에는 [Apache POI](https://poi.apache.org/), [hwpxlib](https://github.com/neolord0/hwpxlib), [Apache PDFBox](https://pdfbox.apache.org/), [Jackson Databind](https://github.com/FasterXML/jackson-databind)를 Maven 의존성으로 사용합니다. 각 라이브러리에는 Apache License 2.0이 적용됩니다. PDF 인쇄에 쓰는 브라우저는 서버에 별도로 설치합니다.
- [Eclipse IDE](https://www.eclipse.org/legal/)는 Eclipse 배포판에 포함된 고지와 라이선스를 따릅니다. 사용자용 브랜딩 번들에는 Eclipse Enterprise Java 패키지의 도움말 설정 파일 `helpData.xml`이 포함됩니다.
- Eclipse 설치 시 일반 웹 프로젝트를 위해 [Apache Tomcat](https://tomcat.apache.org/)을 별도로 내려받습니다. 설치된 각 버전의 `LICENSE`와 `NOTICE`를 확인하세요.
- 설치 또는 빌드 시 [Eclipse Temurin](https://adoptium.net/), [MyBatipse](https://github.com/mybatis/mybatipse), [Apache Maven](https://maven.apache.org/), [Spring Boot](https://github.com/spring-projects/spring-boot) 및 기타 선택 모듈의 의존성을 별도로 내려받습니다.

업무 앱을 전달할 때는 실제로 포함하는 라이브러리와 리소스의 라이선스 및 고지 파일을 확인하세요.
