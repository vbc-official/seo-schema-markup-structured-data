# Implementing Validated JSON-LD Schema for Rich Search Results (Triển khai Schema JSON-LD chuẩn xác cho kết quả tìm kiếm nâng cao)

> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-schema-markup-structured-data` | **License:** MIT

- **EN:** Authors, nests, and validates Schema.org JSON-LD structured data for articles, products, FAQs, local businesses, and organizations while strictly matching visible page content.
- **VI:** **Triển khai Schema JSON-LD chuẩn xác cho kết quả tìm kiếm nâng cao** - Biên soạn, lồng ghép và kiểm thử dữ liệu có cấu trúc Schema.org JSON-LD cho bài viết, sản phẩm, FAQ, doanh nghiệp địa phương và tổ chức, đảm bảo khớp hoàn toàn với nội dung hiển thị.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Implementing Validated JSON-LD Schema for Rich Search Results** (**Triển khai Schema JSON-LD chuẩn xác cho kết quả tìm kiếm nâng cao**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Adding rich-result eligibility (Product pricing/ratings, Article author/dates, Breadcrumbs, Organization, LocalBusiness) to key templates.
- Fixing Structured Data errors or warnings flagged in Google Search Console or Rich Results Test.
- Building an interconnected `@graph` entity model linking WebPage, Organization, Author, and Product via `@id`.
- Auditing third-party SEO plugin schema output for duplicate, conflicting, or spammy markup.

**Sample Prompts (EN / VI):**
- *"Use `seo-schema-markup-structured-data` to execute Implementing Validated JSON-LD Schema for Rich Search Results for my current project."*
- *"Áp dụng skill `seo-schema-markup-structured-data` (Triển khai Schema JSON-LD chuẩn xác cho kết quả tìm kiếm nâng cao) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Implementing Validated JSON-LD Schema for Rich Search Results."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Always use JSON-LD over Microdata or RDFa for maintainability and clean separation from DOM styling.
- Every property in JSON-LD must accurately reflect visible, user-facing content on that exact page; never mark up hidden or fabricated claims.
- Connect entities cleanly using stable `@id` URIs inside a unified `@graph` rather than emitting disconnected script blocks.
- Validate both Google Rich Results eligibility and Schema.org syntax before shipping to production.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Page Type & Template** | Target template (Article, Product, SoftwareApplication, FAQPage, HowTo, LocalBusiness, Event, BreadcrumbList). |
| **Visible Page Data Fields** | Exact values rendered on the page (title, author, publish/modified date, price, currency, availability, SKU, rating). |
| **Canonical Entity URLs** | Site base URL, organization logo URL, social `sameAs` links, and author profile URLs. |
| **Existing Schema Output** | Current JSON-LD blocks emitted by CMS plugins or custom code to detect conflicts. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Page Type & Template": "<Target template (Article, Product, SoftwareAppli>",
  "Visible Page Data Fields": "<Exact values rendered on the page (title, author>",
  "Canonical Entity URLs": "<Site base URL, organization logo URL, social `sa>",
  "Existing Schema Output": "<Current JSON-LD blocks emitted by CMS plugins or>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Select Eligible Schema Types
  - Match the page's primary visible purpose to supported Google Rich Result types and Schema.org vocabularies.
  - Exclude deprecated or restricted types where the site does not qualify (for example, `FAQPage` restricted to authoritative gov/health sites for rich results, though still valid for entity clarity).

### Step 2: Design Unified @graph Entity Relationships
  - Define stable `@id` anchors (such as `https://example.com/#organization`, `https://example.com/page/#article`).
  - Link `WebPage`, `BreadcrumbList`, `Article`/`Product`, and `Person`/`Organization` nodes cleanly.

### Step 3: Author Valid JSON-LD Payload
  - Populate all required and recommended properties using ISO-8601 dates, ISO-4217 currency codes, and absolute HTTPS URLs.
  - Remove any unrendered stub fields or null values that trigger parser warnings.

### Step 4: Verify Visible Content Parity
  - Cross-check every JSON-LD claim (author name, price, review count, FAQ Q&A) against the visible DOM.
  - Eliminate duplicate schema blocks generated by overlapping CMS plugins.

### Step 5: Validate and Monitor Post-Deploy
  - Test rendered HTML in Google Rich Results Test and Schema.org Validator with zero errors.
  - Monitor Search Console Enhancements reports after deployment to confirm valid item detection.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Parity Rule: If a user cannot see the price, review, or FAQ on the page, do not put it in JSON-LD.
- Date Format: Always use full ISO-8601 with timezone (`YYYY-MM-DDTHH:MM:SSZ`) for `datePublished` and `dateModified`.
- Single Source Rule: Emit one consolidated `@graph` JSON-LD block per page instead of 4 conflicting plugin snippets.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Marking up fake or self-serving 5-star `AggregateRating` without genuine, visible third-party or verified customer reviews.
- [!] Hardcoding template JSON-LD values so every blog post outputs the same `datePublished` or `headline`.
- [!] Using relative URLs in `image`, `url`, or `@id` fields.

### Verification Checklist
- [ ] Production-ready JSON-LD `@graph` template with dynamic field bindings documented.
- [ ] Visible-content parity verification table mapping each JSON-LD property to its DOM element.
- [ ] Zero-error validation confirmation from Schema.org Validator and Google Rich Results Test.
- [ ] Cleanup plan for any redundant or conflicting CMS schema plugins.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/seo-schema-markup-structured-data.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\seo-schema-markup-structured-data` (Windows) or `~/.gemini/config/plugins/seo-schema-markup-structured-data` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/seo-schema-markup-structured-data/` into `.agents/skills/seo-schema-markup-structured-data` or `.claude/skills/seo-schema-markup-structured-data`.

### Repository Layout / Cấu trúc tệp
```text
seo-schema-markup-structured-data/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/seo-schema-markup-structured-data/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
