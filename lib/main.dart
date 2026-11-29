```html
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>دار الإحصاء | Statistics House</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;500;600;700;800&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Cairo', 'Inter', 'sans-serif'],
            mono: ['Inter', 'monospace'],
          },
          colors: {
            brand: {
              50: '#eef2ff',
              100: '#e0e7ff',
              500: '#4f46e5',
              600: '#4338ca',
              700: '#3730a3',
              800: '#312e81',
              900: '#1e1b4b',
            },
            accent: {
              500: '#0d9488',
              600: '#0f766e',
            }
          }
        }
      }
    };
  </script>
  <style>
    body {
      font-family: 'Cairo', 'Inter', sans-serif;
      background-color: #f8fafc;
      color: #0f172a;
    }
    .ltr-num {
      direction: ltr;
      unicode-bidi: isolate;
      font-family: 'Inter', 'Cairo', sans-serif;
    }
    .formula-box {
      direction: ltr;
      unicode-bidi: isolate;
      font-family: 'Inter', 'Cairo', sans-serif;
    }
    .tab-active {
      background-color: #4338ca;
      color: #ffffff;
      box-shadow: 0 4px 12px -2px rgba(67, 56, 202, 0.28);
    }
  </style>
</head>
<body class="min-h-screen flex flex-col selection:bg-indigo-100 selection:text-indigo-900">
  <!-- شريط التنقل العلوي -->
  <header class="sticky top-0 z-30 bg-white/95 backdrop-blur border-b border-slate-200 shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex flex-col md:flex-row md:items-center md:justify-between py-3 gap-3">
        <!-- شعار دار الإحصاء -->
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="w-11 h-11 rounded-2xl bg-gradient-to-br from-indigo-600 to-teal-600 flex items-center justify-center text-white shadow-md shrink-0">
              <svg xmlns="http://www.w3.org/2000/svg" class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round" d="M3 3v18h18M7 16v-5m5 5V8m5 8v-3" />
              </svg>
            </div>
            <div>
              <div class="flex items-center gap-2">
                <span class="text-xl font-extrabold text-slate-900 tracking-tight">دار الإحصاء</span>
                <span class="text-xs font-semibold px-2.5 py-0.5 rounded-full bg-indigo-50 text-indigo-700 border border-indigo-200 ltr-num">Statistics House</span>
              </div>
              <p class="text-xs text-slate-500">منصة تفاعلية للإحصاء، الاحتمالات، وتحليل البيانات</p>
            </div>
          </div>
        </div>

        <!-- تبويبات التنقل -->
        <nav aria-label="الأقسام الرئيسية" class="flex items-center gap-1.5 sm:gap-2 overflow-x-auto pb-1 md:pb-0">
          <button
            type="button"
            data-tab="overview"
            onclick="switchTab('overview')"
            class="nav-tab tab-active px-4 py-2 rounded-xl text-sm font-bold transition-all duration-150 whitespace-nowrap cursor-pointer">
            نظرة عامة
          </button>
          <button
            type="button"
            data-tab="calculator"
            onclick="switchTab('calculator')"
            class="nav-tab px-4 py-2 rounded-xl text-sm font-bold text-slate-600 hover:bg-slate-100 transition-all duration-150 whitespace-nowrap cursor-pointer">
            حاسبة الإحصاء الوصفي
          </button>
          <button
            type="button"
            data-tab="reference"
            onclick="switchTab('reference')"
            class="nav-tab px-4 py-2 rounded-xl text-sm font-bold text-slate-600 hover:bg-slate-100 transition-all duration-150 whitespace-nowrap cursor-pointer">
            مرجع القوانين والمفاهيم
          </button>
        </nav>
      </div>
    </div>
  </header>

  <!-- المحتوى الرئيسي -->
  <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">

    <!-- 1. قسم النظرة العامة -->
    <section id="section-overview" class="space-y-8">
      <!-- بطاقة الترحيب الرئيسية -->
      <div class="rounded-3xl bg-gradient-to-br from-slate-900 via-indigo-950 to-slate-900 text-white p-6 sm:p-10 shadow-xl relative overflow-hidden">
        <div class="relative z-10 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
          <div class="lg:col-span-7 space-y-4">
            <span class="inline-flex items-center gap-2 px-3.5 py-1 rounded-full text-xs font-bold bg-indigo-500/20 text-indigo-200 border border-indigo-400/30">
              <span>بيئة دراسية وتحليلية متكاملة</span>
            </span>
            <h1 class="text-2xl sm:text-4xl font-extrabold leading-snug">
              مرحباً بك في <span class="text-teal-300">دار الإحصاء</span> لفهم البيانات وبناء الاستدلال الدقيق
            </h1>
            <p class="text-slate-300 text-sm sm:text-base leading-relaxed max-w-2xl">
              تجمع دار الإحصاء بين الوضوح النظري والتطبيق العملي السريع؛ لتساعد الدارسين والباحثين على استيعاب مقاييس النزعة المركزية والتشتت، والتوزيعات الاحتمالية، واختبارات الفرضيات، والنمذجة الإحصائية بأسلوب عربي منظم.
            </p>
            <div class="flex flex-wrap gap-3 pt-2">
              <button
                type="button"
                onclick="switchTab('calculator')"
                class="px-5 py-3 rounded-xl bg-teal-500 hover:bg-teal-400 text-slate-950 font-extrabold text-sm transition shadow-lg shadow-teal-500/20 cursor-pointer">
                افتح حاسبة البيانات الآن
              </button>
              <button
                type="button"
                onclick="switchTab('reference')"
                class="px-5 py-3 rounded-xl bg-white/10 hover:bg-white/15 text-white font-bold text-sm border border-white/15 transition cursor-pointer">
                استعرض القوانين والمفاهيم
              </button>
            </div>
          </div>

          <!-- ملخص بصري سريع -->
          <div class="lg:col-span-5">
            <div class="rounded-2xl bg-white/10 backdrop-blur border border-white/15 p-5 space-y-4">
              <div class="flex items-center justify-between border-b border-white/10 pb-3">
                <span class="text-sm font-bold text-teal-200">مسارات التعلم الأساسية</span>
                <span class="text-xs text-slate-300 ltr-num">4 Pillars</span>
              </div>
              <div class="grid grid-cols-2 gap-3 text-right">
                <div class="rounded-xl bg-slate-900/60 p-3.5 border border-white/10">
                  <div class="text-lg font-extrabold text-indigo-300">الوصف</div>
                  <div class="text-xs text-slate-300 mt-1">تلخيص البيانات وتصوير توزيعها بوضوح</div>
                </div>
                <div class="rounded-xl bg-slate-900/60 p-3.5 border border-white/10">
                  <div class="text-lg font-extrabold text-teal-300">الاحتمال</div>
                  <div class="text-xs text-slate-300 mt-1">نمذجة عدم اليقين والمتغيرات العشوائية</div>
                </div>
                <div class="rounded-xl bg-slate-900/60 p-3.5 border border-white/10">
                  <div class="text-lg font-extrabold text-amber-300">الاستدلال</div>
                  <div class="text-xs text-slate-300 mt-1">اختبار الفرضيات وتقدير فترات الثقة</div>
                </div>
                <div class="rounded-xl bg-slate-900/60 p-3.5 border border-white/10">
                  <div class="text-lg font-extrabold text-sky-300">التطبيق</div>
                  <div class="text-xs text-slate-300 mt-1">ممارسة الحسابات والربط بالواقع</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- البطاقات الأربع الرئيسية -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- بطاقة 1: الإحصاء الوصفي -->
        <article class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm hover:shadow-md transition flex flex-col justify-between">
          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <span class="inline-flex items-center justify-center w-11 h-11 rounded-xl bg-indigo-50 text-indigo-600 font-bold">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M11 3v18m4-14v14m4-9v9M7 10v11M3 14v7" />
                </svg>
              </span>
              <span class="text-xs font-bold px-3 py-1 rounded-full bg-indigo-50 text-indigo-700">Descriptive Statistics</span>
            </div>
            <h2 class="text-xl font-extrabold text-slate-900">الإحصاء الوصفي (Descriptive Statistics)</h2>
            <p class="text-sm text-slate-600 leading-relaxed">
              يركز على تنظيم البيانات الخام وتلخيصها عبر مقاييس النزعة المركزية (المتوسط، الوسيط، المنوال) ومقاييس التشتت (التباين، الانحراف المعياري، المدى) والرسوم البيانية لفهم سلوك العينة قبل أي تعميم.
            </p>
          </div>
          <div class="pt-5 mt-5 border-t border-slate-100 flex items-center justify-between">
            <span class="text-xs text-slate-500">يشمل حاسبة فورية ومخطط أعمدة</span>
            <button type="button" onclick="switchTab('calculator')" class="text-sm font-bold text-indigo-600 hover:text-indigo-800 cursor-pointer">
              تجربة الحاسبة ←
            </button>
          </div>
        </article>

        <!-- بطاقة 2: التوزيعات الاحتمالية -->
        <article class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm hover:shadow-md transition flex flex-col justify-between">
          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <span class="inline-flex items-center justify-center w-11 h-11 rounded-xl bg-teal-50 text-teal-600 font-bold">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M3 17c3-9 6-12 9-12s6 3 9 12" />
                </svg>
              </span>
              <span class="text-xs font-bold px-3 py-1 rounded-full bg-teal-50 text-teal-700">Probability Distributions</span>
            </div>
            <h2 class="text-xl font-extrabold text-slate-900">التوزيعات الاحتمالية (Probability Distributions)</h2>
            <p class="text-sm text-slate-600 leading-relaxed">
              تصف احتمالات القيم الممكنة للمتغيرات العشوائية المنفصلة مثل التوزيع ذي الحدين وبواسون، والمتصلة مثل التوزيع الطبيعي، لتوفير إطار رياضي لحساب المخاطر والتوقعات.
            </p>
          </div>
          <div class="pt-5 mt-5 border-t border-slate-100 flex items-center justify-between">
            <span class="text-xs text-slate-500">التوقع الرياضي والتباين والمنحنى الطبيعي</span>
            <button type="button" onclick="switchTab('reference')" class="text-sm font-bold text-teal-700 hover:text-teal-900 cursor-pointer">
              عرض المفاهيم ←
            </button>
          </div>
        </article>

        <!-- بطاقة 3: اختبار الفرضيات والنمذجة البيزية -->
        <article class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm hover:shadow-md transition flex flex-col justify-between">
          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <span class="inline-flex items-center justify-center w-11 h-11 rounded-xl bg-amber-50 text-amber-600 font-bold">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
              </span>
              <span class="text-xs font-bold px-3 py-1 rounded-full bg-amber-50 text-amber-700">Hypothesis &amp; Bayesian Modeling</span>
            </div>
            <h2 class="text-xl font-extrabold text-slate-900">اختبار الفرضيات والنمذجة البيزية</h2>
            <p class="text-sm text-slate-600 leading-relaxed">
              يعتمد اختبار الفرضيات على تقييم الأدلة من العينة لاتخاذ قرارات إحصائية موضوعية عبر القيمة الاحتمالية (p-value) ومستوى الدلالة، بينما تحدث النمذجة البيزية المعتقدات المسبقة عند ورود بيانات جديدة.
            </p>
          </div>
          <div class="pt-5 mt-5 border-t border-slate-100 flex items-center justify-between">
            <span class="text-xs text-slate-500">الفرضية الصفرية، بديلة، وقاعدة بايز</span>
            <button type="button" onclick="switchTab('reference')" class="text-sm font-bold text-amber-700 hover:text-amber-900 cursor-pointer">
              قراءة المرجع ←
            </button>
          </div>
        </article>

        <!-- بطاقة 4: الدراسة والتطبيق العملي -->
        <article class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm hover:shadow-md transition flex flex-col justify-between">
          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <span class="inline-flex items-center justify-center w-11 h-11 rounded-xl bg-sky-50 text-sky-600 font-bold">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-6 h-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253" />
                </svg>
              </span>
              <span class="text-xs font-bold px-3 py-1 rounded-full bg-sky-50 text-sky-700">Study &amp; Practice</span>
            </div>
            <h2 class="text-xl font-extrabold text-slate-900">الدراسة والتطبيق العملي (Study &amp; Practice)</h2>
            <p class="text-sm text-slate-600 leading-relaxed">
              تُبنى المهارة الإحصائية بالممارسة المستمرة: إدخال مجموعات بيانات متنوعة، ومقارنة النتائج النظرية بالحسابات الفورية، وفهم أثر القيم المتطرفة وتوزيع التكرارات خطوة بخطوة.
            </p>
          </div>
          <div class="pt-5 mt-5 border-t border-slate-100 flex items-center justify-between">
            <span class="text-xs text-slate-500">أمثلة جاهزة للاختبار الفوري</span>
            <button type="button" onclick="switchTab('calculator')" class="text-sm font-bold text-sky-700 hover:text-sky-900 cursor-pointer">
              ابدأ التمرين ←
            </button>
          </div>
        </article>
      </div>
    </section>

    <!-- 2. قسم حاسبة الإحصاء الوصفي والتوزيع -->
    <section id="section-calculator" class="hidden space-y-6">
      <div class="rounded-2xl bg-white border border-slate-200 p-5 sm:p-7 shadow-sm">
        <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4 pb-5 border-b border-slate-100">
          <div>
            <h1 class="text-2xl font-extrabold text-slate-900">حاسبة الإحصاء الوصفي والمخطط البياني</h1>
            <p class="text-sm text-slate-500 mt-1">
              أدخل مجموعة أرقام مفصولة بفاصلة أو مسافة أو سطر جديد لحساب المقاييس الإحصائية فوراً وعرض مخطط التوزيع.
            </p>
          </div>

          <!-- خيار نوع التباين -->
          <div class="flex items-center gap-2 bg-slate-100 p-1 rounded-xl self-start">
            <button
              type="button"
              id="btn-sample-var"
              onclick="setVarianceType('sample')"
              class="px-3.5 py-1.5 rounded-lg text-xs font-bold bg-white text-indigo-700 shadow-sm cursor-pointer">
              عينة (n - 1)
            </button>
            <button
              type="button"
              id="btn-pop-var"
              onclick="setVarianceType('population')"
              class="px-3.5 py-1.5 rounded-lg text-xs font-bold text-slate-600 hover:text-slate-900 cursor-pointer">
              مجتمع (N)
            </button>
          </div>
        </div>

        <!-- منطقة إدخال البيانات والأمثلة -->
        <div class="mt-5 space-y-4">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <label for="dataset-input" class="text-sm font-bold text-slate-800">
              بيانات الأرقام:
            </label>
            <div class="flex flex-wrap items-center gap-2">
              <span class="text-xs text-slate-500">أمثلة جاهزة:</span>
              <button
                type="button"
                onclick="loadPreset('grades')"
                class="text-xs font-bold px-3 py-1 rounded-lg bg-indigo-50 text-indigo-700 hover:bg-indigo-100 transition cursor-pointer">
                درجات طلاب
              </button>
              <button
                type="button"
                onclick="loadPreset('bimodal')"
                class="text-xs font-bold px-3 py-1 rounded-lg bg-teal-50 text-teal-700 hover:bg-teal-100 transition cursor-pointer">
                بيانات متعددة المنوال
              </button>
              <button
                type="button"
                onclick="loadPreset('outlier')"
                class="text-xs font-bold px-3 py-1 rounded-lg bg-amber-50 text-amber-800 hover:bg-amber-100 transition cursor-pointer">
                بيانات بقيمة متطرفة
              </button>
              <button
                type="button"
                onclick="clearDataset()"
                class="text-xs font-bold px-3 py-1 rounded-lg bg-rose-50 text-rose-700 hover:bg-rose-100 transition cursor-pointer">
                مسح
              </button>
            </div>
          </div>

          <textarea
            id="dataset-input"
            rows="3"
            oninput="calculateStats()"
            placeholder="مثال: 12, 15, 18, 20, 22, 22, 25, 30"
            class="w-full rounded-2xl border border-slate-300 focus:border-indigo-500 focus:ring-4 focus:ring-indigo-500/10 p-4 text-base ltr-num text-slate-900 bg-slate-50/50 transition outline-none"></textarea>

          <!-- رسالة تنبيه أو خطأ -->
          <div id="calc-feedback" class="hidden rounded-xl px-4 py-3 text-sm font-semibold"></div>
        </div>
      </div>

      <!-- بطاقات النتائج الإحصائية التسع -->
      <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-4">
        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-slate-500">العدد (Count)</div>
          <div id="stat-count" class="text-2xl font-extrabold text-slate-900 mt-1 ltr-num">—</div>
          <div class="text-[11px] text-slate-400 mt-1">عدد القيم الصالحة</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-indigo-600">المتوسط الحسابي (Mean)</div>
          <div id="stat-mean" class="text-2xl font-extrabold text-indigo-700 mt-1 ltr-num">—</div>
          <div class="text-[11px] text-slate-400 mt-1">مجموع القيم ÷ العدد</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-teal-700">الوسيط (Median)</div>
          <div id="stat-median" class="text-2xl font-extrabold text-teal-800 mt-1 ltr-num">—</div>
          <div class="text-[11px] text-slate-400 mt-1">القيمة الوسطى المرتبة</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-amber-700">المنوال (Mode)</div>
          <div id="stat-mode" class="text-lg font-extrabold text-amber-800 mt-1.5 ltr-num break-words">—</div>
          <div class="text-[11px] text-slate-400 mt-1">الأكثر تكراراً</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-slate-500">المدى (Range)</div>
          <div id="stat-range" class="text-2xl font-extrabold text-slate-900 mt-1 ltr-num">—</div>
          <div class="text-[11px] text-slate-400 mt-1">الأكبر − الأصغر</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-slate-500">الأدنى (Min)</div>
          <div id="stat-min" class="text-2xl font-extrabold text-slate-900 mt-1 ltr-num">—</div>
          <div class="text-[11px] text-slate-400 mt-1">أصغر قيمة</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm">
          <div class="text-xs font-bold text-slate-500">الأقصى (Max)</div>
          <div id="stat-max" class="text-2xl font-extrabold text-slate-900 mt-1 ltr-num">—</div>
          <div class="text-[11px] text-slate-400 mt-1">أكبر قيمة</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm sm:col-span-1">
          <div class="text-xs font-bold text-indigo-600" id="label-variance">التباين (Variance)</div>
          <div id="stat-variance" class="text-2xl font-extrabold text-slate-900 mt-1 ltr-num">—</div>
          <div id="sub-variance" class="text-[11px] text-slate-400 mt-1">تشتت المربعات</div>
        </div>

        <div class="rounded-2xl bg-white border border-slate-200 p-4 shadow-sm col-span-2 sm:col-span-2 lg:col-span-2">
          <div class="text-xs font-bold text-teal-700" id="label-stddev">الانحراف المعياري (Std. Deviation)</div>
          <div id="stat-stddev" class="text-2xl font-extrabold text-teal-800 mt-1 ltr-num">—</div>
          <div id="sub-stddev" class="text-[11px] text-slate-400 mt-1">الجذر التربيعي للتباين بنفس وحدة البيانات</div>
        </div>
      </div>

      <!-- المخطط البياني التفاعلي SVG والبيانات المرتبة -->
      <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
        <div class="lg:col-span-8 rounded-2xl bg-white border border-slate-200 p-5 sm:p-6 shadow-sm">
          <div class="flex flex-wrap items-center justify-between gap-2 mb-4">
            <div>
              <h2 class="text-lg font-extrabold text-slate-900">مخطط توزيع القيم والتكرار</h2>
              <p class="text-xs text-slate-500">تمثيل بصري لكل قيمة فريدة وتكرارها مع خط مرجعي للمتوسط الحسابي</p>
            </div>
            <div class="flex items-center gap-4 text-xs font-semibold">
              <span class="inline-flex items-center gap-1.5 text-indigo-700">
                <span class="w-3 h-3 rounded-sm bg-indigo-500 inline-block"></span>
                التكرار
              </span>
              <span class="inline-flex items-center gap-1.5 text-teal-700">
                <span class="w-3 h-0.5 bg-teal-600 inline-block"></span>
                المتوسط
              </span>
            </div>
          </div>

          <div id="chart-container" class="w-full min-h-[260px] flex items-center justify-center rounded-xl bg-slate-50 border border-slate-100 p-3">
            <!-- يُرسم المخطط هنا عبر SVG -->
          </div>
        </div>

        <div class="lg:col-span-4 rounded-2xl bg-white border border-slate-200 p-5 sm:p-6 shadow-sm flex flex-col justify-between">
          <div>
            <h2 class="text-lg font-extrabold text-slate-900">البيانات المرتبة تصاعدياً</h2>
            <p class="text-xs text-slate-500 mt-1">يساعد الترتيب على تحديد الوسيط والمدى والقيم المتطرفة</p>
            <div id="sorted-values-box" class="mt-4 flex flex-wrap gap-2 max-h-52 overflow-y-auto p-3 rounded-xl bg-slate-50 border border-slate-100">
              <span class="text-xs text-slate-400">لا توجد بيانات بعد</span>
            </div>
          </div>

          <div class="mt-5 pt-4 border-t border-slate-100 text-xs text-slate-600 leading-relaxed" id="data-summary-note">
            أدخل أرقاماً لمشاهدة ملخص تحليلي سريع لموقع المتوسط والوسيط.
          </div>
        </div>
      </div>
    </section>

    <!-- 3. قسم مرجع القوانين والمفاهيم الإحصائية -->
    <section id="section-reference" class="hidden space-y-6">
      <div class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm">
        <h1 class="text-2xl font-extrabold text-slate-900">مرجع المفاهيم والقوانين الإحصائية السريع</h1>
        <p class="text-sm text-slate-500 mt-1">
          ملخص عملي لأهم القوانين والمصطلحات الإحصائية والاحتمالية بصياغة عربية واضحة مع الرموز الرياضية القياسية.
        </p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- المتوسط والتشتت -->
        <div class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="text-lg font-extrabold text-indigo-800">مقاييس النزعة المركزية والتشتت</h2>
            <span class="text-xs font-bold px-2.5 py-1 rounded-full bg-indigo-50 text-indigo-700">أساسيات</span>
          </div>

          <div class="space-y-3 text-sm">
            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">المتوسط الحسابي للعينة (Sample Mean)</div>
              <div class="formula-box text-sm font-semibold text-indigo-700 bg-white px-3 py-2 rounded-lg border border-slate-200">
                x̄ = (1 / n) × Σ xᵢ
              </div>
              <p class="text-xs text-slate-600">مجموع قيم العينة مقسوماً على عددها <span class="ltr-num">n</span>؛ يتأثر بالقيم المتطرفة.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">تباين العينة والانحراف المعياري</div>
              <div class="formula-box text-sm font-semibold text-indigo-700 bg-white px-3 py-2 rounded-lg border border-slate-200">
                s² = [ Σ (xᵢ − x̄)² ] / (n − 1) , &nbsp; s = √s²
              </div>
              <p class="text-xs text-slate-600">يقيس مدى انتشار القيم حول المتوسط بنفس وحدة القياس للانحراف المعياري <span class="ltr-num">s</span>.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">الدرجة المعيارية (Z-Score)</div>
              <div class="formula-box text-sm font-semibold text-indigo-700 bg-white px-3 py-2 rounded-lg border border-slate-200">
                z = (x − μ) / σ
              </div>
              <p class="text-xs text-slate-600">توضح عدد الانحرافات المعيارية التي تبعد بها القيمة <span class="ltr-num">x</span> عن متوسط المجتمع <span class="ltr-num">μ</span>.</p>
            </div>
          </div>
        </div>

        <!-- الاحتمالات والتوزيعات -->
        <div class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="text-lg font-extrabold text-teal-800">الاحتمالات والتوزيعات</h2>
            <span class="text-xs font-bold px-2.5 py-1 rounded-full bg-teal-50 text-teal-700">احتمالات</span>
          </div>

          <div class="space-y-3 text-sm">
            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">الاحتمال الشرطي وقاعدة الضرب</div>
              <div class="formula-box text-sm font-semibold text-teal-800 bg-white px-3 py-2 rounded-lg border border-slate-200">
                P(A | B) = P(A ∩ B) / P(B) , &nbsp; P(B) &gt; 0
              </div>
              <p class="text-xs text-slate-600">احتمال وقوع الحدث <span class="ltr-num">A</span> علماً بأن الحدث <span class="ltr-num">B</span> قد وقع بالفعل.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">التوقع الرياضي للمتغير العشوائي المنفصل</div>
              <div class="formula-box text-sm font-semibold text-teal-800 bg-white px-3 py-2 rounded-lg border border-slate-200">
                E(X) = μ = Σ [ x · P(X = x) ]
              </div>
              <p class="text-xs text-slate-600">القيمة المتوسطة طويلة الأجل للمتغير العشوائي <span class="ltr-num">X</span> مرجحة باحتمالاتها.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">التوزيع ذو الحدين (Binomial Distribution)</div>
              <div class="formula-box text-sm font-semibold text-teal-800 bg-white px-3 py-2 rounded-lg border border-slate-200">
                P(X = k) = C(n, k) · pᵏ · (1 − p)ⁿ⁻ᵏ
              </div>
              <p class="text-xs text-slate-600">ينمذج عدد النجاحات <span class="ltr-num">k</span> في <span class="ltr-num">n</span> محاولة مستقلة باحتمال نجاح ثابت <span class="ltr-num">p</span>.</p>
            </div>
          </div>
        </div>

        <!-- اختبار الفرضيات -->
        <div class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="text-lg font-extrabold text-amber-800">اختبار الفرضيات والاستدلال</h2>
            <span class="text-xs font-bold px-2.5 py-1 rounded-full bg-amber-50 text-amber-700">استدلال</span>
          </div>

          <div class="space-y-3 text-sm">
            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">الفرضية الصفرية والفرضية البديلة</div>
              <div class="formula-box text-sm font-semibold text-amber-900 bg-white px-3 py-2 rounded-lg border border-slate-200">
                H₀: μ = μ₀ &nbsp; vs. &nbsp; H₁: μ ≠ μ₀
              </div>
              <p class="text-xs text-slate-600">نفترض صحة <span class="ltr-num">H₀</span> مبدئياً ونختبر مدى تعارض العينة معها عند مستوى معنوية <span class="ltr-num">α</span>.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">إحصاء اختبار المتوسط (مع انحراف معلوم)</div>
              <div class="formula-box text-sm font-semibold text-amber-900 bg-white px-3 py-2 rounded-lg border border-slate-200">
                Z_calc = (x̄ − μ₀) / (σ / √n)
              </div>
              <p class="text-xs text-slate-600">يقارن الفرق بين متوسط العينة والقيمة المفترضة بالخطأ المعياري للمتوسط.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">القيمة الاحتمالية (p-value) والخطأ من النوع الأول (α)</div>
              <div class="formula-box text-sm font-semibold text-amber-900 bg-white px-3 py-2 rounded-lg border border-slate-200">
                Reject H₀ if p-value ≤ α
              </div>
              <p class="text-xs text-slate-600">رفض <span class="ltr-num">H₀</span> وهي صحيحة يمثل خطأ النوع الأول (<span class="ltr-num">Type I Error</span>) باحتمال <span class="ltr-num">α</span>.</p>
            </div>
          </div>
        </div>

        <!-- النمذجة البيزية والارتباط والانحدار -->
        <div class="rounded-2xl bg-white border border-slate-200 p-6 shadow-sm space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="text-lg font-extrabold text-sky-800">النمذجة البيزية والانحدار الخطي</h2>
            <span class="text-xs font-bold px-2.5 py-1 rounded-full bg-sky-50 text-sky-700">نمذجة</span>
          </div>

          <div class="space-y-3 text-sm">
            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">قاعدة بايز (Bayes' Theorem)</div>
              <div class="formula-box text-sm font-semibold text-sky-900 bg-white px-3 py-2 rounded-lg border border-slate-200">
                P(θ | D) = [ P(D | θ) · P(θ) ] / P(D)
              </div>
              <p class="text-xs text-slate-600">تحديث التوزيع القبلي <span class="ltr-num">P(θ)</span> بالرجحان <span class="ltr-num">P(D|θ)</span> للحصول على التوزيع البعدي <span class="ltr-num">P(θ|D)</span>.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">معادلة الانحدار الخطي البسيط</div>
              <div class="formula-box text-sm font-semibold text-sky-900 bg-white px-3 py-2 rounded-lg border border-slate-200">
                ŷ = b₀ + b₁·x
              </div>
              <p class="text-xs text-slate-600">تقدير قيمة متغير تابع متوقع <span class="ltr-num">ŷ</span> بدلالة متغير مستقل <span class="ltr-num">x</span> وميل <span class="ltr-num">b₁</span>.</p>
            </div>

            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1.5">
              <div class="font-bold text-slate-900">معامل ارتباط بيرسون (Pearson's r)</div>
              <div class="formula-box text-sm font-semibold text-sky-900 bg-white px-3 py-2 rounded-lg border border-slate-200">
                −1 ≤ r ≤ +1
              </div>
              <p class="text-xs text-slate-600">يقيس قوة واتجاه العلاقة الخطية بين متغيرين كميين؛ القرب من <span class="ltr-num">±1</span> يدل على ارتباط خطي قوي.</p>
            </div>
          </div>
        </div>
      </div>
    </section>

  </main>

  <!-- تذييل الصفحة -->
  <footer class="bg-white border-t border-slate-200 mt-12">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-5 flex flex-col sm:flex-row items-center justify-between gap-3 text-xs text-slate-500">
      <div>دار الإحصاء (Statistics House) — أدوات تعليمية ومرجعية للإحصاء وتحليل البيانات</div>
      <div class="ltr-num">Mean • Median • Mode • Variance • Std. Dev</div>
    </div>
  </footer>

  <script>
    // حالة التطبيق
    let varianceMode = 'sample'; // 'sample' أو 'population'

    const presets = {
      grades: '78, 85, 90, 85, 72, 88, 95, 85, 80, 76',
      bimodal: '10, 10, 12, 14, 25, 25, 27, 29, 10, 25',
      outlier: '14, 15, 16, 15, 17, 16, 14, 15, 18, 95'
    };

    // التنقل بين التبويبات
    function switchTab(tabName) {
      const sections = {
        overview: document.getElementById('section-overview'),
        calculator: document.getElementById('section-calculator'),
        reference: document.getElementById('section-reference')
      };

      Object.keys(sections).forEach((key) => {
        if (key === tabName) {
          sections[key].classList.remove('hidden');
        } else {
          sections[key].classList.add('hidden');
        }
      });

      document.querySelectorAll('.nav-tab').forEach((btn) => {
        if (btn.dataset.tab === tabName) {
          btn.classList.add('tab-active');
          btn.classList.remove('text-slate-600', 'hover:bg-slate-100');
        } else {
          btn.classList.remove('tab-active');
          btn.classList.add('text-slate-600', 'hover:bg-slate-100');
        }
      });

      window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    // تحديد نوع التباين (عينة أو مجتمع)
    function setVarianceType(mode) {
      varianceMode = mode;
      const sampleBtn = document.getElementById('btn-sample-var');
      const popBtn = document.getElementById('btn-pop-var');

      if (mode === 'sample') {
        sampleBtn.className = 'px-3.5 py-1.5 rounded-lg text-xs font-bold bg-white text-indigo-700 shadow-sm cursor-pointer';
        popBtn.className = 'px-3.5 py-1.5 rounded-lg text-xs font-bold text-slate-600 hover:text-slate-900 cursor-pointer';
        document.getElementById('label-variance').textContent = 'تباين العينة (Sample Variance)';
        document.getElementById('sub-variance').textContent = 'المقسوم على (n - 1)';
        document.getElementById('label-stddev').textContent = 'الانحراف المعياري للعينة (s)';
        document.getElementById('sub-stddev').textContent = 'الجذر التربيعي لتباين العينة';
      } else {
        popBtn.className = 'px-3.5 py-1.5 rounded-lg text-xs font-bold bg-white text-indigo-700 shadow-sm cursor-pointer';
        sampleBtn.className = 'px-3.5 py-1.5 rounded-lg text-xs font-bold text-slate-600 hover:text-slate-900 cursor-pointer';
        document.getElementById('label-variance').textContent = 'تباين المجتمع (Population Variance)';
        document.getElementById('sub-variance').textContent = 'المقسوم على N';
        document.getElementById('label-stddev').textContent = 'الانحراف المعياري للمجتمع (σ)';
        document.getElementById('sub-stddev').textContent = 'الجذر التربيعي لتباين المجتمع';
      }

      calculateStats();
    }

    // تحميل مثال جاهز
    function loadPreset(key) {
      const input = document.getElementById('dataset-input');
      input.value = presets[key] || '';
      calculateStats();
    }

    // مسح المدخلات
    function clearDataset() {
      document.getElementById('dataset-input').value = '';
      calculateStats();
    }

    // تنسيق الأرقام العشرية
    function formatNum(num) {
      if (!Number.isFinite(num)) return '—';
      const rounded = Math.round(num * 10000) / 10000;
      return Number.isInteger(rounded) ? String(rounded) : String(rounded);
    }

    // إظهار رسالة تنبيه
    function showFeedback(message, type = 'info') {
      const box = document.getElementById('calc-feedback');
      if (!message) {
        box.className = 'hidden rounded-xl px-4 py-3 text-sm font-semibold';
        box.textContent = '';
        return;
      }
      const styles = {
        info: 'bg-indigo-50 text-indigo-800 border border-indigo-200',
        warn: 'bg-amber-50 text-amber-900 border border-amber-200',
        error: 'bg-rose-50 text-rose-800 border border-rose-200'
      };
      box.className = `rounded-xl px-4 py-3 text-sm font-semibold ${styles[type] || styles.info}`;
      box.textContent = message;
    }

    // إعادة تعيين بطاقات النتائج
    function resetStatsUI() {
      ['stat-count', 'stat-mean', 'stat-median', 'stat-mode', 'stat-range', 'stat-min', 'stat-max', 'stat-variance', 'stat-stddev']
        .forEach((id) => {
          document.getElementById(id).textContent = '—';
        });
      document.getElementById('sorted-values-box').innerHTML = '<span class="text-xs text-slate-400">لا توجد بيانات بعد</span>';
      document.getElementById('data-summary-note').textContent = 'أدخل أرقاماً لمشاهدة ملخص تحليلي سريع لموقع المتوسط والوسيط.';
      document.getElementById('chart-container').innerHTML = '<span class="text-sm text-slate-400">سيظهر مخطط التوزيع هنا بمجرد إدخال أرقام صالحة</span>';
    }

    // حساب الإحصاءات الوصفية ورسم المخطط
    function calculateStats() {
      const raw = document.getElementById('dataset-input').value.trim();
      if (!raw) {
        showFeedback('يرجى إدخال أرقام مفصولة بفاصلة أو مسافة للبدء بالحساب.', 'info');
        resetStatsUI();
        return;
      }

      // تقسيم النص على الفواصل العربية أو الإنجليزية أو المسافات أو الأسطر
      const tokens = raw.split(/[\s,،;]+/).filter(Boolean);
      const validNumbers = [];
      const invalidTokens = [];

      tokens.forEach((tok) => {
        const normalized = tok.replace(/[٠-٩]/g, (d) => '0123456789'['٠١٢٣٤٥٦٧٨٩'.indexOf(d)]);
        const val = Number(normalized);
        if (Number.isFinite(val)) {
          validNumbers.push(val);
        } else {
          invalidTokens.push(tok);
        }
      });

      if (validNumbers.length === 0) {
        showFeedback('لم يتم العثور على أرقام صالحة. تأكد من كتابة أرقام صحيحة أو عشرية.', 'error');
        resetStatsUI();
        return;
      }

      if (invalidTokens.length > 0) {
        showFeedback(`تم تجاهل مدخلات غير رقمية: ${invalidTokens.join(' ، ')} وتم حساب النتائج على ${validNumbers.length} قيمة صالحة.`, 'warn');
      } else {
        showFeedback('', 'info');
      }

      const n = validNumbers.length;
      const sorted = [...validNumbers].sort((a, b) => a - b);
      const sum = validNumbers.reduce((acc, v) => acc + v, 0);
      const mean = sum / n;

      // الوسيط
      const mid = Math.floor(n / 2);
      const median = n % 2 === 0 ? (sorted[mid - 1] + sorted[mid]) / 2 : sorted[mid];

      // التكرارات والمنوال
      const freqMap = new Map();
      validNumbers.forEach((v) => {
        freqMap.set(v, (freqMap.get(v) || 0) + 1);
      });

      let maxFreq = 0;
      freqMap.forEach((count) => {
        if (count > maxFreq) maxFreq = count;
      });

      let modeText = 'لا يوجد منوال';
      if (maxFreq > 1) {
        const modes = [];
        freqMap.forEach((count, val) => {
          if (count === maxFreq) modes.push(formatNum(val));
        });
        modeText = `${modes.join(', ')} (تكرار ${maxFreq})`;
      }

      // الأدنى والأقصى والمدى
      const min = sorted[0];
      const max = sorted[n - 1];
      const range = max - min;

      // التباين والانحراف المعياري
      const sqDiffSum = validNumbers.reduce((acc, v) => acc + Math.pow(v - mean, 2), 0);
      let variance = null;
      let stdDev = null;

      if (varianceMode === 'sample') {
        if (n > 1) {
          variance = sqDiffSum / (n - 1);
          stdDev = Math.sqrt(variance);
        }
      } else {
        variance = sqDiffSum / n;
        stdDev = Math.sqrt(variance);
      }

      // تحديث الواجهة
      document.getElementById('stat-count').textContent = String(n);
      document.getElementById('stat-mean').textContent = formatNum(mean);
      document.getElementById('stat-median').textContent = formatNum(median);
      document.getElementById('stat-mode').textContent = modeText;
      document.getElementById('stat-min').textContent = formatNum(min);
      document.getElementById('stat-max').textContent = formatNum(max);
      document.getElementById('stat-range').textContent = formatNum(range);
      document.getElementById('stat-variance').textContent = variance !== null ? formatNum(variance) : 'غير متاح (n < 2)';
      document.getElementById('stat-stddev').textContent = stdDev !== null ? formatNum(stdDev) : 'غير متاح (n < 2)';

      // عرض البيانات المرتبة
      const sortedBox = document.getElementById('sorted-values-box');
      sortedBox.innerHTML = sorted
        .map((v) => `<span class="px-2.5 py-1 rounded-lg bg-white border border-slate-200 text-xs font-bold text-slate-700 ltr-num">${formatNum(v)}</span>`)
        .join('');

      // ملاحظة تحليلية مختصرة
      const diffMeanMed = mean - median;
      let skewHint = 'المتوسط والوسيط متقاربان، ما يشير إلى توازن نسبي في موقع البيانات.';
      if (Math.abs(diffMeanMed) > 0.0001 && stdDev && stdDev > 0) {
        if (diffMeanMed > 0) {
          skewHint = 'المتوسط أكبر من الوسيط، وغالباً ما يرتبط ذلك بوجود قيم مرتفعة أو التواء إيجابي نحو اليمين.';
        } else {
          skewHint = 'المتوسط أصغر من الوسيط، وغالباً ما يرتبط ذلك بوجود قيم منخفضة أو التواء سلبي نحو اليسار.';
        }
      }
      document.getElementById('data-summary-note').textContent = skewHint;

      // رسم المخطط البياني SVG
      renderFrequencyChart(freqMap, mean);
    }

    // رسم مخطط الأعمدة للتكرارات باستخدام SVG
    function renderFrequencyChart(freqMap, mean) {
      const container = document.getElementById('chart-container');
      const entries = Array.from(freqMap.entries()).sort((a, b) => a[0] - b[0]);

      if (entries.length === 0) {
        container.innerHTML = '';
        return;
      }

      const svgWidth = 640;
      const svgHeight = 250;
      const padLeft = 44;
      const padRight = 24;
      const padTop = 28;
      const padBottom = 42;
      const plotW = svgWidth - padLeft - padRight;
      const plotH = svgHeight - padTop - padBottom;

      const maxCount = Math.max(...entries.map(([, c]) => c), 1);
      const stepX = plotW / entries.length;
      const barW = Math.min(44, Math.max(14, stepX * 0.58));

      // تحديد موقع خط المتوسط تقريبياً على المحور الأفقي إذا كان ضمن المدى
      const minVal = entries[0][0];
      const maxVal = entries[entries.length - 1][0];
      let meanLineMarkup = '';
      if (entries.length > 1 && maxVal > minVal && mean >= minVal && mean <= maxVal) {
        const ratio = (mean - minVal) / (maxVal - minVal);
        const xMean = padLeft + ratio * plotW;
        meanLineMarkup = `
          <line x1="${xMean.toFixed(1)}" y1="${padTop - 8}" x2="${xMean.toFixed(1)}" y2="${padTop + plotH}" stroke="#0d9488" stroke-width="2" stroke-dasharray="5,4" />
          <text x="${xMean.toFixed(1)}" y="${padTop - 12}" text-anchor="middle" fill="#0f766e" font-size="11" font-weight="bold">Mean: ${formatNum(mean)}</text>
        `;
      }

      // خطوط الشبكة الأفقية
      let gridLines = '';
      for (let i = 0; i <= maxCount; i++) {
        const y = padTop + plotH - (i / maxCount) * plotH;
        gridLines += `
          <line x1="${padLeft}" y1="${y.toFixed(1)}" x2="${svgWidth - padRight}" y2="${y.toFixed(1)}" stroke="#e2e8f0" stroke-width="1" />
          <text x="${padLeft - 8}" y="${(y + 4).toFixed(1)}" text-anchor="end" fill="#64748b" font-size="11">${i}</text>
        `;
      }

      // الأعمدة
      const barsMarkup = entries.map(([val, count], idx) => {
        const centerX = padLeft + idx * stepX + stepX / 2;
        const barH = (count / maxCount) * plotH;
        const y = padTop + plotH - barH;
        const x = centerX - barW / 2;
        const labelVal = formatNum(val);
        const shortLabel = labelVal.length > 7 ? `${labelVal.slice(0, 6)}…` : labelVal;

        return `
          <g>
            <rect x="${x.toFixed(1)}" y="${y.toFixed(1)}" width="${barW.toFixed(1)}" height="${Math.max(barH, 2).toFixed(1)}" rx="6" fill="#4f46e5" />
            <text x="${centerX.toFixed(1)}" y="${(y - 6).toFixed(1)}" text-anchor="middle" fill="#1e293b" font-size="11" font-weight="bold">${count}</text>
            <text x="${centerX.toFixed(1)}" y="${(padTop + plotH + 16).toFixed(1)}" text-anchor="middle" fill="#334155" font-size="11">${shortLabel}</text>
          </g>
        `;
      }).join('');

      container.innerHTML = `
        <svg viewBox="0 0 ${svgWidth} ${svgHeight}" class="w-full h-auto max-h-[290px]" role="img" aria-label="مخطط تكرار القيم">
          ${gridLines}
          <line x1="${padLeft}" y1="${padTop + plotH}" x2="${svgWidth - padRight}" y2="${padTop + plotH}" stroke="#94a3b8" stroke-width="1.5" />
          ${barsMarkup}
          ${meanLineMarkup}
          <text x="${svgWidth / 2}" y="${svgHeight - 4}" text-anchor="middle" fill="#64748b" font-size="11">قيمة البيانات (Data Value)</text>
        </svg>
      `;
    }

    // تحميل بيانات افتراضية عند بدء التشغيل
    window.addEventListener('DOMContentLoaded', () => {
      loadPreset('grades');
    });
  </script>
</body>
</html>
```
