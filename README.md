# মনে করো (Active recall)

```bash
npm i -g wrangler
wrangler login
wrangler d1 create recall          # পাওয়া database_id টা wrangler.jsonc-এ বসাও
wrangler d1 execute recall --remote --file=schema.sql
wrangler d1 execute recall --remote --file=migrations/0001_question_workflows.sql # নতুন workflow সেটআপে একবার
wrangler d1 execute recall --remote --file=migrations/0002_question_stream_preview.sql # পুরোনো workflow ডেটাবেসে একবার
wrangler d1 execute recall --remote --file=migrations/0003_question_list_and_grades.sql # প্রশ্ন তালিকা চালু করতে একবার
wrangler d1 execute recall --remote --file=migrations/0004_canonical_chapter_titles.sql # পুরোনো C/P/M অধ্যায়ের নাম সঠিক করতে একবার
wrangler deploy
wrangler secret put APP_KEY        # ইংরেজি অক্ষর/সংখ্যার লম্বা পাসকোড
```

অন্য মডেল পরীক্ষা করতে wrangler.jsonc-এর MODEL বদলাও। Cloudflare JSON Mode সমর্থিত মডেলগুলোতে এটি ব্যবহার হয়; অন্য মডেলগুলোর ক্ষেত্রে অ্যাপ prompt থেকে JSON চায়।

হোম স্ক্রিনে প্রতিটি অধ্যায়ের ডেকের পাশে “নোট পড়ো” দিয়ে আপলোড করা নোট আবার পড়া যায়। Markdown-এর শিরোনাম, তালিকা ও কোড ব্লকের সঙ্গে MathLive-এ `$...$`, `$$...$$`, `\(...\)`, `\[...\]` এবং escaped `\\(...\\)`, `\\[...\\]` LaTeX সমীকরণ দেখানো হয়।

প্রশ্ন তৈরি এবং “আরও প্রশ্ন” Cloudflare Workflow-এ ব্যাকগ্রাউন্ডে চলে; পেজে ধাপসহ অগ্রগতি ও তৈরি হওয়া প্রশ্নের লাইভ তালিকা দেখা যায়। প্রশ্ন না বানিয়েও “নিজে অধ্যায় তৈরি” থেকে বিষয় ও পত্র বাছাই করে অফিসিয়াল অধ্যায়ের তালিকা খোলা যায়। আগের C/P/M অধ্যায়-কোড সঠিক full title-এ নাম বদলাতে 0004 migration চালাও। প্রশ্নের পেজ থেকে নিজের প্রশ্ন যোগ করা যায় বা কপি করা AI prompt দিয়ে JSON প্রশ্ন import করা যায়। নতুন ডেটাবেসে schema-র পর 0001–0004 migration চালাও।
