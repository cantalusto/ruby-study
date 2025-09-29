# app/services/ir_calculator.rb
class IrCalculator
  # TABELA MENSAL A PARTIR DE MAIO/2025 (Fonte: Receita Federal - Tributação de 2025)
  MONTHLY_BRACKETS = [
    { upper: 2_428.80, rate: 0.0,   deduction: 0.0 },
    { upper: 2_826.65, rate: 0.075, deduction: 182.16 },
    { upper: 3_751.05, rate: 0.15,  deduction: 394.16 },
    { upper: 4_664.68, rate: 0.225, deduction: 675.49 },
    { upper: Float::INFINITY, rate: 0.275, deduction: 908.73 }
  ].freeze

  MONTHLY_DEPENDENT = 189.59  # dedução mensal por dependente

  # TABELA ANUAL (a partir do exercício 2026 — ano-calendário 2025)
  ANNUAL_BRACKETS = [
    { upper: 28_467.20, rate: 0.0,   deduction: 0.0 },
    { upper: 33_919.80, rate: 0.075, deduction: 2_135.04 },
    { upper: 45_012.60, rate: 0.15,  deduction: 4_679.03 },
    { upper: 55_976.16, rate: 0.225, deduction: 8_054.97 },
    { upper: Float::INFINITY, rate: 0.275, deduction: 10_853.78 }
  ].freeze

  ANNUAL_DEPENDENT = 2_275.08

  def initialize(gross:, inss:, dependents: 0, other_deductions: 0)
    @gross = to_decimal(gross)
    @inss = to_decimal(inss)
    @dependents = dependents.to_i
    @other = to_decimal(other_deductions)
  end

  # calcula IR mensal (IRRF) — entradas são valores mensais
  def calculate_monthly
    base = @gross - @inss - (@dependents * MONTHLY_DEPENDENT) - @other
    base = 0.0 if base < 0.0

    bracket = MONTHLY_BRACKETS.find { |b| base <= b[:upper] }
    tax = (base * bracket[:rate]) - bracket[:deduction]
    tax = 0.0 if tax < 0.0

    {
      mode: :monthly,
      gross: round(@gross),
      inss: round(@inss),
      dependents: @dependents,
      other_deductions: round(@other),
      taxable_base: round(base),
      rate: bracket[:rate],
      deduction: round(bracket[:deduction]),
      tax: round(tax),
      net_after_tax: round(@gross - @inss - tax)
    }
  end

  # calcula IR anual — ASSUMINDO que os valores passados já são anuais
  def calculate_annual
    base = @gross - @inss - (@dependents * ANNUAL_DEPENDENT) - @other
    base = 0.0 if base < 0.0

    bracket = ANNUAL_BRACKETS.find { |b| base <= b[:upper] }
    tax = (base * bracket[:rate]) - bracket[:deduction]
    tax = 0.0 if tax < 0.0

    {
      mode: :annual,
      gross_annual: round(@gross),
      inss_annual: round(@inss),
      dependents: @dependents,
      other_deductions_annual: round(@other),
      taxable_base: round(base),
      rate: bracket[:rate],
      deduction: round(bracket[:deduction]),
      tax_annual: round(tax),
      net_after_tax_annual: round(@gross - @inss - tax)
    }
  end

  private

  def to_decimal(v)
    return 0.0 if v.nil? || v == ""
    v.to_s.gsub(/[^\d\.\-]/, '').to_f
  end

  def round(v)
    (v * 100).round / 100.0
  end
end
