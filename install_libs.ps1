$process = "$env:ProgramFiles\\FME\fme.exe"
$arguments = "python -m pip install jinja2 munch"

Start-Process -FilePath $process -ArgumentList $arguments -NoNewWindow