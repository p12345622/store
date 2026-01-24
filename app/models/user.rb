class User < ApplicationRecord
has_secure_password	

	def authenticate_user
    byebug
    header = request.header['Authorization']
    if header.present?
      token = header.split("").last
      decoded = JsonWebToken.decode(token)
      if decode
        @current_user = User.find_by(id: decode[:user])
      end
    end
	end
end
