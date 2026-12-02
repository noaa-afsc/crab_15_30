library(flextable)
library(officer)
library(here)

model_table <- tibble::tribble(
  ~"Model ID", ~"Response Type", ~"Family & Link", ~"Mean / Linear Predictor Formula", ~"Dispersion / Precision Formula", ~"Offset & Weights",
  "OLS1", "Ratio (ln φᵢ)", "Gaussian (identity)", "E[ln φᵢ] = β₀", "σ²", "None (Post-hoc 0.5σ² BC for mean)",
  "LN1", "Ratio (φᵢ)", "Lognormal (identity)", "μᵢ = β₀", "σ²", "None",
  "LN2", "Ratio (φᵢ)", "Lognormal (identity)", "μᵢ = β₀ + β₁xᵢ", "σ²", "None",
  "LN3", "Ratio (φᵢ)", "Lognormal (identity)", "μᵢ = β₀ + β₁xᵢ + β₂xᵢ²", "σ²", "None",
  "BI1", "Proportion (C₁₅,ᵢ | nᵢ)", "Binomial (logit)", "logit(pᵢ) = β₀ + O₁₅/₃₀,ᵢ", "—", "Offset: O₁₅/₃₀,ᵢ",
  "BI2", "Proportion (C₁₅,ᵢ | nᵢ)", "Binomial (logit)", "logit(pᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "—", "Offset: O₁₅/₃₀,ᵢ",
  "BI3", "Proportion (C₁₅,ᵢ | nᵢ)", "Binomial (logit)", "logit(pᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "—", "Offset: O₁₅/₃₀,ᵢ",
  "BB1", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀", "Offset: O₁₅/₃₀,ᵢ",
  "BB2", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀", "Offset: O₁₅/₃₀,ᵢ",
  "BB3", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀", "Offset: O₁₅/₃₀,ᵢ",
  "BB4", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ", "Offset: O₁₅/₃₀,ᵢ",
  "BB5", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ", "Offset: O₁₅/₃₀,ᵢ",
  "BB6", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ", "Offset: O₁₅/₃₀,ᵢ",
  "BB7", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ + γ₂xᵢ²", "Offset: O₁₅/₃₀,ᵢ",
  "BB8", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ + γ₂xᵢ²", "Offset: O₁₅/₃₀,ᵢ",
  "BB9", "Proportion (C₁₅,ᵢ | nᵢ)", "Beta-binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ + γ₂xᵢ²", "Offset: O₁₅/₃₀,ᵢ",
  "CCR_BI1", "CCR (rᵢ)", "Binomial (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "—", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BI2", "CCR (rᵢ)", "Binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "—", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BI3", "CCR (rᵢ)", "Binomial (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "—", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB1", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB2", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB3", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB4", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB5", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB6", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB7", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ + γ₂xᵢ²", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB8", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ + γ₂xᵢ²", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "CCR_BB9", "CCR (rᵢ)", "Beta (logit)", "logit(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₁₅/₃₀,ᵢ", "ln(φᵢ) = γ₀ + γ₁xᵢ + γ₂xᵢ²", "Offset: O₁₅/₃₀,ᵢ; wᵢ = √xᵢ",
  "PO1", "Count (C₃₀,ᵢ)", "Poisson (log)", "ln(μᵢ) = β₁xᵢ + O₃₀,ᵢ", "—", "Offset: O₃₀,ᵢ",
  "PO2", "Count (C₃₀,ᵢ)", "Poisson (log)", "ln(μᵢ) = β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "—", "Offset: O₃₀,ᵢ",
  "PO3", "Count (C₃₀,ᵢ)", "Poisson (log)", "ln(μᵢ) = β₀ + β₁xᵢ + O₃₀,ᵢ", "—", "Offset: O₃₀,ᵢ",
  "PO4", "Count (C₃₀,ᵢ)", "Poisson (log)", "ln(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "—", "Offset: O₃₀,ᵢ",
  "NB1", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₁xᵢ + O₃₀,ᵢ", "ln(θᵢ) = ν₀", "Offset: O₃₀,ᵢ",
  "NB2", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "ln(θᵢ) = ν₀", "Offset: O₃₀,ᵢ",
  "NB3", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₀ + β₁xᵢ + O₃₀,ᵢ", "ln(θᵢ) = ν₀", "Offset: O₃₀,ᵢ",
  "NB4", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "ln(θᵢ) = ν₀", "Offset: O₃₀,ᵢ",
  "NB5", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₁xᵢ + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ", "Offset: O₃₀,ᵢ",
  "NB6", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ", "Offset: O₃₀,ᵢ",
  "NB7", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₀ + β₁xᵢ + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ", "Offset: O₃₀,ᵢ",
  "NB8", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ", "Offset: O₃₀,ᵢ",
  "NB9", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₁xᵢ + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ + ν₂xᵢ²", "Offset: O₃₀,ᵢ",
  "NB10", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ + ν₂xᵢ²", "Offset: O₃₀,ᵢ",
  "NB11", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₀ + β₁xᵢ + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ + ν₂xᵢ²", "Offset: O₃₀,ᵢ",
  "NB12", "Count (C₃₀,ᵢ)", "Neg. Binomial nbinom1 (log)", "ln(μᵢ) = β₀ + β₁xᵢ + β₂xᵢ² + O₃₀,ᵢ", "ln(θᵢ) = ν₀ + ν₁xᵢ + ν₂xᵢ²", "Offset: O₃₀,ᵢ"
)

ft <- flextable(model_table) |>
  theme_booktabs() |>
  font(fontname = "Arial", part = "all") |>
  fontsize(size = 8.5, part = "all") |>
  bold(part = "header") |>
  merge_v(j = c("Response Type", "Family & Link")) |>
  valign(valign = "top", part = "body") |>
  autofit()

doc <- read_docx() |>
  body_end_section_landscape() |>
  body_add_flextable(ft)

print(doc, target = here::here("plots", "candidate_models_table.docx"))
