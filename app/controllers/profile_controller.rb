class ProfileController < ApplicationController
  before_action :set_profile, only: %i[ show edit update ]

  def show
  end

  def edit
  end

  def update
    respond_to do |format|
      if @profile.update(profile_params)
        format.html { redirect_to profile_path, notice: "Profile was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @profile }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @profile.errors, status: :unprocessable_content }
      end
    end
  end

  private

    def set_profile
      @profile = current_user.profile
    end

    def profile_params
      params.expect(profile: [ :username, :about ])
    end

end