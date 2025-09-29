class IrCalculatorsController < ApplicationController
  def index
    # exibe o formulário
  end

  def calculate
    # params esperados: gross, inss, dependents, other_deductions, mode (monthly|annual)
    mode = params[:mode] || "monthly"
    calculator = IrCalculator.new(
      gross: params[:gross],
      inss: params[:inss],
      dependents: params[:dependents] || 0,
      other_deductions: params[:other_deductions] || 0
    )

    @result = mode == "annual" ? calculator.calculate_annual : calculator.calculate_monthly
    render :index
  end
end
