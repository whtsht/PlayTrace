jwks_uri  = URI("https://www.googleapis.com/service_accounts/v1/jwk/securetoken@system.gserviceaccount.com")
jwks_hash = JSON.parse(Net::HTTP.get(jwks_uri))
jwks_set  = JWT::JWK::Set.new(jwks_hash)
id_token = "eyJhbGciOiJSUzI1NiIsImtpZCI6ImQ4Mjg5MmZhMzJlY2QxM2E0ZTBhZWZlNjI4ZGQ5YWFlM2FiYThlMWUiLCJ0eXAiOiJKV1QifQ.eyJuYW1lIjoid2hpdGUgc2hpcnQiLCJwaWN0dXJlIjoiaHR0cHM6Ly9saDMuZ29vZ2xldXNlcmNvbnRlbnQuY29tL2EvQUNnOG9jSkxsNlplcm5JcmRIYXc4MVVNdlRYWnI3bG1pOGF6Z2p2dGRocXhQWFZkTkt2Mm1RQT1zOTYtYyIsImlzcyI6Imh0dHBzOi8vc2VjdXJldG9rZW4uZ29vZ2xlLmNvbS9wbGF5dHJhY2UiLCJhdWQiOiJwbGF5dHJhY2UiLCJhdXRoX3RpbWUiOjE3Njc4Nzk5MTUsInVzZXJfaWQiOiJFMEYwWENXWFY3T3VDOXpKNEdHcDFxYVdlSjkzIiwic3ViIjoiRTBGMFhDV1hWN091Qzl6SjRHR3AxcWFXZUo5MyIsImlhdCI6MTc2Nzg3OTkxNiwiZXhwIjoxNzY3ODgzNTE2LCJlbWFpbCI6IndoaXRlc2hpcnQwMDc5QGdtYWlsLmNvbSIsImVtYWlsX3ZlcmlmaWVkIjp0cnVlLCJmaXJlYmFzZSI6eyJpZGVudGl0aWVzIjp7Imdvb2dsZS5jb20iOlsiMTAxODE1OTM0ODkwNTI0MDgyMzkxIl0sImVtYWlsIjpbIndoaXRlc2hpcnQwMDc5QGdtYWlsLmNvbSJdfSwic2lnbl9pbl9wcm92aWRlciI6Imdvb2dsZS5jb20ifX0.mjialrALNTZowyVbanoyWs7qibifIUm8-3SoSQNXlOU9U62iBld_xx68U2FJEp20uZ3oIEUAkc8vZvtdRCJMVW61AVHQrXUxOSTY5fYrK3HBIheVhblP4FIKaWuFIAOO3Dwmy2gukNGxaBq33aS30ZX6NKIPrppIUOzjs8dEGNFBlYssgxyKP1BeTZcp_oE3jYt0xNJ72VbRi8BoVR4dtCaDww9lqXYaLfRNZDijhyWO3HmkpTjaRNHN2wPM7j-AgxZu2sWXD0MYLAdKcMMBrnmIvgtnHDJTjY80ATirrX6DwtIMNDtZHdsGAb2iFy-mTHehx4ATvya-HwcvZcteAQ"
payload, _header = JWT.decode(
  id_token,
  nil,
  true,
  algorithm: "RS256",
  aud: project_id,
  iss: "https://securetoken.google.com/#{project_id}",
  verify_iat: true,
  verify_expiration: true,
  jwks: jwks_set
)

{"name" => "white shirt",
 "picture" => "https://lh3.googleusercontent.com/a/ACg8ocJLl6ZernIrdHaw81UMvTXZr7lmi8azgjvtdhqxPXVdNKv2mQA=s96-c",
 "iss" => "https://securetoken.google.com/playtrace",
 "aud" => "playtrace",
 "auth_time" => 1767879915,
 "user_id" => "E0F0XCWXV7OuC9zJ4GGp1qaWeJ93",
 "sub" => "E0F0XCWXV7OuC9zJ4GGp1qaWeJ93",
 "iat" => 1767879916,
 "exp" => 1767883516,
 "email" => "whiteshirt0079@gmail.com",
 "email_verified" => true,
 "firebase" =>
  {"identities" => {"google.com" => ["101815934890524082391"], "email" => ["whiteshirt0079@gmail.com"]},
   "sign_in_provider" => "google.com"}}

アプリ名を変える
