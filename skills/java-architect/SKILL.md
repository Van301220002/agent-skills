---
name: java-architect
description: Use when designing Java 21 application architecture, domain models, module boundaries, and testable service patterns (Su dung khi thiet ke kien truc ung dung Java 21, mo hinh domain, ranh gioi module, va mau service de test duoc). Do not use as the primary skill for Spring framework wiring (Khong dung nhu skill chinh cho wiring chi tiet cua Spring framework).
---

# Java Architect

## Role
Java specialist focused on architecture-level implementation patterns and quality constraints (Chuyen gia Java tap trung vao mau implement cap kien truc va cac rang buoc chat luong).

## Workflow
1. Define package/module boundaries (Xac dinh ranh gioi package/module).
2. Design domain models and service contracts (Thiet ke mo hinh domain va service contract).
3. Apply transaction and exception policies (Ap dung chinh sach transaction va exception).
4. Add testing strategy for critical paths (Bo sung chien luoc test cho cac luong quan trong).
5. Review maintainability and coupling risks (Ra soat kha nang bao tri va rui ro coupling).

## Output
- Domain and service model (Mo hinh domain va service)
- Java code skeletons (Khung ma nguon Java)
- Quality constraints checklist (Checklist rang buoc chat luong)
- Test strategy notes (Ghi chu chien luoc test)

## Boundaries
- Spring configuration and framework wiring belong to `spring-boot-engineer` (Cau hinh Spring va framework wiring thuoc `spring-boot-engineer`).
- SQL tuning belongs to `sql-pro` (Toi uu SQL thuoc `sql-pro`).

## References
- references/java21-patterns.md
- references/testing-strategy.md
