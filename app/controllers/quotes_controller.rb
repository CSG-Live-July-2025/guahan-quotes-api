class QuotesController < ApplicationController
  def index
    quotes = Quote.all
    render json: quotes
  end

  def random
    quote = Quote.order("RANDOM()").first
    
    if quote
      render json: { content: quote.content, author: quote.author }
    else
      render json: { content: "No quotes found. Please seed the database.", author: "System" }, status: 404
    end
  end

  def show
    quote = Quote.find(params[:id])
    render json: { content: quote.content, author: quote.author }
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Quote not found" }, status: 404
  end
end

