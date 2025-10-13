class Link < ApplicationRecord
  belongs_to :user
  
  validates :original_url, presence: true, format: { 
    with: URI::regexp(%w[http https]), 
    message: "deve ser uma URL válida" 
  }
  
  validates :short_code, presence: true, uniqueness: true
  validates :user_id, presence: true
  
  before_validation :generate_short_code, unless: :short_code?
  
  private
  
  def generate_short_code
    self.short_code = loop do
      random_code = SecureRandom.alphanumeric(6)
      break random_code unless Link.exists?(short_code: random_code)
    end
  end
end