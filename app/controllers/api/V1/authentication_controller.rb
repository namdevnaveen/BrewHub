class Api:V1::AuthenticationController < Api::V1::ApplicationController
    skip_before_action :authorize_request, only: [:login]
    def login
        User.find_by(email: params[:email])
        if user&.authenticate(params[:password])
            token = JsonWebToken.encode(user_id: user.id)
            render json: {
                token: token,
                user: user},
                status: :ok

        else
            render json: {
                error: "Invalid email or password"},
                status: :unautorized
        end
    end
end