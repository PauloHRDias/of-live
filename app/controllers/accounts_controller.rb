class AccountsController < ApplicationController
  before_action :authenticate_user!

  def index
    @accounts = current_user.accounts.includes(:transactions).order(id: :asc)
  end
end
