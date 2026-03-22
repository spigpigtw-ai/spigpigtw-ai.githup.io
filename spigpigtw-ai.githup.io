<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>2026 個人財務規劃師 | 專業生活預算計算器</title>
    
    <script async src="https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=ca-pub-9304305745520061" crossorigin="anonymous"></script>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        :root { --primary: #2c3e50; --secondary: #27ae60; --danger: #e74c3c; --bg: #f5f6fa; }
        body { font-family: "Microsoft JhengHei", sans-serif; background-color: var(--bg); display: flex; justify-content: center; padding: 20px; line-height: 1.6; }
        .card { background: white; width: 100%; max-width: 800px; padding: 30px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        .hidden { display: none; }
        h2, h3 { color: var(--primary); border-left: 5px solid var(--secondary); padding-left: 15px; }
        .input-group { margin-bottom: 20px; background: #f9f9f9; padding: 15px; border-radius: 10px; }
        input, select { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .btn { cursor: pointer; border: none; border-radius: 8px; padding: 12px 20px; font-weight: bold; width: 100%; transition: 0.3s; }
        .btn-primary { background: var(--secondary); color: white; }
        .btn-finish { background: var(--primary); color: white; margin-top: 20px; }
        .btn-danger { background: var(--danger); color: white; width: auto; padding: 5px 10px; }
        table { width: 100%; border-collapse: collapse; margin: 20px 0; }
        th, td { padding: 12px; border-bottom: 1px solid #eee; text-align: left; }
        .summary-box { background: #e8f4fd; padding: 20px; border-radius: 10px; margin: 20px 0; font-size: 18px; }
        .chart-container { width: 100%; max-width: 400px; margin: 20px auto; }
        .seo-content { margin-top: 50px; padding-top: 30px; border-top: 2px solid #eee; color: #555; }
        .seo-content p { margin-bottom: 15px; }
    </style>
</head>
<body>

<div class="card">
    <div id="step1">
        <h2>💰 2026 財務規劃第一步</h2>
        <p>請輸入您的年度總收入，我們將協助您進行精準的收支分析。</p>
        <div class="input-group">
            <label>您的年薪總額 (元)：</label>
            <input type="number" id="annualIncome" placeholder="例如：1000000">
        </div>
        <button class="btn btn-primary" onclick="goToStep2()">開始建立預算表</button>
    </div>

    <div id="step2" class="hidden">
        <h2>📝 建立支出項目</h2>
        <div class="input-group">
            <input type="text" id="itemName" placeholder="項目名稱 (如：房租)">
            <select id="frequency">
                <option value="12">每個月一次</option>
                <option value="6">每兩個月一次</option>
                <option value="1">每一年一次</option>
            </select>
            <input type="number" id="itemAmount" placeholder="金額 (元)">
            <button class="btn btn-primary" onclick="addExpense()">➕ 加入清單</button>
        </div>
        <table id="expenseTable">
            <thead><tr><th>項目</th><th>年度總計</th><th>操作</th></tr></thead>
            <tbody></tbody>
        </table>
        <button class="btn btn-finish" onclick="goToStep3()">📊 產生結算報告與圖表</button>
    </div>

    <div id="step3" class="hidden">
        <h2>📊 年度財務結算報告</h2>
        <div class="chart-container">
            <canvas id="budgetChart"></canvas>
        </div>
        <div id="reportContent"></div>
        <div class="summary-box" id="finalSummary"></div>
        <button class="btn" style="background:#95a5a6; color:white;" onclick="location.reload()">🔄 重新計算</button>
    </div>

    <div class="seo-content">
        <h3>💡 為什麼您需要專業的預算管理？</h3>
        <p>在 2026 年的經濟環境下，通膨與生活成本波動加劇。透過<b>科學化的預算配比</b>，您可以有效識別「必要支出」與「想要支出」。</p>
        <p><b>50/30/20 法則建議：</b>將收入的 50% 用於必需品，30% 用於個人需求，20% 用於儲蓄與投資。本工具能即時回饋您的剩餘資金，幫助您達成財務自由。</p>
        <p>定期檢視如水電費（兩個月一次）與年度保險（一年一次）等不同週期的開銷，是避免月底透支的關鍵。歡迎長期使用本工具進行資產優化。</p>
    </div>
</div>

<script>
    let income = 0;
    let expenses = [];
    let myChart = null;

    function goToStep2() {
        const val = document.getElementById('annualIncome').value;
        if (!val || val <= 0) return alert("請輸入年薪");
        income = parseFloat(val);
        document.getElementById('step1').classList.add('hidden');
        document.getElementById('step2').classList.remove('hidden');
    }

    function addExpense() {
        const name = document.getElementById('itemName').value;
        const freq = document.getElementById('frequency').value;
        const amount = parseFloat(document.getElementById('itemAmount').value);
        if (!name || isNaN(amount)) return alert("請填寫完整");
        
        expenses.push({ id: Date.now(), name, freqText: document.getElementById('frequency').options[document.getElementById('frequency').selectedIndex].text, annualCost: amount * parseFloat(freq) });
        document.getElementById('itemName').value = '';
        document.getElementById('itemAmount').value = '';
        renderTable();
    }

    function deleteExpense(id) {
        expenses = expenses.filter(e => e.id !== id);
        renderTable();
    }

    function renderTable() {
        const tbody = document.querySelector('#expenseTable tbody');
        tbody.innerHTML = '';
        expenses.forEach(e => {
            tbody.innerHTML += `<tr><td>${e.name}</td><td>${e.annualCost.toLocaleString()}元</td><td><button class="btn btn-danger" onclick="deleteExpense(${e.id})">刪除</button></td></tr>`;
        });
    }

    function goToStep3() {
        document.getElementById('step2').classList.add('hidden');
        document.getElementById('step3').classList.remove('hidden');
        
        let total = 0;
        let labels = [];
        let data = [];

        expenses.forEach(e => {
            total += e.annualCost;
            labels.push(e.name);
            data.push(e.annualCost);
        });

        const remaining = income - total;
        if (remaining > 0) { labels.push("剩餘可運用"); data.push(remaining); }

        // 渲染圖表
        const ctx = document.getElementById('budgetChart').getContext('2d');
        if (myChart) myChart.destroy();
        myChart = new Chart(ctx, {
            type: 'pie',
            data: { labels, datasets: [{ data, backgroundColor: ['#3498db', '#e74c3c', '#f1c40f', '#9b59b6', '#2ecc71', '#bdc3c7'] }] }
        });

        document.getElementById('finalSummary').innerHTML = `
            <strong>年度年薪：</strong>${income.toLocaleString()} 元<br>
            <strong>年度支出：</strong>${total.toLocaleString()} 元<br>
            <hr>
            <strong>結餘金額：</strong><span style="color:${remaining>=0?'green':'red'}">${remaining.toLocaleString()} 元</span><br>
            <strong>每月平均：</strong>${Math.floor(remaining/12).toLocaleString()} 元
        `;
    }
</script>
</body>
</html>
