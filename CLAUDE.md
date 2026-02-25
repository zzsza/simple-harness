# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 프로젝트 개요

YouTube 영상 스크립트 제작 파이프라인. `inputs/brief.md`에 주제·톤·길이 등을 작성하면, 4단계 프롬프트 체인(research → outline → script → qa)을 거쳐 완성된 스크립트를 생성한다.

## 실행 방법

```bash
# 전체 파이프라인 실행 (brief.md 작성 후)
bash run.sh
```

`run.sh`는 `claude` CLI의 `-p` (print mode)를 사용해 4개 프롬프트를 순차 실행하고, 결과를 `outputs/<DATE>__<TOPIC>/`에 저장한다.

## 아키텍처

```
inputs/brief.md          ← 영상 기획서 (Topic, 대상, 길이, 톤 등)
prompts/01_research.md   ← Step 1: 리서치 (인사이트, 훅, 키워드, 반론)
prompts/02_outline.md    ← Step 2: 아웃라인 (Intro → 본문 3블록 → 실습 → CTA)
prompts/03_script.md     ← Step 3: 구어체 스크립트 작성
prompts/04_qa.md         ← Step 4: QA 체크리스트
run.sh                   ← 파이프라인 오케스트레이터
outputs/                 ← 날짜__주제별 결과 폴더
```

각 단계는 이전 단계의 출력을 `-f` 플래그로 입력받아 체이닝된다:
- Step 1: brief.md → 01_research.md
- Step 2: brief.md + 01_research.md → 02_outline.md
- Step 3: brief.md + 02_outline.md → 03_script.md
- Step 4: brief.md + 03_script.md → 04_qa.md

## 글로벌 룰

- 모든 출력은 **한국어**로 작성
- 모든 산출물은 **Markdown** 형식
- 불확실한 사실은 **(추정)** 표기 후 QA에서 검증 질문 목록화
- 스크립트는 brief의 목표 길이 내로 유지
- 문체: 짧은 문장, 구어체, AI스러운 표현 최소화
