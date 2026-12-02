class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :accounts, dependent: :destroy
  has_many :negativacoes, class_name: "Negativacao", dependent: :destroy
  has_many :emprestimos, dependent: :destroy
  has_many :cartaos, class_name: "Cartao", dependent: :destroy
  has_many :investimentos, dependent: :destroy
end
