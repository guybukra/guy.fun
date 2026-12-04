<!DOCTYPE html>
<html lang="he" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>גיא.פאן | Guy.fun — מעבדת העיצוב והיצירה האולטימטיבית</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;700;800;900&family=Rubik:wght@600;700;800;900&display=swap" rel="stylesheet">
    <style>
        :root {
            --ink: #0f172a;
            --bg-grid: #f8fafc;
        }
        * {
            box-sizing: border-box;
            -webkit-tap-highlight-color: transparent;
            touch-action: manipulation;
        }
        body {
            font-family: 'Heebo', sans-serif;
            background-color: var(--bg-grid);
            background-image: radial-gradient(#cbd5e1 1.2px, transparent 1.2px);
            background-size: 24px 24px;
            color: var(--ink);
            overflow-x: hidden;
            user-select: none;
        }
        h1, h2, h3, .brand-font {
            font-family: 'Rubik', 'Heebo', sans-serif;
        }
        .neal-card {
            border: 3px solid #0f172a;
            box-shadow: 0 6px 0 #0f172a;
            border-radius: 20px;
            transition: transform 0.14s cubic-bezier(0.2, 0.8, 0.2, 1), box-shadow 0.14s ease;
        }
        .neal-card-interactive:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 0 #0f172a;
        }
        .neal-card-interactive:active {
            transform: translateY(3px);
            box-shadow: 0 3px 0 #0f172a;
        }
        .neal-btn {
            border: 2.5px solid #0f172a;
            box-shadow: 0 3.5px 0 #0f172a;
            border-radius: 12px;
            font-weight: 800;
            transition: transform 0.1s ease, box-shadow 0.1s ease, background-color 0.15s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.45rem;
        }
        .neal-btn:hover {
            transform: translateY(-1.5px);
            box-shadow: 0 5px 0 #0f172a;
        }
        .neal-btn:active {
            transform: translateY(2.5px);
            box-shadow: 0 1px 0 #0f172a;
        }
        .neal-pill {
            border: 2px solid #0f172a;
            border-radius: 9999px;
            box-shadow: 0 2.5px 0 #0f172a;
        }
        .view-section {
            display: none;
            animation: fadeInUp 0.28s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .view-section.active {
            display: block;
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes spinSlow {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        .spin-fan {
            animation: spinSlow 1.4s linear infinite;
            transform-origin: center;
        }
        .draggable-part {
            position: absolute;
            cursor: grab;
            touch-action: none;
            user-select: none;
            -webkit-user-select: none;
            will-change: left, top, transform;
            transition: filter 0.12s ease;
        }
        .draggable-part:active {
            cursor: grabbing;
        }
        .draggable-part.selected {
            outline: 2.5px dashed #2563eb;
            outline-offset: 4px;
            border-radius: 10px;
            z-index: 40 !important;
        }
        .sneaker-zone {
            cursor: pointer;
            transition: filter 0.15s ease;
        }
        .sneaker-zone:hover {
            filter: brightness(1.08);
        }
        #toast-container {
            position: fixed;
            bottom: 24px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 9999;
            pointer-events: none;
        }
        .toast-msg {
            background: #0f172a;
            color: #ffffff;
            border: 2.5px solid #38bdf8;
            box-shadow: 0 8px 20px rgba(15, 23, 42, 0.35);
            padding: 10px 22px;
            border-radius: 9999px;
            font-weight: 800;
            font-size: 0.95rem;
            animation: toastPop 0.25s ease;
        }
        @keyframes toastPop {
            from { opacity: 0; transform: translateY(14px) scale(0.95); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
    </style>
</head>
<body class="min-h-screen flex flex-col">

    <!-- סרגל עליון (Navbar) -->
    <header class="sticky top-0 z-50 bg-white/95 backdrop-blur-md border-b-3 border-slate-900 px-4 py-3 shadow-sm">
        <div class="max-w-7xl mx-auto flex flex-wrap items-center justify-between gap-3">
            <div class="flex items-center gap-3">
                <button onclick="navigateTo('hub')" class="flex items-center gap-2.5 group focus:outline-none">
                    <div class="w-11 h-11 rounded-xl bg-amber-300 border-2.5 border-slate-900 shadow-[0_3px_0_#0f172a] flex items-center justify-center group-hover:rotate-6 transition-transform">
                        <svg viewBox="0 0 36 36" class="w-7 h-7">
                            <rect x="4" y="4" width="28" height="28" rx="7" fill="#ffffff" stroke="#0f172a" stroke-width="2.5"/>
                            <circle cx="13" cy="14" r="2.5" fill="#0f172a"/>
                            <circle cx="23" cy="14" r="2.5" fill="#0f172a"/>
                            <path d="M11 21 Q18 28 25 21" fill="none" stroke="#0f172a" stroke-width="2.8" stroke-linecap="round"/>
                        </svg>
                    </div>
                    <div class="text-right">
                        <span class="brand-font text-2xl sm:text-3xl font-black tracking-tight text-slate-900 block leading-none">גיא.פאן</span>
                        <span class="text-xs font-bold text-slate-500 tracking-wider uppercase">GUY.FUN STUDIO</span>
                    </div>
                </button>
            </div>

            <div class="flex items-center gap-2 sm:gap-3">
                <div id="xp-badge" class="neal-pill bg-amber-100 px-3 py-1.5 text-xs sm:text-sm font-black flex items-center gap-1.5">
                    <span class="text-amber-600">★</span>
                    <span id="user-rank-label">מעצב מתחיל</span>
                    <span class="bg-slate-900 text-white px-2 py-0.5 rounded-full text-[11px]" id="user-xp-count">0 XP</span>
                </div>
                <button onclick="openGalleryModal()" class="neal-btn bg-sky-100 hover:bg-sky-200 px-3 py-1.5 text-xs sm:text-sm">
                    <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><rect x="3" y="3" width="18" height="18" rx="3"/><circle cx="8.5" cy="8.5" r="1.5"/><path d="M21 15l-5-5L5 21"/></svg>
                    <span>הגלריה (<span id="gallery-count">0</span>)</span>
                </button>
                <button onclick="toggleSound()" id="sound-toggle-btn" class="neal-btn bg-slate-100 hover:bg-slate-200 p-2" title="הפעל / השתק צלילים">
                    <svg id="sound-icon-on" class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polygon points="11 5 6 9 2 9 2 15 6 15 11 19 11 5"/><path d="M19.07 4.93a10 10 0 0 1 0 14.14"/><path d="M15.54 8.46a5 5 0 0 1 0 7.07"/></svg>
                    <svg id="sound-icon-off" class="w-4 h-4 hidden text-rose-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polygon points="11 5 6 9 2 9 2 15 6 15 11 19 11 5"/><line x1="23" y1="9" x2="17" y2="15"/><line x1="17" y1="9" x2="23" y2="15"/></svg>
                </button>
                <button id="back-to-hub-btn" onclick="navigateTo('hub')" class="hidden neal-btn bg-amber-300 hover:bg-amber-400 px-3.5 py-1.5 text-xs sm:text-sm">
                    <span>כל המעבדות</span>
                    <span>←</span>
                </button>
            </div>
        </div>
    </header>

    <!-- תוכן ראשי -->
    <main class="flex-1 max-w-7xl w-full mx-auto px-4 py-6 sm:py-8">

        <!-- ==================== 0. מסך הבית (HUB) ==================== -->
        <section id="view-hub" class="view-section active">
            <div class="text-center max-w-3xl mx-auto mb-10">
                <div class="inline-flex items-center gap-2 neal-pill bg-white px-4 py-1.5 text-xs sm:text-sm font-black mb-4">
                    <span class="w-2.5 h-2.5 rounded-full bg-emerald-500 animate-pulse"></span>
                    <span>8 מעבדות עיצוב אינטראקטיביות • איורי SVG מקצועיים</span>
                </div>
                <h1 class="text-4xl sm:text-6xl font-black text-slate-900 tracking-tight mb-3 leading-tight">
                    מה בא לך <span class="bg-amber-300 px-3 py-0.5 rounded-2xl border-3 border-slate-900 inline-block -rotate-1">לעצב</span> היום?
                </h1>
                <p class="text-base sm:text-lg text-slate-600 font-medium">
                    בחר מעבדה, הרכב פרטים וקטוריים מדויקים, ושמור או הורד את היצירה שלך באיכות גבוהה.
                </p>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <!-- 1. סמארטפון העתיד -->
                <div onclick="navigateTo('phone')" class="neal-card neal-card-interactive bg-sky-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 120 120" class="w-28 h-28">
                                <rect x="34" y="10" width="52" height="100" rx="11" fill="#1e293b" stroke="#0f172a" stroke-width="3"/>
                                <rect x="40" y="16" width="24" height="24" rx="6" fill="#0f172a" stroke="#38bdf8" stroke-width="2"/>
                                <circle cx="47" cy="23" r="3.5" fill="#38bdf8"/><circle cx="57" cy="23" r="3.5" fill="#818cf8"/><circle cx="52" cy="33" r="3.5" fill="#f43f5e"/>
                                <circle cx="60" cy="64" r="14" fill="none" stroke="#facc15" stroke-width="3"/>
                                <rect x="44" y="88" width="32" height="12" rx="4" fill="#10b981"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-sky-300 border border-slate-900 px-2.5 py-0.5 rounded-full">חומרה וגאדג'טים</span>
                        <h2 class="text-xl font-black mt-2 mb-1">סמארטפון העתיד</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">הרכב 22 מודולי מצלמות, מעבד AI, מקרן הולוגרמות ומאוורר טורבו.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 2. סטודיו סניקרס -->
                <div onclick="navigateTo('sneaker')" class="neal-card neal-card-interactive bg-rose-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 180 100" class="w-36 h-24">
                                <path d="M18 72 Q15 48 48 45 L75 24 L96 36 L142 30 L160 52 L162 72 Z" fill="#f43f5e" stroke="#0f172a" stroke-width="3"/>
                                <path d="M14 72 H165 V84 Q165 90 156 90 H22 Q14 90 14 82 Z" fill="#ffffff" stroke="#0f172a" stroke-width="3"/>
                                <path d="M58 58 L95 44 L132 52 L92 64 Z" fill="#facc15" stroke="#0f172a" stroke-width="2"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-rose-300 border border-slate-900 px-2.5 py-0.5 rounded-full">אופנה והנעלה</span>
                        <h2 class="text-xl font-black mt-2 mb-1">סטודיו סניקרס</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">בחר גזרה, טקסטורות קרבון והולוגרפי, צבע 9 אזורים וחרוט שם אישי.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 3. גיבור-על ואווטאר -->
                <div onclick="navigateTo('hero')" class="neal-card neal-card-interactive bg-amber-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 120 120" class="w-28 h-28">
                                <path d="M30 62 L18 106 L102 106 L90 62 Z" fill="#ef4444" stroke="#0f172a" stroke-width="3"/>
                                <rect x="38" y="60" width="44" height="44" rx="12" fill="#2563eb" stroke="#0f172a" stroke-width="3"/>
                                <circle cx="60" cy="38" r="20" fill="#fed7aa" stroke="#0f172a" stroke-width="3"/>
                                <rect x="44" y="31" width="32" height="10" rx="5" fill="#38bdf8" stroke="#0f172a" stroke-width="2.5"/>
                                <polygon points="60,68 68,78 60,88 52,78" fill="#facc15" stroke="#0f172a" stroke-width="2"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-amber-300 border border-slate-900 px-2.5 py-0.5 rounded-full">דמויות וקומיקס</span>
                        <h2 class="text-xl font-black mt-2 mb-1">מעצב גיבור-על</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">עצב חליפות, משקפי לייזר, קסדות, גלימה וכלי נשק וקטוריים.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 4. שעון יוקרה וחכם -->
                <div onclick="navigateTo('watch')" class="neal-card neal-card-interactive bg-emerald-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 120 120" class="w-28 h-28">
                                <rect x="46" y="8" width="28" height="104" rx="6" fill="#334155" stroke="#0f172a" stroke-width="3"/>
                                <circle cx="60" cy="60" r="32" fill="#facc15" stroke="#0f172a" stroke-width="3"/>
                                <circle cx="60" cy="60" r="24" fill="#0f172a"/>
                                <line x1="60" y1="60" x2="60" y2="42" stroke="#ffffff" stroke-width="3" stroke-linecap="round"/>
                                <line x1="60" y1="60" x2="74" y2="60" stroke="#38bdf8" stroke-width="2.5" stroke-linecap="round"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-emerald-300 border border-slate-900 px-2.5 py-0.5 rounded-full">שענות ואקססוריז</span>
                        <h2 class="text-xl font-black mt-2 mb-1">שעון יוקרה וחכם</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">שעון עם מחוגים הפועלים בזמן אמת, לוח טורביון, מצב ירח או Smart.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 5. מכונית החלומות -->
                <div onclick="navigateTo('car')" class="neal-card neal-card-interactive bg-purple-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 180 95" class="w-36 h-20">
                                <path d="M18 64 L34 42 L72 26 L124 26 L158 46 L168 64 Z" fill="#8b5cf6" stroke="#0f172a" stroke-width="3"/>
                                <polygon points="74,31 118,31 136,45 64,45" fill="#bae6fd" stroke="#0f172a" stroke-width="2"/>
                                <circle cx="48" cy="66" r="14" fill="#1e293b" stroke="#0f172a" stroke-width="3"/><circle cx="48" cy="66" r="6" fill="#e2e8f0"/>
                                <circle cx="136" cy="66" r="14" fill="#1e293b" stroke="#0f172a" stroke-width="3"/><circle cx="136" cy="66" r="6" fill="#e2e8f0"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-purple-300 border border-slate-900 px-2.5 py-0.5 rounded-full">רכב ותעופה</span>
                        <h2 class="text-xl font-black mt-2 mb-1">מכונית החלומות</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">6 דגמי-על, כנפי קרבון, להבות טורבו, ניאון ומד סאונד מנוע V12.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 6. חדר הגיימינג -->
                <div onclick="navigateTo('room')" class="neal-card neal-card-interactive bg-indigo-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 160 100" class="w-36 h-24">
                                <rect x="24" y="64" width="112" height="10" rx="3" fill="#334155" stroke="#0f172a" stroke-width="2.5"/>
                                <rect x="32" y="74" width="8" height="20" fill="#0f172a"/><rect x="120" y="74" width="8" height="20" fill="#0f172a"/>
                                <rect x="46" y="28" width="56" height="30" rx="4" fill="#0f172a" stroke="#38bdf8" stroke-width="2.5"/>
                                <rect x="110" y="34" width="20" height="30" rx="3" fill="#1e293b" stroke="#a855f7" stroke-width="2"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-indigo-300 border border-slate-900 px-2.5 py-0.5 rounded-full">עיצוב פנים וגיימינג</span>
                        <h2 class="text-xl font-black mt-2 mb-1">חדר הגיימינג</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">מקם 18 פריטי ציוד, סימולטור נהיגה, ארקייד ותאורת RGB.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 7. סטודיו פיקסל-ארט -->
                <div onclick="navigateTo('pixel')" class="neal-card neal-card-interactive bg-pink-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 100 100" class="w-24 h-24">
                                <rect x="20" y="20" width="15" height="15" fill="#ec4899"/>
                                <rect x="35" y="20" width="15" height="15" fill="#f43f5e"/>
                                <rect x="50" y="20" width="15" height="15" fill="#f43f5e"/>
                                <rect x="65" y="20" width="15" height="15" fill="#ec4899"/>
                                <rect x="20" y="35" width="60" height="15" fill="#38bdf8"/>
                                <rect x="35" y="50" width="30" height="15" fill="#facc15"/>
                                <rect x="20" y="65" width="15" height="15" fill="#0f172a"/>
                                <rect x="65" y="65" width="15" height="15" fill="#0f172a"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-pink-300 border border-slate-900 px-2.5 py-0.5 rounded-full">אמנות רטרו</span>
                        <h2 class="text-xl font-black mt-2 mb-1">סטודיו פיקסל-ארט</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">רשת 16×16 ו-32×32, מראה כפולה X/Y, דלי מילוי ותבניות רטרו.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>

                <!-- 8. סטודיו לוגואים -->
                <div onclick="navigateTo('logo')" class="neal-card neal-card-interactive bg-teal-100 p-5 cursor-pointer flex flex-col justify-between">
                    <div>
                        <div class="w-full h-36 bg-white rounded-2xl border-2.5 border-slate-900 mb-4 flex items-center justify-center overflow-hidden p-3">
                            <svg viewBox="0 0 120 120" class="w-28 h-28">
                                <polygon points="60,12 104,36 104,84 60,108 16,84 16,36" fill="#0d9488" stroke="#0f172a" stroke-width="3.5"/>
                                <polygon points="62,28 40,64 58,64 52,92 80,54 62,54" fill="#facc15" stroke="#0f172a" stroke-width="2.5"/>
                            </svg>
                        </div>
                        <span class="text-[11px] font-black uppercase tracking-wider bg-teal-300 border border-slate-900 px-2.5 py-0.5 rounded-full">מיתוג וגרפיקה</span>
                        <h2 class="text-xl font-black mt-2 mb-1">מעצב לוגואים וקטורי</h2>
                        <p class="text-xs sm:text-sm text-slate-700 font-medium">8 מסגרות, 20 אייקונים חדים, גרדיאנטים וייצוא PNG או SVG.</p>
                    </div>
                    <div class="mt-4 pt-3 border-t-2 border-slate-900/15 flex items-center justify-between font-black text-sm">
                        <span>התחל לעצב</span>
                        <span>←</span>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 1. מעצב סמארטפון העתיד ==================== -->
        <section id="view-phone" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">מעבדת סמארטפון העתיד</h2>
                    <p class="text-sm text-slate-600 font-medium">גרור רכיבים למכשיר, סובב או שנה גודל והפוך בין גב המכשיר למסך.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="saveCurrentToGallery('phone')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportPhonePNG()" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <!-- אזור הבמה (Canvas) -->
                <div class="lg:col-span-7 neal-card bg-white p-5 flex flex-col items-center">
                    <div class="w-full flex flex-wrap items-center justify-between gap-2 mb-4 pb-3 border-b-2 border-slate-100">
                        <div class="flex gap-2">
                            <button onclick="setPhoneSide('back')" id="btn-phone-back" class="neal-btn bg-slate-900 text-white px-3.5 py-1.5 text-xs">גב המכשיר</button>
                            <button onclick="setPhoneSide('front')" id="btn-phone-front" class="neal-btn bg-white px-3.5 py-1.5 text-xs">מסך קדמי</button>
                        </div>
                        <div class="flex gap-2">
                            <button onclick="clearPhoneParts()" class="neal-btn bg-rose-100 hover:bg-rose-200 px-3 py-1.5 text-xs">נקה רכיבים</button>
                        </div>
                    </div>

                    <!-- גוף הסמארטפון -->
                    <div id="phone-stage-bg" class="w-full py-6 rounded-2xl bg-slate-100 border-2 border-slate-200 flex items-center justify-center relative overflow-hidden">
                        <div id="phone-chassis" class="relative w-[270px] h-[540px] rounded-[44px] border-[5px] border-slate-900 shadow-2xl transition-all duration-300 overflow-hidden" style="background: linear-gradient(145deg, #334155, #0f172a);">
                            <!-- שכבת תאורת Glyph / LED -->
                            <svg id="phone-glyph-layer" viewBox="0 0 270 540" class="absolute inset-0 w-full h-full pointer-events-none opacity-80"></svg>
                            <!-- שכבת מסך קדמי -->
                            <div id="phone-front-screen" class="hidden absolute inset-2.5 rounded-[34px] bg-gradient-to-br from-indigo-950 via-slate-900 to-sky-950 border-2 border-slate-700 pointer-events-none flex flex-col justify-between p-5 text-white">
                                <div class="text-center mt-8">
                                    <div class="text-5xl font-black tracking-tight" id="phone-lock-clock">12:45</div>
                                    <div class="text-xs text-sky-300 font-bold mt-1">GUY OS • 5G ULTRA</div>
                                </div>
                                <div class="grid grid-cols-4 gap-2 mb-4 opacity-80">
                                    <div class="h-11 rounded-xl bg-sky-500/30 border border-sky-400/40"></div>
                                    <div class="h-11 rounded-xl bg-amber-500/30 border border-amber-400/40"></div>
                                    <div class="h-11 rounded-xl bg-rose-500/30 border border-rose-400/40"></div>
                                    <div class="h-11 rounded-xl bg-emerald-500/30 border border-emerald-400/40"></div>
                                </div>
                            </div>
                            <!-- שכבת רכיבים נגררים -->
                            <div id="phone-parts-layer" class="absolute inset-0 w-full h-full"></div>
                        </div>
                    </div>

                    <!-- פקדי רכיב נבחר -->
                    <div id="phone-selected-controls" class="hidden w-full mt-4 p-3 rounded-xl bg-sky-50 border-2 border-slate-900 flex flex-wrap items-center justify-between gap-2">
                        <span class="text-xs font-black text-slate-800" id="phone-selected-name">רכיב נבחר</span>
                        <div class="flex flex-wrap gap-1.5">
                            <button onclick="nudgePhonePart(0, -8)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז למעלה">↑</button>
                            <button onclick="nudgePhonePart(0, 8)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז למטה">↓</button>
                            <button onclick="nudgePhonePart(-8, 0)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז שמאלה">←</button>
                            <button onclick="nudgePhonePart(8, 0)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז ימינה">→</button>
                            <button onclick="transformSelectedPhonePart('scaleUp')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">+ הגדל</button>
                            <button onclick="transformSelectedPhonePart('scaleDown')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">- הקטן</button>
                            <button onclick="transformSelectedPhonePart('rotate')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">↻ סובב</button>
                            <button onclick="transformSelectedPhonePart('center')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">מרכז</button>
                            <button onclick="deleteSelectedPhonePart()" class="neal-btn bg-rose-200 px-2.5 py-1.5 text-xs">מחק</button>
                        </div>
                    </div>

                    <!-- מדדי מכשיר בזמן אמת -->
                    <div class="grid grid-cols-4 gap-2 w-full mt-4">
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">מחיר משוער</div>
                            <div class="text-base sm:text-lg font-black text-emerald-600" id="metric-phone-price">₪3,490</div>
                        </div>
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">משקל</div>
                            <div class="text-base sm:text-lg font-black text-slate-900" id="metric-phone-weight">185g</div>
                        </div>
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">סוללה</div>
                            <div class="text-base sm:text-lg font-black text-sky-600" id="metric-phone-bat">5000mAh</div>
                        </div>
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">מדד חדשנות</div>
                            <div class="text-base sm:text-lg font-black text-amber-600" id="metric-phone-inno">40%</div>
                        </div>
                    </div>
                </div>

                <!-- פאנל שליטה ורכיבים -->
                <div class="lg:col-span-5 space-y-4">
                    <div class="neal-card p-4 bg-white">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider mb-2">תבניות מוכנות להשראה</h3>
                        <div class="grid grid-cols-2 sm:grid-cols-4 gap-2">
                            <button onclick="applyPhonePreset('ultra')" class="neal-btn bg-sky-100 hover:bg-sky-200 py-1.5 text-xs">ספינת דגל</button>
                            <button onclick="applyPhonePreset('gamer')" class="neal-btn bg-purple-100 hover:bg-purple-200 py-1.5 text-xs">מפלצת גיימינג</button>
                            <button onclick="applyPhonePreset('spy')" class="neal-btn bg-emerald-100 hover:bg-emerald-200 py-1.5 text-xs">סוכן סייבר</button>
                            <button onclick="applyPhonePreset('luxury')" class="neal-btn bg-amber-100 hover:bg-amber-200 py-1.5 text-xs">שיא היוקרה</button>
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white space-y-3">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">1. גימור גוף ותאורה</h3>
                        <div class="grid grid-cols-5 gap-2">
                            <button onclick="setPhoneFinish('titanium')" class="h-9 rounded-xl border-2 border-slate-900 bg-gradient-to-br from-slate-600 to-slate-900" title="טיטניום שחור"></button>
                            <button onclick="setPhoneFinish('silver')" class="h-9 rounded-xl border-2 border-slate-900 bg-gradient-to-br from-slate-100 to-slate-300" title="כסף טהור"></button>
                            <button onclick="setPhoneFinish('rosegold')" class="h-9 rounded-xl border-2 border-slate-900 bg-gradient-to-br from-amber-200 to-rose-300" title="זהב ורוד"></button>
                            <button onclick="setPhoneFinish('cyberblue')" class="h-9 rounded-xl border-2 border-slate-900 bg-gradient-to-br from-sky-400 to-indigo-700" title="כחול סייבר"></button>
                            <button onclick="setPhoneFinish('emerald')" class="h-9 rounded-xl border-2 border-slate-900 bg-gradient-to-br from-emerald-400 to-teal-800" title="ירוק אמרלד"></button>
                        </div>
                        <div class="grid grid-cols-2 gap-2 pt-1">
                            <div>
                                <span class="text-[11px] font-bold text-slate-600 block mb-1">צורת מכשיר:</span>
                                <select id="phone-form-select" onchange="updatePhoneForm()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="slab">Pro רגיל (מעוגל)</option>
                                    <option value="ultra">Ultra חד (זוויתי)</option>
                                    <option value="fold">מתקפל Fold רחב</option>
                                </select>
                            </div>
                            <div>
                                <span class="text-[11px] font-bold text-slate-600 block mb-1">תאורת גב (Glyph):</span>
                                <select id="phone-glyph-select" onchange="updatePhoneForm()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="none">ללא תאורה</option>
                                    <option value="ring">טבעת ניאון תכלת</option>
                                    <option value="cyber">קווי סייבר ירוקים</option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white">
                        <div class="flex items-center justify-between mb-3">
                            <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">2. 22 מודולי חומרה להוספה</h3>
                            <span class="text-[11px] text-slate-400 font-bold">לחץ להוספה</span>
                        </div>
                        <div class="grid grid-cols-2 gap-2.5 max-h-[340px] overflow-y-auto pl-1" id="phone-parts-palette"></div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 2. סטודיו סניקרס ==================== -->
        <section id="view-sneaker" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">סטודיו עיצוב סניקרס</h2>
                    <p class="text-sm text-slate-600 font-medium">לחץ על כל חלק בנעל כדי לצבוע אותו, החל טקסטורות יוקרה וחרוט שם אישי.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="randomizeSneaker()" class="neal-btn bg-purple-200 hover:bg-purple-300 px-3.5 py-2 text-sm">הפתע אותי</button>
                    <button onclick="saveCurrentToGallery('sneaker')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportSvgElement('sneaker-svg', 'guy-fun-sneaker.png', 900, 520)" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-7 neal-card bg-white p-5 flex flex-col items-center">
                    <div class="w-full flex items-center justify-between mb-3">
                        <span class="text-xs font-black bg-rose-100 border border-slate-900 px-3 py-1 rounded-full">אזור נבחר: <span id="sneaker-active-zone-name">גוף הנעל (Quarter)</span></span>
                        <label class="flex items-center gap-1.5 text-xs font-bold cursor-pointer">
                            <input type="checkbox" id="sneaker-glow-check" onchange="updateSneakerRender()" class="w-4 h-4 accent-slate-900">
                            <span>סוליה זוהרת בחושך</span>
                        </label>
                    </div>

                    <div id="sneaker-stage" class="w-full rounded-2xl bg-gradient-to-b from-slate-50 to-slate-200 border-2 border-slate-200 p-4 flex items-center justify-center transition-colors">
                        <svg id="sneaker-svg" viewBox="0 0 560 310" class="w-full max-w-[540px] h-auto drop-shadow-xl">
                            <defs>
                                <pattern id="pat-carbon" width="8" height="8" patternUnits="userSpaceOnUse">
                                    <rect width="8" height="8" fill="#1e293b"/>
                                    <rect x="0" y="0" width="4" height="4" fill="#0f172a"/>
                                    <rect x="4" y="4" width="4" height="4" fill="#334155"/>
                                </pattern>
                                <pattern id="pat-checker" width="16" height="16" patternUnits="userSpaceOnUse">
                                    <rect width="16" height="16" fill="#ffffff"/>
                                    <rect x="0" y="0" width="8" height="8" fill="#0f172a"/>
                                    <rect x="8" y="8" width="8" height="8" fill="#0f172a"/>
                                </pattern>
                                <linearGradient id="pat-holo" x1="0%" y1="0%" x2="100%" y2="100%">
                                    <stop offset="0%" stop-color="#38bdf8"/>
                                    <stop offset="50%" stop-color="#e879f9"/>
                                    <stop offset="100%" stop-color="#facc15"/>
                                </linearGradient>
                                <pattern id="pat-mesh" width="6" height="6" patternUnits="userSpaceOnUse">
                                    <rect width="6" height="6" fill="#334155"/>
                                    <circle cx="3" cy="3" r="1.5" fill="#94a3b8"/>
                                </pattern>
                                <pattern id="pat-camo" width="24" height="24" patternUnits="userSpaceOnUse">
                                    <rect width="24" height="24" fill="#3f6212"/>
                                    <circle cx="6" cy="8" r="6" fill="#1a2e05"/>
                                    <circle cx="18" cy="16" r="7" fill="#713f12"/>
                                    <circle cx="16" cy="5" r="4" fill="#a3e635"/>
                                </pattern>
                            </defs>
                            <!-- צל תחתון -->
                            <ellipse cx="280" cy="272" rx="235" ry="14" fill="#0f172a" opacity="0.18"/>
                            <!-- לשונית -->
                            <path id="sz-tongue" onclick="selectSneakerZone('tongue', 'לשונית הנעל')" class="sneaker-zone" d="M225 94 L242 42 Q265 34 286 46 L296 98 Z" fill="#f43f5e" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- גוף הנעל הראשי -->
                            <path id="sz-quarter" onclick="selectSneakerZone('quarter', 'גוף הנעל (Quarter)')" class="sneaker-zone" d="M145 216 L175 112 L255 68 L315 102 L425 84 L488 128 L508 214 Z" fill="#ffffff" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- קדמת הנעל (Toebox) -->
                            <path id="sz-toe" onclick="selectSneakerZone('toe', 'קדמת הנעל (Toebox)')" class="sneaker-zone" d="M44 216 Q42 162 110 148 L175 112 L162 216 Z" fill="#f8fafc" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- מגן בוץ קדמי -->
                            <path id="sz-mudguard" onclick="selectSneakerZone('mudguard', 'מגן קדמי')" class="sneaker-zone" d="M40 218 Q40 185 88 178 L152 178 L148 218 Z" fill="#0f172a" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- עקב -->
                            <path id="sz-heel" onclick="selectSneakerZone('heel', 'מגן עקב')" class="sneaker-zone" d="M425 84 L488 128 L512 214 L438 214 L415 142 Z" fill="#f43f5e" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- סמל צד (Swoosh / Wing) -->
                            <path id="sz-swoosh" onclick="selectSneakerZone('swoosh', 'סמל צדדי')" class="sneaker-zone" d="M172 176 Q265 162 395 114 L412 130 Q285 194 166 194 Z" fill="#facc15" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- סוליה אמצעית -->
                            <path id="sz-midsole" onclick="selectSneakerZone('midsole', 'סוליה אמצעית')" class="sneaker-zone" d="M40 218 Q38 238 46 248 L512 248 Q520 232 512 214 L40 218 Z" fill="#ffffff" stroke="#0f172a" stroke-width="3.5"/>
                            <!-- כרית אוויר -->
                            <rect id="sz-air" onclick="selectSneakerZone('air', 'כרית אוויר')" class="sneaker-zone" x="392" y="224" width="76" height="16" rx="8" fill="#38bdf8" stroke="#0f172a" stroke-width="2.5"/>
                            <!-- סוליה תחתונה -->
                            <path id="sz-outsole" onclick="selectSneakerZone('outsole', 'סוליה תחתונה')" class="sneaker-zone" d="M44 248 H514 L508 262 H48 Z" fill="#0f172a" stroke="#0f172a" stroke-width="3"/>
                            <!-- שרוכים -->
                            <g id="sz-laces" onclick="selectSneakerZone('laces', 'שרוכים')" class="sneaker-zone">
                                <rect x="174" y="102" width="34" height="9" rx="4" transform="rotate(-18 174 102)" fill="#ffffff" stroke="#0f172a" stroke-width="2.5"/>
                                <rect x="196" y="88" width="34" height="9" rx="4" transform="rotate(-18 196 88)" fill="#ffffff" stroke="#0f172a" stroke-width="2.5"/>
                                <rect x="218" y="74" width="34" height="9" rx="4" transform="rotate(-18 218 74)" fill="#ffffff" stroke="#0f172a" stroke-width="2.5"/>
                            </g>
                            <!-- תג צדדי וחריטת טקסט -->
                            <g id="sneaker-badge-layer"></g>
                            <text id="sneaker-heel-text" x="466" y="176" fill="#ffffff" font-family="Rubik, sans-serif" font-weight="900" font-size="13" text-anchor="middle" transform="rotate(-12 466 176)">GUY</text>
                        </svg>
                    </div>

                    <!-- בחירת גזרת נעל -->
                    <div class="w-full mt-4">
                        <span class="text-xs font-bold text-slate-600 block mb-1">גזרת נעל (Silhouette):</span>
                        <div class="grid grid-cols-4 gap-1.5 pt-1">
                            <button onclick="setSneakerCut('low')" data-scut="low" class="scut-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">Low נמוכה</button>
                            <button onclick="setSneakerCut('high')" data-scut="high" class="scut-btn neal-btn bg-white py-1.5 text-xs">High גבוהה</button>
                            <button onclick="setSneakerCut('runner')" data-scut="runner" class="scut-btn neal-btn bg-white py-1.5 text-xs">Runner ריצה</button>
                            <button onclick="setSneakerCut('skate')" data-scut="skate" class="scut-btn neal-btn bg-white py-1.5 text-xs">Skate רחבה</button>
                        </div>
                    </div>
                </div>

                <!-- פאנל צבעים וחומרים -->
                <div class="lg:col-span-5 space-y-4">
                    <div class="neal-card p-4 bg-white space-y-3">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">1. צבע וטקסטורה לאזור הנבחר</h3>
                        <div class="grid grid-cols-6 gap-2" id="sneaker-swatches"></div>
                        <div class="flex items-center gap-2 pt-1">
                            <span class="text-xs font-bold">צבע חופשי:</span>
                            <input type="color" id="sneaker-custom-color" value="#f43f5e" onchange="applySneakerColor(this.value)" class="w-10 h-8 rounded border-2 border-slate-900 cursor-pointer">
                        </div>

                        <div class="pt-2 border-t border-slate-100">
                            <span class="text-xs font-bold text-slate-600 block mb-1.5">חומר וטקסטורה:</span>
                            <div class="grid grid-cols-3 gap-2" id="sneaker-materials">
                                <button onclick="setSneakerMaterial('leather')" data-mat="leather" class="smat-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">עור חלק</button>
                                <button onclick="setSneakerMaterial('suede')" data-mat="suede" class="smat-btn neal-btn bg-white py-1.5 text-xs">זמש מט</button>
                                <button onclick="setSneakerMaterial('carbon')" data-mat="carbon" class="smat-btn neal-btn bg-white py-1.5 text-xs">קרבון</button>
                                <button onclick="setSneakerMaterial('checker')" data-mat="checker" class="smat-btn neal-btn bg-white py-1.5 text-xs">משבצות</button>
                                <button onclick="setSneakerMaterial('holo')" data-mat="holo" class="smat-btn neal-btn bg-white py-1.5 text-xs">הולוגרפי</button>
                                <button onclick="setSneakerMaterial('camo')" data-mat="camo" class="smat-btn neal-btn bg-white py-1.5 text-xs">קמופלאז'</button>
                            </div>
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white space-y-3">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">2. פרטים מיוחדים וחריטה</h3>
                        <div class="grid grid-cols-2 gap-2">
                            <div>
                                <span class="text-xs font-bold block mb-1">טקסט על העקב:</span>
                                <input type="text" id="sneaker-text-input" maxlength="6" value="GUY" oninput="updateSneakerRender()" class="w-full border-2 border-slate-900 rounded-lg px-2.5 py-1.5 text-xs font-black uppercase">
                            </div>
                            <div>
                                <span class="text-xs font-bold block mb-1">תג צדדי:</span>
                                <select id="sneaker-badge-select" onchange="updateSneakerRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="none">ללא תג</option>
                                    <option value="bolt">ברק כפול</option>
                                    <option value="wing">כנף מהירות</option>
                                    <option value="star">כוכב על</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 3. מעצב גיבור-על ואווטאר ==================== -->
        <section id="view-hero" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">מעבדת גיבורי-על ואווטאר</h2>
                    <p class="text-sm text-slate-600 font-medium">הרכב גיבור וקטורי שלם עם חליפות, קסדות, גלימה וכלי אנרגיה.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="randomizeHero()" class="neal-btn bg-purple-200 hover:bg-purple-300 px-3.5 py-2 text-sm">הפתע אותי</button>
                    <button onclick="saveCurrentToGallery('hero')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportSvgElement('hero-svg', 'guy-fun-hero.png', 700, 760)" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-7 neal-card bg-white p-5 flex flex-col items-center">
                    <div class="w-full rounded-2xl border-2 border-slate-900 overflow-hidden flex items-center justify-center bg-slate-900">
                        <svg id="hero-svg" viewBox="0 0 400 440" class="w-full max-w-[420px] h-auto">
                            <g id="hero-bg-layer"></g>
                            <g id="hero-cape-layer"></g>
                            <g id="hero-body-layer"></g>
                            <g id="hero-head-layer"></g>
                            <g id="hero-gear-layer"></g>
                            <g id="hero-nameplate-layer"></g>
                        </svg>
                    </div>
                </div>

                <div class="lg:col-span-5 space-y-3.5">
                    <div class="neal-card p-4 bg-white">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider mb-2">תבניות דמויות מוכנות</h3>
                        <div class="grid grid-cols-2 sm:grid-cols-4 gap-2">
                            <button onclick="applyHeroPreset('cyberknight')" class="neal-btn bg-blue-100 hover:bg-blue-200 py-1.5 text-xs">אביר סייבר</button>
                            <button onclick="applyHeroPreset('shadow')" class="neal-btn bg-slate-200 hover:bg-slate-300 py-1.5 text-xs">נינג'ת הצל</button>
                            <button onclick="applyHeroPreset('solar')" class="neal-btn bg-amber-100 hover:bg-amber-200 py-1.5 text-xs">מגן השמש</button>
                            <button onclick="applyHeroPreset('dragon')" class="neal-btn bg-rose-100 hover:bg-rose-200 py-1.5 text-xs">מלך הדרקונים</button>
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white space-y-3">
                        <div>
                            <span class="text-xs font-bold text-slate-700 block mb-1.5">1. סגנון חליפה:</span>
                            <div class="grid grid-cols-4 gap-1.5">
                                <button onclick="setHeroProp('suit', 'cyber')" data-hsuit="cyber" class="hsuit-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">סייבר</button>
                                <button onclick="setHeroProp('suit', 'classic')" data-hsuit="classic" class="hsuit-btn neal-btn bg-white py-1.5 text-xs">קלאסי</button>
                                <button onclick="setHeroProp('suit', 'ninja')" data-hsuit="ninja" class="hsuit-btn neal-btn bg-white py-1.5 text-xs">נינג'ה</button>
                                <button onclick="setHeroProp('suit', 'space')" data-hsuit="space" class="hsuit-btn neal-btn bg-white py-1.5 text-xs">חלל</button>
                                <button onclick="setHeroProp('suit', 'royal')" data-hsuit="royal" class="hsuit-btn neal-btn bg-white py-1.5 text-xs">אביר מלוכה</button>
                                <button onclick="setHeroProp('suit', 'samurai')" data-hsuit="samurai" class="hsuit-btn neal-btn bg-white py-1.5 text-xs">סמוראי</button>
                                <button onclick="setHeroProp('suit', 'dragon')" data-hsuit="dragon" class="hsuit-btn neal-btn bg-white py-1.5 text-xs">דרקון אש</button>
                            </div>
                        </div>

                        <div>
                            <span class="text-xs font-bold text-slate-700 block mb-1.5">2. עיניים ומשקפיים:</span>
                            <div class="grid grid-cols-3 gap-1.5">
                                <button onclick="setHeroProp('visor', 'cyber')" data-hvisor="cyber" class="hvisor-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">משקף סייבר</button>
                                <button onclick="setHeroProp('visor', 'mask')" data-hvisor="mask" class="hvisor-btn neal-btn bg-white py-1.5 text-xs">מסיכת גיבור</button>
                                <button onclick="setHeroProp('visor', 'shades')" data-hvisor="shades" class="hvisor-btn neal-btn bg-white py-1.5 text-xs">משקפי שמש</button>
                                <button onclick="setHeroProp('visor', 'vr')" data-hvisor="vr" class="hvisor-btn neal-btn bg-white py-1.5 text-xs">משקפי VR</button>
                                <button onclick="setHeroProp('visor', 'glow')" data-hvisor="glow" class="hvisor-btn neal-btn bg-white py-1.5 text-xs">עיני אנרגיה</button>
                                <button onclick="setHeroProp('visor', 'none')" data-hvisor="none" class="hvisor-btn neal-btn bg-white py-1.5 text-xs">עיניים רגילות</button>
                            </div>
                        </div>

                        <div>
                            <span class="text-xs font-bold text-slate-700 block mb-1.5">3. שיער או קסדה:</span>
                            <div class="grid grid-cols-3 gap-1.5">
                                <button onclick="setHeroProp('hair', 'spiky')" data-hhair="spiky" class="hhair-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">קוצים</button>
                                <button onclick="setHeroProp('hair', 'hood')" data-hhair="hood" class="hhair-btn neal-btn bg-white py-1.5 text-xs">ברדס צל</button>
                                <button onclick="setHeroProp('hair', 'helmet')" data-hhair="helmet" class="hhair-btn neal-btn bg-white py-1.5 text-xs">קסדת קרב</button>
                                <button onclick="setHeroProp('hair', 'crown')" data-hhair="crown" class="hhair-btn neal-btn bg-white py-1.5 text-xs">כתר זהב</button>
                                <button onclick="setHeroProp('hair', 'cyberhorns')" data-hhair="cyberhorns" class="hhair-btn neal-btn bg-white py-1.5 text-xs">קרני סייבר</button>
                                <button onclick="setHeroProp('hair', 'fade')" data-hhair="fade" class="hhair-btn neal-btn bg-white py-1.5 text-xs">תספורת מודרנית</button>
                            </div>
                        </div>

                        <div class="grid grid-cols-2 gap-2 pt-2 border-t border-slate-100">
                            <div>
                                <span class="text-xs font-bold block mb-1">כלי אנרגיה וציוד:</span>
                                <select id="hero-gear-select" onchange="updateHeroRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="none">ללא ציוד</option>
                                    <option value="wings">כנפיים מכניות</option>
                                    <option value="shield">מגן הולוגרפי</option>
                                    <option value="sword">חרב לייזר על הגב</option>
                                    <option value="hammer">פטיש ברקים מיתולוגי</option>
                                    <option value="staff">מטה אנרגיה קוסמי</option>
                                </select>
                            </div>
                            <div>
                                <span class="text-xs font-bold block mb-1">רקע סצנה:</span>
                                <select id="hero-bg-select" onchange="updateHeroRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="city">עיר לילה ניאון</option>
                                    <option value="space">חלל עמוק</option>
                                    <option value="volcano">הר געש לוהט</option>
                                </select>
                            </div>
                        </div>

                        <div class="grid grid-cols-3 gap-2 pt-2 border-t border-slate-100">
                            <div>
                                <span class="text-[11px] font-bold block">צבע חליפה:</span>
                                <input type="color" id="hero-suit-color" value="#2563eb" onchange="updateHeroRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                            </div>
                            <div>
                                <span class="text-[11px] font-bold block">צבע סמל/גלימה:</span>
                                <input type="color" id="hero-accent-color" value="#facc15" onchange="updateHeroRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                            </div>
                            <div>
                                <span class="text-[11px] font-bold block">שם הגיבור:</span>
                                <input type="text" id="hero-name-input" maxlength="14" value="SUPER GUY" oninput="updateHeroRender()" class="w-full h-8 border-2 border-slate-900 rounded px-2 text-xs font-black uppercase">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 4. מעצב שעון יוקרה וחכם ==================== -->
        <section id="view-watch" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">סטודיו שעוני יוקרה וחכמים</h2>
                    <p class="text-sm text-slate-600 font-medium">עצב שעון מכני עם מחוגים הפועלים בזמן אמת או שעון חכם.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="randomizeWatch()" class="neal-btn bg-purple-200 hover:bg-purple-300 px-3.5 py-2 text-sm">הפתע אותי</button>
                    <button onclick="saveCurrentToGallery('watch')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportSvgElement('watch-svg', 'guy-fun-watch.png', 700, 820)" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-7 neal-card bg-white p-5 flex flex-col items-center">
                    <div id="watch-stage" class="w-full rounded-2xl bg-gradient-to-b from-slate-100 to-slate-200 border-2 border-slate-200 p-6 flex items-center justify-center transition-colors">
                        <svg id="watch-svg" viewBox="0 0 360 440" class="w-full max-w-[340px] h-auto drop-shadow-2xl">
                            <g id="watch-strap-layer"></g>
                            <g id="watch-case-layer"></g>
                            <g id="watch-dial-layer"></g>
                            <g id="watch-hands-layer"></g>
                        </svg>
                    </div>
                </div>

                <div class="lg:col-span-5 space-y-4">
                    <div class="neal-card p-4 bg-white">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider mb-2">דגמי יוקרה מוכנים</h3>
                        <div class="grid grid-cols-3 gap-2">
                            <button onclick="applyWatchPreset('gold')" class="neal-btn bg-amber-100 hover:bg-amber-200 py-1.5 text-xs">רויאל גולד</button>
                            <button onclick="applyWatchPreset('diver')" class="neal-btn bg-sky-100 hover:bg-sky-200 py-1.5 text-xs">צוללן עומק</button>
                            <button onclick="applyWatchPreset('cyber')" class="neal-btn bg-purple-100 hover:bg-purple-200 py-1.5 text-xs">סייבר אולטרה</button>
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white space-y-3.5">
                        <div>
                            <span class="text-xs font-bold text-slate-700 block mb-1.5">1. צורת גוף השעון (Case):</span>
                            <div class="grid grid-cols-4 gap-1.5">
                                <button onclick="setWatchProp('shape', 'round')" data-wshape="round" class="wshape-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">עגול קלאסי</button>
                                <button onclick="setWatchProp('shape', 'ultra')" data-wshape="ultra" class="wshape-btn neal-btn bg-white py-1.5 text-xs">Ultra מרובע</button>
                                <button onclick="setWatchProp('shape', 'octa')" data-wshape="octa" class="wshape-btn neal-btn bg-white py-1.5 text-xs">מתומן יוקרה</button>
                                <button onclick="setWatchProp('shape', 'tonneau')" data-wshape="tonneau" class="wshape-btn neal-btn bg-white py-1.5 text-xs">חבית Tonneau</button>
                            </div>
                        </div>

                        <div>
                            <span class="text-xs font-bold text-slate-700 block mb-1.5">2. סוג לוח ומנגנון:</span>
                            <div class="grid grid-cols-2 gap-2">
                                <button onclick="setWatchProp('dial', 'chrono')" data-wdial="chrono" class="wdial-btn neal-btn bg-slate-900 text-white py-2 text-xs">כרונוגרף</button>
                                <button onclick="setWatchProp('dial', 'skeleton')" data-wdial="skeleton" class="wdial-btn neal-btn bg-white py-2 text-xs">שלד מכני</button>
                                <button onclick="setWatchProp('dial', 'moonphase')" data-wdial="moonphase" class="wdial-btn neal-btn bg-white py-2 text-xs">מצב ירח (Moon)</button>
                                <button onclick="setWatchProp('dial', 'tourbillon')" data-wdial="tourbillon" class="wdial-btn neal-btn bg-white py-2 text-xs">טורביון כפול</button>
                                <button onclick="setWatchProp('dial', 'digital')" data-wdial="digital" class="wdial-btn neal-btn bg-white py-2 text-xs col-span-2">דיגיטלי חכם (Smart Ultra)</button>
                            </div>
                        </div>

                        <div class="grid grid-cols-2 gap-2 pt-2 border-t border-slate-100">
                            <div>
                                <span class="text-xs font-bold block mb-1">סוג רצועה:</span>
                                <select id="watch-strap-type" onchange="updateWatchRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="links">חוליות מתכת</option>
                                    <option value="sport">סיליקון ספורט</option>
                                    <option value="nato">רצועת נאטו מפוספסת</option>
                                </select>
                            </div>
                            <div>
                                <span class="text-xs font-bold block mb-1">שנתות וספרות:</span>
                                <select id="watch-numerals-select" onchange="updateWatchRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                    <option value="batons">קווים זוהרים</option>
                                    <option value="roman">ספרות רומיות</option>
                                    <option value="diamonds">אבני יהלום</option>
                                </select>
                            </div>
                        </div>

                        <div class="grid grid-cols-3 gap-2 pt-2 border-t border-slate-100">
                            <div>
                                <span class="text-[11px] font-bold block">מתכת גוף:</span>
                                <input type="color" id="watch-case-color" value="#cbd5e1" onchange="updateWatchRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                            </div>
                            <div>
                                <span class="text-[11px] font-bold block">רקע לוח:</span>
                                <input type="color" id="watch-dial-color" value="#0f172a" onchange="updateWatchRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                            </div>
                            <div>
                                <span class="text-[11px] font-bold block">צבע רצועה:</span>
                                <input type="color" id="watch-strap-color" value="#334155" onchange="updateWatchRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                            </div>
                        </div>

                        <div class="flex items-center justify-between pt-1">
                            <label class="flex items-center gap-1.5 text-xs font-bold cursor-pointer">
                                <input type="checkbox" id="watch-bezel-check" checked onchange="updateWatchRender()" class="w-4 h-4 accent-slate-900">
                                <span>בזל צלילה חיצוני</span>
                            </label>
                            <label class="flex items-center gap-1.5 text-xs font-bold cursor-pointer">
                                <input type="checkbox" id="watch-lume-check" onchange="updateWatchRender()" class="w-4 h-4 accent-slate-900">
                                <span>תאורת לילה (Lume)</span>
                            </label>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 5. מעצב מכונית החלומות ==================== -->
        <section id="view-car" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">סדנת מכוניות-על ומרוצים</h2>
                    <p class="text-sm text-slate-600 font-medium">בחר שלדת מרוץ, שדרג אווירודינמיקה ובדוק את שאגת מנוע ה-V12.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="revCarEngine()" class="neal-btn bg-rose-400 hover:bg-rose-500 text-white px-4 py-2 text-sm">לחץ על הגז (V12)</button>
                    <button onclick="saveCurrentToGallery('car')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportSvgElement('car-svg', 'guy-fun-car.png', 1000, 480)" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-7 neal-card bg-white p-5 flex flex-col items-center">
                    <div class="w-full rounded-2xl border-2 border-slate-900 overflow-hidden">
                        <svg id="car-svg" viewBox="0 0 600 280" class="w-full h-auto">
                            <g id="car-env-layer"></g>
                            <g id="car-neon-layer"></g>
                            <g id="car-flames-layer"></g>
                            <g id="car-body-layer"></g>
                            <g id="car-wheels-layer"></g>
                        </svg>
                    </div>
                    <div class="grid grid-cols-3 gap-3 w-full mt-4">
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">מהירות מרבית</div>
                            <div class="text-lg font-black text-rose-600" id="car-stat-speed">345 קמ"ש</div>
                        </div>
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">0-100 קמ"ש</div>
                            <div class="text-lg font-black text-sky-600" id="car-stat-accel">2.4 שנ'</div>
                        </div>
                        <div class="bg-slate-50 border-2 border-slate-900 rounded-xl p-2.5 text-center">
                            <div class="text-[11px] font-bold text-slate-500">כוח סוס</div>
                            <div class="text-lg font-black text-amber-600" id="car-stat-hp">1,050 HP</div>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-5 neal-card p-4 bg-white space-y-3.5">
                    <div>
                        <span class="text-xs font-bold text-slate-700 block mb-1.5">1. דגם שלדה:</span>
                        <div class="grid grid-cols-3 gap-1.5">
                            <button onclick="setCarModel('coupe')" data-cmodel="coupe" class="cmodel-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">קופה ספורט</button>
                            <button onclick="setCarModel('hyper')" data-cmodel="hyper" class="cmodel-btn neal-btn bg-white py-1.5 text-xs">הייפרקאר</button>
                            <button onclick="setCarModel('f1')" data-cmodel="f1" class="cmodel-btn neal-btn bg-white py-1.5 text-xs">פורמולה F1</button>
                            <button onclick="setCarModel('muscle')" data-cmodel="muscle" class="cmodel-btn neal-btn bg-white py-1.5 text-xs">מאסל GT</button>
                            <button onclick="setCarModel('suv')" data-cmodel="suv" class="cmodel-btn neal-btn bg-white py-1.5 text-xs">סייבר SUV</button>
                            <button onclick="setCarModel('cybertruck')" data-cmodel="cybertruck" class="cmodel-btn neal-btn bg-white py-1.5 text-xs">סייבר טראק</button>
                        </div>
                    </div>

                    <div class="grid grid-cols-2 gap-2.5 pt-2 border-t border-slate-100">
                        <div>
                            <span class="text-xs font-bold block mb-1">צבע מרכב:</span>
                            <input type="color" id="car-body-color" value="#ef4444" onchange="updateCarRender()" class="w-full h-9 rounded border-2 border-slate-900 cursor-pointer">
                        </div>
                        <div>
                            <span class="text-xs font-bold block mb-1">מסלול תצוגה:</span>
                            <select id="car-env-select" onchange="updateCarRender()" class="w-full h-9 border-2 border-slate-900 rounded-lg px-2 text-xs font-bold bg-slate-50">
                                <option value="night">מסלול לילה ניאון</option>
                                <option value="sunset">מדבר שקיעה</option>
                                <option value="studio">סטודיו לבן נקי</option>
                            </select>
                        </div>
                    </div>

                    <div class="grid grid-cols-2 gap-2.5">
                        <div>
                            <span class="text-xs font-bold block mb-1">כנף אחורית (Spoiler):</span>
                            <select id="car-spoiler-select" onchange="updateCarRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                <option value="gt">כנף GT קרבון</option>
                                <option value="double">כנף מרוצים כפולה</option>
                                <option value="none">ללא כנף</option>
                            </select>
                        </div>
                        <div>
                            <span class="text-xs font-bold block mb-1">חישוקי סגסוגת:</span>
                            <select id="car-rims-select" onchange="updateCarRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                <option value="aero">טורבו תכלת</option>
                                <option value="mesh">זהב מרוצים</option>
                                <option value="neonrim">אדום ניאון</option>
                                <option value="silver">כסף קלאסי</option>
                            </select>
                        </div>
                    </div>

                    <div class="grid grid-cols-2 gap-2 pt-1">
                        <div>
                            <span class="text-xs font-bold block mb-1">תאורת גחון ניאון:</span>
                            <select id="car-neon-select" onchange="updateCarRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1.5 text-xs font-bold bg-slate-50">
                                <option value="#38bdf8">תכלת חשמלי</option>
                                <option value="#f43f5e">אדום לייזר</option>
                                <option value="#22c55e">ירוק רדיואקטיבי</option>
                                <option value="none">כבוי</option>
                            </select>
                        </div>
                        <label class="flex items-center justify-between bg-slate-50 border border-slate-300 rounded-lg px-2.5 py-1.5 text-xs font-bold cursor-pointer mt-5">
                            <span>פסי מרוץ:</span>
                            <input type="checkbox" id="car-stripes-check" checked onchange="updateCarRender()" class="w-4 h-4 accent-slate-900">
                        </label>
                    </div>

                    <div class="grid grid-cols-3 gap-2 pt-1">
                        <label class="flex items-center justify-between bg-slate-50 border border-slate-300 rounded-lg px-2.5 py-1.5 text-xs font-bold cursor-pointer">
                            <span>להבות טורבו:</span>
                            <input type="checkbox" id="car-flames-check" onchange="updateCarRender()" class="w-4 h-4 accent-slate-900">
                        </label>
                        <label class="flex items-center justify-between bg-slate-50 border border-slate-300 rounded-lg px-2.5 py-1.5 text-xs font-bold cursor-pointer">
                            <span>אורות פנסים:</span>
                            <input type="checkbox" id="car-lights-check" checked onchange="updateCarRender()" class="w-4 h-4 accent-slate-900">
                        </label>
                        <div class="flex items-center justify-between bg-slate-50 border border-slate-300 rounded-lg px-2 py-1 text-xs font-bold">
                            <span>מספר מרוץ:</span>
                            <input type="text" id="car-number-input" maxlength="2" value="07" oninput="updateCarRender()" class="w-9 border border-slate-900 rounded text-center font-mono font-black bg-white">
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 6. מעצב חדר הגיימינג ==================== -->
        <section id="view-room" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">מעבדת חדר הגיימינג והסטרימינג</h2>
                    <p class="text-sm text-slate-600 font-medium">מקם רהיטים, מסכים, סימולטור נהיגה וארקייד בחדר וגרור אותם בחופשיות.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="saveCurrentToGallery('room')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportRoomPNG()" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-8 neal-card bg-white p-4">
                    <div id="room-stage" class="relative w-full h-[430px] rounded-2xl border-3 border-slate-900 overflow-hidden bg-slate-900 transition-colors">
                        <!-- קיר ורצפה -->
                        <div id="room-wall" class="absolute inset-x-0 top-0 h-[72%] bg-slate-900 transition-colors"></div>
                        <div id="room-led-strip" class="absolute inset-x-0 top-[72%] h-2 bg-cyan-400 shadow-[0_0_18px_#22d3ee]"></div>
                        <div id="room-floor" class="absolute inset-x-0 bottom-0 h-[28%] bg-slate-800 border-t-2 border-slate-950 transition-colors"></div>
                        <!-- שכבת פריטים -->
                        <div id="room-items-layer" class="absolute inset-0 w-full h-full"></div>
                    </div>

                    <div id="room-selected-panel" class="hidden mt-3 p-2.5 rounded-xl bg-indigo-50 border-2 border-slate-900 flex flex-wrap items-center justify-between gap-2">
                        <span class="text-xs font-black" id="room-selected-title">פריט נבחר</span>
                        <div class="flex flex-wrap gap-1.5">
                            <button onclick="nudgeRoomItem(0, -10)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז למעלה">↑</button>
                            <button onclick="nudgeRoomItem(0, 10)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז למטה">↓</button>
                            <button onclick="nudgeRoomItem(-10, 0)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז שמאלה">←</button>
                            <button onclick="nudgeRoomItem(10, 0)" class="neal-btn bg-white px-2.5 py-1.5 text-xs" title="הזז ימינה">→</button>
                            <button onclick="transformRoomItem('flip')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">⇄ הפוך כיוון</button>
                            <button onclick="transformRoomItem('scaleUp')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">+ הגדל</button>
                            <button onclick="transformRoomItem('scaleDown')" class="neal-btn bg-white px-2.5 py-1.5 text-xs">- הקטן</button>
                            <button onclick="deleteSelectedRoomItem()" class="neal-btn bg-rose-200 px-2.5 py-1.5 text-xs">הסר</button>
                        </div>
                    </div>
                </div>

                <div class="lg:col-span-4 space-y-4">
                    <div class="neal-card p-4 bg-white space-y-3">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">1. סגנון ותאורת החדר + תבניות</h3>
                        <div class="grid grid-cols-2 gap-2">
                            <button onclick="setRoomTheme('day')" class="neal-btn bg-sky-100 hover:bg-sky-200 py-2 text-xs">אור יום נקי</button>
                            <button onclick="setRoomTheme('night')" class="neal-btn bg-indigo-950 text-white py-2 text-xs">לילה RGB</button>
                            <button onclick="setRoomTheme('cyber')" class="neal-btn bg-fuchsia-900 text-cyan-300 py-2 text-xs">סייבר ניאון</button>
                            <button onclick="setRoomTheme('wood')" class="neal-btn bg-amber-200 hover:bg-amber-300 py-2 text-xs">לופט עץ חמים</button>
                        </div>
                        <div class="grid grid-cols-2 gap-2 pt-1 border-t border-slate-100">
                            <button onclick="applyRoomPreset('streamer')" class="neal-btn bg-purple-100 hover:bg-purple-200 py-1.5 text-xs">סטאפ סטרימר פרו</button>
                            <button onclick="applyRoomPreset('arcade')" class="neal-btn bg-emerald-100 hover:bg-emerald-200 py-1.5 text-xs">חדר ארקייד וסימולטור</button>
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider mb-2.5">2. הוסף ציוד ורהיטים לחדר (18 פריטים)</h3>
                        <div class="grid grid-cols-2 gap-2 max-h-[300px] overflow-y-auto pl-1" id="room-items-palette"></div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 7. סטודיו פיקסל-ארט ==================== -->
        <section id="view-pixel" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">סטודיו פיקסל-ארט ודמויות רטרו</h2>
                    <p class="text-sm text-slate-600 font-medium">צייר דמויות וסמלים בפיקסלים עם מראה כפולה X/Y ודלי מילוי.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="saveCurrentToGallery('pixel')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportPixelPNG()" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-7 neal-card bg-white p-5 flex flex-col items-center">
                    <canvas id="pixel-canvas" width="448" height="448" class="border-3 border-slate-900 rounded-xl cursor-crosshair bg-white max-w-full h-auto shadow-md touch-none"></canvas>
                </div>

                <div class="lg:col-span-5 space-y-4">
                    <div class="neal-card p-4 bg-white space-y-3">
                        <div class="flex items-center justify-between">
                            <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">כלים ופעולות</h3>
                            <div class="flex gap-1.5">
                                <button onclick="resizePixelGrid(16)" id="btn-pgrid-16" class="neal-btn bg-slate-900 text-white px-2.5 py-1 text-xs">16×16</button>
                                <button onclick="resizePixelGrid(32)" id="btn-pgrid-32" class="neal-btn bg-white px-2.5 py-1 text-xs">32×32</button>
                            </div>
                        </div>

                        <div class="grid grid-cols-4 gap-2">
                            <button onclick="setPixelTool('pen')" data-ptool="pen" class="ptool-btn neal-btn bg-slate-900 text-white py-2 flex-col text-xs">
                                <span class="font-black text-sm">✎</span>
                                <span>עיפרון</span>
                            </button>
                            <button onclick="setPixelTool('fill')" data-ptool="fill" class="ptool-btn neal-btn bg-white py-2 flex-col text-xs">
                                <span class="font-black text-sm">▣</span>
                                <span>דלי מילוי</span>
                            </button>
                            <button onclick="setPixelTool('circle')" data-ptool="circle" class="ptool-btn neal-btn bg-white py-2 flex-col text-xs">
                                <span class="font-black text-sm">◯</span>
                                <span>מעגל</span>
                            </button>
                            <button onclick="setPixelTool('eraser')" data-ptool="eraser" class="ptool-btn neal-btn bg-white py-2 flex-col text-xs">
                                <span class="font-black text-sm">⌫</span>
                                <span>מחק</span>
                            </button>
                            <button onclick="flipPixelHorizontal()" class="neal-btn bg-white py-2 flex-col text-xs">
                                <span class="font-black text-sm">⇄</span>
                                <span>היפוך</span>
                            </button>
                            <button onclick="loadPixelTemplate('hero')" class="neal-btn bg-pink-100 hover:bg-pink-200 py-2 flex-col text-xs">
                                <span class="font-black text-sm">★</span>
                                <span>דמות 1</span>
                            </button>
                            <button onclick="loadPixelTemplate('alien')" class="neal-btn bg-emerald-100 hover:bg-emerald-200 py-2 flex-col text-xs">
                                <span class="font-black text-sm">👾</span>
                                <span>חייזר</span>
                            </button>
                            <button onclick="loadPixelTemplate('heart')" class="neal-btn bg-rose-100 hover:bg-rose-200 py-2 flex-col text-xs">
                                <span class="font-black text-sm">♥</span>
                                <span>לב יהלום</span>
                            </button>
                        </div>

                        <div class="flex items-center justify-between gap-1.5 mt-3 pt-2.5 border-t border-slate-100">
                            <button onclick="undoPixel()" class="neal-btn bg-slate-100 px-3 py-1.5 text-xs flex-1">↩ בטל</button>
                            <button onclick="clearPixelCanvas()" class="neal-btn bg-rose-100 hover:bg-rose-200 px-3 py-1.5 text-xs flex-1">נקה לוח</button>
                        </div>

                        <div class="grid grid-cols-2 gap-2">
                            <label class="flex items-center justify-between bg-slate-50 border border-slate-300 rounded-lg px-2 py-1.5 text-xs font-bold cursor-pointer">
                                <span>מראה X:</span>
                                <input type="checkbox" id="pixel-mirror-x" class="w-4 h-4 accent-slate-900 rounded cursor-pointer">
                            </label>
                            <label class="flex items-center justify-between bg-slate-50 border border-slate-300 rounded-lg px-2 py-1.5 text-xs font-bold cursor-pointer">
                                <span>מראה Y:</span>
                                <input type="checkbox" id="pixel-mirror-y" class="w-4 h-4 accent-slate-900 rounded cursor-pointer">
                            </label>
                        </div>
                        <div class="flex items-center justify-between">
                            <span class="text-xs font-bold text-slate-700">הצג קווי רשת:</span>
                            <input type="checkbox" id="pixel-show-grid" checked onchange="renderPixelCanvas()" class="w-5 h-5 accent-slate-900 rounded cursor-pointer">
                        </div>
                    </div>

                    <div class="neal-card p-4 bg-white space-y-2.5">
                        <h3 class="font-bold text-xs text-slate-500 uppercase tracking-wider">פלטת צבעים</h3>
                        <div class="grid grid-cols-7 gap-2" id="pixel-palette"></div>
                        <div class="flex items-center gap-2 pt-2">
                            <span class="text-xs font-bold">צבע מותאם:</span>
                            <input type="color" id="pixel-custom-color" value="#ec4899" onchange="selectPixelColor(this.value)" class="w-10 h-8 rounded border-2 border-slate-900 cursor-pointer">
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- ==================== 8. מעצב לוגואים וקטורי ==================== -->
        <section id="view-logo" class="view-section">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
                <div>
                    <h2 class="text-2xl sm:text-3xl font-black text-slate-900">סטודיו לוגואים ומיתוג וקטורי</h2>
                    <p class="text-sm text-slate-600 font-medium">צור לוגו חד לגיימינג, עסק או ערוץ וייצא כ-PNG או SVG.</p>
                </div>
                <div class="flex flex-wrap gap-2">
                    <button onclick="saveCurrentToGallery('logo')" class="neal-btn bg-amber-300 hover:bg-amber-400 px-4 py-2 text-sm">שמור לגלריה</button>
                    <button onclick="exportLogoSVGFile()" class="neal-btn bg-sky-200 hover:bg-sky-300 px-3.5 py-2 text-sm">הורד SVG</button>
                    <button onclick="exportSvgElement('logo-svg', 'guy-fun-logo.png', 800, 800)" class="neal-btn bg-emerald-400 hover:bg-emerald-500 px-4 py-2 text-sm">הורד PNG</button>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">
                <div class="lg:col-span-7 neal-card bg-white p-6 flex flex-col items-center">
                    <div class="w-full rounded-2xl bg-slate-100 border-2 border-slate-200 p-6 flex items-center justify-center">
                        <svg id="logo-svg" viewBox="0 0 400 400" class="w-full max-w-[360px] h-auto drop-shadow-xl">
                            <defs>
                                <linearGradient id="logo-grad" x1="0%" y1="0%" x2="100%" y2="100%">
                                    <stop id="logo-stop-1" offset="0%" stop-color="#0d9488"/>
                                    <stop id="logo-stop-2" offset="100%" stop-color="#2563eb"/>
                                </linearGradient>
                            </defs>
                            <g id="logo-frame-layer"></g>
                            <g id="logo-ring-layer"></g>
                            <g id="logo-icon-layer"></g>
                            <text id="logo-text-layer" x="200" y="302" font-weight="900" font-size="38" text-anchor="middle" letter-spacing="2">GUY PRO</text>
                        </svg>
                    </div>
                </div>

                <div class="lg:col-span-5 neal-card p-4 bg-white space-y-3.5">
                    <div>
                        <label class="text-xs font-bold text-slate-700 block mb-1">טקסט הלוגו:</label>
                        <input type="text" id="logo-text-input" maxlength="14" value="GUY PRO" oninput="updateLogoRender()" class="w-full border-2.5 border-slate-900 rounded-xl px-3 py-2 text-base font-black uppercase">
                    </div>

                    <div>
                        <span class="text-xs font-bold text-slate-700 block mb-1.5">1. צורת מסגרת:</span>
                        <div class="grid grid-cols-4 gap-1.5">
                            <button onclick="setLogoFrame('hex')" data-lframe="hex" class="lframe-btn neal-btn bg-slate-900 text-white py-1.5 text-xs">משושה</button>
                            <button onclick="setLogoFrame('shield')" data-lframe="shield" class="lframe-btn neal-btn bg-white py-1.5 text-xs">מגן</button>
                            <button onclick="setLogoFrame('circle')" data-lframe="circle" class="lframe-btn neal-btn bg-white py-1.5 text-xs">עיגול</button>
                            <button onclick="setLogoFrame('diamond')" data-lframe="diamond" class="lframe-btn neal-btn bg-white py-1.5 text-xs">יהלום</button>
                            <button onclick="setLogoFrame('badge')" data-lframe="badge" class="lframe-btn neal-btn bg-white py-1.5 text-xs">תג אצולה</button>
                            <button onclick="setLogoFrame('star')" data-lframe="star" class="lframe-btn neal-btn bg-white py-1.5 text-xs">כוכב</button>
                            <button onclick="setLogoFrame('square')" data-lframe="square" class="lframe-btn neal-btn bg-white py-1.5 text-xs">ריבוע</button>
                            <button onclick="setLogoFrame('none')" data-lframe="none" class="lframe-btn neal-btn bg-white py-1.5 text-xs">ללא מסגרת</button>
                        </div>
                    </div>

                    <div>
                        <label class="text-xs font-bold text-slate-700 block mb-1.5">2. סמל וקטורי מרכזי (20 אייקונים):</label>
                        <div class="grid grid-cols-4 gap-1.5 max-h-[160px] overflow-y-auto pl-1" id="logo-icons-grid"></div>
                    </div>

                    <div class="grid grid-cols-2 gap-2">
                        <div>
                            <span class="text-[11px] font-bold text-slate-700 block mb-1">סגנון גופן (Font):</span>
                            <select id="logo-font-select" onchange="updateLogoRender()" class="w-full border-2 border-slate-900 rounded-lg px-2 py-1 text-xs font-bold bg-slate-50">
                                <option value="Rubik, Heebo, sans-serif" selected>מודרני מודגש</option>
                                <option value="monospace">טכנולוגי דיגיטלי</option>
                                <option value="Georgia, serif">יוקרתי קלאסי</option>
                            </select>
                        </div>
                        <label class="flex items-center justify-between bg-slate-50 border-2 border-slate-900 rounded-lg px-2.5 py-1 text-xs font-bold cursor-pointer mt-4">
                            <span>טבעת הילה:</span>
                            <input type="checkbox" id="logo-ring-check" checked onchange="updateLogoRender()" class="w-4 h-4 accent-slate-900 cursor-pointer">
                        </label>
                    </div>

                    <div class="grid grid-cols-3 gap-2.5 pt-2 border-t border-slate-100">
                        <div>
                            <span class="text-[11px] font-bold block">צבע רקע 1:</span>
                            <input type="color" id="logo-col-1" value="#0d9488" onchange="updateLogoRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                        </div>
                        <div>
                            <span class="text-[11px] font-bold block">צבע רקע 2:</span>
                            <input type="color" id="logo-col-2" value="#2563eb" onchange="updateLogoRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                        </div>
                        <div>
                            <span class="text-[11px] font-bold block">צבע הסמל:</span>
                            <input type="color" id="logo-icon-col" value="#facc15" onchange="updateLogoRender()" class="w-full h-8 rounded border-2 border-slate-900 cursor-pointer">
                        </div>
                    </div>
                </div>
            </div>
        </section>

    </main>

    <!-- מודאל הגלריה שלי -->
    <div id="gallery-modal" class="hidden fixed inset-0 z-50 bg-slate-900/70 backdrop-blur-sm flex items-center justify-center p-4">
        <div class="neal-card bg-white w-full max-w-4xl max-h-[85vh] flex flex-col overflow-hidden">
            <div class="p-4 border-b-2 border-slate-900 flex items-center justify-between bg-amber-100">
                <h3 class="text-xl font-black">הגלריה שלי — יצירות שמורות</h3>
                <button onclick="closeGalleryModal()" class="neal-btn bg-white px-3 py-1 text-sm">סגור ✕</button>
            </div>
            <div id="gallery-grid" class="p-5 overflow-y-auto grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-4"></div>
        </div>
    </div>

    <div id="toast-container"></div>

    <script>
        /* ==================== מערכת סאונד וניקוד XP ==================== */
        let soundEnabled = true;
        let audioCtx = null;
        let userXP = 0;

        function playPop(freq = 540, duration = 0.06) {
            if (!soundEnabled) return;
            try {
                if (!audioCtx) audioCtx = new (window.AudioContext || window.webkitAudioContext)();
                const osc = audioCtx.createOscillator();
                const gain = audioCtx.createGain();
                osc.type = 'triangle';
                osc.frequency.setValueAtTime(freq, audioCtx.currentTime);
                osc.frequency.exponentialRampToValueAtTime(freq * 1.35, audioCtx.currentTime + duration);
                gain.gain.setValueAtTime(0.08, audioCtx.currentTime);
                gain.gain.exponentialRampToValueAtTime(0.001, audioCtx.currentTime + duration);
                osc.connect(gain);
                gain.connect(audioCtx.destination);
                osc.start();
                osc.stop(audioCtx.currentTime + duration);
            } catch (e) {}
        }

        function toggleSound() {
            soundEnabled = !soundEnabled;
            document.getElementById('sound-icon-on').classList.toggle('hidden', !soundEnabled);
            document.getElementById('sound-icon-off').classList.toggle('hidden', soundEnabled);
            if (soundEnabled) playPop(660, 0.08);
        }

        function addXP(points) {
            userXP += points;
            document.getElementById('user-xp-count').textContent = `${userXP} XP`;
            const rankEl = document.getElementById('user-rank-label');
            if (userXP >= 500) rankEl.textContent = 'מאסטר העיצוב';
            else if (userXP >= 200) rankEl.textContent = 'מעצב בכיר';
            else if (userXP >= 60) rankEl.textContent = 'יוצר מתקדם';
        }

        function showToast(msg) {
            const container = document.getElementById('toast-container');
            const el = document.createElement('div');
            el.className = 'toast-msg';
            el.textContent = msg;
            container.innerHTML = '';
            container.appendChild(el);
            setTimeout(() => { if (el.parentNode) el.remove(); }, 2400);
        }

        /* ==================== ניווט בין מסכים ==================== */
        function navigateTo(viewId) {
            playPop(580, 0.07);
            document.querySelectorAll('.view-section').forEach(sec => sec.classList.remove('active'));
            const target = document.getElementById(`view-${viewId}`);
            if (target) target.classList.add('active');
            document.getElementById('back-to-hub-btn').classList.toggle('hidden', viewId === 'hub');
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        /* ==================== 1. מעבדת סמארטפון העתיד ==================== */
        const PHONE_MODULES = [
            { id: 'cam_pro', name: 'מערך 3 עדשות Pro', w: 96, h: 96, price: 650, weight: 18, bat: 0, inno: 8, svg: `<svg viewBox="0 0 96 96" class="w-full h-full"><rect x="6" y="6" width="84" height="84" rx="22" fill="#0f172a" stroke="#64748b" stroke-width="3"/><circle cx="32" cy="32" r="15" fill="#1e293b" stroke="#38bdf8" stroke-width="2.5"/><circle cx="32" cy="32" r="6" fill="#0284c7"/><circle cx="64" cy="50" r="15" fill="#1e293b" stroke="#818cf8" stroke-width="2.5"/><circle cx="64" cy="50" r="6" fill="#4f46e5"/><circle cx="32" cy="66" r="14" fill="#1e293b" stroke="#f43f5e" stroke-width="2.5"/><circle cx="32" cy="66" r="5" fill="#e11d48"/></svg>` },
            { id: 'periscope', name: 'עדשת פריסקופ 100X', w: 72, h: 72, price: 540, weight: 15, bat: 0, inno: 11, svg: `<svg viewBox="0 0 72 72" class="w-full h-full"><rect x="8" y="8" width="56" height="56" rx="16" fill="#09090b" stroke="#facc15" stroke-width="3"/><rect x="20" y="22" width="32" height="28" rx="6" fill="#1e3a8a" stroke="#38bdf8" stroke-width="2"/></svg>` },
            { id: 'magsafe', name: 'טבעת טעינה MagSafe', w: 112, h: 112, price: 220, weight: 8, bat: 300, inno: 6, svg: `<svg viewBox="0 0 112 112" class="w-full h-full"><circle cx="56" cy="56" r="44" fill="none" stroke="#ffffff" stroke-width="9" opacity="0.85"/><rect x="51" y="102" width="10" height="8" rx="2" fill="#ffffff"/></svg>` },
            { id: 'turbo_fan', name: 'מאוורר קירור RGB', w: 84, h: 84, price: 480, weight: 24, bat: -200, inno: 15, svg: `<svg viewBox="0 0 84 84" class="w-full h-full"><circle cx="42" cy="42" r="36" fill="#0f172a" stroke="#a855f7" stroke-width="3.5"/><g class="spin-fan"><path d="M42 42 L42 14 A22 22 0 0 1 62 28 Z" fill="#38bdf8"/><path d="M42 42 L68 52 A22 22 0 0 1 46 68 Z" fill="#ec4899"/><path d="M42 42 L18 54 A22 22 0 0 1 24 24 Z" fill="#22c55e"/></g><circle cx="42" cy="42" r="8" fill="#ffffff"/></svg>` },
            { id: 'solar_panel', name: 'פאנל טעינה סולארי', w: 132, h: 88, price: 590, weight: 20, bat: 1500, inno: 18, svg: `<svg viewBox="0 0 132 88" class="w-full h-full"><rect x="6" y="6" width="120" height="76" rx="10" fill="#1e3a8a" stroke="#38bdf8" stroke-width="3"/><line x1="6" y1="31" x2="126" y2="31" stroke="#38bdf8" stroke-width="1.5"/><line x1="6" y1="56" x2="126" y2="56" stroke="#38bdf8" stroke-width="1.5"/><line x1="46" y1="6" x2="46" y2="82" stroke="#38bdf8" stroke-width="1.5"/><line x1="86" y1="6" x2="86" y2="82" stroke="#38bdf8" stroke-width="1.5"/></svg>` },
            { id: 'mini_oled', name: 'מסך OLED אחורי חכם', w: 120, h: 66, price: 420, weight: 12, bat: -150, inno: 12, svg: `<svg viewBox="0 0 120 66" class="w-full h-full"><rect x="6" y="6" width="108" height="54" rx="12" fill="#000000" stroke="#38bdf8" stroke-width="2.5"/><text x="60" y="38" fill="#38bdf8" font-family="monospace" font-weight="900" font-size="18" text-anchor="middle">12:45 • 98%</text></svg>` },
            { id: 'lidar', name: 'סורק לייזר LiDAR 3D', w: 62, h: 62, price: 380, weight: 9, bat: 0, inno: 14, svg: `<svg viewBox="0 0 62 62" class="w-full h-full"><circle cx="31" cy="31" r="25" fill="#18181b" stroke="#f43f5e" stroke-width="3"/><circle cx="31" cy="31" r="11" fill="#ef4444"/><circle cx="31" cy="31" r="4" fill="#ffffff"/></svg>` },
            { id: 'kickstand', name: 'רגלית טיטניום נשלפת', w: 120, h: 30, price: 180, weight: 14, bat: 0, inno: 7, svg: `<svg viewBox="0 0 120 30" class="w-full h-full"><rect x="6" y="6" width="108" height="18" rx="6" fill="#94a3b8" stroke="#0f172a" stroke-width="2.5"/><line x1="20" y1="15" x2="100" y2="15" stroke="#0f172a" stroke-width="2"/></svg>` },
            { id: 'holo_projector', name: 'מקרן הולוגרמות 3D', w: 76, h: 76, price: 1200, weight: 28, bat: -350, inno: 25, svg: `<svg viewBox="0 0 76 76" class="w-full h-full"><polygon points="38,8 68,58 8,58" fill="#0ea5e9" fill-opacity="0.35" stroke="#38bdf8" stroke-width="2.5"/><circle cx="38" cy="54" r="12" fill="#0f172a" stroke="#38bdf8" stroke-width="3"/></svg>` },
            { id: 'mini_drone', name: 'רחפן סלפי נשלף', w: 86, h: 86, price: 1450, weight: 35, bat: -400, inno: 28, svg: `<svg viewBox="0 0 86 86" class="w-full h-full"><rect x="26" y="26" width="34" height="34" rx="8" fill="#1e293b" stroke="#facc15" stroke-width="2.5"/><circle cx="20" cy="20" r="12" fill="none" stroke="#38bdf8" stroke-width="2.5"/><circle cx="66" cy="20" r="12" fill="none" stroke="#38bdf8" stroke-width="2.5"/><circle cx="20" cy="66" r="12" fill="none" stroke="#38bdf8" stroke-width="2.5"/><circle cx="66" cy="66" r="12" fill="none" stroke="#38bdf8" stroke-width="2.5"/></svg>` },
            { id: 'fusion_core', name: 'כור אנרגיה קוואנטי', w: 82, h: 82, price: 1800, weight: 30, bat: 5000, inno: 30, svg: `<svg viewBox="0 0 82 82" class="w-full h-full"><circle cx="41" cy="41" r="34" fill="#0f172a" stroke="#22d3ee" stroke-width="3"/><circle cx="41" cy="41" r="18" fill="#06b6d4" stroke="#ffffff" stroke-width="2"/><circle cx="41" cy="41" r="7" fill="#ffffff"/></svg>` },
            { id: 'gamepad_dock', name: 'בקר גיימינג מובנה', w: 140, h: 52, price: 390, weight: 22, bat: 0, inno: 12, svg: `<svg viewBox="0 0 140 52" class="w-full h-full"><rect x="6" y="6" width="128" height="40" rx="14" fill="#18181b" stroke="#a855f7" stroke-width="2.5"/><path d="M28 18 V34 M20 26 H36" stroke="#ffffff" stroke-width="4" stroke-linecap="round"/><circle cx="104" cy="21" r="4" fill="#ef4444"/><circle cx="114" cy="29" r="4" fill="#22c55e"/></svg>` },
            { id: 'notch_island', name: 'אי דינמי קדמי (Dynamic)', w: 110, h: 32, price: 290, weight: 4, bat: 0, inno: 9, svg: `<svg viewBox="0 0 110 32" class="w-full h-full"><rect x="4" y="4" width="102" height="24" rx="12" fill="#000000" stroke="#334155" stroke-width="2"/><circle cx="84" cy="16" r="5" fill="#1e293b"/><circle cx="84" cy="16" r="2" fill="#38bdf8"/></svg>` },
            { id: 'ai_neural_gold', name: 'מעבד AI נוירלי מוזהב', w: 88, h: 88, price: 1350, weight: 16, bat: 200, inno: 24, svg: `<svg viewBox="0 0 88 88" class="w-full h-full"><rect x="8" y="8" width="72" height="72" rx="14" fill="#18181b" stroke="#facc15" stroke-width="3.5"/><polygon points="44,18 66,44 44,70 22,44" fill="#facc15" opacity="0.9"/><circle cx="44" cy="44" r="10" fill="#09090b"/></svg>` },
            { id: 'ultrasonic_fp', name: 'חיישן טביעת אצבע קדמי', w: 68, h: 68, price: 340, weight: 4, bat: 0, inno: 13, svg: `<svg viewBox="0 0 68 68" class="w-full h-full"><circle cx="34" cy="34" r="28" fill="#0f172a" fill-opacity="0.75" stroke="#38bdf8" stroke-width="2.5"/><circle cx="34" cy="34" r="19" fill="none" stroke="#38bdf8" stroke-width="2" stroke-dasharray="6 4"/><circle cx="34" cy="34" r="10" fill="none" stroke="#ffffff" stroke-width="2"/></svg>` },
            { id: 'luxury_tourbillon', name: 'מנגנון שעון מכני בגב', w: 94, h: 94, price: 2100, weight: 32, bat: 0, inno: 26, svg: `<svg viewBox="0 0 94 94" class="w-full h-full"><circle cx="47" cy="47" r="42" fill="#09090b" stroke="#facc15" stroke-width="4"/><circle cx="47" cy="47" r="26" fill="none" stroke="#facc15" stroke-width="3" stroke-dasharray="8 5"/><line x1="47" y1="47" x2="47" y2="22" stroke="#ffffff" stroke-width="3"/><line x1="47" y1="47" x2="66" y2="47" stroke="#facc15" stroke-width="3"/></svg>` },
            { id: 'stereo_array', name: 'מערך רמקולים היקפי', w: 124, h: 32, price: 310, weight: 14, bat: 0, inno: 11, svg: `<svg viewBox="0 0 124 32" class="w-full h-full"><rect x="4" y="6" width="116" height="20" rx="8" fill="#18181b" stroke="#94a3b8" stroke-width="2"/><circle cx="24" cy="16" r="4" fill="#38bdf8"/><circle cx="44" cy="16" r="4" fill="#38bdf8"/><circle cx="80" cy="16" r="4" fill="#38bdf8"/><circle cx="100" cy="16" r="4" fill="#38bdf8"/></svg>` },
            { id: 'thermal_cam', name: 'מצלמת ראיית לילה תרמית', w: 72, h: 72, price: 690, weight: 14, bat: 0, inno: 17, svg: `<svg viewBox="0 0 72 72" class="w-full h-full"><circle cx="36" cy="36" r="30" fill="#1e1b4b" stroke="#22c55e" stroke-width="3"/><circle cx="36" cy="36" r="14" fill="#16a34a"/><circle cx="36" cy="36" r="6" fill="#bbf7d0"/></svg>` },
            { id: 'stylus_slot', name: 'עט S-Pen מגנטי', w: 28, h: 140, price: 260, weight: 10, bat: 0, inno: 9, svg: `<svg viewBox="0 0 28 140" class="w-full h-full"><rect x="8" y="10" width="12" height="114" rx="6" fill="#e2e8f0" stroke="#0f172a" stroke-width="2.5"/><polygon points="8,124 20,124 14,136" fill="#0f172a"/></svg>` },
            { id: 'laser_keyboard', name: 'מקרן מקלדת לייזר', w: 96, h: 34, price: 490, weight: 12, bat: -100, inno: 16, svg: `<svg viewBox="0 0 96 34" class="w-full h-full"><rect x="6" y="6" width="84" height="22" rx="6" fill="#0f172a" stroke="#f43f5e" stroke-width="2.5"/><line x1="18" y1="17" x2="78" y2="17" stroke="#f43f5e" stroke-width="3" stroke-dasharray="6 4"/></svg>` },
            { id: 'subwoofer', name: 'רמקול סאב-וופר באס', w: 84, h: 84, price: 360, weight: 22, bat: -80, inno: 12, svg: `<svg viewBox="0 0 84 84" class="w-full h-full"><circle cx="42" cy="42" r="36" fill="#18181b" stroke="#64748b" stroke-width="3"/><circle cx="42" cy="42" r="22" fill="#27272a" stroke="#94a3b8" stroke-width="2"/><circle cx="42" cy="42" r="10" fill="#09090b"/></svg>` },
            { id: 'microscope', name: 'עדשת מיקרוסקופ 400X', w: 68, h: 68, price: 520, weight: 14, bat: 0, inno: 15, svg: `<svg viewBox="0 0 68 68" class="w-full h-full"><circle cx="34" cy="34" r="28" fill="#0f172a" stroke="#a855f7" stroke-width="3"/><circle cx="34" cy="34" r="16" fill="none" stroke="#ffffff" stroke-width="2.5" stroke-dasharray="4 3"/></svg>` }
        ];

        const phoneState = {
            side: 'back',
            finish: 'titanium',
            parts: [],
            selectedUid: null
        };

        function initPhoneLab() {
            const palette = document.getElementById('phone-parts-palette');
            palette.innerHTML = PHONE_MODULES.map(m => `
                <button onclick="addPhonePart('${m.id}')" class="neal-btn bg-slate-50 hover:bg-sky-50 p-2 flex items-center gap-2 text-right justify-start">
                    <div class="w-9 h-9 shrink-0">${m.svg}</div>
                    <div class="overflow-hidden">
                        <div class="text-xs font-black truncate">${m.name}</div>
                        <div class="text-[10px] font-bold text-emerald-600">+₪${m.price}</div>
                    </div>
                </button>
            `).join('');
            addPhonePart('cam_pro', 24, 26, true);
            addPhonePart('magsafe', 79, 210, true);
            updatePhoneMetrics();
        }

        function setPhoneFinish(finish) {
            playPop(560, 0.06);
            phoneState.finish = finish;
            const chassis = document.getElementById('phone-chassis');
            const map = {
                titanium: 'linear-gradient(145deg, #334155, #0f172a)',
                silver: 'linear-gradient(145deg, #f8fafc, #cbd5e1)',
                rosegold: 'linear-gradient(145deg, #fde68a, #fda4af)',
                cyberblue: 'linear-gradient(145deg, #38bdf8, #312e81)',
                emerald: 'linear-gradient(145deg, #34d399, #064e3b)'
            };
            chassis.style.background = map[finish] || map.titanium;
        }

        function updatePhoneForm() {
            const form = document.getElementById('phone-form-select').value;
            const glyph = document.getElementById('phone-glyph-select').value;
            const chassis = document.getElementById('phone-chassis');
            chassis.style.borderRadius = form === 'ultra' ? '14px' : '44px';
            chassis.style.width = form === 'fold' ? '330px' : '270px';

            const glyphLayer = document.getElementById('phone-glyph-layer');
            if (glyph === 'ring') {
                glyphLayer.innerHTML = `<circle cx="135" cy="270" r="88" fill="none" stroke="#38bdf8" stroke-width="5"/><line x1="135" y1="370" x2="135" y2="470" stroke="#38bdf8" stroke-width="5" stroke-linecap="round"/>`;
            } else if (glyph === 'cyber') {
                glyphLayer.innerHTML = `<path d="M35 60 L235 60 L235 480 L35 480 Z" fill="none" stroke="#22c55e" stroke-width="4" stroke-dasharray="18 10"/>`;
            } else {
                glyphLayer.innerHTML = '';
            }
        }

        function setPhoneSide(side) {
            playPop(600, 0.06);
            phoneState.side = side;
            document.getElementById('btn-phone-back').className = side === 'back' ? 'neal-btn bg-slate-900 text-white px-3.5 py-1.5 text-xs' : 'neal-btn bg-white px-3.5 py-1.5 text-xs';
            document.getElementById('btn-phone-front').className = side === 'front' ? 'neal-btn bg-slate-900 text-white px-3.5 py-1.5 text-xs' : 'neal-btn bg-white px-3.5 py-1.5 text-xs';
            document.getElementById('phone-front-screen').classList.toggle('hidden', side === 'back');
            renderPhoneParts();
        }

        function addPhonePart(modId, customX, customY, silent = false) {
            const mod = PHONE_MODULES.find(m => m.id === modId);
            if (!mod) return;
            if (!silent) { playPop(640, 0.07); addXP(10); }
            const uid = 'p_' + Date.now() + '_' + Math.floor(Math.random() * 999);
            phoneState.parts.push({
                uid,
                modId,
                side: phoneState.side,
                x: customX !== undefined ? customX : 85,
                y: customY !== undefined ? customY : 180,
                scale: 1,
                rotate: 0
            });
            phoneState.selectedUid = uid;
            renderPhoneParts();
            updatePhoneMetrics();
        }

        function renderPhoneParts() {
            const layer = document.getElementById('phone-parts-layer');
            layer.innerHTML = '';
            const visibleParts = phoneState.parts.filter(p => p.side === phoneState.side);

            visibleParts.forEach(p => {
                const mod = PHONE_MODULES.find(m => m.id === p.modId);
                if (!mod) return;
                const el = document.createElement('div');
                el.className = `draggable-part ${p.uid === phoneState.selectedUid ? 'selected' : ''}`;
                el.style.left = p.x + 'px';
                el.style.top = p.y + 'px';
                el.style.width = mod.w + 'px';
                el.style.height = mod.h + 'px';
                el.style.transform = `scale(${p.scale}) rotate(${p.rotate}deg)`;
                el.innerHTML = mod.svg;

                el.addEventListener('pointerdown', (e) => {
                    e.stopPropagation();
                    if (e.cancelable) e.preventDefault();
                    el.setPointerCapture(e.pointerId);
                    if (phoneState.selectedUid !== p.uid) {
                        phoneState.selectedUid = p.uid;
                        layer.querySelectorAll('.draggable-part').forEach(node => node.classList.remove('selected'));
                        el.classList.add('selected');
                        updatePhoneSelectedPanel();
                    }
                    const startX = e.clientX - p.x;
                    const startY = e.clientY - p.y;
                    const onMove = (ev) => {
                        if (ev.pointerId !== e.pointerId) return;
                        p.x = Math.max(-10, Math.min(250, ev.clientX - startX));
                        p.y = Math.max(-10, Math.min(480, ev.clientY - startY));
                        el.style.left = p.x + 'px';
                        el.style.top = p.y + 'px';
                    };
                    const onUp = (ev) => {
                        if (ev.pointerId !== e.pointerId) return;
                        try { el.releasePointerCapture(e.pointerId); } catch (err) {}
                        el.removeEventListener('pointermove', onMove);
                        el.removeEventListener('pointerup', onUp);
                        el.removeEventListener('pointercancel', onUp);
                    };
                    el.addEventListener('pointermove', onMove);
                    el.addEventListener('pointerup', onUp);
                    el.addEventListener('pointercancel', onUp);
                });
                layer.appendChild(el);
            });
            updatePhoneSelectedPanel();
        }

        function updatePhoneSelectedPanel() {
            const panel = document.getElementById('phone-selected-controls');
            const part = phoneState.parts.find(p => p.uid === phoneState.selectedUid && p.side === phoneState.side);
            if (!part) { panel.classList.add('hidden'); return; }
            const mod = PHONE_MODULES.find(m => m.id === part.modId);
            panel.classList.remove('hidden');
            document.getElementById('phone-selected-name').textContent = `נבחר: ${mod.name}`;
        }

        function nudgePhonePart(dx, dy) {
            const part = phoneState.parts.find(p => p.uid === phoneState.selectedUid);
            if (!part) return;
            playPop(600, 0.04);
            part.x = Math.max(-10, Math.min(250, part.x + dx));
            part.y = Math.max(-10, Math.min(480, part.y + dy));
            renderPhoneParts();
        }

        function transformSelectedPhonePart(action) {
            const part = phoneState.parts.find(p => p.uid === phoneState.selectedUid);
            if (!part) return;
            playPop(620, 0.05);
            if (action === 'scaleUp') part.scale = Math.min(1.8, +(part.scale + 0.15).toFixed(2));
            if (action === 'scaleDown') part.scale = Math.max(0.5, +(part.scale - 0.15).toFixed(2));
            if (action === 'rotate') part.rotate = (part.rotate + 45) % 360;
            if (action === 'center') part.x = 90;
            renderPhoneParts();
        }

        function deleteSelectedPhonePart() {
            phoneState.parts = phoneState.parts.filter(p => p.uid !== phoneState.selectedUid);
            phoneState.selectedUid = null;
            renderPhoneParts();
            updatePhoneMetrics();
        }

        function clearPhoneParts() {
            phoneState.parts = [];
            phoneState.selectedUid = null;
            renderPhoneParts();
            updatePhoneMetrics();
        }

        function updatePhoneMetrics() {
            let price = 3490, weight = 185, bat = 5000, inno = 40;
            phoneState.parts.forEach(p => {
                const mod = PHONE_MODULES.find(m => m.id === p.modId);
                if (mod) {
                    price += mod.price;
                    weight += mod.weight;
                    bat += mod.bat;
                    inno = Math.min(100, inno + mod.inno);
                }
            });
            document.getElementById('metric-phone-price').textContent = `₪${price.toLocaleString()}`;
            document.getElementById('metric-phone-weight').textContent = `${weight}g`;
            document.getElementById('metric-phone-bat').textContent = `${Math.max(2500, bat)}mAh`;
            document.getElementById('metric-phone-inno').textContent = `${inno}%`;
        }

        function applyPhonePreset(preset) {
            playPop(680, 0.08);
            phoneState.parts = [];
            setPhoneSide('back');
            if (preset === 'ultra') {
                setPhoneFinish('titanium');
                document.getElementById('phone-form-select').value = 'ultra';
                document.getElementById('phone-glyph-select').value = 'ring';
                addPhonePart('cam_pro', 22, 24, true);
                addPhonePart('periscope', 135, 34, true);
                addPhonePart('magsafe', 79, 210, true);
            } else if (preset === 'gamer') {
                setPhoneFinish('cyberblue');
                document.getElementById('phone-form-select').value = 'ultra';
                document.getElementById('phone-glyph-select').value = 'cyber';
                addPhonePart('turbo_fan', 93, 160, true);
                addPhonePart('mini_oled', 75, 42, true);
                addPhonePart('gamepad_dock', 65, 440, true);
            } else if (preset === 'spy') {
                setPhoneFinish('emerald');
                document.getElementById('phone-form-select').value = 'fold';
                document.getElementById('phone-glyph-select').value = 'none';
                addPhonePart('holo_projector', 40, 35, true);
                addPhonePart('mini_drone', 195, 35, true);
                addPhonePart('fusion_core', 124, 185, true);
                addPhonePart('solar_panel', 131, 310, true);
            } else if (preset === 'luxury') {
                setPhoneFinish('rosegold');
                document.getElementById('phone-form-select').value = 'slab';
                document.getElementById('phone-glyph-select').value = 'none';
                addPhonePart('cam_pro', 22, 24, true);
                addPhonePart('luxury_tourbillon', 88, 175, true);
                addPhonePart('ai_neural_gold', 91, 305, true);
                addPhonePart('kickstand', 75, 440, true);
            }
            updatePhoneForm();
            updatePhoneMetrics();
            showToast('התבנית נטענה בהצלחה!');
        }

        function exportPhonePNG() {
            const canvas = document.createElement('canvas');
            canvas.width = 540;
            canvas.height = 1080;
            const ctx = canvas.getContext('2d');
            ctx.fillStyle = '#f1f5f9';
            ctx.fillRect(0, 0, 540, 1080);
            ctx.fillStyle = '#0f172a';
            ctx.beginPath();
            ctx.roundRect(120, 80, 300, 920, 48);
            ctx.fill();

            const visible = phoneState.parts.filter(p => p.side === phoneState.side);
            let loaded = 0;
            if (visible.length === 0) {
                downloadCanvas(canvas, 'guy-fun-phone.png');
                return;
            }
            visible.forEach(p => {
                const mod = PHONE_MODULES.find(m => m.id === p.modId);
                const img = new Image();
                const svgBlob = new Blob([mod.svg], { type: 'image/svg+xml;charset=utf-8' });
                const url = URL.createObjectURL(svgBlob);
                img.onload = () => {
                    ctx.save();
                    ctx.translate(135 + p.x + mod.w / 2, 100 + p.y * 1.6 + mod.h / 2);
                    ctx.rotate((p.rotate * Math.PI) / 180);
                    ctx.scale(p.scale * 1.1, p.scale * 1.1);
                    ctx.drawImage(img, -mod.w / 2, -mod.h / 2, mod.w, mod.h);
                    ctx.restore();
                    URL.revokeObjectURL(url);
                    loaded++;
                    if (loaded === visible.length) downloadCanvas(canvas, 'guy-fun-phone.png');
                };
                img.src = url;
            });
        }

        /* ==================== 2. סטודיו סניקרס ==================== */
        const SNEAKER_COLORS = ['#ffffff', '#0f172a', '#ef4444', '#2563eb', '#facc15', '#10b981', '#8b5cf6', '#f97316', '#ec4899', '#06b6d4', '#94a3b8', '#78350f'];
        const sneakerState = {
            activeZone: 'quarter',
            cut: 'low',
            zones: {
                quarter: { color: '#ffffff', mat: 'leather' },
                toe: { color: '#f8fafc', mat: 'leather' },
                mudguard: { color: '#0f172a', mat: 'suede' },
                heel: { color: '#f43f5e', mat: 'leather' },
                swoosh: { color: '#facc15', mat: 'leather' },
                tongue: { color: '#f43f5e', mat: 'leather' },
                midsole: { color: '#ffffff', mat: 'leather' },
                outsole: { color: '#0f172a', mat: 'leather' },
                air: { color: '#38bdf8', mat: 'leather' },
                laces: { color: '#ffffff', mat: 'leather' }
            }
        };

        function initSneakerLab() {
            const box = document.getElementById('sneaker-swatches');
            box.innerHTML = SNEAKER_COLORS.map(c => `
                <button onclick="applySneakerColor('${c}')" class="h-8 rounded-lg border-2 border-slate-900 shadow-sm hover:scale-105 transition-transform" style="background:${c}"></button>
            `).join('');
            updateSneakerRender();
        }

        function selectSneakerZone(zoneId, label) {
            playPop(580, 0.05);
            sneakerState.activeZone = zoneId;
            document.getElementById('sneaker-active-zone-name').textContent = label;
        }

        function applySneakerColor(color) {
            playPop(620, 0.05);
            sneakerState.zones[sneakerState.activeZone].color = color;
            sneakerState.zones[sneakerState.activeZone].mat = 'leather';
            updateSneakerRender();
            addXP(5);
        }

        function setSneakerMaterial(mat) {
            playPop(640, 0.06);
            sneakerState.zones[sneakerState.activeZone].mat = mat;
            document.querySelectorAll('.smat-btn').forEach(b => {
                b.className = b.dataset.mat === mat ? 'smat-btn neal-btn bg-slate-900 text-white py-1.5 text-xs' : 'smat-btn neal-btn bg-white py-1.5 text-xs';
            });
            updateSneakerRender();
        }

        function setSneakerCut(cut) {
            playPop(600, 0.06);
            sneakerState.cut = cut;
            document.querySelectorAll('.scut-btn').forEach(b => {
                b.className = b.dataset.scut === cut ? 'scut-btn neal-btn bg-slate-900 text-white py-1.5 text-xs' : 'scut-btn neal-btn bg-white py-1.5 text-xs';
            });
            updateSneakerRender();
        }

        function updateSneakerRender() {
            const quarterEl = document.getElementById('sz-quarter');
            const tongueEl = document.getElementById('sz-tongue');
            const midsoleEl = document.getElementById('sz-midsole');

            if (sneakerState.cut === 'high') {
                quarterEl.setAttribute('d', 'M145 216 L175 112 L255 68 L315 62 L425 48 L488 94 L508 214 Z');
                tongueEl.setAttribute('d', 'M225 94 L242 22 Q265 14 286 26 L296 98 Z');
                midsoleEl.setAttribute('d', 'M40 218 Q38 238 46 248 L512 248 Q520 232 512 214 L40 218 Z');
            } else if (sneakerState.cut === 'runner') {
                quarterEl.setAttribute('d', 'M145 216 L175 122 L255 82 L315 112 L425 94 L488 134 L508 214 Z');
                tongueEl.setAttribute('d', 'M225 104 L242 56 Q265 48 286 60 L296 106 Z');
                midsoleEl.setAttribute('d', 'M36 218 Q34 240 44 250 L526 250 Q536 230 516 210 L36 218 Z');
            } else if (sneakerState.cut === 'skate') {
                quarterEl.setAttribute('d', 'M145 216 L172 106 L252 64 L318 96 L432 82 L496 128 L512 214 Z');
                tongueEl.setAttribute('d', 'M220 90 L238 34 Q265 26 292 38 L302 96 Z');
                midsoleEl.setAttribute('d', 'M38 214 Q36 244 48 254 L516 254 Q524 236 514 212 L38 214 Z');
            } else {
                quarterEl.setAttribute('d', 'M145 216 L175 112 L255 68 L315 102 L425 84 L488 128 L508 214 Z');
                tongueEl.setAttribute('d', 'M225 94 L242 42 Q265 34 286 46 L296 98 Z');
                midsoleEl.setAttribute('d', 'M40 218 Q38 238 46 248 L512 248 Q520 232 512 214 L40 218 Z');
            }

            Object.entries(sneakerState.zones).forEach(([id, data]) => {
                const el = document.getElementById(`sz-${id}`);
                if (!el) return;
                let fill = data.color;
                if (data.mat === 'carbon') fill = 'url(#pat-carbon)';
                else if (data.mat === 'checker') fill = 'url(#pat-checker)';
                else if (data.mat === 'holo') fill = 'url(#pat-holo)';
                else if (data.mat === 'mesh') fill = 'url(#pat-mesh)';
                else if (data.mat === 'camo') fill = 'url(#pat-camo)';

                if (id === 'laces') {
                    el.querySelectorAll('rect').forEach(r => r.setAttribute('fill', fill));
                } else {
                    el.setAttribute('fill', fill);
                }
            });

            const glow = document.getElementById('sneaker-glow-check').checked;
            document.getElementById('sneaker-stage').style.background = glow ? '#09090b' : '';
            if (glow) document.getElementById('sz-outsole').setAttribute('fill', '#4ade80');

            const heelText = document.getElementById('sneaker-text-input').value || '';
            document.getElementById('sneaker-heel-text').textContent = heelText;

            const badge = document.getElementById('sneaker-badge-select').value;
            const badgeLayer = document.getElementById('sneaker-badge-layer');
            if (badge === 'bolt') {
                badgeLayer.innerHTML = `<polygon points="365,120 350,145 364,145 356,170 378,142 364,142" fill="#facc15" stroke="#0f172a" stroke-width="2"/>`;
            } else if (badge === 'wing') {
                badgeLayer.innerHTML = `<path d="M345 128 L398 104 L388 124 L405 122 L365 148 Z" fill="#38bdf8" stroke="#0f172a" stroke-width="2"/>`;
            } else if (badge === 'star') {
                badgeLayer.innerHTML = `<polygon points="368,118 374,132 389,134 378,144 381,158 368,151 355,158 358,144 347,134 362,132" fill="#facc15" stroke="#0f172a" stroke-width="2"/>`;
            } else {
                badgeLayer.innerHTML = '';
            }
        }

        function randomizeSneaker() {
            playPop(680, 0.08);
            Object.keys(sneakerState.zones).forEach(z => {
                sneakerState.zones[z].color = SNEAKER_COLORS[Math.floor(Math.random() * SNEAKER_COLORS.length)];
                sneakerState.zones[z].mat = 'leather';
            });
            updateSneakerRender();
        }

        /* ==================== 3. מעצב גיבור-על ואווטאר ==================== */
        const heroState = { suit: 'cyber', visor: 'cyber', hair: 'spiky' };

        function setHeroProp(prop, val) {
            playPop(600, 0.05);
            heroState[prop] = val;
            document.querySelectorAll(`.h${prop}-btn`).forEach(b => {
                const attr = b.dataset[`h${prop}`];
                b.className = attr === val ? `h${prop}-btn neal-btn bg-slate-900 text-white py-1.5 text-xs` : `h${prop}-btn neal-btn bg-white py-1.5 text-xs`;
            });
            updateHeroRender();
        }

        function updateHeroRender() {
            const suitCol = document.getElementById('hero-suit-color').value;
            const accentCol = document.getElementById('hero-accent-color').value;
            const gearType = document.getElementById('hero-gear-select').value;
            const bgType = document.getElementById('hero-bg-select').value;
            const heroName = document.getElementById('hero-name-input').value || 'SUPER GUY';

            // רקע
            const bgLayer = document.getElementById('hero-bg-layer');
            if (bgType === 'space') {
                bgLayer.innerHTML = `<rect width="400" height="440" fill="#09090b"/><circle cx="70" cy="60" r="2" fill="#fff"/><circle cx="320" cy="90" r="2.5" fill="#38bdf8"/><circle cx="310" cy="70" r="28" fill="#4f46e5" opacity="0.5"/>`;
            } else if (bgType === 'volcano') {
                bgLayer.innerHTML = `<rect width="400" height="440" fill="#450a0a"/><polygon points="0,440 120,220 260,440" fill="#7f1d1d"/><polygon points="160,440 310,200 400,440" fill="#991b1b"/>`;
            } else {
                bgLayer.innerHTML = `<rect width="400" height="440" fill="#0f172a"/><rect x="25" y="180" width="55" height="260" fill="#1e293b"/><rect x="315" y="150" width="60" height="290" fill="#1e293b"/><circle cx="200" cy="190" r="130" fill="${accentCol}" opacity="0.12"/>`;
            }

            // גלימה וכנפיים
            const capeLayer = document.getElementById('hero-cape-layer');
            let backSvg = `<path d="M126 195 L78 395 L322 395 L274 195 Z" fill="${accentCol}" stroke="#0f172a" stroke-width="4"/>`;
            if (gearType === 'wings') {
                backSvg += `<path d="M130 205 L24 140 L48 220 L84 260 Z" fill="#38bdf8" stroke="#0f172a" stroke-width="3.5"/><path d="M270 205 L376 140 L352 220 L316 260 Z" fill="#38bdf8" stroke="#0f172a" stroke-width="3.5"/>`;
            } else if (gearType === 'sword') {
                backSvg += `<rect x="255" y="110" width="14" height="190" rx="4" transform="rotate(28 255 110)" fill="#38bdf8" stroke="#ffffff" stroke-width="2.5"/>`;
            }
            capeLayer.innerHTML = backSvg;

            // גוף וחליפה
            let chestEmblem = `<polygon points="200,214 226,244 200,278 174,244" fill="${accentCol}" stroke="#0f172a" stroke-width="3"/>`;
            if (heroState.suit === 'cyber') {
                chestEmblem = `<circle cx="200" cy="244" r="22" fill="#0f172a" stroke="${accentCol}" stroke-width="4"/><circle cx="200" cy="244" r="10" fill="#38bdf8"/>`;
            } else if (heroState.suit === 'samurai') {
                chestEmblem = `<rect x="148" y="216" width="104" height="14" rx="4" fill="${accentCol}" stroke="#0f172a" stroke-width="2.5"/><rect x="154" y="242" width="92" height="14" rx="4" fill="${accentCol}" stroke="#0f172a" stroke-width="2.5"/>`;
            } else if (heroState.suit === 'dragon') {
                chestEmblem = `<polygon points="200,210 236,246 200,290 164,246" fill="${accentCol}" stroke="#0f172a" stroke-width="3"/><circle cx="200" cy="248" r="10" fill="#ef4444"/>`;
            }

            document.getElementById('hero-body-layer').innerHTML = `
                <rect x="132" y="190" width="136" height="165" rx="34" fill="${suitCol}" stroke="#0f172a" stroke-width="4"/>
                <rect x="92" y="200" width="38" height="125" rx="18" fill="${suitCol}" stroke="#0f172a" stroke-width="4"/>
                <rect x="270" y="200" width="38" height="125" rx="18" fill="${suitCol}" stroke="#0f172a" stroke-width="4"/>
                <rect x="132" y="302" width="136" height="20" fill="${accentCol}" stroke="#0f172a" stroke-width="3.5"/>
                ${chestEmblem}
            `;

            // ראש, עיניים ושיער
            let visorSvg = '';
            if (heroState.visor === 'cyber') {
                visorSvg = `<rect x="154" y="116" width="92" height="24" rx="10" fill="#38bdf8" stroke="#0f172a" stroke-width="3.5"/>`;
            } else if (heroState.visor === 'mask') {
                visorSvg = `<path d="M152 114 L248 114 L242 142 L200 132 L158 142 Z" fill="${accentCol}" stroke="#0f172a" stroke-width="3"/><circle cx="178" cy="126" r="5" fill="#ffffff"/><circle cx="222" cy="126" r="5" fill="#ffffff"/>`;
            } else if (heroState.visor === 'shades') {
                visorSvg = `<rect x="156" y="116" width="38" height="22" rx="5" fill="#09090b" stroke="#0f172a" stroke-width="3"/><rect x="206" y="116" width="38" height="22" rx="5" fill="#09090b" stroke="#0f172a" stroke-width="3"/><line x1="194" y1="124" x2="206" y2="124" stroke="#0f172a" stroke-width="4"/>`;
            } else if (heroState.visor === 'vr') {
                visorSvg = `<rect x="150" y="112" width="100" height="30" rx="8" fill="#1e293b" stroke="#a855f7" stroke-width="3.5"/><line x1="162" y1="127" x2="238" y2="127" stroke="#22d3ee" stroke-width="4"/>`;
            } else if (heroState.visor === 'glow') {
                visorSvg = `<circle cx="178" cy="126" r="8" fill="#38bdf8"/><circle cx="222" cy="126" r="8" fill="#38bdf8"/>`;
            } else {
                visorSvg = `<circle cx="178" cy="126" r="6" fill="#0f172a"/><circle cx="222" cy="126" r="6" fill="#0f172a"/>`;
            }

            let hairSvg = '';
            if (heroState.hair === 'spiky') {
                hairSvg = `<path d="M144 106 L156 64 L182 84 L200 54 L218 84 L244 64 L256 106 Z" fill="#0f172a"/>`;
            } else if (heroState.hair === 'helmet') {
                hairSvg = `<path d="M142 126 A58 58 0 0 1 258 126 L258 98 Q200 66 142 98 Z" fill="${suitCol}" stroke="#0f172a" stroke-width="4"/>`;
            } else if (heroState.hair === 'crown') {
                hairSvg = `<polygon points="154,92 166,58 184,80 200,52 216,80 234,58 246,92" fill="#facc15" stroke="#0f172a" stroke-width="3.5"/>`;
            } else if (heroState.hair === 'cyberhorns') {
                hairSvg = `<path d="M152 94 L126 48 L172 82 Z" fill="${accentCol}" stroke="#0f172a" stroke-width="3"/><path d="M248 94 L274 48 L228 82 Z" fill="${accentCol}" stroke="#0f172a" stroke-width="3"/>`;
            } else if (heroState.hair === 'hood') {
                hairSvg = `<path d="M138 145 Q138 68 200 68 Q262 68 262 145 L248 100 Q200 84 152 100 Z" fill="${suitCol}" stroke="#0f172a" stroke-width="4"/>`;
            } else {
                hairSvg = `<path d="M146 104 Q200 72 254 104 Z" fill="#1e293b"/>`;
            }

            document.getElementById('hero-head-layer').innerHTML = `
                <circle cx="200" cy="132" r="54" fill="#fed7aa" stroke="#0f172a" stroke-width="4"/>
                ${hairSvg}
                ${visorSvg}
                <path d="M184 156 Q200 168 216 156" fill="none" stroke="#0f172a" stroke-width="3.5" stroke-linecap="round"/>
            `;

            // ציוד קדמי
            const frontGear = document.getElementById('hero-gear-layer');
            if (gearType === 'shield') {
                frontGear.innerHTML = `<circle cx="96" cy="285" r="46" fill="#38bdf8" fill-opacity="0.45" stroke="#ffffff" stroke-width="4"/><circle cx="96" cy="285" r="24" fill="none" stroke="#38bdf8" stroke-width="3"/>`;
            } else if (gearType === 'hammer') {
                frontGear.innerHTML = `<rect x="292" y="255" width="12" height="75" rx="4" fill="#78350f" stroke="#0f172a" stroke-width="3"/><rect x="272" y="226" width="52" height="32" rx="6" fill="#94a3b8" stroke="#38bdf8" stroke-width="3"/>`;
            } else if (gearType === 'staff') {
                frontGear.innerHTML = `<rect x="304" y="120" width="9" height="225" rx="4" fill="#facc15" stroke="#0f172a" stroke-width="3"/><circle cx="308" cy="116" r="18" fill="#38bdf8" stroke="#ffffff" stroke-width="3"/>`;
            } else {
                frontGear.innerHTML = '';
            }

            document.getElementById('hero-nameplate-layer').innerHTML = `
                <rect x="75" y="384" width="250" height="38" rx="19" fill="#0f172a" stroke="${accentCol}" stroke-width="3"/>
                <text x="200" y="409" fill="#ffffff" font-family="Rubik, sans-serif" font-weight="900" font-size="18" text-anchor="middle" letter-spacing="2">${heroName}</text>
            `;
        }

        function randomizeHero() {
            playPop(680, 0.08);
            const suits = ['cyber', 'classic', 'ninja', 'space', 'royal', 'samurai', 'dragon'];
            const visors = ['cyber', 'mask', 'shades', 'vr', 'glow', 'none'];
            const hairs = ['spiky', 'hood', 'helmet', 'crown', 'cyberhorns', 'fade'];
            const cols = ['#2563eb', '#ef4444', '#10b981', '#8b5cf6', '#f97316', '#ec4899', '#facc15', '#06b6d4'];
            setHeroProp('suit', suits[Math.floor(Math.random() * suits.length)]);
            setHeroProp('visor', visors[Math.floor(Math.random() * visors.length)]);
            setHeroProp('hair', hairs[Math.floor(Math.random() * hairs.length)]);
            document.getElementById('hero-suit-color').value = cols[Math.floor(Math.random() * cols.length)];
            document.getElementById('hero-accent-color').value = cols[Math.floor(Math.random() * cols.length)];
            updateHeroRender();
        }

        function applyHeroPreset(preset) {
            playPop(640, 0.07);
            if (preset === 'cyberknight') {
                setHeroProp('suit', 'royal');
                setHeroProp('visor', 'cyber');
                setHeroProp('hair', 'helmet');
                document.getElementById('hero-suit-color').value = '#1d4ed8';
                document.getElementById('hero-accent-color').value = '#38bdf8';
                document.getElementById('hero-gear-select').value = 'shield';
                document.getElementById('hero-name-input').value = 'CYBER KNIGHT';
            } else if (preset === 'shadow') {
                setHeroProp('suit', 'ninja');
                setHeroProp('visor', 'glow');
                setHeroProp('hair', 'hood');
                document.getElementById('hero-suit-color').value = '#18181b';
                document.getElementById('hero-accent-color').value = '#f43f5e';
                document.getElementById('hero-gear-select').value = 'sword';
                document.getElementById('hero-name-input').value = 'SHADOW GUY';
            } else if (preset === 'dragon') {
                setHeroProp('suit', 'dragon');
                setHeroProp('visor', 'glow');
                setHeroProp('hair', 'cyberhorns');
                document.getElementById('hero-suit-color').value = '#b91c1c';
                document.getElementById('hero-accent-color').value = '#facc15';
                document.getElementById('hero-gear-select').value = 'wings';
                document.getElementById('hero-bg-select').value = 'volcano';
                document.getElementById('hero-name-input').value = 'DRAGON LORD';
            } else {
                setHeroProp('suit', 'classic');
                setHeroProp('visor', 'shades');
                setHeroProp('hair', 'crown');
                document.getElementById('hero-suit-color').value = '#f97316';
                document.getElementById('hero-accent-color').value = '#facc15';
                document.getElementById('hero-gear-select').value = 'hammer';
                document.getElementById('hero-name-input').value = 'SOLAR KING';
            }
            updateHeroRender();
        }

        /* ==================== 4. מעצב שעון יוקרה וחכם ==================== */
        const watchState = { shape: 'round', dial: 'chrono' };

        function setWatchProp(prop, val) {
            playPop(600, 0.05);
            watchState[prop] = val;
            document.querySelectorAll(`.w${prop}-btn`).forEach(b => {
                const attr = b.dataset[`w${prop}`];
                b.className = attr === val ? `w${prop}-btn neal-btn bg-slate-900 text-white py-1.5 text-xs` : `w${prop}-btn neal-btn bg-white py-1.5 text-xs`;
            });
            updateWatchRender();
        }

        function updateWatchRender() {
            const caseCol = document.getElementById('watch-case-color').value;
            const dialCol = document.getElementById('watch-dial-color').value;
            const strapCol = document.getElementById('watch-strap-color').value;
            const strapType = document.getElementById('watch-strap-type').value;
            const numerals = document.getElementById('watch-numerals-select').value;
            const hasBezel = document.getElementById('watch-bezel-check').checked;
            const lume = document.getElementById('watch-lume-check').checked;

            document.getElementById('watch-stage').style.background = lume ? '#09090b' : '';

            // רצועה
            let strapSvg = `<rect x="128" y="20" width="104" height="400" rx="16" fill="${strapCol}" stroke="#0f172a" stroke-width="4"/>`;
            if (strapType === 'links') {
                for (let y = 36; y < 400; y += 26) {
                    strapSvg += `<line x1="128" y1="${y}" x2="232" y2="${y}" stroke="#0f172a" stroke-width="2.5"/><line x1="162" y1="${y}" x2="162" y2="${y+26}" stroke="#0f172a" stroke-width="2"/><line x1="198" y1="${y}" x2="198" y2="${y+26}" stroke="#0f172a" stroke-width="2"/>`;
                }
            } else if (strapType === 'nato') {
                strapSvg += `<rect x="166" y="20" width="28" height="400" fill="#ffffff" opacity="0.85"/>`;
            }
            document.getElementById('watch-strap-layer').innerHTML = strapSvg;

            // גוף השעון
            let caseSvg = `<rect x="284" y="202" width="16" height="36" rx="5" fill="${caseCol}" stroke="#0f172a" stroke-width="3.5"/>`;
            if (watchState.shape === 'ultra') {
                caseSvg += `<rect x="82" y="112" width="196" height="216" rx="44" fill="${caseCol}" stroke="#0f172a" stroke-width="4.5"/>`;
            } else if (watchState.shape === 'octa') {
                caseSvg += `<polygon points="136,112 224,112 288,176 288,264 224,328 136,328 72,264 72,176" fill="${caseCol}" stroke="#0f172a" stroke-width="4.5"/>`;
            } else if (watchState.shape === 'tonneau') {
                caseSvg += `<path d="M110 112 Q180 96 250 112 Q284 220 250 328 Q180 344 110 328 Q76 220 110 112 Z" fill="${caseCol}" stroke="#0f172a" stroke-width="4.5"/>`;
            } else {
                caseSvg += `<circle cx="180" cy="220" r="110" fill="${caseCol}" stroke="#0f172a" stroke-width="4.5"/>`;
            }
            if (hasBezel && watchState.shape === 'round') {
                caseSvg += `<circle cx="180" cy="220" r="102" fill="none" stroke="#0f172a" stroke-width="10" stroke-dasharray="14 6"/>`;
            }
            document.getElementById('watch-case-layer').innerHTML = caseSvg;

            // לוח השעון
            const dialLayer = document.getElementById('watch-dial-layer');
            const innerShape = watchState.shape === 'ultra'
                ? `<rect x="98" y="128" width="164" height="184" rx="32" fill="${dialCol}" stroke="#0f172a" stroke-width="3"/>`
                : `<circle cx="180" cy="220" r="88" fill="${dialCol}" stroke="#0f172a" stroke-width="3"/>`;

            const markColor = lume ? '#4ade80' : '#facc15';
            let markersSvg = '';
            if (watchState.dial !== 'digital') {
                for (let i = 0; i < 12; i++) {
                    const ang = (i * 30 - 90) * Math.PI / 180;
                    const x = 180 + Math.cos(ang) * 72;
                    const y = 220 + Math.sin(ang) * 72;
                    if (numerals === 'diamonds') {
                        markersSvg += `<polygon points="${x},${y-5} ${x+4},${y} ${x},${y+5} ${x-4},${y}" fill="#38bdf8" stroke="#ffffff" stroke-width="1"/>`;
                    } else if (numerals === 'roman' && i % 3 === 0) {
                        const romans = ['XII', 'III', 'VI', 'IX'];
                        markersSvg += `<text x="${x}" y="${y+4}" fill="${markColor}" font-family="Georgia, serif" font-weight="bold" font-size="13" text-anchor="middle">${romans[i/3]}</text>`;
                    } else {
                        markersSvg += `<circle cx="${x}" cy="${y}" r="${i % 3 === 0 ? 4 : 2}" fill="${markColor}"/>`;
                    }
                }
            }

            let details = '';
            if (watchState.dial === 'chrono') {
                details = `
                    <circle cx="146" cy="220" r="20" fill="none" stroke="#94a3b8" stroke-width="2"/>
                    <circle cx="214" cy="220" r="20" fill="none" stroke="#94a3b8" stroke-width="2"/>
                    <text x="180" y="176" fill="${markColor}" font-family="Rubik, sans-serif" font-weight="900" font-size="11" text-anchor="middle" letter-spacing="2">GUY GENEVE</text>`;
            } else if (watchState.dial === 'skeleton') {
                details = `
                    <circle cx="180" cy="220" r="46" fill="none" stroke="#facc15" stroke-width="4" stroke-dasharray="10 6"/>
                    <circle cx="160" cy="196" r="18" fill="none" stroke="#94a3b8" stroke-width="3"/>
                    <circle cx="204" cy="242" r="16" fill="none" stroke="#38bdf8" stroke-width="3"/>`;
            } else if (watchState.dial === 'moonphase') {
                details = `
                    <path d="M148 192 A32 32 0 0 1 212 192 Z" fill="#1e1b4b" stroke="#facc15" stroke-width="2"/>
                    <circle cx="180" cy="182" r="10" fill="#fde047"/>
                    <text x="180" y="266" fill="${markColor}" font-family="Rubik, sans-serif" font-weight="bold" font-size="10" text-anchor="middle">MOONPHASE</text>`;
            } else if (watchState.dial === 'tourbillon') {
                details = `
                    <circle cx="148" cy="220" r="24" fill="none" stroke="#facc15" stroke-width="3" stroke-dasharray="6 4"/>
                    <circle cx="212" cy="220" r="24" fill="none" stroke="#38bdf8" stroke-width="3" stroke-dasharray="6 4"/>
                    <text x="180" y="172" fill="${markColor}" font-family="Rubik, sans-serif" font-weight="900" font-size="9" text-anchor="middle" letter-spacing="1.5">TWIN TOURBILLON</text>`;
            } else {
                const now = new Date();
                const hh = String(now.getHours()).padStart(2, '0');
                const mm = String(now.getMinutes()).padStart(2, '0');
                details = `
                    <text x="180" y="216" fill="#38bdf8" font-family="monospace" font-weight="900" font-size="38" text-anchor="middle">${hh}:${mm}</text>
                    <text x="180" y="244" fill="#34d399" font-family="monospace" font-weight="bold" font-size="12" text-anchor="middle">HR 72 BPM • 100%</text>`;
            }
            dialLayer.innerHTML = innerShape + markersSvg + details;
            updateWatchHandsLive();
        }

        function updateWatchHandsLive() {
            const handsLayer = document.getElementById('watch-hands-layer');
            if (!handsLayer) return;
            if (watchState.dial === 'digital') { handsLayer.innerHTML = ''; return; }
            const now = new Date();
            const sec = now.getSeconds();
            const min = now.getMinutes();
            const hr = now.getHours() % 12;
            const secDeg = sec * 6;
            const minDeg = min * 6 + sec * 0.1;
            const hrDeg = hr * 30 + min * 0.5;
            const lume = document.getElementById('watch-lume-check')?.checked;
            const handCol = lume ? '#4ade80' : '#ffffff';

            handsLayer.innerHTML = `
                <line x1="180" y1="220" x2="180" y2="168" stroke="${handCol}" stroke-width="6" stroke-linecap="round" transform="rotate(${hrDeg} 180 220)"/>
                <line x1="180" y1="220" x2="180" y2="148" stroke="${handCol}" stroke-width="4" stroke-linecap="round" transform="rotate(${minDeg} 180 220)"/>
                <line x1="180" y1="234" x2="180" y2="142" stroke="#ef4444" stroke-width="2" stroke-linecap="round" transform="rotate(${secDeg} 180 220)"/>
                <circle cx="180" cy="220" r="6" fill="#facc15" stroke="#0f172a" stroke-width="2"/>
            `;
        }
        setInterval(updateWatchHandsLive, 1000);

        function applyWatchPreset(preset) {
            playPop(640, 0.07);
            if (preset === 'gold') {
                setWatchProp('shape', 'octa');
                setWatchProp('dial', 'tourbillon');
                document.getElementById('watch-case-color').value = '#facc15';
                document.getElementById('watch-dial-color').value = '#0f172a';
                document.getElementById('watch-strap-color').value = '#ca8a04';
                document.getElementById('watch-strap-type').value = 'links';
                document.getElementById('watch-numerals-select').value = 'diamonds';
            } else if (preset === 'diver') {
                setWatchProp('shape', 'round');
                setWatchProp('dial', 'chrono');
                document.getElementById('watch-case-color').value = '#cbd5e1';
                document.getElementById('watch-dial-color').value = '#0369a1';
                document.getElementById('watch-strap-color').value = '#0f172a';
                document.getElementById('watch-strap-type').value = 'sport';
                document.getElementById('watch-bezel-check').checked = true;
            } else {
                setWatchProp('shape', 'ultra');
                setWatchProp('dial', 'digital');
                document.getElementById('watch-case-color').value = '#334155';
                document.getElementById('watch-dial-color').value = '#09090b';
                document.getElementById('watch-strap-color').value = '#f97316';
                document.getElementById('watch-strap-type').value = 'nato';
            }
            updateWatchRender();
        }

        function randomizeWatch() {
            playPop(680, 0.08);
            const shapes = ['round', 'ultra', 'octa', 'tonneau'];
            const dials = ['chrono', 'skeleton', 'moonphase', 'tourbillon', 'digital'];
            const metals = ['#cbd5e1', '#facc15', '#f43f5e', '#334155', '#38bdf8'];
            setWatchProp('shape', shapes[Math.floor(Math.random() * shapes.length)]);
            setWatchProp('dial', dials[Math.floor(Math.random() * dials.length)]);
            document.getElementById('watch-case-color').value = metals[Math.floor(Math.random() * metals.length)];
            document.getElementById('watch-strap-color').value = metals[Math.floor(Math.random() * metals.length)];
            updateWatchRender();
        }

        /* ==================== 5. מעצב מכונית החלומות ==================== */
        const carState = { model: 'coupe' };

        function setCarModel(model) {
            playPop(600, 0.06);
            carState.model = model;
            document.querySelectorAll('.cmodel-btn').forEach(b => {
                b.className = b.dataset.cmodel === model ? 'cmodel-btn neal-btn bg-slate-900 text-white py-1.5 text-xs' : 'cmodel-btn neal-btn bg-white py-1.5 text-xs';
            });
            updateCarRender();
        }

        function updateCarRender() {
            const bodyCol = document.getElementById('car-body-color').value;
            const env = document.getElementById('car-env-select').value;
            const spoiler = document.getElementById('car-spoiler-select').value;
            const rims = document.getElementById('car-rims-select').value;
            const stripes = document.getElementById('car-stripes-check').checked;
            const hasFlames = document.getElementById('car-flames-check')?.checked || false;
            const hasLights = document.getElementById('car-lights-check')?.checked ?? true;
            const raceNum = document.getElementById('car-number-input')?.value || '07';
            const neon = document.getElementById('car-neon-select').value;

            // סביבה
            const envLayer = document.getElementById('car-env-layer');
            if (env === 'sunset') {
                envLayer.innerHTML = `<rect width="600" height="280" fill="#fb923c"/><circle cx="460" cy="110" r="46" fill="#fef08a"/><rect y="195" width="600" height="85" fill="#1e293b"/>`;
            } else if (env === 'studio') {
                envLayer.innerHTML = `<rect width="600" height="280" fill="#f8fafc"/><rect y="195" width="600" height="85" fill="#cbd5e1"/>`;
            } else {
                envLayer.innerHTML = `<rect width="600" height="280" fill="#09090b"/><rect y="195" width="600" height="85" fill="#18181b"/><line x1="0" y1="195" x2="600" y2="195" stroke="#38bdf8" stroke-width="2"/>`;
            }

            // ניאון גחון
            document.getElementById('car-neon-layer').innerHTML = neon !== 'none'
                ? `<ellipse cx="300" cy="198" rx="205" ry="10" fill="${neon}" opacity="0.65"/>`
                : '';

            // להבות ואורות פנסים
            const flamesLayer = document.getElementById('car-flames-layer');
            let fxSvg = hasFlames
                ? `<path d="M62 168 L14 156 L36 168 L8 176 L62 180 Z" fill="#f97316"/><path d="M62 170 L28 164 L42 171 L24 176 L62 177 Z" fill="#fde047"/>`
                : '';
            if (hasLights) {
                fxSvg += `<polygon points="525,140 600,122 600,166 525,148" fill="#fef08a" opacity="0.32"/>`;
            }
            flamesLayer.innerHTML = fxSvg;

            // שלדה
            let bodyPath = 'M68 176 L94 128 L206 84 L368 84 L484 124 L536 154 L532 182 L68 182 Z';
            let winPath = 'M214 94 L354 94 L424 124 L186 124 Z';
            if (carState.model === 'hyper') {
                bodyPath = 'M58 178 L112 122 L228 82 L386 86 L544 148 L536 182 L58 182 Z';
            } else if (carState.model === 'f1') {
                bodyPath = 'M64 176 L96 144 L240 132 L350 132 L546 166 L542 182 L64 182 Z';
                winPath = 'M252 114 Q295 104 334 128 L252 128 Z';
            } else if (carState.model === 'suv') {
                bodyPath = 'M72 176 L86 86 L378 86 L464 124 L532 142 L530 182 L72 182 Z';
                winPath = 'M104 96 L362 96 L422 124 L104 124 Z';
            } else if (carState.model === 'cybertruck') {
                bodyPath = 'M66 176 L86 116 L282 72 L534 134 L530 182 L66 182 Z';
                winPath = 'M174 106 L282 82 L416 114 L174 114 Z';
            }

            let spoilerSvg = '';
            if (spoiler === 'gt') {
                spoilerSvg = `<path d="M84 128 L72 94 L118 94 L112 128" fill="none" stroke="#0f172a" stroke-width="5"/><rect x="58" y="88" width="74" height="10" rx="3" fill="#0f172a"/>`;
            } else if (spoiler === 'double') {
                spoilerSvg = `<path d="M84 128 L68 84 L122 84 L112 128" fill="none" stroke="#0f172a" stroke-width="5"/><rect x="54" y="80" width="80" height="8" rx="3" fill="#0f172a"/><rect x="60" y="96" width="70" height="7" rx="3" fill="#ef4444"/>`;
            }

            const stripeSvg = stripes ? `<rect x="115" y="148" width="380" height="10" fill="#ffffff" opacity="0.85"/>` : '';

            document.getElementById('car-body-layer').innerHTML = `
                ${spoilerSvg}
                <path d="${bodyPath}" fill="${bodyCol}" stroke="#0f172a" stroke-width="4" stroke-linejoin="round"/>
                <path d="${winPath}" fill="#bae6fd" stroke="#0f172a" stroke-width="3"/>
                ${stripeSvg}
            `;

            const rimColor = rims === 'mesh' ? '#facc15' : (rims === 'aero' ? '#38bdf8' : (rims === 'neonrim' ? '#f43f5e' : '#e2e8f0'));
            const renderWheel = (cx) => `
                <g>
                    <circle cx="${cx}" cy="180" r="34" fill="#18181b" stroke="#0f172a" stroke-width="3"/>
                    <circle cx="${cx}" cy="180" r="21" fill="#334155" stroke="${rimColor}" stroke-width="3"/>
                    <circle cx="${cx}" cy="180" r="7" fill="${rimColor}"/>
                    <line x1="${cx - 18}" y1="180" x2="${cx + 18}" y2="180" stroke="${rimColor}" stroke-width="3"/>
                    <line x1="${cx}" y1="162" x2="${cx}" y2="198" stroke="${rimColor}" stroke-width="3"/>
                </g>`;
            const badgeSvg = raceNum.trim()
                ? `<circle cx="295" cy="144" r="14" fill="#ffffff" stroke="#0f172a" stroke-width="2"/><text x="295" y="149" fill="#0f172a" font-family="Rubik, sans-serif" font-weight="900" font-size="12" text-anchor="middle">${raceNum}</text>`
                : '';
            document.getElementById('car-wheels-layer').innerHTML = badgeSvg + renderWheel(156) + renderWheel(444);

            const stats = {
                coupe: ['345 קמ"ש', "2.4 שנ'", '1,050 HP'],
                hyper: ['412 קמ"ש', "1.9 שנ'", '1,600 HP'],
                f1: ['375 קמ"ש', "1.8 שנ'", '1,100 HP'],
                muscle: ['315 קמ"ש', "2.9 שנ'", '880 HP'],
                suv: ['285 קמ"ש', "3.2 שנ'", '920 HP'],
                cybertruck: ['260 קמ"ש', "2.6 שנ'", '845 HP']
            }[carState.model] || ['345 קמ"ש', "2.4 שנ'", '1,050 HP'];
            document.getElementById('car-stat-speed').textContent = stats[0];
            document.getElementById('car-stat-accel').textContent = stats[1];
            document.getElementById('car-stat-hp').textContent = stats[2];
        }

        function revCarEngine() {
            addXP(5);
            showToast('VROOOOM! מנוע V12 בשיא הכוח!');
            if (!soundEnabled) return;
            try {
                if (!audioCtx) audioCtx = new (window.AudioContext || window.webkitAudioContext)();
                const osc = audioCtx.createOscillator();
                const gain = audioCtx.createGain();
                osc.type = 'sawtooth';
                osc.frequency.setValueAtTime(95, audioCtx.currentTime);
                osc.frequency.exponentialRampToValueAtTime(290, audioCtx.currentTime + 0.35);
                osc.frequency.exponentialRampToValueAtTime(110, audioCtx.currentTime + 0.7);
                gain.gain.setValueAtTime(0.12, audioCtx.currentTime);
                gain.gain.exponentialRampToValueAtTime(0.001, audioCtx.currentTime + 0.72);
                osc.connect(gain);
                gain.connect(audioCtx.destination);
                osc.start();
                osc.stop(audioCtx.currentTime + 0.75);
            } catch (e) {}
        }

        /* ==================== 6. מעצב חדר הגיימינג ==================== */
        const ROOM_ITEMS = [
            { id: 'desk', name: 'שולחן גיימינג RGB', w: 190, h: 74, svg: `<svg viewBox="0 0 190 74" class="w-full h-full"><rect x="8" y="10" width="174" height="12" rx="4" fill="#1e293b" stroke="#0f172a" stroke-width="2.5"/><rect x="8" y="20" width="174" height="3" fill="#38bdf8"/><rect x="18" y="22" width="12" height="48" fill="#0f172a"/><rect x="160" y="22" width="12" height="48" fill="#0f172a"/></svg>` },
            { id: 'monitor', name: 'מסך קעור Ultrawide', w: 132, h: 76, svg: `<svg viewBox="0 0 132 76" class="w-full h-full"><rect x="10" y="8" width="112" height="50" rx="6" fill="#09090b" stroke="#38bdf8" stroke-width="3"/><polygon points="22,48 54,22 86,42 110,18 110,48" fill="#38bdf8" opacity="0.45"/><rect x="58" y="58" width="16" height="10" fill="#334155"/><rect x="44" y="66" width="44" height="6" rx="3" fill="#0f172a"/></svg>` },
            { id: 'pc_tower', name: 'מארז מחשב RGB שקוף', w: 54, h: 96, svg: `<svg viewBox="0 0 54 96" class="w-full h-full"><rect x="6" y="6" width="42" height="84" rx="6" fill="#0f172a" stroke="#a855f7" stroke-width="2.5"/><circle cx="27" cy="28" r="10" fill="none" stroke="#38bdf8" stroke-width="3"/><circle cx="27" cy="54" r="10" fill="none" stroke="#ec4899" stroke-width="3"/><circle cx="27" cy="78" r="8" fill="none" stroke="#22c55e" stroke-width="2.5"/></svg>` },
            { id: 'chair', name: 'כיסא גיימינג ארגונומי', w: 86, h: 126, svg: `<svg viewBox="0 0 86 126" class="w-full h-full"><path d="M24 16 Q43 8 62 16 L66 74 H20 Z" fill="#ef4444" stroke="#0f172a" stroke-width="3"/><rect x="16" y="74" width="54" height="14" rx="6" fill="#1e293b" stroke="#0f172a" stroke-width="3"/><line x1="43" y1="88" x2="43" y2="114" stroke="#0f172a" stroke-width="5"/><line x1="20" y1="116" x2="66" y2="116" stroke="#0f172a" stroke-width="5"/></svg>` },
            { id: 'hex_panels', name: 'פאנלים אקוסטיים מוארים', w: 112, h: 78, svg: `<svg viewBox="0 0 112 78" class="w-full h-full"><polygon points="32,8 52,20 52,42 32,54 12,42 12,20" fill="#1e1b4b" stroke="#38bdf8" stroke-width="3"/><polygon points="74,8 94,20 94,42 74,54 54,42 54,20" fill="#1e1b4b" stroke="#e879f9" stroke-width="3"/><polygon points="53,34 73,46 73,68 53,80 33,68 33,46" fill="#1e1b4b" stroke="#facc15" stroke-width="3"/></svg>` },
            { id: 'monstera', name: 'עציץ מונסטרה ירוק', w: 66, h: 98, svg: `<svg viewBox="0 0 66 98" class="w-full h-full"><polygon points="20,62 46,62 42,92 24,92" fill="#d97706" stroke="#0f172a" stroke-width="2.5"/><ellipse cx="22" cy="42" rx="14" ry="20" transform="rotate(-25 22 42)" fill="#16a34a" stroke="#0f172a" stroke-width="2"/><ellipse cx="44" cy="42" rx="14" ry="20" transform="rotate(25 44 42)" fill="#22c55e" stroke="#0f172a" stroke-width="2"/><ellipse cx="33" cy="28" rx="12" ry="18" fill="#15803d" stroke="#0f172a" stroke-width="2"/></svg>` },
            { id: 'studio_mic', name: 'מיקרופון שידור על זרוע', w: 68, h: 74, svg: `<svg viewBox="0 0 68 74" class="w-full h-full"><path d="M10 66 L26 24 L50 28" fill="none" stroke="#334155" stroke-width="4"/><rect x="44" y="16" width="16" height="26" rx="8" fill="#0f172a" stroke="#facc15" stroke-width="2.5"/></svg>` },
            { id: 'neon_sign_wall', name: 'שלט ניאון קיר GUY', w: 120, h: 52, svg: `<svg viewBox="0 0 120 52" class="w-full h-full"><rect x="6" y="6" width="108" height="40" rx="12" fill="#09090b" stroke="#ec4899" stroke-width="3"/><text x="60" y="33" fill="#22d3ee" font-family="Rubik, sans-serif" font-weight="900" font-size="20" text-anchor="middle">LIVE ON</text></svg>` },
            { id: 'speakers', name: 'מוניטורים אולפניים', w: 140, h: 56, svg: `<svg viewBox="0 0 140 56" class="w-full h-full"><rect x="8" y="8" width="32" height="42" rx="5" fill="#18181b" stroke="#facc15" stroke-width="2"/><circle cx="24" cy="34" r="9" fill="#facc15"/><rect x="100" y="8" width="32" height="42" rx="5" fill="#18181b" stroke="#facc15" stroke-width="2"/><circle cx="116" cy="34" r="9" fill="#facc15"/></svg>` },
            { id: 'trophy_shelf', name: 'מדף גביעים וקונסולה', w: 118, h: 48, svg: `<svg viewBox="0 0 118 48" class="w-full h-full"><rect x="6" y="34" width="106" height="8" rx="3" fill="#78350f" stroke="#0f172a" stroke-width="2"/><path d="M22 12 H38 L34 28 H26 Z" fill="#facc15" stroke="#0f172a" stroke-width="2"/><rect x="62" y="10" width="34" height="24" rx="4" fill="#ffffff" stroke="#0f172a" stroke-width="2"/></svg>` },
            { id: 'gaming_rug', name: 'שטיח גיימינג עגול', w: 160, h: 46, svg: `<svg viewBox="0 0 160 46" class="w-full h-full"><ellipse cx="80" cy="23" rx="74" ry="18" fill="#1e1b4b" stroke="#38bdf8" stroke-width="3"/><ellipse cx="80" cy="23" rx="52" ry="11" fill="none" stroke="#ec4899" stroke-width="2"/></svg>` },
            { id: 'mini_fridge', name: 'מיני מקרר משקאות RGB', w: 54, h: 74, svg: `<svg viewBox="0 0 54 74" class="w-full h-full"><rect x="6" y="6" width="42" height="62" rx="6" fill="#0f172a" stroke="#22c55e" stroke-width="2.5"/><rect x="12" y="12" width="30" height="44" rx="3" fill="#064e3b"/><circle cx="22" cy="28" r="5" fill="#38bdf8"/><circle cx="32" cy="42" r="5" fill="#f43f5e"/></svg>` },
            { id: 'arcade_machine', name: 'מכונת ארקייד רטרו', w: 74, h: 132, svg: `<svg viewBox="0 0 74 132" class="w-full h-full"><path d="M12 124 L14 54 L26 24 L60 24 L60 124 Z" fill="#312e81" stroke="#0f172a" stroke-width="3"/><rect x="24" y="34" width="28" height="22" rx="3" fill="#09090b" stroke="#38bdf8" stroke-width="2"/><circle cx="28" cy="64" r="3.5" fill="#ef4444"/><circle cx="38" cy="64" r="3.5" fill="#facc15"/></svg>` },
            { id: 'led_clock_wall', name: 'שעון LED דיגיטלי לקיר', w: 94, h: 42, svg: `<svg viewBox="0 0 94 42" class="w-full h-full"><rect x="6" y="6" width="82" height="30" rx="8" fill="#09090b" stroke="#38bdf8" stroke-width="2.5"/><text x="47" y="27" fill="#38bdf8" font-family="monospace" font-weight="900" font-size="16" text-anchor="middle">21:45</text></svg>` },
            { id: 'ring_light', name: 'תאורת רינג לייט לסטרימינג', w: 64, h: 120, svg: `<svg viewBox="0 0 64 120" class="w-full h-full"><line x1="32" y1="48" x2="32" y2="112" stroke="#334155" stroke-width="4"/><path d="M16 116 L32 100 L48 116" fill="none" stroke="#0f172a" stroke-width="4"/><circle cx="32" cy="28" r="22" fill="none" stroke="#ffffff" stroke-width="6"/><circle cx="32" cy="28" r="22" fill="none" stroke="#38bdf8" stroke-width="2"/></svg>` },
            { id: 'racing_sim', name: 'סימולטור נהיגה עם הגה', w: 136, h: 105, svg: `<svg viewBox="0 0 136 105" class="w-full h-full"><path d="M16 96 L36 42 H62 L48 96 Z" fill="#ef4444" stroke="#0f172a" stroke-width="3"/><rect x="52" y="64" width="66" height="10" rx="3" fill="#18181b"/><circle cx="88" cy="48" r="14" fill="none" stroke="#38bdf8" stroke-width="4"/><rect x="104" y="20" width="12" height="44" rx="3" fill="#09090b" stroke="#a855f7" stroke-width="2"/></svg>` },
            { id: 'gaming_sofa', name: 'ספת גיימינג מפנקת', w: 175, h: 86, svg: `<svg viewBox="0 0 175 86" class="w-full h-full"><rect x="16" y="16" width="143" height="42" rx="14" fill="#312e81" stroke="#0f172a" stroke-width="3"/><rect x="8" y="42" width="159" height="32" rx="10" fill="#4338ca" stroke="#0f172a" stroke-width="3"/><rect x="22" y="74" width="12" height="10" fill="#0f172a"/><rect x="141" y="74" width="12" height="10" fill="#0f172a"/></svg>` },
            { id: 'electric_guitar', name: 'גיטרה חשמלית על מעמד', w: 58, h: 112, svg: `<svg viewBox="0 0 58 112" class="w-full h-full"><line x1="29" y1="12" x2="29" y2="68" stroke="#78350f" stroke-width="5"/><rect x="23" y="6" width="12" height="10" rx="2" fill="#0f172a"/><path d="M14 66 Q29 56 44 66 L48 94 Q29 104 10 94 Z" fill="#f43f5e" stroke="#0f172a" stroke-width="3"/><path d="M18 106 L29 96 L40 106" fill="none" stroke="#334155" stroke-width="3"/></svg>` }
        ];

        const roomState = { theme: 'night', items: [], selectedUid: null };

        function initRoomLab() {
            const palette = document.getElementById('room-items-palette');
            palette.innerHTML = ROOM_ITEMS.map(it => `
                <button onclick="addRoomItem('${it.id}')" class="neal-btn bg-slate-50 hover:bg-indigo-50 p-2 flex items-center gap-2 text-right justify-start">
                    <div class="w-8 h-8 shrink-0">${it.svg}</div>
                    <span class="text-xs font-black truncate">${it.name}</span>
                </button>
            `).join('');
            addRoomItem('hex_panels', 290, 50, true);
            addRoomItem('desk', 220, 260, true);
            addRoomItem('monitor', 250, 190, true);
            addRoomItem('pc_tower', 385, 172, true);
            addRoomItem('chair', 285, 260, true);
            addRoomItem('monstera', 120, 265, true);
            renderRoomItems();
        }

        function setRoomTheme(theme) {
            playPop(580, 0.06);
            roomState.theme = theme;
            const wall = document.getElementById('room-wall');
            const floor = document.getElementById('room-floor');
            const led = document.getElementById('room-led-strip');
            if (theme === 'day') {
                wall.style.background = '#e0f2fe';
                floor.style.background = '#cbd5e1';
                led.style.background = '#38bdf8';
            } else if (theme === 'cyber') {
                wall.style.background = '#2e1065';
                floor.style.background = '#09090b';
                led.style.background = '#f43f5e';
            } else if (theme === 'wood') {
                wall.style.background = '#fef3c7';
                floor.style.background = '#92400e';
                led.style.background = '#f59e0b';
            } else {
                wall.style.background = '#0f172a';
                floor.style.background = '#1e293b';
                led.style.background = '#22d3ee';
            }
        }

        function addRoomItem(itemId, customX, customY, silent = false) {
            const it = ROOM_ITEMS.find(i => i.id === itemId);
            if (!it) return;
            if (!silent) { playPop(640, 0.07); addXP(10); }
            const uid = 'r_' + Date.now() + '_' + Math.floor(Math.random() * 999);
            roomState.items.push({
                uid,
                itemId,
                x: customX !== undefined ? customX : 240,
                y: customY !== undefined ? customY : 200,
                scale: 1,
                flip: 1
            });
            roomState.selectedUid = uid;
            renderRoomItems();
        }

        function renderRoomItems() {
            const layer = document.getElementById('room-items-layer');
            layer.innerHTML = '';
            roomState.items.forEach(item => {
                const def = ROOM_ITEMS.find(i => i.id === item.itemId);
                if (!def) return;
                const el = document.createElement('div');
                el.className = `draggable-part ${item.uid === roomState.selectedUid ? 'selected' : ''}`;
                el.style.left = item.x + 'px';
                el.style.top = item.y + 'px';
                el.style.width = def.w + 'px';
                el.style.height = def.h + 'px';
                el.style.transform = `scale(${item.scale * item.flip}, ${item.scale})`;
                el.innerHTML = def.svg;

                el.addEventListener('pointerdown', (e) => {
                    e.stopPropagation();
                    if (e.cancelable) e.preventDefault();
                    el.setPointerCapture(e.pointerId);
                    if (roomState.selectedUid !== item.uid) {
                        roomState.selectedUid = item.uid;
                        layer.querySelectorAll('.draggable-part').forEach(node => node.classList.remove('selected'));
                        el.classList.add('selected');
                        const panel = document.getElementById('room-selected-panel');
                        panel.classList.remove('hidden');
                        document.getElementById('room-selected-title').textContent = `נבחר: ${def.name}`;
                    }
                    const startX = e.clientX - item.x;
                    const startY = e.clientY - item.y;
                    const onMove = (ev) => {
                        if (ev.pointerId !== e.pointerId) return;
                        item.x = Math.max(-20, Math.min(680, ev.clientX - startX));
                        item.y = Math.max(-10, Math.min(360, ev.clientY - startY));
                        el.style.left = item.x + 'px';
                        el.style.top = item.y + 'px';
                    };
                    const onUp = (ev) => {
                        if (ev.pointerId !== e.pointerId) return;
                        try { el.releasePointerCapture(e.pointerId); } catch (err) {}
                        el.removeEventListener('pointermove', onMove);
                        el.removeEventListener('pointerup', onUp);
                        el.removeEventListener('pointercancel', onUp);
                    };
                    el.addEventListener('pointermove', onMove);
                    el.addEventListener('pointerup', onUp);
                    el.addEventListener('pointercancel', onUp);
                });
                layer.appendChild(el);
            });

            const sel = roomState.items.find(i => i.uid === roomState.selectedUid);
            const panel = document.getElementById('room-selected-panel');
            if (sel) {
                const def = ROOM_ITEMS.find(i => i.id === sel.itemId);
                panel.classList.remove('hidden');
                document.getElementById('room-selected-title').textContent = `נבחר: ${def.name}`;
            } else {
                panel.classList.add('hidden');
            }
        }

        function nudgeRoomItem(dx, dy) {
            const item = roomState.items.find(i => i.uid === roomState.selectedUid);
            if (!item) return;
            playPop(600, 0.04);
            item.x = Math.max(-20, Math.min(680, item.x + dx));
            item.y = Math.max(-10, Math.min(360, item.y + dy));
            renderRoomItems();
        }

        function transformRoomItem(action) {
            const item = roomState.items.find(i => i.uid === roomState.selectedUid);
            if (!item) return;
            playPop(600, 0.05);
            if (action === 'flip') item.flip *= -1;
            if (action === 'scaleUp') item.scale = Math.min(1.6, +(item.scale + 0.15).toFixed(2));
            if (action === 'scaleDown') item.scale = Math.max(0.6, +(item.scale - 0.15).toFixed(2));
            renderRoomItems();
        }

        function deleteSelectedRoomItem() {
            roomState.items = roomState.items.filter(i => i.uid !== roomState.selectedUid);
            roomState.selectedUid = null;
            renderRoomItems();
        }

        function applyRoomPreset(preset) {
            playPop(640, 0.08);
            roomState.items = [];
            roomState.selectedUid = null;
            document.getElementById('room-selected-panel').classList.add('hidden');
            if (preset === 'streamer') {
                setRoomTheme('night');
                addRoomItem('neon_sign_wall', 260, 42, true);
                addRoomItem('hex_panels', 420, 62, true);
                addRoomItem('desk', 210, 265, true);
                addRoomItem('monitor', 250, 195, true);
                addRoomItem('studio_mic', 215, 210, true);
                addRoomItem('ring_light', 155, 225, true);
                addRoomItem('pc_tower', 385, 175, true);
                addRoomItem('chair', 280, 265, true);
            } else {
                setRoomTheme('cyber');
                addRoomItem('led_clock_wall', 270, 44, true);
                addRoomItem('arcade_machine', 95, 220, true);
                addRoomItem('racing_sim', 235, 260, true);
                addRoomItem('gaming_sofa', 410, 280, true);
                addRoomItem('mini_fridge', 595, 280, true);
            }
            renderRoomItems();
            showToast('סידור החדר הוחל!');
        }

        function exportRoomPNG() {
            const canvas = document.createElement('canvas');
            canvas.width = 800;
            canvas.height = 460;
            const ctx = canvas.getContext('2d');
            ctx.fillStyle = document.getElementById('room-wall').style.background || '#0f172a';
            ctx.fillRect(0, 0, 800, 330);
            ctx.fillStyle = document.getElementById('room-floor').style.background || '#1e293b';
            ctx.fillRect(0, 330, 800, 130);

            if (roomState.items.length === 0) {
                downloadCanvas(canvas, 'guy-fun-room.png');
                return;
            }
            let loaded = 0;
            roomState.items.forEach(item => {
                const def = ROOM_ITEMS.find(i => i.id === item.itemId);
                const img = new Image();
                const blob = new Blob([def.svg], { type: 'image/svg+xml;charset=utf-8' });
                const url = URL.createObjectURL(blob);
                img.onload = () => {
                    ctx.save();
                    ctx.translate(item.x + def.w / 2, item.y + def.h / 2);
                    ctx.scale(item.scale * item.flip, item.scale);
                    ctx.drawImage(img, -def.w / 2, -def.h / 2, def.w, def.h);
                    ctx.restore();
                    URL.revokeObjectURL(url);
                    loaded++;
                    if (loaded === roomState.items.length) downloadCanvas(canvas, 'guy-fun-room.png');
                };
                img.src = url;
            });
        }

        /* ==================== 7. סטודיו פיקסל-ארט ==================== */
        const PIXEL_PALETTE = ['#0f172a', '#ffffff', '#ef4444', '#f97316', '#facc15', '#22c55e', '#10b981', '#06b6d4', '#2563eb', '#8b5cf6', '#ec4899', '#fed7aa', '#78350f', '#94a3b8'];
        const pixelState = {
            size: 16,
            tool: 'pen',
            color: '#ec4899',
            grid: [],
            history: [],
            isDrawing: false,
            circleStart: null
        };

        function initPixelLab() {
            const pal = document.getElementById('pixel-palette');
            pal.innerHTML = PIXEL_PALETTE.map(c => `
                <button onclick="selectPixelColor('${c}')" class="h-8 rounded-lg border-2 border-slate-900 hover:scale-105 transition-transform" style="background:${c}"></button>
            `).join('');
            resizePixelGrid(16);

            const canvas = document.getElementById('pixel-canvas');
            const getCell = (e) => {
                const rect = canvas.getBoundingClientRect();
                const clientX = e.touches ? e.touches[0].clientX : e.clientX;
                const clientY = e.touches ? e.touches[0].clientY : e.clientY;
                const x = Math.floor(((clientX - rect.left) / rect.width) * pixelState.size);
                const y = Math.floor(((clientY - rect.top) / rect.height) * pixelState.size);
                return { x, y };
            };

            const startDraw = (e) => {
                e.preventDefault();
                const { x, y } = getCell(e);
                savePixelHistory();
                if (pixelState.tool === 'fill') {
                    floodFillPixel(x, y, pixelState.grid[y]?.[x], pixelState.color);
                    renderPixelCanvas();
                    return;
                }
                if (pixelState.tool === 'circle') {
                    pixelState.circleStart = { x, y };
                    return;
                }
                pixelState.isDrawing = true;
                applyPixelBrush(x, y);
                renderPixelCanvas();
            };

            const moveDraw = (e) => {
                if (!pixelState.isDrawing) return;
                e.preventDefault();
                const { x, y } = getCell(e);
                applyPixelBrush(x, y);
                renderPixelCanvas();
            };

            const endDraw = (e) => {
                if (pixelState.tool === 'circle' && pixelState.circleStart) {
                    const rect = canvas.getBoundingClientRect();
                    const clientX = e.changedTouches ? e.changedTouches[0].clientX : e.clientX;
                    const clientY = e.changedTouches ? e.changedTouches[0].clientY : e.clientY;
                    const ex = Math.floor(((clientX - rect.left) / rect.width) * pixelState.size);
                    const ey = Math.floor(((clientY - rect.top) / rect.height) * pixelState.size);
                    drawPixelCircle(pixelState.circleStart.x, pixelState.circleStart.y, ex, ey);
                    pixelState.circleStart = null;
                    renderPixelCanvas();
                }
                pixelState.isDrawing = false;
            };

            canvas.addEventListener('mousedown', startDraw);
            canvas.addEventListener('mousemove', moveDraw);
            window.addEventListener('mouseup', endDraw);
            canvas.addEventListener('touchstart', startDraw, { passive: false });
            canvas.addEventListener('touchmove', moveDraw, { passive: false });
            window.addEventListener('touchend', endDraw);
        }

        function resizePixelGrid(size) {
            pixelState.size = size;
            pixelState.grid = Array.from({ length: size }, () => Array(size).fill(null));
            document.getElementById('btn-pgrid-16').className = size === 16 ? 'neal-btn bg-slate-900 text-white px-2.5 py-1 text-xs' : 'neal-btn bg-white px-2.5 py-1 text-xs';
            document.getElementById('btn-pgrid-32').className = size === 32 ? 'neal-btn bg-slate-900 text-white px-2.5 py-1 text-xs' : 'neal-btn bg-white px-2.5 py-1 text-xs';
            renderPixelCanvas();
        }

        function setPixelTool(tool) {
            playPop(600, 0.05);
            pixelState.tool = tool;
            document.querySelectorAll('.ptool-btn').forEach(b => {
                b.className = b.dataset.ptool === tool ? 'ptool-btn neal-btn bg-slate-900 text-white py-2 flex-col text-xs' : 'ptool-btn neal-btn bg-white py-2 flex-col text-xs';
            });
        }

        function selectPixelColor(color) {
            playPop(620, 0.04);
            pixelState.color = color;
            if (pixelState.tool === 'eraser') setPixelTool('pen');
        }

        function savePixelHistory() {
            pixelState.history.push(pixelState.grid.map(r => [...r]));
            if (pixelState.history.length > 20) pixelState.history.shift();
        }

        function undoPixel() {
            if (pixelState.history.length === 0) return;
            pixelState.grid = pixelState.history.pop();
            renderPixelCanvas();
        }

        function applyPixelBrush(x, y) {
            const s = pixelState.size;
            if (x < 0 || x >= s || y < 0 || y >= s) return;
            const val = pixelState.tool === 'eraser' ? null : pixelState.color;
            const mirrorX = document.getElementById('pixel-mirror-x')?.checked;
            const mirrorY = document.getElementById('pixel-mirror-y')?.checked;
            pixelState.grid[y][x] = val;
            if (mirrorX) pixelState.grid[y][s - 1 - x] = val;
            if (mirrorY) pixelState.grid[s - 1 - y][x] = val;
            if (mirrorX && mirrorY) pixelState.grid[s - 1 - y][s - 1 - x] = val;
        }

        function drawPixelCircle(x0, y0, x1, y1) {
            const r = Math.round(Math.hypot(x1 - x0, y1 - y0));
            for (let y = 0; y < pixelState.size; y++) {
                for (let x = 0; x < pixelState.size; x++) {
                    const d = Math.round(Math.hypot(x - x0, y - y0));
                    if (d === r) applyPixelBrush(x, y);
                }
            }
        }

        function floodFillPixel(x, y, targetCol, replCol) {
            const s = pixelState.size;
            if (x < 0 || x >= s || y < 0 || y >= s) return;
            if (targetCol === replCol || pixelState.grid[y][x] !== targetCol) return;
            pixelState.grid[y][x] = replCol;
            floodFillPixel(x + 1, y, targetCol, replCol);
            floodFillPixel(x - 1, y, targetCol, replCol);
            floodFillPixel(x, y + 1, targetCol, replCol);
            floodFillPixel(x, y - 1, targetCol, replCol);
        }

        function flipPixelHorizontal() {
            savePixelHistory();
            pixelState.grid = pixelState.grid.map(row => [...row].reverse());
            renderPixelCanvas();
        }

        function clearPixelCanvas() {
            savePixelHistory();
            pixelState.grid = Array.from({ length: pixelState.size }, () => Array(pixelState.size).fill(null));
            renderPixelCanvas();
        }

        function loadPixelTemplate(type = 'hero') {
            playPop(650, 0.08);
            resizePixelGrid(16);
            savePixelHistory();
            const templates = {
                hero: [
                    '....RRRRRRRR....',
                    '...RRRRRRRRRR...',
                    '...BBBSSSSBS....',
                    '..BSBSSSSSBSBB..',
                    '..BSBBSSSSSBBB..',
                    '..BBSSSSSBBBB...',
                    '....SSSSSSS.....',
                    '...RRBRRRBRR....',
                    '..RRRBRRRBRRR...',
                    '.RRRRBBBBBRRRR..',
                    '.SSRRBYBBYBRRSS.',
                    '.SSBBBBBBBBBBSS.',
                    '...BBBB..BBBB...',
                    '..BBB......BBB..',
                    '.BBBB......BBBB.'
                ],
                alien: [
                    '....GGGGGGGG....',
                    '..GGGGGGGGGGGG..',
                    '.GGGGGGGGGGGGGG.',
                    '.GGGKKGGGGKKGGG.',
                    '.GGGKKGGGGKKGGG.',
                    '.GGGGGGGGGGGGGG.',
                    '..GGGGKKKKGGGG..',
                    '...GGGGGGGGGG...',
                    '....GG.GG.GG....',
                    '...GG..GG..GG...',
                    '..GG........GG..'
                ],
                heart: [
                    '................',
                    '..RRR......RRR..',
                    '.RRRRR....RRRRR.',
                    'RRRRRRR..RRRRRRR',
                    'RRWWRRRRRRRRRRRR',
                    'RRWRRRRRRRRRRRRR',
                    'RRRRRRRRRRRRRRRR',
                    '.RRRRRRRRRRRRRR.',
                    '..RRRRRRRRRRRR..',
                    '...RRRRRRRRRR...',
                    '....RRRRRRRR....',
                    '.....RRRRRR.....',
                    '......RRRR......',
                    '.......RR.......'
                ]
            };
            const map = { R: '#ef4444', B: '#2563eb', S: '#fed7aa', Y: '#facc15', G: '#22c55e', K: '#0f172a', W: '#ffffff' };
            (templates[type] || templates.hero).forEach((row, y) => {
                [...row].forEach((ch, x) => {
                    if (map[ch]) pixelState.grid[y][x] = map[ch];
                });
            });
            renderPixelCanvas();
            showToast('התבנית נטענה ללוח!');
        }

        function renderPixelCanvas() {
            const canvas = document.getElementById('pixel-canvas');
            const ctx = canvas.getContext('2d');
            const s = pixelState.size;
            const cell = canvas.width / s;
            const showGrid = document.getElementById('pixel-show-grid').checked;

            ctx.clearRect(0, 0, canvas.width, canvas.height);
            for (let y = 0; y < s; y++) {
                for (let x = 0; x < s; x++) {
                    const col = pixelState.grid[y][x];
                    if (col) {
                        ctx.fillStyle = col;
                        ctx.fillRect(x * cell, y * cell, cell, cell);
                    }
                    if (showGrid) {
                        ctx.strokeStyle = '#e2e8f0';
                        ctx.lineWidth = 1;
                        ctx.strokeRect(x * cell, y * cell, cell, cell);
                    }
                }
            }
        }

        function exportPixelPNG() {
            const out = document.createElement('canvas');
            out.width = 512;
            out.height = 512;
            const ctx = out.getContext('2d');
            const s = pixelState.size;
            const cell = 512 / s;
            for (let y = 0; y < s; y++) {
                for (let x = 0; x < s; x++) {
                    if (pixelState.grid[y][x]) {
                        ctx.fillStyle = pixelState.grid[y][x];
                        ctx.fillRect(x * cell, y * cell, cell, cell);
                    }
                }
            }
            downloadCanvas(out, 'guy-fun-pixel.png');
        }

        /* ==================== 8. מעצב לוגואים וקטורי ==================== */
        const LOGO_ICONS = [
            { id: 'bolt', name: 'ברק אנרגיה', path: `<polygon points="212,112 154,196 196,196 184,264 248,176 204,176"/>` },
            { id: 'crown', name: 'כתר מלוכה', path: `<polygon points="140,224 152,144 182,178 200,132 218,178 248,144 260,224"/>` },
            { id: 'rocket', name: 'טיל חלל', path: `<path d="M200 112 C226 144 232 192 224 226 H176 C168 192 174 144 200 112 Z M172 204 L152 232 H176 Z M228 204 L248 232 H224 Z"/>` },
            { id: 'diamond', name: 'יהלום חד', path: `<polygon points="164,132 236,132 260,172 200,244 140,172"/>` },
            { id: 'flame', name: 'להבת אש', path: `<path d="M204 112 C232 148 248 184 232 224 C220 244 180 244 168 224 C154 196 172 162 186 148 C184 172 196 176 204 112 Z"/>` },
            { id: 'star', name: 'כוכב מנצח', path: `<polygon points="200,114 220,162 272,166 232,200 244,250 200,222 156,250 168,200 128,166 180,162"/>` },
            { id: 'gamepad', name: 'שלט גיימינג', path: `<rect x="142" y="156" width="116" height="68" rx="28"/><circle cx="174" cy="190" r="9" fill="#0f172a"/><circle cx="226" cy="184" r="6" fill="#0f172a"/><circle cx="236" cy="198" r="6" fill="#0f172a"/>` },
            { id: 'chip', name: 'שבב AI', path: `<rect x="160" y="144" width="80" height="80" rx="12"/><rect x="180" y="164" width="40" height="40" rx="6" fill="#0f172a"/>` },
            { id: 'wolf', name: 'ראש זאב', path: `<polygon points="154,132 174,162 226,162 246,132 252,196 200,244 148,196"/>` },
            { id: 'target', name: 'כוונת דיוק', path: `<circle cx="200" cy="186" r="52" fill="none" stroke-width="12"/><circle cx="200" cy="186" r="18"/>` },
            { id: 'dragon', name: 'כנפי דרקון', path: `<path d="M200 186 L132 132 L146 196 L124 224 L200 208 L276 224 L254 196 L268 132 Z"/>` },
            { id: 'music', name: 'גלי סאונד', path: `<rect x="152" y="166" width="14" height="44" rx="7"/><rect x="178" y="138" width="14" height="96" rx="7"/><rect x="204" y="152" width="14" height="68" rx="7"/><rect x="230" y="170" width="14" height="36" rx="7"/>` },
            { id: 'eye', name: 'עין סייבר', path: `<path d="M134 186 Q200 132 266 186 Q200 240 134 186 Z"/><circle cx="200" cy="186" r="18" fill="#0f172a"/>` },
            { id: 'anchor', name: 'עוגן כוח', path: `<path d="M192 128 H208 V224 H192 Z M156 196 C156 236 244 236 244 196" fill="none" stroke-width="14"/>` },
            { id: 'trophy', name: 'גביע אלופים', path: `<path d="M164 128 H236 L224 196 H176 Z M188 196 H212 V226 H188 Z M168 226 H232 V240 H168 Z"/>` },
            { id: 'infinity', name: 'אינסוף', path: `<path d="M160 180 C160 156 188 156 200 180 C212 204 240 204 240 180 C240 156 212 156 200 180 C188 204 160 204 160 180 Z" fill="none" stroke-width="14"/>` },
            { id: 'phoenix', name: 'עוף החול', path: `<path d="M200 112 L144 148 L166 188 L138 220 L200 202 L262 220 L234 188 L256 148 Z"/>` },
            { id: 'planet', name: 'כוכב לכת', path: `<circle cx="200" cy="180" r="36"/><ellipse cx="200" cy="180" rx="76" ry="20" transform="rotate(-22 200 180)" fill="none" stroke-width="10"/>` },
            { id: 'swordshield', name: 'חרב קרב', path: `<polygon points="200,104 214,132 210,204 190,204 186,132"/><rect x="172" y="200" width="56" height="12" rx="4"/><rect x="194" y="212" width="12" height="32" rx="4"/>` },
            { id: 'headphones', name: 'אוזניות פרו', path: `<path d="M148 196 V176 A52 52 0 0 1 252 176 V196" fill="none" stroke-width="12"/><rect x="136" y="182" width="22" height="44" rx="8"/><rect x="242" y="182" width="22" height="44" rx="8"/>` }
        ];

        const logoState = { frame: 'hex', icon: 'bolt' };

        function initLogoLab() {
            const grid = document.getElementById('logo-icons-grid');
            grid.innerHTML = LOGO_ICONS.map(ic => `
                <button onclick="setLogoIcon('${ic.id}')" class="neal-btn bg-slate-50 hover:bg-teal-50 py-1.5 px-2 text-xs font-bold truncate">${ic.name}</button>
            `).join('');
            updateLogoRender();
        }

        function setLogoFrame(frame) {
            playPop(580, 0.05);
            logoState.frame = frame;
            document.querySelectorAll('.lframe-btn').forEach(b => {
                b.className = b.dataset.lframe === frame ? 'lframe-btn neal-btn bg-slate-900 text-white py-1.5 text-xs' : 'lframe-btn neal-btn bg-white py-1.5 text-xs';
            });
            updateLogoRender();
        }

        function setLogoIcon(icon) {
            playPop(620, 0.05);
            logoState.icon = icon;
            updateLogoRender();
        }

        function updateLogoRender() {
            const c1 = document.getElementById('logo-col-1').value;
            const c2 = document.getElementById('logo-col-2').value;
            const iconCol = document.getElementById('logo-icon-col').value;
            const text = document.getElementById('logo-text-input').value || '';
            const showRing = document.getElementById('logo-ring-check').checked;

            document.getElementById('logo-stop-1').setAttribute('stop-color', c1);
            document.getElementById('logo-stop-2').setAttribute('stop-color', c2);

            const frameLayer = document.getElementById('logo-frame-layer');
            if (logoState.frame === 'hex') {
                frameLayer.innerHTML = `<polygon points="200,24 352,112 352,288 200,376 48,288 48,112" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else if (logoState.frame === 'shield') {
                frameLayer.innerHTML = `<path d="M64 48 H336 V212 C336 294 200 368 200 368 C200 368 64 294 64 212 Z" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else if (logoState.frame === 'circle') {
                frameLayer.innerHTML = `<circle cx="200" cy="200" r="168" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else if (logoState.frame === 'diamond') {
                frameLayer.innerHTML = `<polygon points="200,24 376,200 200,376 24,200" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else if (logoState.frame === 'badge') {
                frameLayer.innerHTML = `<rect x="44" y="44" width="312" height="312" rx="68" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else if (logoState.frame === 'star') {
                frameLayer.innerHTML = `<polygon points="200,20 250,132 374,146 280,228 308,350 200,286 92,350 120,228 26,146 150,132" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else if (logoState.frame === 'square') {
                frameLayer.innerHTML = `<rect x="44" y="44" width="312" height="312" rx="22" fill="url(#logo-grad)" stroke="#0f172a" stroke-width="10"/>`;
            } else {
                frameLayer.innerHTML = `<rect x="20" y="20" width="360" height="360" rx="30" fill="#0f172a"/>`;
            }

            document.getElementById('logo-ring-layer').innerHTML = showRing
                ? `<circle cx="200" cy="184" r="96" fill="none" stroke="#ffffff" stroke-width="4" opacity="0.35"/>`
                : '';

            const iconDef = LOGO_ICONS.find(i => i.id === logoState.icon) || LOGO_ICONS[0];
            document.getElementById('logo-icon-layer').innerHTML = `<g fill="${iconCol}" stroke="${iconCol}">${iconDef.path}</g>`;

            const textLayer = document.getElementById('logo-text-layer');
            const selectedFont = document.getElementById('logo-font-select')?.value || 'Rubik, Heebo, sans-serif';
            textLayer.textContent = text;
            textLayer.setAttribute('fill', '#ffffff');
            textLayer.setAttribute('font-family', selectedFont);
        }

        function exportLogoSVGFile() {
            const svg = document.getElementById('logo-svg').outerHTML;
            const blob = new Blob([svg], { type: 'image/svg+xml;charset=utf-8' });
            const url = URL.createObjectURL(blob);
            const a = document.createElement('a');
            a.href = url;
            a.download = 'guy-fun-logo.svg';
            a.click();
            URL.revokeObjectURL(url);
            showToast('קובץ SVG הורד למחשב!');
        }

        /* ==================== ייצוא PNG כללי וגלריה ==================== */
        function exportSvgElement(svgId, filename, w, h) {
            const svgEl = document.getElementById(svgId);
            const serializer = new XMLSerializer();
            const source = serializer.serializeToString(svgEl);
            const img = new Image();
            const blob = new Blob([source], { type: 'image/svg+xml;charset=utf-8' });
            const url = URL.createObjectURL(blob);
            img.onload = () => {
                const canvas = document.createElement('canvas');
                canvas.width = w;
                canvas.height = h;
                const ctx = canvas.getContext('2d');
                ctx.drawImage(img, 0, 0, w, h);
                URL.revokeObjectURL(url);
                downloadCanvas(canvas, filename);
            };
            img.src = url;
        }

        function downloadCanvas(canvas, filename) {
            const a = document.createElement('a');
            a.download = filename;
            a.href = canvas.toDataURL('image/png');
            a.click();
            addXP(25);
            showToast('התמונה נשמרה בהצלחה!');
        }

        let savedCreations = [];
        try {
            savedCreations = JSON.parse(localStorage.getItem('guy_fun_gallery') || '[]');
        } catch (e) { savedCreations = []; }

        function updateGalleryBadge() {
            document.getElementById('gallery-count').textContent = savedCreations.length;
        }

        function saveCurrentToGallery(type) {
            playPop(720, 0.09);
            const labels = {
                phone: 'סמארטפון העתיד',
                sneaker: 'עיצוב סניקרס',
                hero: 'גיבור-על וקטורי',
                watch: 'שעון יוקרה',
                car: 'מכונית חלומות',
                room: 'חדר גיימינג',
                pixel: 'יצירת פיקסל-ארט',
                logo: 'לוגו מותג'
            };
            let previewSvg = '';
            if (['sneaker', 'hero', 'watch', 'car', 'logo'].includes(type)) {
                previewSvg = document.getElementById(`${type}-svg`).outerHTML;
            } else if (type === 'pixel') {
                previewSvg = `<img src="${document.getElementById('pixel-canvas').toDataURL()}" class="w-28 h-28 object-contain mx-auto rounded-lg border border-slate-300"/>`;
            } else {
                previewSvg = `<div class="text-xs font-black text-slate-600 py-8">${labels[type]} מותאם אישית</div>`;
            }

            savedCreations.unshift({
                id: Date.now(),
                type,
                title: `${labels[type]} #${savedCreations.length + 1}`,
                date: new Date().toLocaleTimeString('he-IL', { hour: '2-digit', minute: '2-digit' }),
                preview: previewSvg
            });
            try { localStorage.setItem('guy_fun_gallery', JSON.stringify(savedCreations.slice(0, 24))); } catch (e) {}
            updateGalleryBadge();
            addXP(30);
            showToast('היצירה נשמרה בגלריה שלך! (+30 XP)');
        }

        function openGalleryModal() {
            playPop(600, 0.06);
            const grid = document.getElementById('gallery-grid');
            if (savedCreations.length === 0) {
                grid.innerHTML = `<div class="col-span-full text-center py-12 text-slate-500 font-bold">הגלריה עדיין ריקה. עצב משהו ולחץ על "שמור לגלריה"!</div>`;
            } else {
                grid.innerHTML = savedCreations.map(item => `
                    <div class="neal-card p-3 bg-slate-50 flex flex-col justify-between">
                        <div class="h-36 bg-white rounded-xl border border-slate-200 flex items-center justify-center overflow-hidden p-2 mb-2">
                            ${item.preview}
                        </div>
                        <div class="flex items-center justify-between">
                            <div>
                                <div class="text-xs font-black">${item.title}</div>
                                <div class="text-[10px] text-slate-500 font-bold">נשמר ב-${item.date}</div>
                            </div>
                            <button onclick="deleteGalleryItem(${item.id})" class="text-xs font-bold text-rose-600 hover:underline">מחק</button>
                        </div>
                    </div>
                `).join('');
            }
            document.getElementById('gallery-modal').classList.remove('hidden');
        }

        function closeGalleryModal() {
            document.getElementById('gallery-modal').classList.add('hidden');
        }

        function deleteGalleryItem(id) {
            savedCreations = savedCreations.filter(i => i.id !== id);
            try { localStorage.setItem('guy_fun_gallery', JSON.stringify(savedCreations)); } catch (e) {}
            updateGalleryBadge();
            openGalleryModal();
        }

        /* ==================== אתחול מלא בטעינת הדף ==================== */
        window.addEventListener('DOMContentLoaded', () => {
            initPhoneLab();
            initSneakerLab();
            updateHeroRender();
            updateWatchRender();
            updateCarRender();
            initRoomLab();
            initPixelLab();
            initLogoLab();
            updateGalleryBadge();
        });
    </script>
</body>
</html>
