# 현재 위치에서 상위 폴더를 거슬러 올라가며 최상위 terragrunt.hcl(S3/DynamoDB 설정)을 찾아 상속받음
include {
  path = find_in_parent_folders()
}

# 실제 인프라 리소스를 정의한 테라폼 모듈 소스 코드의 상대 경로를 지정
terraform {
  source = "../../../modules/prepare"
}

# 해당 모듈의 variables.tf에 정의된 변수들에 실제 값을 주입하는 블록
inputs = {
  # 리소스가 생성될 AWS 지역을 서울 리전으로 지정
  region      = "ap-northeast-2"
  
  # 현재 환경의 식별자 이름을 프로젝트 명칭에 맞춰 설정
  environment = "awskr01-prepare"
}
