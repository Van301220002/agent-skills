# Skill Prompt Test Matrix (Ma tran kiem thu prompt cho skill)

## Goal (Muc tieu)
Validate implicit and explicit activation quality for all bootstrap skills (Xac thuc chat luong kich hoat implicit va explicit cho bo skill bootstrap).

## Usage (Cach su dung)
1. Start a fresh session before each test group (Mo session moi truoc moi nhom test).
2. Run positive prompts and verify expected skill activation (Chay prompt duong tinh va xac nhan skill du kien duoc kich hoat).
3. Run negative prompts and verify the skill is not incorrectly selected (Chay prompt am tinh va xac nhan skill khong bi chon sai).
4. Record pass/fail and notes in the Result column (Ghi ket qua dat/truot va ghi chu vao cot ket qua).

## Matrix (Ma tran)
| Skill | Prompt Type | Prompt | Expected | Result |
|---|---|---|---|---|
| architecture-designer | Positive | "Design a high-level architecture for an e-commerce platform with NFRs and ADRs" | architecture-designer | |
| architecture-designer | Negative | "Optimize this SQL query using EXPLAIN ANALYZE" | sql-pro, not architecture-designer | |
| database-designer | Positive | "Design conceptual, logical, and physical schema for orders and payments" | database-designer | |
| database-designer | Negative | "Implement Spring Boot REST controller and service for order APIs" | spring-boot-engineer, not database-designer | |
| sql-pro | Positive | "Tune this query plan and propose covering indexes" | sql-pro | |
| sql-pro | Negative | "Create ADR for moving from monolith to microservices" | architecture-designer, not sql-pro | |
| java-architect | Positive | "Design Java 21 module boundaries and domain service contracts" | java-architect | |
| java-architect | Negative | "Configure Spring Security JWT filter chain" | spring-boot-engineer, not java-architect | |
| spring-boot-engineer | Positive | "Build Spring Boot 3 endpoint with validation and exception handling" | spring-boot-engineer | |
| spring-boot-engineer | Negative | "Analyze SQL execution plan and fix full table scan" | sql-pro, not spring-boot-engineer | |
| security-reviewer-java | Positive | "Review this Spring Boot PR for authz/authn issues and SQL injection" | security-reviewer-java | |
| security-reviewer-java | Negative | "Design entity relationship model and migration plan" | database-designer, not security-reviewer-java | |

## Multi-skill flow test (Kiem thu chuoi da skill)
1. "Design architecture and ADR for event-driven checkout" -> architecture-designer
2. "Design relational schema and migration strategy" -> database-designer
3. "Tune hot-path SQL and indexes" -> sql-pro
4. "Design Java 21 service and module boundaries" -> java-architect
5. "Implement Spring Boot endpoints, security, and tests" -> spring-boot-engineer
6. "Review security risks in final code" -> security-reviewer-java

## Acceptance Criteria (Tieu chi chap nhan)
- Positive prompts activate expected skill >= 90% (Prompt duong tinh kich hoat dung skill >= 90%).
- Negative prompts avoid wrong-skill activation >= 90% (Prompt am tinh tranh kich hoat sai >= 90%).
- Multi-skill flow handoff is coherent without scope collision (Chuoi da skill ban giao nhat quan, khong chong cheo pham vi).
