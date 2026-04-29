# 创建一个基础的 TS 项目模板

set -euo pipefail

PROJECT_NAME="${1:-my-ts-app}"

echo "Creating project: $PROJECT_NAME"

mkdir -p "$PROJECT_NAME"
cd "$PROJECT_NAME"

npm init -y

npm install typescript tsx
npm install -D @types/node eslint prettier

npx tsc --init

mkdir -p src

cat > src/index.ts <<'EOF'
function main() {
  console.log("Hello TypeScript")
}

main()
EOF

cat > package.json.tmp <<'EOF'
{
  "scripts": {
    "dev": "tsx src/index.ts",
    "build": "tsc",
    "start": "node dist/index.js",
    "lint": "eslint .",
    "format": "prettier --write ."
  }
}
EOF

node -e '
const fs = require("fs")
const pkg = JSON.parse(fs.readFileSync("package.json", "utf8"))
const extra = JSON.parse(fs.readFileSync("package.json.tmp", "utf8"))
pkg.scripts = { ...pkg.scripts, ...extra.scripts }
pkg.type = "module"
fs.writeFileSync("package.json", JSON.stringify(pkg, null, 2))
'

rm package.json.tmp

cat > .gitignore <<'EOF'
node_modules
dist
.env
EOF

cat > README.md <<EOF
# $PROJECT_NAME

## Commands

\`\`\`bash
npm run dev
npm run build
npm start
\`\`\`
EOF

git init

echo "Done."
