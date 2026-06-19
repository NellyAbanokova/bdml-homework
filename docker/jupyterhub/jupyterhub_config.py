c.JupyterHub.bind_url = "http://0.0.0.0:8000"

c.Authenticator.allow_all = True
c.Authenticator.admin_users = {"student"}

c.Spawner.default_url = "/lab"
c.Spawner.notebook_dir = "/home/student/work"