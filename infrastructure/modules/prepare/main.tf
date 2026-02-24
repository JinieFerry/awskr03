# 1. ECR (Elastic Container Registry) 생성
# 프론트엔드와 백엔드의 도커(Docker) 이미지를 저장할 중앙 보관소입니다.
# 과금 주의: ECR은 저장된 이미지의 용량(GB당 월 $0.10) 및 데이터 전송량에 따라 과금이 발생합니다.

# 백엔드용 이미지 저장소 정의
resource "aws_ecr_repository" "backend_repo" {
  name                 = "awskr01-backend" # 저장소 이름 설정
  image_tag_mutability = "MUTABLE"           # 이미지 태그 변경 가능 여부 (MUTABLE: 동일 태그 덮어쓰기 허용)

  # 이미지 보안 설정
  image_scanning_configuration {
    scan_on_push = true # 이미지가 푸시(Push)될 때마다 보안 취약점을 자동으로 스캔함
  }
}

# 프론트엔드용 이미지 저장소 정의
resource "aws_ecr_repository" "frontend_repo" {
  name                 = "awskr01-frontend"
  image_tag_mutability = "MUTABLE"
}


# 2. EKS Cluster IAM Role
# 쿠버네티스 컨트롤 플레인(Control Plane)이 AWS 인프라(EC2, 로드밸런서 등)를 제어하기 위해 필요한 권한입니다.
# EKS 클러스터용 IAM Role(Identity and Access Management Role, 신뢰 관계 설정) 생성
resource "aws_iam_role" "eks_cluster_role" {
  name = "awskr01-eks-cluster-role"

# 이 역할(Role)을 누구(EKS 서비스)가 사용할 수 있는지 정의하는 신뢰 정책
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"   # sts 토큰,  역할을 맡을 수 있도록 허용하는 동작
      Effect = "Allow"
      Principal = {
        Service = "eks.amazonaws.com"  # EKS 서비스가 이 역할을 사용하도록 지정
      }
    }]
  })
}

# 생성한 역할에 실제 권한(Policy) 부여
# AWS IAM 역할에 특정 정책(Policy)을 부착(Attachment)하는 리소스 정의
resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  # AmazonEKSClusterPolicy: EKS 클러스터가 AWS 리소스를 관리하는 데 필요한 표준 권한 ARN(Amazon Resource Name)
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  
  # 위에서 정의한 aws_iam_role.eks_cluster_role 리소스의 이름을 참조하여 해당 역할에 권한을 연결
  role       = aws_iam_role.eks_cluster_role.name 
}

