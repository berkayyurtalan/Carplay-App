# Dashboard Studio — SwiftUI & WidgetKit Araç Ekranı Yardımcısı

**Dashboard Studio**, iPhone ve uyumlu CarPlay/araç ekranı deneyimi için tema, vurgu rengi ve sürüş odaklı `WidgetKit` bileşenlerini tek bir yerden özelleştirmenizi sağlayan sıfırdan yazılmış bir SwiftUI projesidir.

> **Platform Notu:** Standart (jailbreak'siz) iOS uygulamaları Apple'ın güvenlik kuralları gereği CarPlay'in sistem ana ekranını veya dock'unu değiştiremez. Bu proje, resmi **SwiftUI + WidgetKit + App Group** mimarisini kullanarak özelleştirilebilir widget'lar, canlı tema önizlemesi ve araç bilgi kartları sunar.

## Proje Yapısı

```text
DashboardStudio/
├── Shared/
│   ├── DashboardModels.swift              # Modeller: tema, vurgu rengi, widget türleri, araç verisi
│   └── DashboardStore.swift               # App Group UserDefaults senkronizasyonu + WidgetCenter
├── DashboardStudioApp/
│   ├── DashboardStudioApp.swift           # @main giriş noktası
│   ├── ContentView.swift                  # 4 sekmeli ana navigasyon (Keşfet, Düzenleyici, Aracım, Ayarlar)
│   ├── Components/
│   │   └── DashboardCardComponents.swift  # Yeniden kullanılabilir glassmorphism kart bileşenleri
│   └── Views/
│       ├── ExploreView.swift              # Tema seçici, vurgu renkleri ve canlı widget galerisi
│       ├── EditorView.swift               # Geniş ekran dashboard önizlemesi & widget sıralayıcı
│       ├── MyCarView.swift                # Araç durumu, lastik basıncı ve menzil/şarj düzenleyici
│       └── SettingsView.swift             # Birim seçimi (°C/°F, km/h-mph), App Group & sıfırlama
└── DashboardWidgets/
    ├── DashboardWidgetBundle.swift        # @main WidgetBundle (4 widget)
    ├── DashboardTimelineProvider.swift    # TimelineProvider (App Group okuyucu)
    └── DashboardWidgetViews.swift         # Hava/Saat, Hız/Yol, Medya ve Araç Durumu widget'ları
```

## Xcode Kurulum Adımları (5 Dakika)

1. Xcode'da **File → New → Project → iOS → App** seçin.
   - Product Name: `DashboardStudio`
   - Interface: `SwiftUI`
   - Language: `Swift`
   - Minimum Deployment: **iOS 17.0**
2. **File → New → Target → Widget Extension** ekleyerek Widget hedefini oluşturun.
   - Product Name: `DashboardWidgets`
   - *Include Configuration App Intent* işaretini kaldırın.
3. Her iki hedef için (**DashboardStudio** ve **DashboardWidgets**) **Signing & Capabilities → + Capability → App Groups** ekleyin ve aynı grubu tanımlayın:
   ```text
   group.com.yourcompany.dashboardstudio
   ```
   *(Kendi Bundle ID'nize göre değiştirdiyseniz `Shared/DashboardStore.swift` içindeki `appGroupID` sabitini güncelleyin.)*
4. Bu klasördeki dosyaları Xcode projesine sürükleyin:
   - `Shared/` dosyalarını **Target Membership** kısmında hem **DashboardStudio** hem de **DashboardWidgets** hedeflerine işaretleyin.
   - `DashboardStudioApp/` dosyalarını sadece **DashboardStudio** hedefine ekleyin.
   - `DashboardWidgets/` dosyalarını sadece **DashboardWidgets** hedefine ekleyin. (Xcode'un otomatik oluşturduğu varsayılan widget dosyasını silebilirsiniz.)
5. **Cmd + R** ile iPhone simülatöründe çalıştırın. Ana ekrana veya CarPlay widget alanına uzun basıp **Dashboard Studio** widget'larını ekleyin.

## Öne Çıkan Özellikler

- **4 Hazır Tema:** Carbon Dark, Midnight Nebula, Synthwave Grid, Matte Obsidian
- **4 Vurgu Rengi:** Electric Blue, Emerald, Amber, Violet
- **Canlı Senkronizasyon:** Uygulamada yaptığınız tema, renk ve araç verisi değişiklikleri `WidgetCenter.shared.reloadAllTimelines()` ile widget'lara anında yansır.
- **Birim Desteği:** Metrik (`km/h`, `km`, `°C`, `bar`) ve Emperyal (`mph`, `mi`, `°F`, `PSI`) dönüşümleri.
