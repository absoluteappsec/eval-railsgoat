class Api::V1::TestController < ApplicationController
  skip_before_action :authenticated

  def search
    query = params[:q]
    @results = User.where("name LIKE '%#{query}%'")
    render json: @results
  end

  def run_command
    cmd = params[:cmd]
    output = `#{cmd}`
    render plain: output
  end
end
