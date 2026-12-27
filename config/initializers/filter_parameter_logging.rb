# Do not log any personal information entered into the demo enquiry form.
Rails.application.config.filter_parameters += [
  :passw, :secret, :token, :_key, :crypt, :salt, :certificate, :otp,
  :enquiry, :name, :phone, :email, :message, :interest
]
