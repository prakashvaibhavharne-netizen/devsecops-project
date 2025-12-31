def user = hudson.model.User.get('admin')
user.addProperty(hudson.security.HudsonPrivateSecurityRealm.Details.fromPlainPassword('admin'))
user.save()
println "Password updated for admin"
