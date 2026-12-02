# D2C Skincare Analytics — Supply Chain, Reverse Logistics, RTO & Margin Recovery

End-to-end Dockerized data audit, root-cause diagnostics, operational optimization, and 4-page Power BI Dashboard for the **D2C Skincare Analytics Dataset**.

---

## 1. Repository Structure

```text
Project 5/
├── Dockerfile                        # Python 3.11 + JupyterLab + data science stack
├── docker-compose.yml                # Live JupyterLab service + batch audit runner profile
├── requirements.txt                  # Reproducible Python dependencies
├── D2C Skincare Analytics Dataset/   # Raw source CSVs (Customers, Products, Orders, Order_Items, Returns, Reviews)
├── notebooks/
│   └── D2C_Skincare_Data_Audit_and_Solutions.ipynb   # Executed Jupyter audit, models, charts & solutions
├── data/processed/                   # Reconciled star-schema tables & summary outputs for Power BI
├── reports/
│   ├── D2C_Skincare_Data_Audit_and_Solutions.html    # Exported HTML audit report
│   └── figures/                      # Diagnostic & recovery bridge charts (PNG)
├── scripts/
│   ├── generate_notebook.py          # Programmatic notebook builder
│   ├── build_pbip.py                 # Generates Power BI Project (.pbip + TMDL + PBIR)
│   └── validate_pbip.py              # Validates PBIP/PBIR schemas, TMDL types & visual bindings
└── powerbi/
    ├── D2C_Skincare_Performance.pbip
    ├── D2C_Skincare_Performance.SemanticModel/       # TMDL model (11 tables, 9 relationships, 49 DAX measures)
    └── D2C_Skincare_Performance.Report/              # 4-page PBIR dashboard (58 visuals + custom theme)
```

---

## 2. Quick Start (Docker Installation & Execution)

### Launch JupyterLab in Docker
```bash
docker compose up -d --build jupyter
```
Open JupyterLab at **http://127.0.0.1:8888/lab/tree/notebooks/D2C_Skincare_Data_Audit_and_Solutions.ipynb**

### Re-run Full Audit Notebook & HTML Export via Docker
```bash
docker compose --profile batch run --rm audit-runner
```

### Rebuild & Schema-Validate Power BI Project inside Docker
```bash
docker compose run --rm jupyter bash -c "python scripts/build_pbip.py && python scripts/validate_pbip.py"
```

---

## 3. Opening the Power BI Dashboard

Open **`powerbi/D2C_Skincare_Performance.pbip`** in **Power BI Desktop** (supports PBIP + TMDL + PBIR) and click **Refresh** if prompted to load local CSVs from `data/processed/`.

### Dashboard Pages
1. **Executive Margin & Overview**: MRP-to-Net Economic Margin waterfall (`51.99%` observed GM -> `33.17%` true contribution -> `42.0%` post-fix target), monthly P&L trend, fulfillment mix, channel economics.
2. **SKU & Dead Stock**: 28-SKU inventory Days of Supply vs 24-month shelf life (`28/28` SKUs exceed 730 days; `₹10.36L` excess capital over 180d target), margin vs return-rate scatter, and 8 dead-stock regimen bundles priced `>= ₹799`.
3. **Reverse Logistics & RTO**: COD return spike (`9.68%` vs `5.95%` prepaid), `65` zombie `In Transit` shipments (`>30d`), return-reason economic loss (`64.6%` preventable), `Under Review` SLA queue (`381.9` avg days pending), and RTO triage bands.
4. **Last-Mile SLA & Audit**: City-level `>5d` SLA breach leaderboard (Coimbatore `48.7%`, Kochi `38.1%`, Noida `37.3%`, Indore `37.0%`), delivery-delay rating decay (`4.04★` -> `3.57★`), regional hub reroute plan, and the complete Data Audit anomaly log.

