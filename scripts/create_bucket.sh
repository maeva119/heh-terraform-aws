#!/bin/bash
set -euo pipefail

REGION="us-east-1"
PROFILE="default"

BUCKETS=(
    "heh-ange-chedjou-tfstate-dev-2026"
    "heh-ange-chedjou-tfstate-staging-2026"
    "heh-ange-chedjou-tfstate-prod-2026"
)

for BUCKET in "${BUCKETS[@]}"; do

    echo "Configuration du bucket : $BUCKET"

    if aws s3api head-bucket \
        --bucket "$BUCKET" \
        --profile "$PROFILE" 2>/dev/null; then
        echo "Bucket deja accessible : $BUCKET"
    else
        aws s3api create-bucket \
            --bucket "$BUCKET" \
            --region "$REGION" \
            --profile "$PROFILE"
    fi

    # Bloquer les acces publics
    aws s3api put-public-access-block \
        --bucket "$BUCKET" \
        --public-access-block-configuration \
        "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true" \
        --profile "$PROFILE"

    # Activer le versioning
    aws s3api put-bucket-versioning \
        --bucket "$BUCKET" \
        --versioning-configuration Status=Enabled \
        --profile "$PROFILE"

    # Activer le chiffrement AES256
    aws s3api put-bucket-encryption \
        --bucket "$BUCKET" \
        --server-side-encryption-configuration \
        '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}' \
        --profile "$PROFILE"

    echo "Bucket configure : $BUCKET"
done

echo "Configuration terminee."