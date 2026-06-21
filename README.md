# Planet Crypto

Platform all-in-one komunitas crypto Indonesia — dashboard harga, signal trading, market update mingguan, modul video eksklusif, dan membership berbasis role Discord. Tema: **black + green (#00C853) + silver accent**.

## Tech Stack
- **Next.js 14** (App Router)
- **Supabase** — database + auth
- **NextAuth v4** — Discord OAuth
- **Recharts** — grafik portofolio
- **Tailwind CSS** — styling
- **Vercel** — deployment

---

## 🎨 Edit branding & membership (paling sering dipakai)

Semua hal yang sering perlu diubah ada di **satu file**: `src/config/site.ts`. Tidak perlu sentuh kode lain.

| Yang mau diubah | Caranya |
|---|---|
| **Logo** | Ganti file `public/logo.svg` dengan logo kamu (boleh ganti ke `.png`, tinggal update `logo: '/logo.png'` di `site.ts`) |
| **Nama & tagline situs** | Edit `name`, `tagline`, `description` di `site.ts` |
| **Link invite Discord** | Edit `discordInvite` di `site.ts` |
| **Warna brand** | Edit `colors.primary` (hijau) / `colors.silver` di `site.ts`, lalu samakan juga di `tailwind.config.ts` (`brand` & `silver`) jika mau ganti total |
| **Harga, fitur, role per paket membership** | Edit array `membershipPackages` di `site.ts` |
| **Link pembayaran (checkout) tiap paket** | Edit field `checkoutUrl` di setiap paket — arahkan ke halaman pembayaran/website ketiga kamu |
| **Paket perpanjangan The Celestial (diskon 30%)** | Edit object `renewalPackage` di `site.ts` |

Setelah edit `checkoutUrl`, tombol **"Pilih paket"** di halaman `/membership` otomatis mengarah ke link barumu (terbuka tab baru). Karena saat ini pembayaran masih **transfer manual + konfirmasi**, pastikan halaman checkout-mu menjelaskan nomor rekening/QRIS dan cara konfirmasi ke admin. Role Discord di-assign manual oleh admin setelah konfirmasi diterima.

---

## Cara Setup (step by step)

### 1. Clone & install
```bash
git clone https://github.com/KAMU/cryptokomunit.git
cd cryptokomunit
npm install
```

### 2. Setup Supabase
1. Buat project di [supabase.com](https://supabase.com) (gratis)
2. Masuk ke **SQL Editor** → paste isi file `supabase-schema.sql` → Run
3. Salin **Project URL** dan **anon key** dari Settings → API

### 3. Setup Discord OAuth
1. Buka [discord.com/developers/applications](https://discord.com/developers/applications)
2. New Application → beri nama "Planet Crypto"
3. Masuk ke **OAuth2** → tambahkan redirect URI:
   - `http://localhost:3000/api/auth/callback/discord` (development)
   - `https://domain-kamu.vercel.app/api/auth/callback/discord` (production)
4. Salin **Client ID** dan **Client Secret**
5. Salin **Server ID** Discord komunitas kamu (klik kanan server → Copy Server ID)

### 4. Konfigurasi environment
```bash
cp .env.local.example .env.local
```
Isi semua variabel di `.env.local`:
```env
NEXT_PUBLIC_SUPABASE_URL=https://xxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJ...
SUPABASE_SERVICE_ROLE_KEY=eyJ...
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=buat-string-random-minimal-32-karakter
DISCORD_CLIENT_ID=123456789
DISCORD_CLIENT_SECRET=abc...
DISCORD_SERVER_ID=987654321
NEXT_PUBLIC_DISCORD_INVITE=kode-invite-discord-kamu
```

### 5. Jalankan lokal
```bash
npm run dev
```
Buka [http://localhost:3000](http://localhost:3000)

---

## Deploy ke Vercel
1. Push ke GitHub
2. Buka [vercel.com](https://vercel.com) → Import project
3. Tambahkan semua environment variables (sama seperti .env.local)
4. Deploy — selesai!

---

## Cara Tambah Konten (sebagai admin)

### Set akun kamu sebagai admin
Di Supabase SQL Editor:
```sql
update users set role = 'admin' where discord_id = 'DISCORD_ID_KAMU';
```

### Tambah signal via API (gunakan Postman/curl)
```bash
curl -X POST https://domain.vercel.app/api/signals \
  -H "Content-Type: application/json" \
  -H "Cookie: next-auth.session-token=TOKEN_KAMU" \
  -d '{
    "pair": "BTC/USDT",
    "direction": "long",
    "entry_price": 67000,
    "take_profit": 70000,
    "stop_loss": 65000,
    "is_free": false,
    "notes": "Breakout resistance kuat, volume tinggi"
  }'
```

### Tambah market update
```bash
curl -X POST https://domain.vercel.app/api/market-updates \
  -H "Content-Type: application/json" \
  -H "Cookie: next-auth.session-token=TOKEN_KAMU" \
  -d '{
    "week_label": "Minggu ke-3 Juni 2026",
    "title": "Judul update",
    "body": "Isi analisis...",
    "tags": ["Bitcoin", "Macro"],
    "btc_change_pct": 4.2,
    "fear_greed": 68,
    "btc_dominance": 54.1,
    "is_free": true
  }'
```

### Tambah video
```bash
curl -X POST https://domain.vercel.app/api/videos \
  -H "Content-Type: application/json" \
  -H "Cookie: next-auth.session-token=TOKEN_KAMU" \
  -d '{
    "title": "Cara baca candlestick",
    "youtube_id": "ID_VIDEO_YOUTUBE",
    "duration_minutes": 25,
    "module_number": 1,
    "level": "pemula",
    "is_free": true
  }'
```

---

## Struktur Proyek
```
src/
├── app/
│   ├── page.tsx              # Beranda (publik)
│   ├── market/page.tsx       # Market update
│   ├── signal/page.tsx       # Signal trading
│   ├── video/page.tsx        # Modul video
│   ├── portfolio/page.tsx    # Portofolio (member)
│   ├── membership/page.tsx   # Paket membership + perpanjangan
│   ├── (auth)/login/         # Halaman login
│   └── api/
│       ├── auth/[...nextauth]/  # Discord OAuth handler
│       ├── prices/           # Harga crypto (CoinGecko)
│       ├── signals/          # CRUD signal
│       ├── videos/           # CRUD video
│       └── market-updates/   # CRUD market update
├── components/
│   ├── layout/               # Navbar, Sidebar, TickerBar
│   ├── ui/                   # LockGate, StatCard
│   ├── dashboard/            # Komponen halaman beranda
│   ├── signal/               # Halaman signal
│   ├── video/                # Halaman video
│   ├── market/               # Halaman market update
│   └── membership/           # Halaman membership
├── config/
│   └── site.ts               # ⭐ Branding, logo, harga, link checkout
├── lib/
│   ├── auth.ts               # NextAuth config + Discord OAuth
│   ├── supabase.ts           # Supabase client
│   └── utils.ts              # Helper functions
└── types/
    ├── index.ts              # TypeScript interfaces
    └── next-auth.d.ts        # Session type extension
```
