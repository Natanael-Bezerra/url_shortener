class RedirectController < ApplicationController
  skip_before_action :require_login
  
  def show
    link = Link.find_by(short_code: params[:short_code])
    
    if link
      redirect_to link.original_url, allow_other_host: true
    else
      redirect_to root_path, alert: "Link não encontrado"
    end
  end
end