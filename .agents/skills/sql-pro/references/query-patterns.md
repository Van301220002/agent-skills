# Query Patterns (Mau query)

- Prefer set-based operations over row-by-row logic (Uu tien xu ly set-based thay vi tung dong)
- Filter early before large joins (Loc som truoc cac phep join lon)
- Use EXISTS for existence checks (Dung EXISTS de kiem tra su ton tai)
- Use CTEs for readability when it does not degrade plans (Dung CTE de de doc khi khong lam xau execution plan)
- Avoid SELECT * in production queries (Tranh SELECT * trong query production)
