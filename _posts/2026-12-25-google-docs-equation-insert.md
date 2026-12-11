---
title: "구글 독스 수식 입력 — 삽입 메뉴의 '등식', 백슬래시 명령, 안 되는 것"
date: 2026-12-25 09:00:00 +0900
categories: [Google Docs, 사용법]
tags: [google-docs, 구글-독스, 수식, 등식, 수식-편집기, latex, latexflow]
math: false
pin: false
description: "구글 독스(Google Docs™)에서 수식은 삽입 메뉴의 '등식'으로 넣습니다. 수식 상자를 여는 법, \\frac·\\pi 같은 백슬래시 명령으로 빠르게 입력하는 법, 기호 메뉴, 그리고 수식 상자로 만들 수 없는 행렬·경우 나누기를 무료 애드온으로 넣는 법까지 실제 문서에서 확인한 순서대로 정리합니다."
---

<!-- R318 (web, 2026-12-11). Target keyword: 구글 독스 수식 / google docs 수식 / 구글독스 수식 [SC 3+2+2, pos 10-15] (10-28 keyword study). Closest pages: 09-13 (add-on install, to be retitled 구글 독스 LaTeX 사용법) and 09-17 (what the editor stores); this one is the built-in box for Korean readers. Checked 2026-12-11 on the test account, Korean UI: 삽입 menu has 등식 as its own item; 기호 holds 그림 이모티콘 and 특수문자; toolbar menus 그리스 문자 / 기타 연산 / 관계 / 수학 작업 / 화살표; 수학 작업 has no matrix or cases. -->

구글 독스(Google Docs™)에서 수식을 넣으려면 **삽입 → 등식** 을 누르고, 나타난 수식 상자에 `\frac`, `\pi` 같은 백슬래시 명령을 입력한 뒤 스페이스를 누르면 됩니다. 메뉴 이름이 '수식' 이 아니라 **등식** 이라서 처음에는 찾기 어렵습니다.

수식 상자로 만들 수 없는 행렬·경우 나누기(cases)·여러 줄 정렬은 LaTeX 로 쓰고 무료 애드온으로 넣는 방법이 있고, 글 끝에서 다룹니다. 아래 화면은 2026년 12월 11일 한국어 화면의 구글 독스에서 확인한 것입니다.

## 1. 수식 상자 열기

1. 수식을 넣을 자리에 커서를 둡니다.
2. 메뉴에서 **삽입** 을 엽니다.
3. **등식** 을 누릅니다.

![구글 독스 삽입 메뉴. 이미지, 표, 템플릿, 스마트 칩, 전자 서명, 링크, 그리기, 차트, 기호 다음에 등식이 있고, 등식 항목에 빨간 상자가 쳐져 있습니다. 그 아래로 탭, 가로줄, 나누기, 북마크, 페이지 요소, 댓글이 이어집니다.](/assets/img/posts/2026-12-25-google-docs-equation-insert/01-insert-menu.webp){: width="330" }
_삽입 메뉴의 '등식' 이 수식 상자를 엽니다._

커서 자리에 작은 수식 상자가 생기고, 도구 모음 아래에 **새 등식** 과 기호 메뉴가 있는 줄이 나타납니다. '기호' 메뉴에는 그림 이모티콘과 특수문자만 있고, 수식은 들어 있지 않습니다.

## 2. 백슬래시 명령으로 빠르게 입력하기

수식 상자 안에서는 LaTeX 와 같은 이름의 명령을 쓸 수 있습니다. 명령을 입력하고 **스페이스** 를 누르면 기호나 틀로 바뀝니다.

1. `S=\pi` 를 입력하고 스페이스를 누르면 `\pi` 가 π 로 바뀝니다.
2. `r` 다음에 `^` 를 누르면 위첨자 칸이 생깁니다. `2` 를 입력하고 **오른쪽 방향키** 로 칸에서 나옵니다.
3. `\frac` 을 입력하고 스페이스를 누르면 분수 틀이 생깁니다. 분자 `d` 를 입력하고 오른쪽 방향키로 분모 칸에 가서 `2` 를 입력합니다.
4. 수식이 끝나면 오른쪽 방향키로 상자 밖으로 나오거나, 수식 밖을 클릭합니다.

![구글 독스 문서를 200% 로 확대한 화면. "원의 넓이:" 뒤의 수식 상자 안에 S = πr², r = d/2 가 들어 있습니다.](/assets/img/posts/2026-12-25-google-docs-equation-insert/02-typed.webp){: width="385" }
_`S=\pi r^2, r=\frac d2` 를 위 순서대로 입력한 결과._

명령 이름은 LaTeX 와 같습니다: `\alpha`, `\beta`, `\sum`, `\int`, `\sqrt`, `\le`, `\ge`, `\infty` 등. 자주 쓰는 명령은 [구글 독스 수식 편집기 명령 모음(영어)](/blog/en/posts/google-docs-equation-editor-cheat-sheet/)에 정리해 두었습니다.

## 3. 명령이 기억나지 않을 때: 기호 메뉴

**새 등식** 옆의 메뉴 다섯 개(그리스 문자, 기타 연산, 관계, 수학 작업, 화살표)에서 기호와 틀을 골라 넣을 수 있습니다. 분수·루트·첨자·적분·합·극한 같은 틀은 **수학 작업** 에 있습니다.

![수식 도구 모음의 수학 작업 메뉴(빨간 상자)를 연 화면. 분수, 제곱근, n제곱근, 아래·위첨자, 윗줄, 모자, 큰 교집합·합집합·곱, 괄호 세 종류, 절댓값 막대, 적분 두 종류, 합, 극한이 있습니다. 행렬이나 경우 나누기 틀은 없습니다.](/assets/img/posts/2026-12-25-google-docs-equation-insert/03-palette.webp){: width="410" }
_수학 작업 메뉴. 행렬과 경우 나누기 틀은 없습니다._

## 4. 수식 상자로 안 되는 것

- **행렬**: 메뉴에 행렬 틀이 없고, `\begin{pmatrix}` 같은 명령도 바뀌지 않습니다.
- **경우 나누기(cases)**: 중괄호 하나로 여러 줄을 묶는 틀이 없습니다.
- **여러 줄 정렬**: 수식 상자 안에서 Enter 를 누르면 줄이 바뀌는 대신 상자 밖으로 나옵니다. 등호를 맞추는 우회법은 [Google Docs™ 에서 수식 정렬하기(영어)](/blog/en/posts/align-equations-in-google-docs/)에 있습니다.

## 5. 행렬·경우 나누기는 LaTeX 로 넣기

이런 수식은 LaTeX 로 한 줄에 쓰고 무료 LaTeXFlow 애드온으로 넣으면 됩니다.

1. [Google Workspace Marketplace 에서 LaTeXFlow 설치](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=google-docs-equation-insert) (처음 한 번. 설치와 첫 실행은 [구글 독스 LaTeX 사용법](/blog/posts/latexflow-addon-install-first-conversion/)에 있습니다).
2. **확장 프로그램 → LaTexFlow → Open Equation Panel** 로 사이드바를 엽니다.
3. 문서에서 수식이 들어갈 자리를 클릭합니다.
4. **Equation** 탭의 입력 칸에 LaTeX 를 붙여 넣습니다. 예: `f(x) = \begin{cases} x^2 & x \ge 0 \\ -x & x < 0 \end{cases}`
5. 미리보기를 확인하고 **Insert into Docs** 를 누릅니다.

![LaTeXFlow 사이드바의 Equation 탭. 입력 칸에 cases 환경으로 쓴 f(x) 가 있고, 그 아래 미리보기에 중괄호로 묶인 두 경우(x ≥ 0 일 때 x², x < 0 일 때 −x)와 Insert into Docs 버튼이 빨간 상자 안에 있습니다.](/assets/img/posts/2026-12-25-google-docs-equation-insert/04-addon-cases.webp){: width="310" }
_수식 상자로는 만들 수 없는 경우 나누기를 LaTeX 한 줄로._

문서에 이미 `$…$` 로 적어 둔 LaTeX 가 여러 개라면 **Scan** 탭의 **Scan Document** → **Convert All** 로 한 번에 바꿀 수 있습니다.

## 6. 자주 묻는 질문

**구글 독스 수식 메뉴는 어디에 있나요?**
**삽입 → 등식** 입니다. '기호' 메뉴 안에는 없습니다.

**수식에 번호를 붙일 수 있나요?**
수식 상자에는 번호 기능이 없습니다. 탭 정지로 오른쪽 끝에 번호를 두는 방법은 [How to Number Equations in Google Docs™(영어)](/blog/en/posts/number-equations-in-google-docs/)에 있습니다.

**챗지피티에서 복사한 수식은 어떻게 넣나요?**
복사 버튼으로 복사해 붙여 넣으면 일부는 구글 독스가 스스로 수식으로 바꾸고, 남은 LaTeX 는 애드온의 Scan 으로 바꿉니다. 자세한 순서는 [구글 독스에 수식 붙여 넣기](/blog/posts/google-docs-paste-math-chatgpt/)에 있습니다.

## 정리

간단한 수식은 **삽입 → 등식** 에서 백슬래시 명령으로 입력하고, 행렬·경우 나누기처럼 수식 상자로 안 되는 것은 LaTeX 로 써서 애드온의 Equation 탭으로 넣으면 됩니다.

애드온 설치: [LaTeXFlow for Google Docs™](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=google-docs-equation-insert)
