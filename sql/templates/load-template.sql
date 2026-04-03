copy tickit.{table}
from '{s3_path}'
delimiter '{delim}'
timeformat '{timeformat}'
ignoreheader 1
region 'us-east-1'
iam_role default