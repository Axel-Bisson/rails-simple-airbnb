class BookingsController < ApplicationController
  def create
    @flat = Flat.find(params[:flat_id])
    @booking = @flat.bookings.build(booking_params)

    if @booking.save
      redirect_to @flat, notice: "Booking confirmed!"
    else
      redirect_to @flat, alert: @booking.errors.full_messages.to_sentence
    end
  end

  private

  def booking_params
    params.require(:booking).permit(:start_date, :end_date)
  end
end
