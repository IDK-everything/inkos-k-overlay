---
name: inkos-k-overlay
description: |
  원본 InkOS(`Narcooo/inkos`)를 수정하지 않고 한국어 소설·웹소설 품질을 확보하기 위한 오버레이 스킬.
  DeepSeek Harness(`dsh`), Antigravity, OpenCode, Claude Code, Codex에서 `inkos` CLI 및 내장 스킬을 호출할 때
  `--lang ko`, 한국어 문체·분량 규칙, 한국어 탈AI투(anti-detect/polish) 기준을 Work 제약 조건으로 주입합니다.
  트리거: inkos, 잉코스, inkos 한국어, 장편 집필, 이어쓰기, 회차 리비전, 소설 검수, 탈AI투.
---

# InkOS K-Overlay — 원본 무수정 한국어 래퍼 스킬

원본 `Narcooo/inkos`의 *"User intent, current Work constraints, established facts, and explicit prohibitions outrank model defaults"* 계약을 활용해, **InkOS 소스 코드를 포크·수정하지 않고** 한국어 소설·웹소설 창작 품질을 끌어올립니다.

## 필수 오버레이 규칙

1. **언어 고정 (`--lang ko`)**
   - 새 작품 생성 시 항상 `--lang ko`를 명시합니다.
     ```bash
     inkos book create --title "작품명" --genre other --lang ko
     ```
   - 기존 작품이 다른 언어 기본값으로 열려 있으면 Work 제약 조건에 *"모든 산출물(기획·개요·본문·리뷰·요약)은 자연스러운 한국어로 작성"*을 명시적으로 주입합니다.

2. **분량 및 호흡 기본값 (사용자 별도 지시 우선)**
   - 한국 웹소설 표준: **회차당 공백 포함 4,500~5,500자** (모바일 가독성을 위해 한 문단 1~3문장 중심)
   - 대화 비중 40% 이상 권장(장르별 조정 가능)
   - 매 화 마지막 문단은 다음 화 열람 욕구를 유발하는 **엔딩 후킹**으로 마무리

3. **한국어 스타일·탈AI투 제약 주입**
   - 기획·집필·수정 시 아래 문서를 Work 제약/스타일 가이드로 참조합니다:
     - 문체·장르·호흡 규칙: [references/ko-style-guide.md](references/ko-style-guide.md)
     - 한국어 AI투·번역투 제거 규칙: [references/ko-deslop.md](references/ko-deslop.md)
   - 사용자의 고유 문체 샘플(Voice DNA)이 제공되면 `ko-deslop.md`의 **Protect List**로 우선 보호합니다.

4. **InkOS CLI / 내장 스킬 연동 워크플로**
   - **집필**: `inkos write next <book-id> --count 1`
   - **검수**: `inkos review <book-id>` 또는 `@inkos-story-review` 실행 시 한국어 자연스러움, 번역투, 화별 후킹 여부를 함께 점검
   - **수정**:
     - 국소 교정: `inkos revise <book-id> <chapter> --mode spot-fix`
     - 표면 문체 다듬기: `inkos revise <book-id> <chapter> --mode polish`
     - 탈AI투 전용 정리: `inkos revise <book-id> <chapter> --mode anti-detect` (`references/ko-deslop.md` 기준 적용)
     - 구조 재편: `inkos revise <book-id> <chapter> --mode rework` (사용자 명시 요청 시에만)
   - **내보내기**: `inkos export <book-id> --format epub`

5. **운영·API 주의사항**
   - 동시 요청 제한이 있는 API 키(예: CoralBricks 동시 1건 제한) 사용 시 병렬 호출을 피하고 `--count 1` 순차 실행을 권장합니다.
   - `inkos` CLI가 미설치 상태라면 임의로 가짜 실행 결과를 만들지 말고, `npm i -g @actalk/inkos` 설치 필요 여부를 먼저 안내합니다.
   - 원본 계약 유지: 실제 저장·수정은 `ActionResult` / 아티팩트 리비전으로 확인된 것만 보고하며, 리뷰 결과를 근거로 사용자 동의 없이 자동 재작성하지 않습니다.

## 업데이트 원칙
- **InkOS 본체**: `npm update -g @actalk/inkos` (또는 원본 레포 `git pull`)로 충돌 없이 최신화
- **한국어 레이어**: 이 레포(`inkos-k-overlay`)만 `git pull`하여 문체·탈AI투 규칙을 독립 관리
