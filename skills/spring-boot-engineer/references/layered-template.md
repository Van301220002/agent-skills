# Layered Template (Mau phan lop)

- Controller: HTTP boundary + validation (Controller: bien HTTP + validation)
- Service: business logic + transaction boundary (Service: business logic + bien transaction)
- Repository: persistence access only (Repository: chi truy cap persistence)
- DTOs: request/response contracts (DTO: hop dong request/response)
- Advice: centralized error translation (Advice: chuyen doi loi tap trung)
