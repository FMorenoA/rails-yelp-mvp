class ReviewsController < ApplicationController
  @restaurant = Restaurant.find(params[:restaurant_id])
  @review = Review.new
end
