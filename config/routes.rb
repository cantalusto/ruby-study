Rails.application.routes.draw do
  root "ir_calculators#index"
  post "calculate", to: "ir_calculators#calculate", as: "calculate"
end
