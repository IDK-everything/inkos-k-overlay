# inkos-k-overlay

원본 [`Narcooo/inkos`](https://github.com/Narcooo/inkos)를 포크·수정하지 않고, 최신 업데이트를 충돌 없이 유지하면서 **한국어 소설·웹소설 품질 규칙을 덮어씌우는(Overlay) 스킬**입니다.

## 왜 포크 대신 오버레이인가?
- `Narcooo/inkos`는 업데이트가 활발해 내부 프롬프트 파일을 직접 수정하면 매 패치마다 병합 충돌이 발생합니다.
- InkOS 공식 `SKILL.md` 계약상 **"사용자 의도, Work 제약 조건, 명시적 금지 사항이 모델 기본값보다 우선"**하므로, 외부 스킬 레이어에서 `--lang ko`와 한국어 문체·탈AI투 규칙을 주입하는 방식이 유지보수와 품질 모두에 유리합니다.

## 구성 파일
- `SKILL.md`: `inkos` CLI / 내장 스킬 호출 시 `--lang ko`, 분량 기준, 순차 실행 등을 강제하는 오버레이 스킬
- `references/ko-style-guide.md`: 한국 웹소설·문학·라노벨 문체 및 황금 3화 장르 리듬
- `references/ko-deslop.md`: 한국어 AI투·번역투 정밀 제거 체크리스트 (`stop-slop` + Protect List 반영)
- `install.ps1`: 여러 하네스 스킬 경로에 Junction/복사로 설치

## 설치 및 업데이트 (Windows)

```powershell
git clone https://github.com/IDK-everything/inkos-k-overlay.git
cd inkos-k-overlay
.\install.ps1
```

- 아직 폴더가 없는 하네스까지 모두 미리 생성: `.\install.ps1 -All`
- Junction 대신 복사 설치: `.\install.ps1 -Copy`
- **원본 InkOS 업데이트**: `npm update -g @actalk/inkos`
- **한국어 오버레이 업데이트**: 이 폴더에서 `git pull` (Junction 연결 시 모든 하네스에 즉시 반영)

## 지원 하네스 경로
- **Antigravity (`agy`)**: `~/.gemini/config/skills/inkos-k-overlay`
- **DeepSeek Harness (`dsh`)**: `~/.dsh/skills/inkos-k-overlay`
- **OpenCode**: `~/.config/opencode/skills/inkos-k-overlay`
- **Claude Code**: `~/.claude/skills/inkos-k-overlay`
- **Codex**: `~/.codex/skills/inkos-k-overlay`
