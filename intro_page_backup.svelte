<script>
    import myimg from '$lib/assets/IMG_3626.png';
    const projects = [
        {
            title: '깜장아재의 참나무 지도',
            description: 'SvelteKit과 Rust, Postgresql, 카카오맵 API를 활용하여 실시간 위치 및 방향을 안내하는 지도 서비스입니다. 모바일 환경에 최적화 되어 있고 산림청 데이터를 이용하여 참나무 군락지를 표시 하였습니다.',
            stack: ['SvelteKit', 'Kakao Maps API', 'Rust','Postgresql', 'GIS'],
            link: 'https://cnm.zam.kr',
            emoji: '🌳',
            bg: 'linear-gradient(135deg, #2E7D32 0%, #66BB6A 100%)'
        },
        {
            title: 'Ps물때지도',
            description: '전국 50여 개 조위관측소의 만조·간조 시간과 수위, 7물때식·8물때식 한국 전통 물때 정보, 실시간 바다 날씨를 지도에서 한눈에 확인하는 낚시·바다 정보 서비스입니다. 서해/남해/동해/제주 권역별 정확한 물때 표기와 한 달 캘린더 제공.',
            stack: ['SvelteKit', 'Rust (axum)', 'Leaflet', 'KHOA OpenAPI', 'Open-Meteo'],
            link: 'https://fishing.zam.kr',
            emoji: '🌊',
            bg: 'linear-gradient(135deg, #003D5C 0%, #0277BD 100%)'
        },
        {
            title: 'Ps전통시장지도',
            description: '전국 전통시장 1,393곳과 온누리상품권 가맹점 약 15만 개를 지도에서 검색합니다. 시장별 점포수·취급품목·주차장·화장실 정보, 가맹점 매칭(광역시도+시군구 엄격 매칭)까지 통합 제공.',
            stack: ['SvelteKit', 'Rust (axum)', 'Leaflet', 'data.go.kr OpenAPI'],
            link: 'https://zam.zam.kr',
            emoji: '🏪',
            bg: 'linear-gradient(135deg, #E65100 0%, #FFB300 100%)'
        },
        {
            title: 'Ps의료지도',
            description: '현재 시간 기준 진료 중인 야간·주말·공휴일 약국, 병원, 응급실을 지도에서 한눈에 보여줍니다. 응급실 실시간 가용 병상, AED 6.3만 위치, 명절 비상진료기관 정보까지 통합. 카카오·네이버 길찾기 직접 연동.',
            stack: ['SvelteKit', 'Rust (axum)', 'Leaflet', 'E-Gen OpenAPI'],
            link: 'https://med.zam.kr',
            emoji: '🏥',
            bg: 'linear-gradient(135deg, #B71C1C 0%, #EF5350 100%)'
        },
        {
            title: 'Ps News — AI 의미 검색 뉴스',
            description: '국내 주요 매체의 뉴스 기사를 자동 수집하고 AI 임베딩으로 의미 검색·키워드 트렌드를 제공합니다. 단어가 아닌 의미로 기사를 찾고, 시간별 관심 주제 변화를 추적할 수 있습니다.',
            stack: ['SvelteKit', 'Rust', 'PostgreSQL', 'Qdrant', 'TEI 임베딩'],
            link: 'https://news.zam.kr',
            emoji: '📰',
            bg: 'linear-gradient(135deg, #1A237E 0%, #5C6BC0 100%)'
        },
        {
            title: 'Ps Humor — 인터넷 유머 통합',
            description: '국내·해외 인기 유머 사이트의 게시물을 한곳에 모아 봅니다. AI 의미 검색으로 키워드가 달라도 비슷한 내용을 찾고, 다국어 자동 번역으로 글로벌 유머도 한국어로.',
            stack: ['SvelteKit', 'Rust', 'PostgreSQL', 'Qdrant', 'NLLB 번역'],
            link: 'https://fun.zam.kr',
            emoji: '😆',
            bg: 'linear-gradient(135deg, #FFB300 0%, #FFEB3B 100%)'
        },
        {
            title: 'Ps 차곡차곡 — 멀티플레이 블록 게임',
            description: '브라우저에서 즐기는 모던 블록 게임. SRS 회전·홀드·하드드롭·T-Spin 표준 룰셋, 친구와 룸에 들어가서 같은 시드로 동시 시작 + 가비지 어택으로 실시간 대결. 모바일 터치 컨트롤 지원, 돌 깨지는 파티클 효과.',
            stack: ['SvelteKit', 'Rust (axum + WebSocket)', 'HTML5 Canvas'],
            link: 'https://nol.zam.kr',
            emoji: '🎮',
            bg: 'linear-gradient(135deg, #00f0f0 0%, #a000f0 50%, #f0a000 100%)'
        },
        {
            title: 'Ps 지니어스 — 두뇌 게임 모음',
            description: 'tvN 〈더 지니어스〉에서 모티브를 가져온 5종 두뇌 게임 모음. 결!합!(봇 대전), 흑과 백, 십이장기(한자 카드), 인디언 홀덤, 장기말(5×5 비밀 점수판) — 솔로 + 친구 매칭 모두 지원. 방 코드 공유로 같이 플레이.',
            stack: ['SvelteKit', 'Rust (axum + WebSocket)', 'TypeScript'],
            link: 'https://aaa.zam.kr',
            emoji: '🧠',
            bg: 'linear-gradient(135deg, #ffd166 0%, #ff8a00 50%, #e31837 100%)'
        },
        {
            title: '🌈 무지개 놀이터 — 어린이 기억력 게임',
            description: '짝맞추기, 따라하기, 별찾기 — 회원가입 없이 모바일·PC에서 바로 플레이하는 무료 기억력 게임 3종. 이름만 입력하면 점수가 글로벌 리더보드에 실시간 공유됩니다. 파스텔 디자인 + 효과음으로 아이들도 좋아함.',
            stack: ['HTML', 'JavaScript', 'Web Audio API', 'Firebase Realtime DB'],
            link: 'https://bbb.zam.kr',
            emoji: '🌈',
            bg: 'linear-gradient(135deg, #ffb3c6 0%, #c9a9f0 50%, #a8e6cf 100%)'
        },
        {
            title: 'Ps 무지개 던전 — 12지신 RPG',
            description: '한반도 형태 120×240 오픈월드에서 12지신 몹(쥐~돼지)과 무지개 7색 tier 변종을 사냥하는 액션 RPG. 강화석 +9 이상 크리티컬, 같은 등급 10개 자동 합성, 100개로 무지개 무기까지. 보스 용은 부산 부근 고정. 구글/카카오/네이버 OAuth 로그인 + 진행 자동 저장 + 모바일 반응형.',
            stack: ['HTML', 'CSS', 'JavaScript', 'Web Audio API', 'Canvas', 'OAuth 2.0 (Google/Kakao/Naver)', 'localStorage'],
            link: 'https://gag.zam.kr',
            emoji: '🐲',
            bg: 'linear-gradient(135deg, #ff3030 0%, #ff8c00 16%, #fde047 32%, #22c55e 48%, #3b82f6 64%, #6366f1 80%, #a855f7 100%)'
        }
    ];
</script>

<div class="portfolio-container">
    <header class="main-header">
        <h1 class="logo">웹프로그래머 깜장</h1>
        <nav class="nav-menu">
            <a href="#projects">프로젝트</a>
            <a href="#about">소개</a>
            <a href="#contact">연락처</a>
        </nav>
    </header>

    <main>
        <section class="hero-section">
            <div class="hero-content">
                <h2>웹 포트폴리오</h2>
                <p>
                    개발 보단 서비스를 만드는 개발자가 되고 싶습니다.
                </p>
            </div>
            <div class="profile-card">
                <img src="{myimg}" alt="프로필 사진" class="profile-pic" />
                <div class="profile-info">
                    <h3>깜장아재</h3>
                    <p>웹 개발자</p>
                </div>
            </div>
        </section>

        <section id="projects" class="projects-section">
            <h2 class="section-title">프로젝트</h2>
            <div class="projects-grid">
                {#each projects as project}
                    <div class="project-card">
                        <div class="project-image emoji-card" style="background: {project.bg}"><span class="big-emoji">{project.emoji}</span></div>
                        <div class="project-content">
                            <h3>{project.title}</h3>
                            <p>{project.description}</p>
                            <div class="stack-list">
                                {#each project.stack as tech}
                                    <span class="tech-tag">{tech}</span>
                                {/each}
                            </div>
                            <a href={project.link} class="project-link" target="_blank" rel="noopener noreferrer">
                                자세히 보기 →
                            </a>
                        </div>
                    </div>
                {/each}
            </div>
        </section>

        <section id="about" class="about-section">
            <h2 class="section-title">소개</h2>
            <div class="about-content">
                <p>
                    안녕하세요!<br/>
저는 SvelteKit, Rust, PostgreSQL을 중심으로 한 모던 웹 애플리케이션 개발에 강점을 가진 개발자입니다.<br/>
프론트엔드에서는 SvelteKit을 활용해 가볍고 반응성 높은 UI를 구현하며, 사용자 경험을 최우선으로 고려합니다. 백엔드에서는 Rust의 안정성과 성능을 기반으로, 빠르고 안전한 API 서버 및 마이크로서비스를 개발합니다. 또한 데이터 계층에서는 PostgreSQL을 활용해 복잡한 비즈니스 로직을 안정적으로 처리할 수 있는 확장성과 신뢰성 높은 데이터베이스 구조를 설계합니다.<br/>
저는 단순히 기술을 적용하는 것에 그치지 않고, 아키텍처 설계부터 성능 최적화, 배포 자동화까지 전체 개발 프로세스를 경험하며 지속적인 개선을 추구합니다. 특히 새로운 기술을 탐구하고 이를 실무에 적용하여, 더 나은 성능과 효율을 사용자에게 제공하는 것에 큰 보람을 느낍니다.<br/>
앞으로도 웹 프론트엔드와 시스템 프로그래밍, 데이터베이스 설계를 아우르는 풀스택 역량을 바탕으로, 다양한 프로젝트에서 의미 있는 가치를 만들어가고 싶습니다. 
                </p>
            </div>
        </section>

        <section id="contact" class="contact-section">
            <h2 class="section-title">연락처</h2>
            <div class="contact-content">
                <p>
                    <strong>이메일:</strong> newrps@gmail.com
                </p>
                <!--p>
                    <strong>GitHub:</strong> github.com/your-username
                </p-->
            </div>
        </section>
    </main>
</div>

<style>
    :root {
        --bg-color: #f8f9fa;
        --card-bg-color: #ffffff;
        --text-color: #343a40;
        --secondary-text-color: #6c757d;
        --accent-color: #007bff;
        --border-color: #e9ecef;
    }

    :global(body) {
        font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, 'Roboto', sans-serif;
        background-color: var(--bg-color);
        color: var(--text-color);
        line-height: 1.6;
        margin: 0;
        padding: 0;
    }

    .portfolio-container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px;
    }

    .main-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 20px 0;
        border-bottom: 1px solid var(--border-color);
    }

    .logo {
        font-size: 1.5em;
        font-weight: 700;
        margin: 0;
        color: var(--text-color);
    }

    .nav-menu a {
        margin-left: 20px;
        text-decoration: none;
        color: var(--secondary-text-color);
        font-weight: 500;
        transition: color 0.3s ease;
    }

    .nav-menu a:hover {
        color: var(--accent-color);
    }

    .hero-section {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 60px 0;
    }

    .hero-content {
        flex: 1;
    }

    .hero-content h2 {
        font-size: 3em;
        margin: 0;
        color: var(--text-color);
    }

    .hero-content p {
        font-size: 1.2em;
        color: var(--secondary-text-color);
    }

    .profile-card {
        background-color: var(--card-bg-color);
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        text-align: center;
        min-width: 250px;
    }

    .profile-pic {
        width: 120px;
        height: 120px;
        border-radius: 50%;
        object-fit: cover;
        margin-bottom: 15px;
    }

    .profile-info h3 {
        margin: 0;
        font-size: 1.5em;
    }

    .profile-info p {
        margin: 5px 0 0;
        color: var(--secondary-text-color);
    }

    .section-title {
        font-size: 2em;
        margin-bottom: 30px;
        color: var(--text-color);
        border-bottom: 2px solid var(--accent-color);
        display: inline-block;
        padding-bottom: 5px;
    }

    .projects-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 25px;
    }

    .project-card {
        background-color: var(--card-bg-color);
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .project-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }

    .project-image {
        width: 100%;
        height: 200px;
        object-fit: cover;
    }
    .project-image.emoji-card {
        display: flex; align-items: center; justify-content: center;
        height: 200px;
    }
    .big-emoji {
        font-size: 96px;
        line-height: 1;
        filter: drop-shadow(0 4px 8px rgba(0,0,0,0.25));
    }


    .project-content {
        padding: 20px;
    }

    .project-content h3 {
        font-size: 1.5em;
        margin-top: 0;
    }

    .project-content p {
        color: var(--secondary-text-color);
        margin-bottom: 15px;
    }

    .stack-list {
        margin-bottom: 15px;
    }

    .tech-tag {
        display: inline-block;
        background-color: #e9ecef;
        color: #495057;
        font-size: 0.8em;
        padding: 5px 10px;
        border-radius: 20px;
        margin-right: 5px;
        margin-bottom: 5px;
    }

    .project-link {
        display: inline-block;
        text-decoration: none;
        color: var(--accent-color);
        font-weight: 600;
        transition: color 0.3s ease;
    }

    .project-link:hover {
        color: #0056b3;
    }

    .about-section, .contact-section {
        padding: 40px 0;
    }

    .about-content p, .contact-content p {
        font-size: 1.1em;
        color: var(--secondary-text-color);
    }

    /* 반응형 디자인 */
    @media (max-width: 768px) {
        .main-header {
            flex-direction: column;
        }

        .nav-menu {
            margin-top: 15px;
        }

        .nav-menu a {
            margin: 0 10px;
        }

        .hero-section {
            flex-direction: column;
            text-align: center;
        }

        .profile-card {
            margin-top: 30px;
            width: 100%;
        }

        .projects-grid {
            grid-template-columns: 1fr;
        }
    }
</style>