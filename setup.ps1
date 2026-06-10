# ============================================
# TikTok 跨境电商 Claude Code Skills 一键安装
# ============================================
Write-Host "🚀 安装 TikTok 跨境电商 Claude Code Skills..." -ForegroundColor Cyan

$SKILLS_DIR = "$PSScriptRoot\.claude\skills"

# 1. 验证 skills 目录存在
if (-not (Test-Path $SKILLS_DIR)) {
    Write-Host "❌ 未找到 .claude\skills 目录，请确保已 clone 完整仓库" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Skills 目录已就绪: $SKILLS_DIR" -ForegroundColor Green

# 2. 安装浏览器工具依赖
if (Test-Path "$SKILLS_DIR\browser-tools\package.json") {
    Write-Host "📦 安装 browser-tools 依赖..." -ForegroundColor Yellow
    cd "$SKILLS_DIR\browser-tools"
    npm install
    cd $PSScriptRoot
}

# 3. 安装 web-search 依赖 (Python/uv)
$webSearchDir = "$SKILLS_DIR\web-search"
if (Test-Path $webSearchDir) {
    Write-Host "📦 web-search: 需要 Python 3.10+ 和 uv" -ForegroundColor Yellow
    Write-Host "   安装 uv: irm https://astral.sh/uv/install.ps1 | iex" -ForegroundColor Gray
}

# 4. web-access 检查
$webAccessDir = "$SKILLS_DIR\web-access"
if (Test-Path $webAccessDir) {
    Write-Host "📦 web-access: 需要 Node.js 22+" -ForegroundColor Yellow
    Write-Host "   检查依赖: node $webAccessDir/scripts/check-deps.mjs" -ForegroundColor Gray
}

# 5. 安装 windows-control MCP (可选)
Write-Host ""
Write-Host "🖥️ 安装电脑操控 MCP (可选):" -ForegroundColor Yellow
Write-Host "   claude mcp add windows-control npx -- -y @betrayzl/windows-computer-use-mcp" -ForegroundColor Gray

# 6. ai-business install
if (Test-Path "$SKILLS_DIR\ai-business\install.sh") {
    Write-Host "📦 ai-business: 在 Git Bash 中运行 bash $SKILLS_DIR\ai-business\install.sh" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✅ 安装完成！共 $(Get-ChildItem $SKILLS_DIR -Directory | Measure-Object | Select-Object -ExpandProperty Count) 个 Skills" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🔧 后续步骤:" -ForegroundColor Yellow
Write-Host "   1. 重启 Claude Code" -ForegroundColor White
Write-Host "   2. 安装 windows-control MCP: claude mcp add windows-control npx -- -y @betrayzl/windows-computer-use-mcp" -ForegroundColor White
Write-Host "   3. 在 Claude 中说需求，Skills 自动触发" -ForegroundColor White
Write-Host ""
Write-Host "📋 分类速查:" -ForegroundColor Cyan
Write-Host "   选品分析: competitor-intel / social-media-scraper" -ForegroundColor White
Write-Host "   内容创作: content-video / content-blog / content-twitter" -ForegroundColor White
Write-Host "   营销文案: brief-marketing / brand-copywriter" -ForegroundColor White
Write-Host "   合规法规: cleo-compliance" -ForegroundColor White
Write-Host "   电商运营: ai-business / cro-optimization" -ForegroundColor White
Write-Host "   电脑操控: windows-control MCP" -ForegroundColor White
