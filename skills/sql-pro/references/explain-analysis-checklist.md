# EXPLAIN Analysis Checklist (Checklist phan tich EXPLAIN)

- Check scan types (seq/index/bitmap) (Kiem tra loai scan)
- Compare estimated rows vs actual rows (So sanh so dong uoc luong va thuc te)
- Check join order and join method (Kiem tra thu tu join va phuong phap join)
- Validate sort/hash memory usage (Xac thuc muc su dung bo nho sort/hash)
- Identify top-cost operators (Xac dinh cac operator ton chi phi cao)
- Validate index usage and coverage (Xac thuc su dung index va do bao phu)
