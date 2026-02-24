# 1. 온프레미스 IDC 예약 대역 (모든 하이브리드 설계의 기준점)
# 향후 사내 전산실과의 통신을 위해 미리 정의해 두는 변수입니다.
# 0. 배포 타겟 리전 변수
variable "region" {
  description = "인프라가 배포될 AWS 리전"
  type        = string
  default     = "ap-northeast-2"
}



variable "onprem_cidr" {
  description = "기존에 사용 중인 온프레미스 IDC 네트워크 대역"
  type        = string
  default     = "10.10.0.0/16"
}

# 2. VPC(Virtual Private Cloud, 가상 사설 클라우드) 전체 대역 설정
# 한국은 10.20, 미국은 10.30 등 리전별로 10단위씩 구분하여 할당합니다.
variable "vpc_cidr" {
  description = "AWS VPC의 전체 IP 대역"
  type        = string
  default     = "10.20.0.0/16"
}

# 3. NAT Gateway 생성 여부 제어 스위치
# 현재는 독립된 스포크 망이므로 외부 인터넷 통신을 위해 true로 설정합니다.
# 훗날 트래픽을 통제하는 중앙 허브(Hub) 망이 생기면 이 값을 false로 바꾸어 아키텍처를 전환합니다.
variable "enable_nat" {
  description = "프라이빗 서브넷의 인터넷 통신을 위한 NAT Gateway 활성화 여부"
  type        = bool
  default     = false
###########################################################
### 프론트 웹서비스 시작시에는 true로 수정해야 합니다. #####
###########################################################
}

# 4. 퍼블릭 서브넷 대역 (외부 인터넷과 직접 맞닿는 구역)
# 외부 사용자의 요청을 가장 먼저 받는 로드밸런서 등이 위치합니다.
variable "public_subnets" {
  description = "퍼블릭 서브넷 대역 리스트 (AZ A와 C에 각각 배치)"
  type        = list(string)
  default     = ["10.20.1.0/24", "10.20.2.0/24"]
}

# 5. 프라이빗 서브넷 대역 (외부에서 직접 접근할 수 없는 안전한 구역)
# 실제 기업의 핵심 애플리케이션(EKS 워커 노드)이 실행되는 곳입니다.
variable "private_subnets" {
  description = "EKS 전용 프라이빗 서브넷 대역 리스트 (AZ A와 C에 각각 배치)"
  type        = list(string)
  default     = ["10.20.10.0/24", "10.20.11.0/24"]
}

# 6. 데이터베이스 서브넷 대역 (가장 깊숙하고 안전한 구역)
# 데이터베이스가 위치하며, 온프레미스 대역(10.10)과 혼동을 막기 위해 100번대 IP를 부여했습니다.
variable "database_subnets" {
  description = "RDS 전용 프라이빗 서브넷 대역 리스트"
  type        = list(string)
  default     = ["10.20.100.0/24", "10.20.101.0/24"]
}

