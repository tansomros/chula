<%@ Page Title="ข่าวประชาสัมพันธ์ทั้งหมด" Language="vb" AutoEventWireup="false" CodeBehind="NewsAll.aspx.vb"
    Inherits=".NewsAll" %>
    <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
        <!DOCTYPE html>
        <html xmlns="http://www.w3.org/1999/xhtml" lang="th">

        <head>
            <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
            <meta http-equiv="X-UA-Compatible" content="IE=edge" />
            <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" />
            <title>ข่าวประชาสัมพันธ์ทั้งหมด — ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย
            </title>
            <link rel="icon" href="favicon.ico" type="image/x-icon" />
            <link rel="shortcut icon" href="favicon.ico" type="image/x-icon" />

            <link rel="preconnect" href="https://fonts.googleapis.com" />
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
            <link
                href="https://fonts.googleapis.com/css2?family=K2D:wght@300;400;500;600;700&family=Sarabun:wght@400;500;600;700&display=swap"
                rel="stylesheet" />

            <link rel="stylesheet" href="components/bootstrap/dist/css/bootstrap.min.css?v=2" />
            <link rel="stylesheet" href="components/font-awesome/css/font-awesome.min.css?v=2" />
            <link rel="stylesheet" href="css/ppep-default.css?v=5" />

            <script src="components/jquery/dist/jquery.min.js"></script>
            <script src="components/bootstrap/dist/js/bootstrap.min.js"></script>
        </head>

        <body>
            <form id="form2" name="form1" runat="server">
                <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

                <div class="login-portal">

                    <!-- ==================== TOP BRAND BAR ==================== -->
                    <header class="login-topbar">
                        <div class="login-topbar-inner">
                            <a href="Default.aspx" class="login-brand">
                                <span class="login-brand-badge">
                                    <img src="images/chulalogo-w.png" alt="Chulalongkorn University"
                                        class="login-brand-logo" />
                                </span>
                                <div class="login-brand-copy">
                                    <div class="login-brand-title">
                                        <span>ระบบฐานข้อมูลการฝึกปฏิบัติงานวิชาชีพ</span>
                                        <span class="login-brand-pill">Chula-PPEP</span>
                                    </div>
                                    <div class="login-brand-sub">
                                        คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย · Pharmacy Professional Experience Practice
                                    </div>
                                </div>
                            </a>

                            <div class="login-topbar-actions">
                                <a href="Home.aspx" class="login-top-link">
                                    <i class="fa fa-home"></i> หน้าหลักระบบ
                                </a>
                                <a href="javascript:window.close();" class="login-top-link">
                                    <i class="fa fa-times"></i> ปิดหน้านี้
                                </a>
                            </div>
                        </div>
                    </header>

                    <!-- ==================== MAIN NEWS ARCHIVE ==================== -->
                    <main class="newsall-main">

                        <!-- Hero Banner -->
                        <div class="newsall-hero">
                            <div class="newsall-hero-left">
                                <div class="newsall-hero-icon">
                                    <i class="fa fa-bullhorn"></i>
                                </div>
                                <div>
                                    <h1 class="newsall-hero-title">ข่าวประชาสัมพันธ์ทั้งหมด (Announcement News)</h1>
                                    <p class="newsall-hero-sub">
                                        รวมประกาศสำคัญ กำหนดการ เอกสารดาวน์โหลด
                                        และแนวปฏิบัติจากหน่วยฝึกปฏิบัติงานวิชาชีพ
                                    </p>
                                </div>
                            </div>
                            <span class="newsall-count-pill">
                                <i class="fa fa-newspaper-o"></i>
                                ทั้งหมด <strong id="newsAllTotalCount">0</strong> รายการ
                            </span>
                        </div>

                        <!-- News List Card -->
                        <div class="login-card login-card-pink">

                            <!-- Filter & Search Toolbar -->
                            <div class="newsall-toolbar">
                                <div class="newsall-filters" id="newsAllFilterBar">
                                    <button type="button" class="newsall-filter-btn active" data-filter="all">
                                        ทั้งหมด <span class="newsall-filter-count" data-count="all">0</span>
                                    </button>
                                    <button type="button" class="newsall-filter-btn" data-filter="news">
                                        ข่าวประกาศ <span class="newsall-filter-count" data-count="news">0</span>
                                    </button>
                                    <button type="button" class="newsall-filter-btn" data-filter="pdf">
                                        เอกสาร PDF <span class="newsall-filter-count" data-count="pdf">0</span>
                                    </button>
                                    <button type="button" class="newsall-filter-btn" data-filter="url">
                                        ลิงก์ภายนอก <span class="newsall-filter-count" data-count="url">0</span>
                                    </button>
                                    <button type="button" class="newsall-filter-btn" data-filter="other">
                                        เอกสารอื่น ๆ <span class="newsall-filter-count" data-count="other">0</span>
                                    </button>
                                </div>

                                <div class="newsall-search-wrap">
                                    <i class="fa fa-search"></i>
                                    <input type="text" id="newsAllSearch" class="newsall-search-input"
                                        placeholder="ค้นหาหัวข้อข่าวหรือวันที่..." autocomplete="off" />
                                </div>
                            </div>

                            <!-- GridView List -->
                            <div class="login-card-body login-card-body-flush" id="chat-box">
                                <asp:GridView ID="grdData" runat="server" CssClass="login-news-gridview" CellPadding="0"
                                    GridLines="None" AutoGenerateColumns="False" Width="100%" DataKeyNames="NewsID"
                                    ShowHeader="False">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <div class="login-news-item">
                                                    <div class="login-news-thumb">
                                                        <asp:Image ID="imgNews" runat="server"
                                                            CssClass="login-news-img" />
                                                    </div>
                                                    <div class="login-news-content">
                                                        <asp:HyperLink ID="hlnkNews" runat="server"
                                                            CssClass="login-news-link" Target="_blank">[hlnkNews]
                                                        </asp:HyperLink>
                                                        <div class="login-news-meta">
                                                            <span class="login-news-type"></span>
                                                            <span class="login-news-date">
                                                                <i class="fa fa-calendar-o"></i>
                                                                <asp:Label ID="Label1" runat="server"
                                                                    Text='<%# DisplayDateTH(DataBinder.Eval(Container.DataItem, "NewsDate")) %>'>
                                                                </asp:Label>
                                                            </span>
                                                        </div>
                                                        <asp:Label ID="lblShortNews" runat="server"
                                                            CssClass="login-news-excerpt" Text=""></asp:Label>
                                                    </div>
                                                    <span class="login-news-chevron" aria-hidden="true">
                                                        <i class="fa fa-angle-right"></i>
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>

                                <div class="newsall-empty" id="newsAllEmpty">
                                    <i class="fa fa-search"></i>
                                    <div>ไม่พบรายการข่าวประชาสัมพันธ์ที่ตรงกับเงื่อนไขการค้นหา</div>
                                </div>
                            </div>

                            <!-- Pagination Bar -->
                            <div class="newsall-pager" id="newsAllPager" style="display: none;">
                                <div class="newsall-pager-left">
                                    <span id="newsAllRangeInfo">แสดง 0 รายการ</span>
                                    <label style="margin: 0; font-weight: 500;">
                                        แสดงต่อหน้า
                                        <select id="newsAllPageSize" class="newsall-page-size">
                                            <option value="15" selected="selected">15</option>
                                            <option value="30">30</option>
                                            <option value="50">50</option>
                                            <option value="9999">ทั้งหมด</option>
                                        </select>
                                    </label>
                                </div>
                                <div class="newsall-pager-btns" id="newsAllPagerBtns"></div>
                            </div>

                        </div>
                    </main>

                    <!-- ==================== MODERN FOOTER ==================== -->
                    <footer class="login-footer">
                        <div class="login-footer-inner">
                            <div>
                                <div class="login-footer-org">หน่วยฝึกปฏิบัติงานวิชาชีพ คณะเภสัชศาสตร์
                                    จุฬาลงกรณ์มหาวิทยาลัย</div>
                                <div>254 ถนนพญาไท เขตปทุมวัน กรุงเทพมหานคร 10330 · โทรศัพท์ 02-218-8450-1 · โทรสาร
                                    02-218-8450</div>
                            </div>
                            <div class="login-footer-meta">
                                <div><strong>Copyright &copy; 2018-2020</strong> <a href="http://www.tansomros.com"
                                        target="_blank" style="color: #008749;">tansomros</a>. All rights reserved.
                                </div>
                                <div><strong>Version</strong>
                                    <asp:Label ID="lblVersion" runat="server" Text="4.0.0"></asp:Label>
                                    &nbsp;&middot;&nbsp; <strong>Release</strong> 2027.01.01
                                </div>
                            </div>
                        </div>
                    </footer>

                </div>
            </form>

            <script type="text/javascript">
                (function () {
                    var rows = [];
                    var activeFilter = 'all';
                    var currentPage = 1;
                    var pageSize = 15;

                    var grid = document.getElementById('<%= grdData.ClientID %>');
                    var totalEl = document.getElementById('newsAllTotalCount');
                    var searchInput = document.getElementById('newsAllSearch');
                    var filterBar = document.getElementById('newsAllFilterBar');
                    var emptyBox = document.getElementById('newsAllEmpty');
                    var pagerBar = document.getElementById('newsAllPager');
                    var rangeInfo = document.getElementById('newsAllRangeInfo');
                    var pageSizeSelect = document.getElementById('newsAllPageSize');
                    var pagerBtns = document.getElementById('newsAllPagerBtns');

                    var counts = { all: 0, news: 0, pdf: 0, url: 0, other: 0 };

                    if (grid) {
                        var trList = grid.querySelectorAll('tr');
                        for (var i = 0; i < trList.length; i++) {
                            var tr = trList[i];
                            var item = tr.querySelector('.login-news-item');
                            if (!item) continue;

                            // Remove legacy RowDataBound inline pink hover highlight
                            tr.removeAttribute('onmouseover');
                            tr.removeAttribute('onmouseout');
                            tr.style.backgroundColor = '';

                            var img = item.querySelector('.login-news-img');
                            var badge = item.querySelector('.login-news-type');
                            var link = item.querySelector('.login-news-link');
                            var src = (img && img.getAttribute('src') ? img.getAttribute('src') : '').toLowerCase();

                            var cat = 'news';
                            if (src.indexOf('pdf') !== -1) {
                                cat = 'pdf';
                                if (badge) {
                                    badge.textContent = 'เอกสาร PDF';
                                    badge.className = 'login-news-type login-news-type-pdf';
                                }
                            } else if (src.indexOf('www') !== -1) {
                                cat = 'url';
                                if (badge) {
                                    badge.textContent = 'ลิงก์ภายนอก';
                                    badge.className = 'login-news-type login-news-type-url';
                                }
                            } else if (src.indexOf('word') !== -1) {
                                cat = 'other';
                                if (badge) {
                                    badge.textContent = 'เอกสาร Word';
                                    badge.className = 'login-news-type login-news-type-doc';
                                }
                            } else if (src.indexOf('xls') !== -1) {
                                cat = 'other';
                                if (badge) {
                                    badge.textContent = 'ไฟล์ Excel';
                                    badge.className = 'login-news-type login-news-type-xls';
                                }
                            } else if (src.indexOf('ppt') !== -1) {
                                cat = 'other';
                                if (badge) {
                                    badge.textContent = 'สไลด์นำเสนอ';
                                    badge.className = 'login-news-type login-news-type-ppt';
                                }
                            } else {
                                cat = 'news';
                                if (badge) {
                                    badge.textContent = 'ข่าวประกาศ';
                                    badge.className = 'login-news-type login-news-type-news';
                                }
                            }

                            (function (rowEl, linkEl) {
                                if (linkEl && linkEl.href) {
                                    rowEl.addEventListener('click', function (e) {
                                        if (e.target && e.target.closest('a')) return;
                                        window.open(linkEl.href, linkEl.target || '_blank');
                                    });
                                }
                            })(item, link);

                            counts.all++;
                            counts[cat]++;

                            rows.push({
                                tr: tr,
                                cat: cat,
                                text: (item.textContent || '').toLowerCase()
                            });
                        }
                    }

                    if (totalEl) totalEl.textContent = counts.all.toLocaleString('en-US');

                    // Populate category counts & hide empty non-all category pills
                    if (filterBar) {
                        var btns = filterBar.querySelectorAll('.newsall-filter-btn');
                        for (var b = 0; b < btns.length; b++) {
                            var key = btns[b].getAttribute('data-filter');
                            var cSpan = btns[b].querySelector('[data-count]');
                            if (cSpan && counts[key] !== undefined) {
                                cSpan.textContent = counts[key];
                            }
                            if (key !== 'all' && counts[key] === 0) {
                                btns[b].style.display = 'none';
                            }
                        }
                    }

                    function render() {
                        var query = (searchInput ? searchInput.value : '').toLowerCase().trim();
                        var matched = [];

                        for (var i = 0; i < rows.length; i++) {
                            var r = rows[i];
                            var catOk = (activeFilter === 'all') || (r.cat === activeFilter);
                            var qOk = !query || r.text.indexOf(query) !== -1;
                            if (catOk && qOk) {
                                matched.push(r);
                            } else {
                                r.tr.style.display = 'none';
                            }
                        }

                        var totalMatched = matched.length;
                        var totalPages = Math.max(1, Math.ceil(totalMatched / pageSize));
                        if (currentPage > totalPages) currentPage = totalPages;

                        var startIdx = (currentPage - 1) * pageSize;
                        var endIdx = Math.min(totalMatched, startIdx + pageSize);

                        for (var m = 0; m < matched.length; m++) {
                            matched[m].tr.style.display = (m >= startIdx && m < endIdx) ? '' : 'none';
                        }

                        if (emptyBox) {
                            emptyBox.style.display = totalMatched === 0 ? 'block' : 'none';
                        }

                        if (pagerBar) {
                            pagerBar.style.display = rows.length > 0 ? 'flex' : 'none';
                        }

                        if (rangeInfo) {
                            if (totalMatched === 0) {
                                rangeInfo.textContent = 'แสดง 0 รายการ';
                            } else {
                                rangeInfo.textContent = 'แสดง ' + (startIdx + 1) + '–' + endIdx + ' จาก ' + totalMatched + ' รายการ';
                            }
                        }

                        if (pagerBtns) {
                            pagerBtns.innerHTML = '';
                            if (totalPages > 1) {
                                var addBtn = function (label, page, disabled, isActive) {
                                    var btn = document.createElement('button');
                                    btn.type = 'button';
                                    btn.className = 'newsall-page-btn' + (isActive ? ' active' : '');
                                    btn.textContent = label;
                                    btn.disabled = !!disabled;
                                    btn.addEventListener('click', function () {
                                        currentPage = page;
                                        render();
                                        window.scrollTo({ top: 0, behavior: 'smooth' });
                                    });
                                    pagerBtns.appendChild(btn);
                                };

                                addBtn('‹', Math.max(1, currentPage - 1), currentPage === 1, false);

                                var startP = Math.max(1, currentPage - 2);
                                var endP = Math.min(totalPages, startP + 4);
                                if (endP - startP < 4) startP = Math.max(1, endP - 4);

                                for (var p = startP; p <= endP; p++) {
                                    addBtn(String(p), p, false, p === currentPage);
                                }

                                addBtn('›', Math.min(totalPages, currentPage + 1), currentPage === totalPages, false);
                            }
                        }
                    }

                    if (filterBar) {
                        filterBar.addEventListener('click', function (e) {
                            var btn = e.target.closest('.newsall-filter-btn');
                            if (!btn) return;
                            activeFilter = btn.getAttribute('data-filter') || 'all';
                            currentPage = 1;
                            var allBtns = filterBar.querySelectorAll('.newsall-filter-btn');
                            for (var i = 0; i < allBtns.length; i++) {
                                allBtns[i].classList.toggle('active', allBtns[i] === btn);
                            }
                            render();
                        });
                    }

                    if (searchInput) {
                        searchInput.addEventListener('input', function () {
                            currentPage = 1;
                            render();
                        });
                    }

                    if (pageSizeSelect) {
                        pageSizeSelect.addEventListener('change', function () {
                            pageSize = parseInt(pageSizeSelect.value, 10) || 15;
                            currentPage = 1;
                            render();
                        });
                    }

                    render();
                })();
            </script>
        </body>

        </html>