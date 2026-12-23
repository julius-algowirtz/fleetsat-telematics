$token = 'cfoat_pQajVup-DF_el-e3SdtaHIh1AesNc1z9--_HMDK1h5w.oYIJLN3qfCbqpAyA6SCKDSj-VZBFdFTF81cafNbOJ28' 
$h = @{ Authorization = 'Bearer ' + $token } 
$r = Invoke-RestMethod -Uri 'https://api.cloudflare.com/client/v4/accounts/4bb7d08834e3e63ff441535ce6e78168/pages/projects/fleetsat-telematics/domains' -Headers $h 
$r.result | ForEach-Object { $_.name; $_.status; $_.validation_data.status; '' } 
