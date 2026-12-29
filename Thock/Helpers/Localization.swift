import Foundation

// MARK: - Language Enum

enum AppLanguage: String, CaseIterable {
    case english = "en"
    case spanish = "es"
    case french = "fr"
    case chinese = "zh"
    case japanese = "ja"
    case german = "de"
    case vietnamese = "vi"
    case italian = "it"
    case portuguese = "pt"
    case russian = "ru"
    
    var displayName: String {
        switch self {
        case .english: return "English"
        case .spanish: return "Español"
        case .french: return "Français"
        case .chinese: return "中文"
        case .japanese: return "日本語"
        case .german: return "Deutsch"
        case .vietnamese: return "Tiếng Việt"
        case .italian: return "Italiano"
        case .portuguese: return "Português"
        case .russian: return "Русский"
        }
    }
    
    static func fromSystem() -> AppLanguage {
        guard let preferred = Locale.preferredLanguages.first else { return .english }
        if preferred.hasPrefix("pt") { return .portuguese }
        if preferred.hasPrefix("es") { return .spanish }
        if preferred.hasPrefix("fr") { return .french }
        if preferred.hasPrefix("zh") { return .chinese }
        if preferred.hasPrefix("ja") { return .japanese }
        if preferred.hasPrefix("ru") { return .russian }
        if preferred.hasPrefix("de") { return .german }
        if preferred.hasPrefix("vi") { return .vietnamese }
        if preferred.hasPrefix("it") { return .italian }
        return .english
    }
}

// MARK: - Localization Manager

final class LocalizationManager: ObservableObject {
    static let shared = LocalizationManager()
    
    private let key = "appLanguage"
    private var isInitialized = false
    
    @Published var current: AppLanguage {
        didSet {
            UserDefaults.standard.set(current.rawValue, forKey: key)
            if isInitialized {
                NotificationCenter.default.post(name: .languageDidChange, object: nil)
            }
        }
    }
    
    private init() {
        if let saved = UserDefaults.standard.string(forKey: key),
           let lang = AppLanguage(rawValue: saved) {
            self.current = lang
        } else {
            self.current = AppLanguage.fromSystem()
        }
        isInitialized = true
    }
}

extension Notification.Name {
    static let languageDidChange = Notification.Name("languageDidChange")
}

// MARK: - Localized Strings

struct L10n {
    private static var lang: AppLanguage { LocalizationManager.shared.current }
    
    // MARK: - Settings Tabs
    static var general: String {
        switch lang {
        case .english: return "General"
        case .spanish: return "General"
        case .french: return "Général"
        case .chinese: return "通用"
        case .japanese: return "一般"
        case .german: return "Allgemein"
        case .vietnamese: return "Cài đặt chung"
        case .italian: return "Generali"
        case .portuguese: return "Geral"
        case .russian: return "Основные"
        }
    }
    
    static var sound: String {
        switch lang {
        case .english: return "Sound"
        case .spanish: return "Sonido"
        case .french: return "Son"
        case .chinese: return "声音"
        case .japanese: return "サウンド"
        case .german: return "Ton"
        case .vietnamese: return "Âm thanh"
        case .italian: return "Suono"
        case .portuguese: return "Som"
        case .russian: return "Звук"
        }
    }
    
    static var shortcuts: String {
        switch lang {
        case .english: return "Shortcuts"
        case .spanish: return "Atajos"
        case .french: return "Raccourcis"
        case .chinese: return "快捷键"
        case .japanese: return "ショートカット"
        case .german: return "Tastenkombinationen"
        case .vietnamese: return "Phím tắt"
        case .italian: return "Scorciatoie"
        case .portuguese: return "Atalhos"
        case .russian: return "Сочетания клавиш"
        }
    }
    
    // MARK: - System Section
    static var system: String {
        switch lang {
        case .english: return "System"
        case .spanish: return "Sistema"
        case .french: return "Système"
        case .chinese: return "系统"
        case .japanese: return "システム"
        case .german: return "System"
        case .vietnamese: return "Hệ thống"
        case .italian: return "Sistema"
        case .portuguese: return "Sistema"
        case .russian: return "Система"
        }
    }
    
    static var launchAtLogin: String {
        switch lang {
        case .english: return "Launch Thock at login"
        case .spanish: return "Iniciar Thock al iniciar sesión"
        case .french: return "Lancer Thock au démarrage"
        case .chinese: return "登录时启动 Thock"
        case .japanese: return "ログイン時にThockを起動"
        case .german: return "Thock bei der Anmeldung öffnen"
        case .vietnamese: return "Khởi động Thock khi đăng nhập"
        case .italian: return "Apri Thock al login"
        case .portuguese: return "Abrir o Thock ao fazer login"
        case .russian: return "Запускать Thock при входе"
        }
    }
    
    static var launchAtLoginSubtitle: String {
        switch lang {
        case .english: return "Automatically start Thock when you log in"
        case .spanish: return "Iniciar Thock automáticamente al iniciar sesión"
        case .french: return "Démarrer automatiquement Thock à l'ouverture de session"
        case .chinese: return "登录时自动启动 Thock"
        case .japanese: return "ログイン時にThockを自動的に起動"
        case .german: return "Thock wird beim Anmelden automatisch geöffnet"
        case .vietnamese: return "Tự động khởi động Thock khi đăng nhập"
        case .italian: return "Apri automaticamente Thock all'avvio"
        case .portuguese: return "Abre o Thock automaticamente quando você faz login"
        case .russian: return "Автоматически запускать Thock при входе в систему"
        }
    }
    
    static var language: String {
        switch lang {
        case .english: return "Language"
        case .spanish: return "Idioma"
        case .french: return "Langue"
        case .chinese: return "语言"
        case .japanese: return "言語"
        case .german: return "Sprache"
        case .vietnamese: return "Ngôn ngữ"
        case .italian: return "Lingua"
        case .portuguese: return "Idioma"
        case .russian: return "Язык"
        }
    }
    
    static var languageSubtitle: String {
        switch lang {
        case .english: return "Choose your preferred language"
        case .spanish: return "Elige tu idioma preferido"
        case .french: return "Choisissez votre langue préférée"
        case .chinese: return "选择您的首选语言"
        case .japanese: return "言語を選択"
        case .german: return "Wählen Sie Ihre bevorzugte Sprache"
        case .vietnamese: return "Chọn ngôn ngữ bạn muốn sử dụng"
        case .italian: return "Scegli la tua lingua preferita"
        case .portuguese: return "Escolha o seu idioma preferido"
        case .russian: return "Выберите предпочитаемый язык"
        }
    }
    
    // MARK: - More Section
    static var more: String {
        switch lang {
        case .english: return "More"
        case .spanish: return "Más"
        case .french: return "Plus"
        case .chinese: return "更多"
        case .japanese: return "その他"
        case .german: return "Mehr"
        case .vietnamese: return "Khác"
        case .italian: return "Altro"
        case .portuguese: return "Mais"
        case .russian: return "Дополнительно"
        }
    }
    
    static var aboutThisVersion: String {
        switch lang {
        case .english: return "About this version"
        case .spanish: return "Acerca de esta versión"
        case .french: return "À propos de cette version"
        case .chinese: return "关于此版本"
        case .japanese: return "このバージョンについて"
        case .german: return "Über diese Version"
        case .vietnamese: return "Giới thiệu phiên bản"
        case .italian: return "Riguardo questa versione"
        case .portuguese: return "Sobre esta versão"
        case .russian: return "Об этой версии"
        }
    }
    
    static var contribute: String {
        switch lang {
        case .english: return "Contribute"
        case .spanish: return "Contribuir"
        case .french: return "Contribuer"
        case .chinese: return "贡献代码"
        case .japanese: return "貢献する"
        case .german: return "Mitwirken"
        case .vietnamese: return "Đóng góp"
        case .italian: return "Contribuisci"
        case .portuguese: return "Contribuir"
        case .russian: return "Внести вклад"
        }
    }
    
    static var reportBug: String {
        switch lang {
        case .english: return "Report a bug"
        case .spanish: return "Informar un error"
        case .french: return "Signaler un bug"
        case .chinese: return "报告问题"
        case .japanese: return "バグを報告"
        case .german: return "Einen Fehler melden"
        case .vietnamese: return "Báo cáo lỗi"
        case .italian: return "Segnala un bug"
        case .portuguese: return "Relatar um erro"
        case .russian: return "Сообщить об ошибке"
        }
    }
    
    // MARK: - Sound Settings
    static var output: String {
        switch lang {
        case .english: return "Output"
        case .spanish: return "Salida"
        case .french: return "Sortie"
        case .chinese: return "输出"
        case .japanese: return "出力"
        case .german: return "Ausgabe"
        case .vietnamese: return "Đầu ra"
        case .italian: return "Uscita"
        case .portuguese: return "Saída"
        case .russian: return "Вывод"
        }
    }
    
    static var volume: String {
        switch lang {
        case .english: return "Volume"
        case .spanish: return "Volumen"
        case .french: return "Volume"
        case .chinese: return "音量"
        case .japanese: return "音量"
        case .german: return "Lautstärke"
        case .vietnamese: return "Âm lượng"
        case .italian: return "Volume"
        case .portuguese: return "Volume"
        case .russian: return "Громкость"
        }
    }
    
    static var master: String {
        // Use language codes so this key also supports the separate Russian localization PR.
        switch lang.rawValue {
        case "es": return "General"
        case "fr": return "Principal"
        case "zh": return "主音量"
        case "ja": return "マスター"
        case "de": return "Gesamt"
        case "vi": return "Tổng"
        case "it": return "Generale"
        case "pt": return "Geral"
        case "ru": return "Общая"
        default: return "Master"
        }
    }

    static var playThrough: String {
        switch lang {
        case .english: return "Play sound effects through"
        case .spanish: return "Reproducir efectos de sonido a través de"
        case .french: return "Lire les effets sonores via"
        case .chinese: return "播放声音效果通过"
        case .japanese: return "サウンドの出力先"
        case .german: return "Ton wiedergeben über"
        case .vietnamese: return "Phát âm thanh qua"
        case .italian: return "Riproduci effetti audio tramite"
        case .portuguese: return "Reproduzir efeitos sonoros em"
        case .russian: return "Воспроизводить звуковые эффекты через"
        }
    }
    
    static var systemDefault: String {
        switch lang {
        case .english: return "System Default"
        case .spanish: return "Predeterminado del sistema"
        case .french: return "Par défaut du système"
        case .chinese: return "系统默认"
        case .japanese: return "システムデフォルト"
        case .german: return "Standard-Ausgabegerät"
        case .vietnamese: return "Mặc định hệ thống"
        case .italian: return "Predefinito di sistema"
        case .portuguese: return "Padrão do sistema"
        case .russian: return "По умолчанию"
        }
    }
    
    static var filters: String {
        switch lang {
        case .english: return "Filters"
        case .spanish: return "Filtros"
        case .french: return "Filtres"
        case .chinese: return "过滤器"
        case .japanese: return "フィルター"
        case .german: return "Filter"
        case .vietnamese: return "Bộ lọc"
        case .italian: return "Filtri"
        case .portuguese: return "Filtros"
        case .russian: return "Фильтры"
        }
    }
    
    static var disableModifierKeys: String {
        switch lang {
        case .english: return "Disable sound for modifier keys"
        case .spanish: return "Desactivar el sonido para las teclas modificadoras"
        case .french: return "Désactiver le son pour les touches de modification"
        case .chinese: return "禁用修饰键声音"
        case .japanese: return "修飾キーのサウンドを無効化"
        case .german: return "Ton für Modifikator-Tasten deaktivieren"
        case .vietnamese: return "Tắt âm cho phím chức năng"
        case .italian: return "Disattiva i suoni per i tasti modificatori"
        case .portuguese: return "Desativar som das teclas modificadoras"
        case .russian: return "Отключать звук для клавиш-модификаторов"
        }
    }
    
    static var disableModifierKeysSubtitle: String {
        switch lang {
        case .english: return "Mute sounds when pressing modifier keys (Cmd, Shift, etc.)"
        case .spanish: return "Silenciar sonidos al pulsar las teclas modificadoras (Cmd, Shift, etc.)"
        case .french: return "Désactiver les sons lors de l'appui sur les touches de modification (Cmd, Shift, etc.)"
        case .chinese: return "按下修饰键时静音（Cmd、Shift 等）"
        case .japanese: return "修飾キー（Cmd、Shiftなど）を押したときにミュート"
        case .german: return "Töne deaktivieren, wenn Modifikator-Tasten (Cmd, Shift, usw.) gedrückt sind"
        case .vietnamese: return "Tắt âm thanh khi nhấn các phím chức năng (Cmd, Shift, v.v.)"
        case .italian: return "Silenzia i suoni quando si premono i tasti modificatori (Cmd, Shift, ecc.)"
        case .portuguese: return "Silencia os sons ao pressionar teclas modificadoras (Cmd, Shift etc.)"
        case .russian: return "Отключать звуки при нажатии клавиш-модификаторов (Cmd, Shift и т. д.)"
        }
    }
    
    static var ignoreRapidKeys: String {
        switch lang {
        case .english: return "Ignore rapid key events"
        case .spanish: return "Ignorar eventos rápidos de teclas"
        case .french: return "Ignorer les frappes rapides"
        case .chinese: return "忽略快速连续按键"
        case .japanese: return "高速キー入力を無視"
        case .german: return "Schnelle Tastenfolgen ignorieren"
        case .vietnamese: return "Bỏ qua các phím bấm quá nhanh"
        case .italian: return "Ignora pressioni rapide dei tasti"
        case .portuguese: return "Ignorar eventos rápidos de teclas"
        case .russian: return "Игнорировать быстрые нажатия клавиш"
        }
    }
    
    static var ignoreRapidKeysSubtitle: String {
        switch lang {
        case .english: return "Filter out key events that occur too quickly in succession"
        case .spanish: return "Filtrar los eventos de teclas que ocurren en sucesión demasiado rápida"
        case .french: return "Filtrer les événements de touches qui se produisent trop rapidement"
        case .chinese: return "过滤掉过快的连续按键事件"
        case .japanese: return "連続して発生する高速なキーイベントをフィルタリング"
        case .german: return "Schnell aufeinanderfolgende Tasteneingaben ignorieren"
        case .vietnamese: return "Lọc bỏ các sự kiện phím xảy ra quá nhanh"
        case .italian: return "Filtra i tasti premuti in successione troppo velocemente"
        case .portuguese: return "Ignora eventos de teclas que ocorrem em sequência rápida demais"
        case .russian: return "Игнорировать нажатия клавиш, следующие слишком быстро друг за другом"
        }
    }
    
    static var autoMuteOnMicrophoneUse: String {
        switch lang {
        case .english: return "Auto-mute when microphone is in use"
        case .spanish: return "Silencio automático al usar el micrófono"
        case .french: return "Mise en sourdine automatique pendant l'utilisation du microphone"
        case .chinese: return "麦克风使用时自动静音"
        case .japanese: return "マイク使用時に自動ミュート"
        case .german: return "Automatisch stummschalten bei Mikrofonnutzung"
        case .vietnamese: return "Tự động tắt tiếng khi micrô đang được sử dụng"
        case .italian: return "Silenzia automaticamente durante l'uso del microfono"
        case .portuguese: return "Silenciar automaticamente com o microfone em uso"
        case .russian: return "Отключать звук при использовании микрофона"
        }
    }

    static var autoMuteOnMicrophoneUseSubtitle: String {
        switch lang {
        case .english: return "Automatically mute sounds when an app is using the microphone"
        case .spanish: return "Silencia automáticamente cuando una app está usando el micrófono"
        case .french: return "Désactiver automatiquement les sons lorsqu'une app utilise le microphone"
        case .chinese: return "当应用正在使用麦克风时自动静音"
        case .japanese: return "アプリがマイクを使用中は自動的にミュート"
        case .german: return "Automatisch stummschalten, wenn eine App das Mikrofon verwendet"
        case .vietnamese: return "Tự động tắt tiếng khi một ứng dụng đang sử dụng micrô"
        case .italian: return "Silenzia automaticamente i suoni quando un'app sta usando il microfono"
        case .portuguese: return "Silenciar automaticamente quando um app estiver usando o microfone"
        case .russian: return "Автоматически отключать звук, когда приложение использует микрофон"
        }
    }

    static var autoMute: String {
        switch lang {
        case .english: return "Auto-mute with music apps"
        case .spanish: return "Silencio automático con apps de música"
        case .french: return "Mise en sourdine automatique avec les apps de musique"
        case .chinese: return "音乐应用播放时自动静音"
        case .japanese: return "音楽アプリ再生時に自動ミュート"
        case .german: return "Automatisch stummschalten bei Musik-Apps"
        case .vietnamese: return "Tự động tắt tiếng khi có ứng dụng nhạc"
        case .italian: return "Silenzia automaticamente con app di musica"
        case .portuguese: return "Silenciar automaticamente com apps de música"
        case .russian: return "Отключать звук при воспроизведении музыки"
        }
    }
    
    static var autoMuteSubtitle: String {
        switch lang {
        case .english: return "Automatically mute sounds when Music, Spotify, or VLC is playing"
        case .spanish: return "Silencia automáticamente cuando Music, Spotify o VLC están reproduciendo"
        case .french: return "Désactiver automatiquement les sons lors de la lecture dans Music, Spotify ou VLC"
        case .chinese: return "当 Music、Spotify 或 VLC 播放时自动静音"
        case .japanese: return "Music、Spotify、VLC の再生中は自動的にミュート"
        case .german: return "Automatisch stummschalten bei Wiedergabe in Music, Spotify oder VLC"
        case .vietnamese: return "Tự động tắt tiếng khi Music, Spotify hoặc VLC đang phát"
        case .italian: return "Silenzia automaticamente i suoni quando Musica, Spotify o VLC sono in riproduzione"
        case .portuguese: return "Silenciar automaticamente quando Music, Spotify ou VLC estiverem reproduzindo"
        case .russian: return "Автоматически отключать звук при воспроизведении в Music, Spotify или VLC"
        }
    }
    
    static var soundpacks: String {
        switch lang {
        case .english: return "Soundpacks"
        case .spanish: return "Paquetes de sonido"
        case .french: return "Packs de sons"
        case .chinese: return "音效包"
        case .japanese: return "サウンドパック"
        case .german: return "Soundeffektpakete"
        case .vietnamese: return "Gói âm thanh"
        case .italian: return "Pacchetti audio"
        case .portuguese: return "Pacotes de som"
        case .russian: return "Звуковые наборы"
        }
    }
    
    static var refreshKeyboardSoundpacks: String {
        switch lang {
        case .english: return "Refresh keyboard soundpacks"
        case .spanish: return "Actualizar paquetes de sonido del teclado"
        case .french: return "Actualiser les packs de sons du clavier"
        case .chinese: return "刷新键盘音效包"
        case .japanese: return "キーボードのサウンドパックを更新"
        case .german: return "Tastatur-Soundpakete aktualisieren"
        case .vietnamese: return "Làm mới gói âm thanh bàn phím"
        case .italian: return "Aggiorna i pacchetti audio della tastiera"
        case .portuguese: return "Atualizar pacotes de som do teclado"
        case .russian: return "Обновить звуковые пакеты клавиатуры"
        }
    }

    static var refreshMouseSoundpacks: String {
        switch lang {
        case .english: return "Refresh mouse soundpacks"
        case .spanish: return "Actualizar paquetes de sonido del ratón"
        case .french: return "Actualiser les packs de sons de la souris"
        case .chinese: return "刷新鼠标音效包"
        case .japanese: return "マウスのサウンドパックを更新"
        case .german: return "Maus-Soundpakete aktualisieren"
        case .vietnamese: return "Làm mới gói âm thanh chuột"
        case .italian: return "Aggiorna i pacchetti audio del mouse"
        case .portuguese: return "Atualizar pacotes de som do mouse"
        case .russian: return "Обновить звуковые пакеты мыши"
        }
    }

    static var retryLoadingKeyboardSoundpacks: String {
        switch lang {
        case .english: return "Retry loading keyboard soundpacks"
        case .spanish: return "Reintentar la carga de paquetes de sonido del teclado"
        case .french: return "Réessayer de charger les packs de sons du clavier"
        case .chinese: return "重新加载键盘音效包"
        case .japanese: return "キーボードのサウンドパックの読み込みを再試行"
        case .german: return "Tastatur-Soundpakete erneut laden"
        case .vietnamese: return "Thử tải lại gói âm thanh bàn phím"
        case .italian: return "Riprova a caricare i pacchetti audio della tastiera"
        case .portuguese: return "Tentar carregar os pacotes de som do teclado novamente"
        case .russian: return "Повторить загрузку звуковых пакетов клавиатуры"
        }
    }

    static var retryLoadingMouseSoundpacks: String {
        switch lang {
        case .english: return "Retry loading mouse soundpacks"
        case .spanish: return "Reintentar la carga de paquetes de sonido del ratón"
        case .french: return "Réessayer de charger les packs de sons de la souris"
        case .chinese: return "重新加载鼠标音效包"
        case .japanese: return "マウスのサウンドパックの読み込みを再試行"
        case .german: return "Maus-Soundpakete erneut laden"
        case .vietnamese: return "Thử tải lại gói âm thanh chuột"
        case .italian: return "Riprova a caricare i pacchetti audio del mouse"
        case .portuguese: return "Tentar carregar os pacotes de som do mouse novamente"
        case .russian: return "Повторить загрузку звуковых пакетов мыши"
        }
    }

    static func removeSoundpack(_ name: String) -> String {
        switch lang {
        case .english: return "Remove \(name)"
        case .spanish: return "Eliminar \(name)"
        case .french: return "Supprimer \(name)"
        case .chinese: return "移除\(name)"
        case .japanese: return "\(name)を削除"
        case .german: return "\(name) entfernen"
        case .vietnamese: return "Xóa \(name)"
        case .italian: return "Rimuovi \(name)"
        case .portuguese: return "Remover \(name)"
        case .russian: return "Удалить \(name)"
        }
    }

    static func installSoundpack(_ name: String) -> String {
        switch lang {
        case .english: return "Install \(name)"
        case .spanish: return "Instalar \(name)"
        case .french: return "Installer \(name)"
        case .chinese: return "安装\(name)"
        case .japanese: return "\(name)をインストール"
        case .german: return "\(name) installieren"
        case .vietnamese: return "Cài đặt \(name)"
        case .italian: return "Installa \(name)"
        case .portuguese: return "Instalar \(name)"
        case .russian: return "Установить \(name)"
        }
    }

    static var explore: String {
        switch lang {
        case .english: return "Explore"
        case .spanish: return "Explorar"
        case .french: return "Explorer"
        case .chinese: return "探索"
        case .japanese: return "探索"
        case .german: return "Erkunden"
        case .vietnamese: return "Khám phá"
        case .italian: return "Esplora"
        case .portuguese: return "Explorar"
        case .russian: return "Обзор"
        }
    }
    
    static var soundpackDirectory: String {
        switch lang {
        case .english: return "Soundpack directory"
        case .spanish: return "Directorio de soundpack"
        case .french: return "Répertoire de packs de sons"
        case .chinese: return "音效包目录"
        case .japanese: return "サウンドパックディレクトリ"
        case .german: return "Soundpaket-Verzeichnis"
        case .vietnamese: return "Thư mục gói âm thanh"
        case .italian: return "Cartella pacchetti audio"
        case .portuguese: return "Pasta dos pacotes de som"
        case .russian: return "Каталог звуковых наборов"
        }
    }
    
    static var soundpackCreationGuide: String {
        switch lang {
        case .english: return "Soundpack creation guide"
        case .spanish: return "Guía para crear un paquete de sonido"
        case .french: return "Guide de création de pack de sons"
        case .chinese: return "音效包创建指南"
        case .japanese: return "サウンドパック作成ガイド"
        case .german: return "Anleitung zur Soundpaket-Erstellung"
        case .vietnamese: return "Hướng dẫn tạo gói âm thanh"
        case .italian: return "Guida alla creazione di pacchetti audio"
        case .portuguese: return "Guia de criação de pacotes de som"
        case .russian: return "Руководство по созданию звуковых наборов"
        }
    }
    
    static var open: String {
        switch lang {
        case .english: return "Open"
        case .spanish: return "Abrir"
        case .french: return "Ouvrir"
        case .chinese: return "打开"
        case .japanese: return "開く"
        case .german: return "Öffnen"
        case .vietnamese: return "Mở"
        case .italian: return "Apri"
        case .portuguese: return "Abrir"
        case .russian: return "Открыть"
        }
    }
    
    static var performance: String {
        switch lang {
        case .english: return "Performance"
        case .spanish: return "Rendimiento"
        case .french: return "Performance"
        case .chinese: return "性能"
        case .japanese: return "パフォーマンス"
        case .german: return "Leistung"
        case .vietnamese: return "Hiệu năng"
        case .italian: return "Prestazioni"
        case .portuguese: return "Desempenho"
        case .russian: return "Производительность"
        }
    }
    
    static var audioLatency: String {
        switch lang {
        case .english: return "Audio latency"
        case .spanish: return "Latencia de audio"
        case .french: return "Latence audio"
        case .chinese: return "音频延迟"
        case .japanese: return "オーディオ遅延"
        case .german: return "Audio-Latenz"
        case .vietnamese: return "Độ trễ âm thanh"
        case .italian: return "Latenza audio"
        case .portuguese: return "Latência de áudio"
        case .russian: return "Задержка звука"
        }
    }
    
    static var audioLatencySubtitle: String {
        switch lang {
        case .english: return "- Ultra Low: most responsive, highest CPU usage\n- Low: very responsive, high CPU usage\n- Normal: balanced performance (recommended)\n- High: lower CPU usage, slight delay\n- Very High: lowest CPU usage, noticeable delay"
        case .spanish: return "- Ultra Bajo: máxima reactividad, mayor uso de la CPU\n- Bajo: muy reactivo, alto uso de la CPU\n- Normal: rendimiento equilibrado (recomendado)\n- Alto: menor uso de la CPU, leve retardo\n- Muy Alto: mínimo uso de la CPU, retraso notable"
        case .french: return "- Ultra faible : Réactivité maximale, utilisation CPU élevée\n- Faible : Très réactif, utilisation CPU importante\n- Normale : Performance équilibrée (recommandé)\n- Élevée : Utilisation CPU réduite, légère latence\n- Très élevée : Utilisation CPU minimale, latence notable"
        case .chinese: return "- 超低：响应最快，CPU 占用最高\n- 低：响应很快，CPU 占用较高\n- 正常：性能均衡（推荐）\n- 高：CPU 占用较低，略有延迟\n- 非常高：CPU 占用最低，延迟明显"
        case .japanese: return "- 超低：最も応答性が高く、CPU使用率が最も高い\n- 低：非常に応答性が高く、CPU使用率が高い\n- 通常：バランスの取れたパフォーマンス（推奨）\n- 高：CPU使用率が低く、わずかな遅延\n- 非常に高い：CPU使用率が最も低く、顕著な遅延"
        case .german: return "- Ultra niedrig: am reaktionsschnellsten, höchste CPU-Auslastung\n- Niedrig: sehr reaktionsschnell, hohe CPU-Auslastung\n- Normal: Ausgewogene Leistung (empfohlen)\n- Hoch: niedrigere CPU-Auslastung, leichte Verzögerungen\n- Sehr Hoch: Niedrigste CPU-Auslastung, spürbare Verzögerungen"
        case .vietnamese: return "- Cực thấp: Phản hồi nhanh nhất, tốn nhiều CPU nhất\n- Thấp: Phản hồi nhanh, tốn nhiều CPU\n- Trung bình: Hiệu năng cân bằng (khuyên dùng)\n- Cao: Tốn ít CPU hơn, có độ trễ nhẹ\n- Rất cao: Tốn ít CPU nhất, độ trễ rõ rệt"
        case .italian: return "- Ultra Bassa: molto reattiva, altissimo utilizzo CPU\n- Bassa: molto reattiva, alto utilizzo CPU\n- Normale: prestazioni bilanciate (consigliato)\n- Alta: minor utilizzo CPU, leggero ritardo\n- Molto Alta: minimo utilizzo CPU, ritardo notevole"
        case .portuguese: return "- Ultra baixa: máxima resposta, maior uso de CPU\n- Baixa: bem responsiva, alto uso de CPU\n- Normal: desempenho equilibrado (recomendado)\n- Alta: menor uso de CPU, leve atraso\n- Muito alta: mínimo uso de CPU, atraso perceptível"
        case .russian: return "— Ультранизкая: максимальная отзывчивость, максимальная нагрузка на ЦП\n— Низкая: очень высокая отзывчивость, высокая нагрузка на ЦП\n— Обычная: сбалансированная производительность (рекомендуется)\n— Высокая: меньшая нагрузка на ЦП, небольшая задержка\n— Очень высокая: минимальная нагрузка на ЦП, заметная задержка"
        }
    }
    
    static var ultraLow: String {
        switch lang {
        case .english: return "Ultra Low"
        case .spanish: return "Ultra Bajo"
        case .french: return "Ultra faible"
        case .chinese: return "超低"
        case .japanese: return "超低"
        case .german: return "Ultra niedrig"
        case .vietnamese: return "Cực thấp"
        case .italian: return "Ultra Bassa"
        case .portuguese: return "Ultra baixa"
        case .russian: return "Ультранизкая"
        }
    }
    
    static var low: String {
        switch lang {
        case .english: return "Low"
        case .spanish: return "Bajo"
        case .french: return "Faible"
        case .chinese: return "低"
        case .japanese: return "低"
        case .german: return "Niedrig"
        case .vietnamese: return "Thấp"
        case .italian: return "Bassa"
        case .portuguese: return "Baixa"
        case .russian: return "Низкая"
        }
    }
    
    static var normal: String {
        switch lang {
        case .english: return "Normal"
        case .spanish: return "Normal"
        case .french: return "Normale"
        case .chinese: return "正常"
        case .japanese: return "通常"
        case .german: return "Normal"
        case .vietnamese: return "Trung bình"
        case .italian: return "Normale"
        case .portuguese: return "Normal"
        case .russian: return "Обычная"
        }
    }
    
    static var high: String {
        switch lang {
        case .english: return "High"
        case .spanish: return "Alto"
        case .french: return "Élevée"
        case .chinese: return "高"
        case .japanese: return "高"
        case .german: return "Hoch"
        case .vietnamese: return "Cao"
        case .italian: return "Alta"
        case .portuguese: return "Alta"
        case .russian: return "Высокая"
        }
    }
    
    static var veryHigh: String {
        switch lang {
        case .english: return "Very High"
        case .spanish: return "Muy Alto"
        case .french: return "Très élevée"
        case .chinese: return "非常高"
        case .japanese: return "非常に高い"
        case .german: return "Sehr Hoch"
        case .vietnamese: return "Rất cao"
        case .italian: return "Molto Alta"
        case .portuguese: return "Muito alta"
        case .russian: return "Очень высокая"
        }
    }
    
    static var reduceCPU: String {
        switch lang {
        case .english: return "Reduce CPU usage when idle"
        case .spanish: return "Reducir el uso de la CPU en reposo"
        case .french: return "Réduire le CPU pendant l'inactivité"
        case .chinese: return "空闲时降低 CPU 占用"
        case .japanese: return "アイドル時にCPU使用率を削減"
        case .german: return "CPU-Auslastung während Untätigkeit reduzieren"
        case .vietnamese: return "Giảm mức sử dụng CPU khi không hoạt động"
        case .italian: return "Riduci CPU quando inattivo"
        case .portuguese: return "Reduzir o uso da CPU em inatividade"
        case .russian: return "Снижать нагрузку на ЦП при бездействии"
        }
    }
    
    static var reduceCPUSubtitle: String {
        switch lang {
        case .english: return "Stops audio engine after inactivity to reduce CPU usage.\nFirst sound after idle may have a tiny delay.\nSet to 'Never' to keep engine always running."
        case .spanish: return "Detiene el motor de audio tras la inactividad para reducir el uso de la CPU.\nEl primer sonido tras el reposo puede tener un leve retraso.\nUsa 'Nunca' para mantener el motor siempre activo."
        case .french: return "Arrête le moteur audio après inactivité pour réduire l'utilisation du CPU.\nLe premier son après inactivité peut avoir un léger délai.\nDéfinir sur \u{00AB} Jamais \u{00BB} pour maintenir le moteur toujours actif."
        case .chinese: return "闲置后停止音频引擎以降低 CPU 占用。\n空闲后的第一个声音可能会有轻微延迟。\n设置为「从不」以保持引擎始终运行。"
        case .japanese: return "非アクティブ時にオーディオエンジンを停止してCPU使用率を削減。\nアイドル後の最初のサウンドにわずかな遅延が生じる場合があります。\n「なし」に設定するとエンジンを常時稼働させます。"
        case .german: return "Stoppt die Audio-Engine nach Inaktivität, um die CPU-Auslastung zu reduzieren.\nNach dem Leerlauf kann der erste Ton eine kleine Verzögerung aufweisen.\nAuf 'Nie' setzen, um die Audio-Engine immer laufen zu lassen."
        case .vietnamese: return "Tắt âm thanh khi không dùng để giảm tải CPU.\nCó thể có chút độ trễ khi phát âm thanh trở lại.\nĐổi thành 'Không bao giờ' để giữ âm thanh hoạt động liên tục."
        case .italian: return "Ferma il motore audio in caso di inattività per ridurre l'uso della CPU.\nIl primo suono dopo l'inattività potrebbe avere un lieve ritardo.\nImposta su 'Mai' per mantenere il motore sempre attivo."
        case .portuguese: return "Interrompe o motor de áudio após inatividade para reduzir o uso da CPU.\nO primeiro som depois da pausa pode ter um pequeno atraso.\nDefina como \u{2018}Nunca\u{2019} para manter o motor sempre ativo."
        case .russian: return "Останавливает аудиодвижок при бездействии для снижения нагрузки на ЦП.\nПервый звук после бездействия может воспроизводиться с небольшой задержкой.\nВыберите «Никогда», чтобы аудиодвижок работал постоянно."
        }
    }
    
    static var seconds5: String {
        switch lang {
        case .english: return "5 seconds"
        case .spanish: return "5 segundos"
        case .french: return "5 secondes"
        case .chinese: return "5 秒"
        case .japanese: return "5秒"
        case .german: return "5 Sekunden"
        case .vietnamese: return "5 giây"
        case .italian: return "5 secondi"
        case .portuguese: return "5 segundos"
        case .russian: return "5 секунд"
        }
    }
    
    static var seconds10: String {
        switch lang {
        case .english: return "10 seconds"
        case .spanish: return "10 segundos"
        case .french: return "10 secondes"
        case .chinese: return "10 秒"
        case .japanese: return "10秒"
        case .german: return "10 Sekunden"
        case .vietnamese: return "10 giây"
        case .italian: return "10 secondi"
        case .portuguese: return "10 segundos"
        case .russian: return "10 секунд"
        }
    }
    
    static var seconds30: String {
        switch lang {
        case .english: return "30 seconds"
        case .spanish: return "30 segundos"
        case .french: return "30 secondes"
        case .chinese: return "30 秒"
        case .japanese: return "30秒"
        case .german: return "30 Sekunden"
        case .vietnamese: return "30 giây"
        case .italian: return "30 secondi"
        case .portuguese: return "30 segundos"
        case .russian: return "30 секунд"
        }
    }
    
    static var minute1: String {
        switch lang {
        case .english: return "1 minute"
        case .spanish: return "1 minuto"
        case .french: return "1 minute"
        case .chinese: return "1 分钟"
        case .japanese: return "1分"
        case .german: return "1 Minute"
        case .vietnamese: return "1 phút"
        case .italian: return "1 minuto"
        case .portuguese: return "1 minuto"
        case .russian: return "1 минута"
        }
    }
    
    static var minutes5: String {
        switch lang {
        case .english: return "5 minutes"
        case .spanish: return "5 minutos"
        case .french: return "5 minutes"
        case .chinese: return "5 分钟"
        case .japanese: return "5分"
        case .german: return "5 Minuten"
        case .vietnamese: return "5 phút"
        case .italian: return "5 minuti"
        case .portuguese: return "5 minutos"
        case .russian: return "5 минут"
        }
    }
    
    static var never: String {
        switch lang {
        case .english: return "Never"
        case .spanish: return "Nunca"
        case .french: return "Jamais"
        case .chinese: return "从不"
        case .japanese: return "なし"
        case .german: return "Nie"
        case .vietnamese: return "Không bao giờ"
        case .italian: return "Mai"
        case .portuguese: return "Nunca"
        case .russian: return "Никогда"
        }
    }
    
    static var unknownDevice: String {
        switch lang {
        case .english: return "Unknown Device (Disconnected)"
        case .spanish: return "Dispositivo desconocido (Desconectado)"
        case .french: return "Périphérique inconnu (Déconnecté)"
        case .chinese: return "未知设备（已断开）"
        case .japanese: return "不明なデバイス（切断済み）"
        case .german: return "Unbekanntes Gerät (Getrennt)"
        case .vietnamese: return "Thiết bị không xác định (Đã ngắt kết nối)"
        case .italian: return "Dispositivo Sconosciuto (Disconnesso)"
        case .portuguese: return "Dispositivo desconhecido (desconectado)"
        case .russian: return "Неизвестное устройство (отключено)"
        }
    }
    
    static var keyboard: String {
        switch lang {
        case .english: return "Keyboard"
        case .spanish: return "Teclado"
        case .french: return "Clavier"
        case .chinese: return "键盘"
        case .japanese: return "キーボード"
        case .german: return "Tastatur"
        case .vietnamese: return "Bàn phím"
        case .italian: return "Tastiera"
        case .portuguese: return "Teclado"
        case .russian: return "Клавиатура"
        }
    }
    
    static var mouse: String {
        switch lang {
        case .english: return "Mouse"
        case .spanish: return "Ratón"
        case .french: return "Souris"
        case .chinese: return "鼠标"
        case .japanese: return "マウス"
        case .german: return "Maus"
        case .vietnamese: return "Chuột"
        case .italian: return "Mouse"
        case .portuguese: return "Mouse"
        case .russian: return "Мышь"
        }
    }
    
    static var mouseClickSound: String {
        switch lang {
        case .english: return "Play sound for mouse clicks"
        case .spanish: return "Reproducir sonido para clics del ratón"
        case .french: return "Jouer un son pour les clics de souris"
        case .chinese: return "播放鼠标点击声音"
        case .japanese: return "マウスクリックのサウンドを再生"
        case .german: return "Ton für Mausklicks aktivieren"
        case .vietnamese: return "Phát âm thanh nhấp chuột"
        case .italian: return "Riproduci suono per i clic del mouse"
        case .portuguese: return "Reproduzir som para cliques do mouse"
        case .russian: return "Воспроизводить звук при щелчках мыши"
        }
    }
    
    static var softenLoudPeaks: String {
        switch lang {
        case .english: return "Soften loud peaks"
        case .spanish: return "Suavizar los picos de volumen"
        case .french: return "Atténuer les pics de volume"
        case .chinese: return "柔化音量峰值"
        case .japanese: return "大きな音のピークを抑える"
        case .german: return "Lautstärkespitzen abmildern"
        case .vietnamese: return "Làm dịu các đỉnh âm lượng"
        case .italian: return "Attenua i picchi di volume"
        case .portuguese: return "Suavizar picos de volume"
        case .russian: return "Смягчать пики громкости"
        }
    }

    static var softenLoudPeaksSubtitle: String {
        switch lang {
        case .english: return "Reduces clipping when sounds overlap. Can change the tone of louder sounds"
        case .spanish: return "Reduce la distorsión cuando los sonidos se superponen. Puede cambiar el timbre de los sonidos más fuertes"
        case .french: return "Réduit l'écrêtage lorsque les sons se superposent. Peut modifier le timbre des sons les plus forts"
        case .chinese: return "减少声音重叠时的削波失真。可能改变较大声音的音色"
        case .japanese: return "音が重なったときのクリッピングを抑えます。大きな音の音色が変わることがあります"
        case .german: return "Verringert Übersteuerung bei überlappenden Tönen. Kann die Klangfarbe lauter Töne verändern"
        case .vietnamese: return "Giảm méo tiếng khi các âm thanh chồng lên nhau. Có thể thay đổi âm sắc của âm thanh lớn"
        case .italian: return "Riduce la distorsione quando i suoni si sovrappongono. Può cambiare il timbro dei suoni più forti"
        case .portuguese: return "Reduz a distorção quando os sons se sobrepõem. Pode alterar o timbre dos sons mais altos"
        case .russian: return "Уменьшает искажения при наложении звуков. Может менять тембр громких звуков"
        }
    }

    static var spatialAudio: String {
        switch lang {
        case .english: return "Spatial audio"
        case .spanish: return "Audio espacial"
        case .french: return "Audio spatial"
        case .chinese: return "空间音频"
        case .japanese: return "空間オーディオ"
        case .german: return "3D-Audio"
        case .vietnamese: return "Âm thanh không gian"
        case .italian: return "Audio spaziale"
        case .portuguese: return "Áudio espacial"
        case .russian: return "Пространственное аудио"
        }
    }
    
    static var spatialAudioSubtitle: String {
        switch lang {
        case .english: return "Position sounds by key and cursor location. Best with headphones"
        case .spanish: return "Ubica los sonidos según la tecla y la posición del cursor. Mejor con auriculares"
        case .french: return "Positionne les sons selon la touche et l'emplacement du curseur. Idéal avec un casque"
        case .chinese: return "根据按键和光标位置定位声音。建议使用耳机"
        case .japanese: return "キーとカーソルの位置に応じてサウンドを定位。ヘッドフォン推奨"
        case .german: return "Positioniert Töne nach Taste und Zeigerposition. Am besten mit Kopfhörern"
        case .vietnamese: return "Định vị âm thanh theo vị trí phím và con trỏ. Tốt nhất khi dùng tai nghe"
        case .italian: return "Posiziona i suoni in base al tasto e alla posizione del cursore. Ideale con le cuffie"
        case .portuguese: return "Posiciona os sons pela tecla e pela posição do cursor. Melhor com fones de ouvido"
        case .russian: return "Расположение звуков соответствует положению клавиш и курсора. Лучше использовать наушники"
        }
    }
    
    static var spatialWidth: String {
        switch lang {
        case .english: return "Spatial width"
        case .spanish: return "Amplitud espacial"
        case .french: return "Largeur spatiale"
        case .chinese: return "空间宽度"
        case .japanese: return "空間の広さ"
        case .german: return "Räumliche Breite"
        case .vietnamese: return "Độ rộng không gian"
        case .italian: return "Ampiezza spaziale"
        case .portuguese: return "Largura espacial"
        case .russian: return "Ширина звуковой сцены"
        }
    }
    
    static var spatialWidthSubtitle: String {
        switch lang {
        case .english: return "How far left and right sounds spread"
        case .spanish: return "Cuánto se extienden los sonidos a izquierda y derecha"
        case .french: return "Étendue des sons de gauche à droite"
        case .chinese: return "声音向左右两侧扩展的程度"
        case .japanese: return "サウンドが左右に広がる範囲"
        case .german: return "Wie weit sich Töne nach links und rechts verteilen"
        case .vietnamese: return "Mức độ âm thanh trải rộng sang trái và phải"
        case .italian: return "Quanto si estendono i suoni a sinistra e a destra"
        case .portuguese: return "O quanto os sons se espalham para a esquerda e a direita"
        case .russian: return "Насколько далеко звуки распространяются влево и вправо"
        }
    }
    
    static var autoEnableOnHeadphone: String {
        switch lang {
        case .english: return "Auto-enable on headphone"
        case .spanish: return "Activar automáticamente con auriculares"
        case .french: return "Activation automatique avec casque"
        case .chinese: return "连接耳机时自动启用"
        case .japanese: return "ヘッドフォン接続時に自動有効化"
        case .german: return "Automatisch aktivieren bei Kopfhörern"
        case .vietnamese: return "Tự động bật khi kết nối tai nghe"
        case .italian: return "Attiva automaticamente con le cuffie"
        case .portuguese: return "Ativar automaticamente com fones de ouvido"
        case .russian: return "Включать при подключении наушников"
        }
    }
    
    static var autoEnableOnHeadphoneSubtitle: String {
        switch lang {
        case .english: return "Automatically enable Thock when headphones are connected"
        case .spanish: return "Activa Thock automáticamente cuando se conectan auriculares"
        case .french: return "Activer automatiquement Thock lors de la connexion d'un casque audio"
        case .chinese: return "连接耳机时自动启用 Thock，断开时自动关闭"
        case .japanese: return "ヘッドフォン接続時にThockを自動で有効化"
        case .german: return "Thock automatisch aktivieren, wenn Kopfhörer angeschlossen werden"
        case .vietnamese: return "Tự bật Thock khi kết nối tai nghe, tắt khi ngắt kết nối tai nghe"
        case .italian: return "Attiva Thock automaticamente quando si connettono delle cuffie"
        case .portuguese: return "Ativa o Thock automaticamente quando você conecta os fones"
        case .russian: return "Автоматически включать Thock при подключении наушников"
        }
    }
    
    // MARK: - Shortcuts
    static var global: String {
        switch lang {
        case .english: return "Global"
        case .spanish: return "Global"
        case .french: return "Global"
        case .chinese: return "全局"
        case .japanese: return "グローバル"
        case .german: return "Universal"
        case .vietnamese: return "Toàn hệ thống"
        case .italian: return "Globale"
        case .portuguese: return "Global"
        case .russian: return "Глобальные"
        }
    }
    
    static var toggleThock: String {
        switch lang {
        case .english: return "Toggle Thock"
        case .spanish: return "Alternar Thock"
        case .french: return "Basculer Thock"
        case .chinese: return "开关 Thock"
        case .japanese: return "Thockの切り替え"
        case .german: return "Thock umschalten"
        case .vietnamese: return "Bật / tắt Thock"
        case .italian: return "Attiva/Disattiva Thock"
        case .portuguese: return "Alternar Thock"
        case .russian: return "Включить или выключить Thock"
        }
    }
    
    static var toggleThockSubtitle: String {
        switch lang {
        case .english: return "Quickly enable or disable Thock from anywhere"
        case .spanish: return "Activa o desactiva Thock rápidamente desde cualquier lugar"
        case .french: return "Activer ou désactiver rapidement Thock depuis n'importe où"
        case .chinese: return "从任意位置快速启用或禁用 Thock"
        case .japanese: return "どこからでもThockを素早く有効/無効にする"
        case .german: return "Thock von überall schnell ein- oder ausschalten"
        case .vietnamese: return "Bật / tắt Thock nhanh từ bất kỳ đâu"
        case .italian: return "Abilita o disabilita rapidamente Thock da ovunque"
        case .portuguese: return "Ativar ou desativar o Thock rapidamente de qualquer lugar"
        case .russian: return "Быстро включать или выключать Thock из любого места"
        }
    }
    
    // MARK: - Menu Bar
    static var pitch: String {
        switch lang {
        case .english: return "Pitch Variation"
        case .spanish: return "Variación de tono"
        case .french: return "Variation de tonalité"
        case .chinese: return "音调变化"
        case .japanese: return "ピッチの変化"
        case .german: return "Tonhöhenvariation"
        case .vietnamese: return "Biến tấu cao độ"
        case .italian: return "Variazione di tonalità"
        case .portuguese: return "Variação de tonalidade"
        case .russian: return "Изменение высоты тона"
        }
    }
    
    static var pitchTooltip: String {
        switch lang {
        case .english: return "Each keystroke detunes itself a little - ± your chosen value. Keeps things human. Or haunted."
        case .spanish: return "Cada pulsación de tecla se desajusta un poco, ± el valor que elijas. Mantiene las cosas humanas. O embrujadas."
        case .french: return "Chaque frappe se désaccorde légèrement - ± la valeur choisie. Garde un petit côté humain. Ou carrément hanté."
        case .chinese: return "每次按键都会产生轻微的音调变化 - ± 您选择的值。让声音更自然，或者更诡异。"
        case .japanese: return "各キー入力が少しずつ音程を変える - ±選択した値。より人間らしく。または不気味に。"
        case .german: return "Jeder Tastenanschlag verstimmt sich leicht - ± um den ausgewählten Wert. Klingt natürlicher. Oder gespenstisch."
        case .vietnamese: return "Mỗi lần nhấn phím sẽ làm lệch cao độ dựa vào giá trị bạn chọn. Giữ cho âm thanh chân thực hoặc một chút méo mó."
        case .italian: return "Ad ogni battitura si scorda leggermente - ± del valore scelto. Rende il tutto più umano. O spettrale."
        case .portuguese: return "Cada tecla sai um pouquinho do tom — ± o valor que você escolher. Mais humano. Ou assombrado."
        case .russian: return "При каждом нажатии клавиши высота тона немного меняется в пределах ± выбранного значения. Звучит естественнее. Или загадочнее."
        }
    }
    
    static var quit: String {
        switch lang {
        case .english: return "Quit"
        case .spanish: return "Salir"
        case .french: return "Quitter"
        case .chinese: return "退出"
        case .japanese: return "終了"
        case .german: return "Beenden"
        case .vietnamese: return "Thoát"
        case .italian: return "Esci"
        case .portuguese: return "Sair"
        case .russian: return "Выйти"
        }
    }
    
    static var version: String {
        switch lang {
        case .english: return "Version"
        case .spanish: return "Versión"
        case .french: return "Version"
        case .chinese: return "版本"
        case .japanese: return "バージョン"
        case .german: return "Version"
        case .vietnamese: return "Phiên bản"
        case .italian: return "Versione"
        case .portuguese: return "Versão"
        case .russian: return "Версия"
        }
    }
    
    static var quickSettings: String {
        switch lang {
        case .english: return "Quick Options..."
        case .spanish: return "Opciones..."
        case .french: return "Options rapides..."
        case .chinese: return "快捷选项..."
        case .japanese: return "クイックオプション..."
        case .german: return "Schnelloptionen..."
        case .vietnamese: return "Tùy chọn nhanh..."
        case .italian: return "Opzioni rapide..."
        case .portuguese: return "Opções rápidas..."
        case .russian: return "Быстрые настройки…"
        }
    }
    
    static var settings: String {
        switch lang {
        case .english: return "Settings..."
        case .spanish: return "Configuración..."
        case .french: return "Paramètres..."
        case .chinese: return "设置..."
        case .japanese: return "設定..."
        case .german: return "Einstellungen..."
        case .vietnamese: return "Cài đặt..."
        case .italian: return "Impostazioni..."
        case .portuguese: return "Configurações..."
        case .russian: return "Настройки…"
        }
    }
    
    static var releaseNotes: String {
        switch lang {
        case .english: return "About this version"
        case .spanish: return "Acerca de esta versión"
        case .french: return "À propos de cette version"
        case .chinese: return "关于此版本"
        case .japanese: return "このバージョンについて"
        case .german: return "Über diese Version"
        case .vietnamese: return "Xem thông tin phiên bản này"
        case .italian: return "Riguardo questa versione"
        case .portuguese: return "Sobre esta versão"
        case .russian: return "Об этой версии"
        }
    }
    
    static var updateAvailable: String {
        switch lang {
        case .english: return "New Version Is Available!"
        case .spanish: return "¡Está disponible una nueva versión!"
        case .french: return "Une nouvelle version est disponible !"
        case .chinese: return "有新版本可用！"
        case .japanese: return "新しいバージョンが利用可能です！"
        case .german: return "Eine neue Version ist verfügbar!"
        case .vietnamese: return "Đã có phiên bản mới!"
        case .italian: return "Nuova Versione Disponibile!"
        case .portuguese: return "Nova versão disponível!"
        case .russian: return "Доступна новая версия!"
        }
    }
    
    static var updateNow: String {
        switch lang {
        case .english: return "↺ Update Now"
        case .spanish: return "↺ Actualizar ahora"
        case .french: return "↺ Mettre à jour"
        case .chinese: return "↺ 立即更新"
        case .japanese: return "↺ 今すぐ更新"
        case .german: return "↺ Jetzt aktualisieren"
        case .vietnamese: return "↺ Cập nhật ngay"
        case .italian: return "↺ Aggiorna Ora"
        case .portuguese: return "↺ Atualizar agora"
        case .russian: return "↺ Обновить сейчас"
        }
    }
    
    static var checkForUpdates: String {
        switch lang {
        case .english: return "Check for updates..."
        case .spanish: return "Buscar actualizaciones..."
        case .french: return "Vérifier les mises à jour..."
        case .chinese: return "检查更新..."
        case .japanese: return "アップデートを確認..."
        case .german: return "Nach Updates suchen..."
        case .vietnamese: return "Kiểm tra cập nhật..."
        case .italian: return "Verifica aggiornamenti..."
        case .portuguese: return "Procurar atualizações..."
        case .russian: return "Проверить обновления…"
        }
    }
    
    // MARK: - Utilities
    
    static var utilities: String {
        switch lang {
        case .english: return "Utilities"
        case .spanish: return "Utilidades"
        case .french: return "Utilitaires"
        case .chinese: return "实用工具"
        case .japanese: return "ユーティリティ"
        case .german: return "Dienstprogramme"
        case .vietnamese: return "Tiện ích"
        case .italian: return "Utilità"
        case .portuguese: return "Utilitários"
        case .russian: return "Утилиты"
        }
    }
    
    static var keyboardCleaning: String {
        switch lang {
        case .english: return "Keyboard Cleaning"
        case .spanish: return "Limpieza de teclado"
        case .french: return "Nettoyage du clavier"
        case .chinese: return "键盘清洁"
        case .japanese: return "キーボードクリーニング"
        case .german: return "Tastatur reinigen"
        case .vietnamese: return "Vệ sinh bàn phím"
        case .italian: return "Pulizia tastiera"
        case .portuguese: return "Limpeza do teclado"
        case .russian: return "Чистка клавиатуры"
        }
    }
    
    static var blockKeyboardInput: String {
        switch lang {
        case .english: return "Block keyboard input"
        case .spanish: return "Bloquear entrada del teclado"
        case .french: return "Bloquer les saisies clavier"
        case .chinese: return "屏蔽键盘输入"
        case .japanese: return "キーボード入力をブロック"
        case .german: return "Tastatureingaben blockieren"
        case .vietnamese: return "Chặn đầu vào bàn phím"
        case .italian: return "Blocca input da tastiera"
        case .portuguese: return "Bloquear entrada do teclado"
        case .russian: return "Заблокировать ввод с клавиатуры"
        }
    }
    
    static var keyboardCleaningSubtitle: String {
        switch lang {
        case .english: return "Blocks all keyboard input so you can clean your keys without triggering any actions"
        case .spanish: return "Bloquea toda la entrada del teclado para que puedas limpiar las teclas sin activar acciones"
        case .french: return "Bloque toutes les saisies clavier pour nettoyer vos touches sans déclencher d'actions"
        case .chinese: return "屏蔽所有键盘输入，让您清洁按键时不会触发任何操作"
        case .japanese: return "キーボード入力をすべてブロックし、キーを掃除してもアクションが実行されません"
        case .german: return "Blockiert alle Tastatureingaben, damit du die Tasten reinigen kannst, ohne Aktionen auszulösen"
        case .vietnamese: return "Chặn toàn bộ đầu vào bàn phím để bạn có thể vệ sinh phím mà không kích hoạt thao tác nào"
        case .italian: return "Blocca tutti gli input della tastiera per pulire i tasti senza attivare azioni"
        case .portuguese: return "Bloqueia toda entrada do teclado para você limpar as teclas sem disparar nenhuma ação"
        case .russian: return "Блокирует ввод с клавиатуры, чтобы можно было почистить клавиши без случайного выполнения команд"
        }
    }
    
    static var toggleCleaningMode: String {
        switch lang {
        case .english: return "Toggle Cleaning Mode"
        case .spanish: return "Alternar modo de limpieza"
        case .french: return "Activer le mode nettoyage"
        case .chinese: return "切换清洁模式"
        case .japanese: return "クリーニングモードの切替"
        case .german: return "Reinigungsmodus umschalten"
        case .vietnamese: return "Bật/tắt chế độ vệ sinh"
        case .italian: return "Attiva modalità pulizia"
        case .portuguese: return "Alternar modo de limpeza"
        case .russian: return "Переключить режим чистки"
        }
    }
    
    static var toggleCleaningModeSubtitle: String {
        switch lang {
        case .english: return "Keyboard shortcut to enable or disable keyboard cleaning mode"
        case .spanish: return "Atajo de teclado para activar o desactivar el modo de limpieza"
        case .french: return "Raccourci clavier pour activer ou désactiver le mode nettoyage"
        case .chinese: return "用于启用或禁用键盘清洁模式的快捷键"
        case .japanese: return "キーボードクリーニングモードの有効・無効を切り替えるショートカット"
        case .german: return "Tastenkombination zum Aktivieren oder Deaktivieren des Reinigungsmodus"
        case .vietnamese: return "Phím tắt để bật hoặc tắt chế độ vệ sinh bàn phím"
        case .italian: return "Scorciatoia da tastiera per attivare o disattivare la modalità pulizia"
        case .portuguese: return "Atalho para ativar ou desativar o modo de limpeza do teclado"
        case .russian: return "Сочетание клавиш для включения или выключения режима чистки клавиатуры"
        }
    }
    
    static var nextKeyboardSoundpack: String {
        switch lang {
        case .english: return "Next Keyboard Soundpack"
        case .spanish: return "Siguiente paquete de sonido de teclado"
        case .french: return "Pack de sons clavier suivant"
        case .chinese: return "下一个键盘音效包"
        case .japanese: return "次のキーボードサウンドパック"
        case .german: return "Nächstes Tastatur-Soundpack"
        case .vietnamese: return "Gói âm thanh bàn phím tiếp theo"
        case .italian: return "Pacchetto suoni tastiera successivo"
        case .portuguese: return "Próximo pacote de sons do teclado"
        case .russian: return "Следующий звуковой пакет клавиатуры"
        }
    }

    static var nextKeyboardSoundpackSubtitle: String {
        switch lang {
        case .english: return "Switch to the next keyboard soundpack in the menu list"
        case .spanish: return "Cambiar al siguiente paquete de sonido de teclado de la lista del menú"
        case .french: return "Passer au pack de sons clavier suivant dans la liste du menu"
        case .chinese: return "切换到菜单列表中的下一个键盘音效包"
        case .japanese: return "メニューの一覧で次のキーボードサウンドパックに切り替えます"
        case .german: return "Zum nächsten Tastatur-Soundpack in der Menüliste wechseln"
        case .vietnamese: return "Chuyển sang gói âm thanh bàn phím tiếp theo trong danh sách menu"
        case .italian: return "Passa al pacchetto suoni tastiera successivo nell'elenco del menu"
        case .portuguese: return "Mudar para o próximo pacote de sons do teclado na lista do menu"
        case .russian: return "Переключиться на следующий звуковой пакет клавиатуры в списке меню"
        }
    }

    static var previousKeyboardSoundpack: String {
        switch lang {
        case .english: return "Previous Keyboard Soundpack"
        case .spanish: return "Paquete de sonido de teclado anterior"
        case .french: return "Pack de sons clavier précédent"
        case .chinese: return "上一个键盘音效包"
        case .japanese: return "前のキーボードサウンドパック"
        case .german: return "Vorheriges Tastatur-Soundpack"
        case .vietnamese: return "Gói âm thanh bàn phím trước"
        case .italian: return "Pacchetto suoni tastiera precedente"
        case .portuguese: return "Pacote de sons do teclado anterior"
        case .russian: return "Предыдущий звуковой пакет клавиатуры"
        }
    }

    static var previousKeyboardSoundpackSubtitle: String {
        switch lang {
        case .english: return "Switch to the previous keyboard soundpack in the menu list"
        case .spanish: return "Cambiar al paquete de sonido de teclado anterior de la lista del menú"
        case .french: return "Revenir au pack de sons clavier précédent dans la liste du menu"
        case .chinese: return "切换到菜单列表中的上一个键盘音效包"
        case .japanese: return "メニューの一覧で前のキーボードサウンドパックに切り替えます"
        case .german: return "Zum vorherigen Tastatur-Soundpack in der Menüliste wechseln"
        case .vietnamese: return "Chuyển về gói âm thanh bàn phím trước trong danh sách menu"
        case .italian: return "Passa al pacchetto suoni tastiera precedente nell'elenco del menu"
        case .portuguese: return "Mudar para o pacote de sons do teclado anterior na lista do menu"
        case .russian: return "Переключиться на предыдущий звуковой пакет клавиатуры в списке меню"
        }
    }

    static var grantAccess: String {
        switch lang {
        case .english: return "Grant Access"
        case .spanish: return "Conceder acceso"
        case .french: return "Accorder l'accès"
        case .chinese: return "授予访问权限"
        case .japanese: return "アクセスを許可"
        case .german: return "Zugriff gewähren"
        case .vietnamese: return "Cấp quyền truy cập"
        case .italian: return "Concedi accesso"
        case .portuguese: return "Conceder acesso"
        case .russian: return "Предоставить доступ"
        }
    }
    
    static var missingPermissions: String {
        switch lang {
        case .english: return "⚠️ Missing Permissions"
        case .spanish: return "⚠️ Sin permisos"
        case .french: return "⚠️ Permissions manquantes"
        case .chinese: return "⚠️ 缺少权限"
        case .japanese: return "⚠️ 権限不足"
        case .german: return "⚠️ Keine Berechtigungen"
        case .vietnamese: return "⚠️ Thiếu quyền truy cập"
        case .italian: return "⚠️ Permessi mancanti"
        case .portuguese: return "⚠️ Permissões ausentes"
        case .russian: return "⚠️ Отсутствуют разрешения"
        }
    }
    
    static func keysBlocked(by app: String?) -> String {
        switch lang {
        case .english: return "⚠️ \(app ?? "Another app") is blocking key sounds"
        case .spanish: return "⚠️ \(app ?? "Otra app") está bloqueando los sonidos de las teclas"
        case .french: return "⚠️ \(app ?? "Une autre app") bloque les sons des touches"
        case .chinese: return "⚠️ \(app ?? "其他应用") 正在阻止按键声音"
        case .japanese: return "⚠️ \(app ?? "別のアプリ")がキーのサウンドをブロックしています"
        case .german: return "⚠️ \(app ?? "Eine andere App") blockiert die Tastentöne"
        case .vietnamese: return "⚠️ \(app ?? "Ứng dụng khác") đang chặn âm phím"
        case .italian: return "⚠️ \(app ?? "Un'altra app") sta bloccando i suoni dei tasti"
        case .portuguese: return "⚠️ \(app ?? "Outro app") está bloqueando os sons das teclas"
        case .russian: return "⚠️ \(app ?? "Другое приложение") блокирует звуки клавиш"
        }
    }
    
    static var keysBlockedTooltip: String {
        switch lang {
        case .english: return "This app has Secure Input on, usually for a password field. macOS hides your keys from Thock until it is turned off. Modifier keys still make sounds."
        case .spanish: return "Esta app tiene activada la entrada segura, normalmente por un campo de contraseña. macOS oculta las teclas a Thock hasta que se desactive. Las teclas modificadoras siguen sonando."
        case .french: return "Cette app a activé la saisie sécurisée, généralement pour un champ de mot de passe. macOS masque les touches à Thock jusqu'à sa désactivation. Les touches de modification restent sonores."
        case .chinese: return "该应用已开启安全输入，通常是因为密码框。关闭之前，macOS 不会让 Thock 看到按键。修饰键仍有声音。"
        case .japanese: return "このアプリはセキュア入力をオンにしています（通常はパスワード欄）。オフになるまでmacOSはキー入力をThockに渡しません。修飾キーの音は鳴ります。"
        case .german: return "Diese App hat die sichere Eingabe aktiviert, meist wegen eines Passwortfelds. Bis sie deaktiviert wird, verbirgt macOS die Tasten vor Thock. Modifikator-Tasten sind weiterhin zu hören."
        case .vietnamese: return "Ứng dụng này đang bật chế độ nhập bảo mật, thường do ô mật khẩu. macOS ẩn các phím khỏi Thock cho đến khi chế độ này tắt. Phím chức năng vẫn có âm."
        case .italian: return "Questa app ha attivato l'inserimento sicuro, di solito per un campo password. macOS nasconde i tasti a Thock finché non viene disattivato. I tasti modificatori suonano comunque."
        case .portuguese: return "Este app ativou a entrada segura, geralmente por um campo de senha. O macOS oculta as teclas do Thock até ela ser desativada. As teclas modificadoras continuam com som."
        case .russian: return "Это приложение включило безопасный ввод, обычно из-за поля пароля. Пока он включён, macOS скрывает нажатия от Thock. Клавиши-модификаторы продолжают звучать."
        }
    }
    
    static var openDocs: String {
        switch lang {
        case .english: return "Open docs"
        case .spanish: return "Abrir docs"
        case .french: return "Ouvrir les docs"
        case .chinese: return "打开文档"
        case .japanese: return "Docsを開く"
        case .german: return "Docs öffnen"
        case .vietnamese: return "Mở tài liệu"
        case .italian: return "Apri docs"
        case .portuguese: return "Abrir documentação"
        case .russian: return "Открыть документацию"
        }
    }

    // MARK: - Key Overlay

    static var keyOverlay: String {
        switch lang {
        case .english: return "Key Overlay"
        case .spanish: return "Teclado flotante"
        case .french: return "Clavier flottant"
        case .chinese: return "键盘可视化"
        case .japanese: return "キーオーバーレイ"
        case .german: return "Tastatur-Overlay"
        case .vietnamese: return "Hiển thị phím"
        case .italian: return "Overlay tastiera"
        case .portuguese: return "Teclado flutuante"
        case .russian: return "Экранная клавиатура"
        }
    }

    static var keyOverlayMenu: String {
        switch lang {
        case .english: return "Key Overlay…"
        case .spanish: return "Teclado flotante…"
        case .french: return "Clavier flottant…"
        case .chinese: return "键盘可视化…"
        case .japanese: return "キーオーバーレイ…"
        case .german: return "Tastatur-Overlay…"
        case .vietnamese: return "Hiển thị phím…"
        case .italian: return "Overlay tastiera…"
        case .portuguese: return "Teclado flutuante…"
        case .russian: return "Экранная клавиатура…"
        }
    }

    static var keyOverlayShow: String {
        switch lang {
        case .english: return "Enable Key Overlay"
        case .spanish: return "Activar visualización de teclas"
        case .french: return "Activer la visualisation des touches"
        case .chinese: return "启用键盘可视化"
        case .japanese: return "キーオーバーレイを有効化"
        case .german: return "Tastatur-Overlay aktivieren"
        case .vietnamese: return "Bật hiển thị phím"
        case .italian: return "Attiva overlay tasti"
        case .portuguese: return "Ativar sobreposição de teclas"
        case .russian: return "Включить отображение клавиш"
        }
    }

    static var keyOverlayShowSubtitle: String {
        switch lang {
        case .english: return "Visualizes the keys you press"
        case .spanish: return "Muestra las teclas que pulsas"
        case .french: return "Visualise les touches pressées"
        case .chinese: return "实时显示按下的键"
        case .japanese: return "押したキーを表示"
        case .german: return "Zeigt gedrückte Tasten an"
        case .vietnamese: return "Hiển thị phím bạn nhấn"
        case .italian: return "Mostra i tasti che premi"
        case .portuguese: return "Mostra as teclas que você pressiona"
        case .russian: return "Показывает нажимаемые клавиши"
        }
    }

    static var keyOverlayClickThrough: String {
        switch lang {
        case .english: return "Click Through"
        case .spanish: return "Clic a través"
        case .french: return "Clic à travers"
        case .chinese: return "点击穿透"
        case .japanese: return "クリックを透過"
        case .german: return "Klickdurchlässig"
        case .vietnamese: return "Nhấp xuyên qua"
        case .italian: return "Clic attraverso"
        case .portuguese: return "Clique através"
        case .russian: return "Прозрачность для кликов"
        }
    }

    static var keyOverlayClickThroughSubtitle: String {
        switch lang {
        case .english: return "Mouse ignores the keyboard; show the control bar (assign a shortcut in Settings) to drag it"
        case .spanish: return "El ratón ignora el teclado; muestra la barra de control (asigna un atajo en Ajustes) para arrastrarlo"
        case .french: return "La souris ignore le clavier ; affichez la barre de contrôle (assignez un raccourci dans Réglages) pour le déplacer"
        case .chinese: return "开启后鼠标完全忽略小键盘；可先在设置中为控制条指定快捷键，呼出后即可拖动"
        case .japanese: return "マウス操作を受け付けません。設定でショートカットを割り当て、コントロールバーを表示してドラッグできます"
        case .german: return "Maus ignoriert die Tastatur; Steuerleiste einblenden (Kurzbefehl in den Einstellungen zuweisen) zum Verschieben"
        case .vietnamese: return "Chuột bỏ qua bàn phím; hiện thanh điều khiển (gán phím tắt trong Cài đặt) để kéo"
        case .italian: return "Il mouse ignora la tastiera; mostra la barra di controllo (assegna una scorciatoia in Impostazioni) per trascinarla"
        case .portuguese: return "O mouse ignora o teclado; mostre a barra de controle (atribua um atalho em Ajustes) para arrastá-lo"
        case .russian: return "Мышь игнорирует клавиатуру; откройте панель управления (назначьте сочетание в Настройках) для перетаскивания"
        }
    }

    static var keyOverlayLightTheme: String {
        switch lang {
        case .english: return "Light Theme"
        case .spanish: return "Tema claro"
        case .french: return "Thème clair"
        case .chinese: return "浅色主题"
        case .japanese: return "ライトテーマ"
        case .german: return "Helles Thema"
        case .vietnamese: return "Giao diện sáng"
        case .italian: return "Tema chiaro"
        case .portuguese: return "Tema claro"
        case .russian: return "Светлая тема"
        }
    }

    static var keyOverlayLightThemeSubtitle: String {
        switch lang {
        case .english: return "White keyboard style"
        case .spanish: return "Estilo de teclado blanco"
        case .french: return "Style de clavier blanc"
        case .chinese: return "白底键盘样式"
        case .japanese: return "白背景のキーボード"
        case .german: return "Weißer Tastatur-Stil"
        case .vietnamese: return "Kiểu bàn phím nền trắng"
        case .italian: return "Stile tastiera bianca"
        case .portuguese: return "Estilo de teclado branco"
        case .russian: return "Белый стиль клавиатуры"
        }
    }

    static var keyOverlayScale: String {
        switch lang {
        case .english: return "Scale"
        case .spanish: return "Escala"
        case .french: return "Échelle"
        case .chinese: return "缩放"
        case .japanese: return "拡大縮小"
        case .german: return "Skalierung"
        case .vietnamese: return "Tỷ lệ"
        case .italian: return "Scala"
        case .portuguese: return "Escala"
        case .russian: return "Масштаб"
        }
    }

    static var keyOverlayOpacity: String {
        switch lang {
        case .english: return "Opacity"
        case .spanish: return "Opacidad"
        case .french: return "Opacité"
        case .chinese: return "不透明度"
        case .japanese: return "不透明度"
        case .german: return "Deckkraft"
        case .vietnamese: return "Độ mờ"
        case .italian: return "Opacità"
        case .portuguese: return "Opacidade"
        case .russian: return "Непрозрачность"
        }
    }

    static var keyOverlayPosition: String {
        switch lang {
        case .english: return "Position"
        case .spanish: return "Posición"
        case .french: return "Position"
        case .chinese: return "位置"
        case .japanese: return "位置"
        case .german: return "Position"
        case .vietnamese: return "Vị trí"
        case .italian: return "Posizione"
        case .portuguese: return "Posição"
        case .russian: return "Положение"
        }
    }

    static var keyOverlayPositionSubtitle: String {
        switch lang {
        case .english: return "Long-press the keyboard to drag it, or use the control bar shortcut"
        case .spanish: return "Mantén pulsado el teclado para arrastrarlo, o usa el atajo de la barra de control"
        case .french: return "Maintenez le clavier pour le déplacer, ou utilisez le raccourci de la barre de contrôle"
        case .chinese: return "长按小键盘拖动；或使用控制条快捷键呼出后拖动"
        case .japanese: return "キーボードを長押ししてドラッグ、またはコントロールバーのショートカットを使用"
        case .german: return "Tastatur gedrückt halten zum Verschieben oder den Steuerleisten-Kurzbefehl nutzen"
        case .vietnamese: return "Nhấn giữ bàn phím để kéo, hoặc dùng phím tắt thanh điều khiển"
        case .italian: return "Tieni premuta la tastiera per trascinarla, o usa la scorciatoia della barra di controllo"
        case .portuguese: return "Pressione e segure o teclado para arrastá-lo, ou use o atalho da barra de controle"
        case .russian: return "Удерживайте клавиатуру для перетаскивания или используйте сочетание панели управления"
        }
    }

    static var keyOverlayResetPosition: String {
        switch lang {
        case .english: return "Reset Position"
        case .spanish: return "Restablecer posición"
        case .french: return "Réinitialiser la position"
        case .chinese: return "重置位置"
        case .japanese: return "位置をリセット"
        case .german: return "Position zurücksetzen"
        case .vietnamese: return "Đặt lại vị trí"
        case .italian: return "Ripristina posizione"
        case .portuguese: return "Redefinir posição"
        case .russian: return "Сбросить положение"
        }
    }

    static var keyOverlayZoomIn: String {
        switch lang {
        case .english: return "Zoom In"
        case .spanish: return "Ampliar"
        case .french: return "Agrandir"
        case .chinese: return "放大"
        case .japanese: return "拡大"
        case .german: return "Vergrößern"
        case .vietnamese: return "Phóng to"
        case .italian: return "Ingrandisci"
        case .portuguese: return "Ampliar"
        case .russian: return "Увеличить"
        }
    }

    static var keyOverlayZoomOut: String {
        switch lang {
        case .english: return "Zoom Out"
        case .spanish: return "Reducir"
        case .french: return "Réduire"
        case .chinese: return "缩小"
        case .japanese: return "縮小"
        case .german: return "Verkleinern"
        case .vietnamese: return "Thu nhỏ"
        case .italian: return "Riduci"
        case .portuguese: return "Reduzir"
        case .russian: return "Уменьшить"
        }
    }

    static var keyOverlayOpacityUp: String {
        switch lang {
        case .english: return "Increase Opacity"
        case .spanish: return "Aumentar opacidad"
        case .french: return "Augmenter l'opacité"
        case .chinese: return "提高不透明度"
        case .japanese: return "不透明度を上げる"
        case .german: return "Deckkraft erhöhen"
        case .vietnamese: return "Tăng độ mờ"
        case .italian: return "Aumenta opacità"
        case .portuguese: return "Aumentar opacidade"
        case .russian: return "Увеличить непрозрачность"
        }
    }

    static var keyOverlayOpacityDown: String {
        switch lang {
        case .english: return "Decrease Opacity"
        case .spanish: return "Reducir opacidad"
        case .french: return "Réduire l'opacité"
        case .chinese: return "降低不透明度"
        case .japanese: return "不透明度を下げる"
        case .german: return "Deckkraft verringern"
        case .vietnamese: return "Giảm độ mờ"
        case .italian: return "Riduci opacità"
        case .portuguese: return "Reduzir opacidade"
        case .russian: return "Уменьшить непрозрачность"
        }
    }

    static var keyOverlayDone: String {
        switch lang {
        case .english: return "Done"
        case .spanish: return "Listo"
        case .french: return "Terminé"
        case .chinese: return "完成"
        case .japanese: return "完了"
        case .german: return "Fertig"
        case .vietnamese: return "Xong"
        case .italian: return "Fine"
        case .portuguese: return "Concluído"
        case .russian: return "Готово"
        }
    }

    static var keyOverlayThemeToggle: String {
        switch lang {
        case .english: return "Toggle light/dark theme"
        case .spanish: return "Cambiar tema claro/oscuro"
        case .french: return "Basculer thème clair/sombre"
        case .chinese: return "切换浅色/深色主题"
        case .japanese: return "ライト/ダークテーマ切替"
        case .german: return "Helles/dunkles Thema wechseln"
        case .vietnamese: return "Chuyển giao diện sáng/tối"
        case .italian: return "Cambia tema chiaro/scuro"
        case .portuguese: return "Alternar tema claro/escuro"
        case .russian: return "Переключить светлую/тёмную тему"
        }
    }

    static var keyOverlayClickThroughOnHint: String {
        switch lang {
        case .english: return "Click-through on (click to disable)"
        case .spanish: return "Clic a través activado (clic para desactivar)"
        case .french: return "Clic à travers activé (cliquer pour désactiver)"
        case .chinese: return "点击穿透已开（点击关闭）"
        case .japanese: return "クリック透過オン（クリックでオフ）"
        case .german: return "Klickdurchlässig an (Klick zum Aus)"
        case .vietnamese: return "Đang bật nhấp xuyên (nhấp để tắt)"
        case .italian: return "Clic attraverso attivo (clic per disattivare)"
        case .portuguese: return "Clique através ativado (clique para desativar)"
        case .russian: return "Клики сквозь: вкл (нажмите, чтобы выкл)"
        }
    }

    static var keyOverlayClickThroughOffHint: String {
        switch lang {
        case .english: return "Click-through off (click to enable)"
        case .spanish: return "Clic a través desactivado (clic para activar)"
        case .french: return "Clic à travers désactivé (cliquer pour activer)"
        case .chinese: return "点击穿透已关（点击开启）"
        case .japanese: return "クリック透過オフ（クリックでオン）"
        case .german: return "Klickdurchlässig aus (Klick zum An)"
        case .vietnamese: return "Đang tắt nhấp xuyên (nhấp để bật)"
        case .italian: return "Clic attraverso disattivato (clic per attivare)"
        case .portuguese: return "Clique através desativado (clique para ativar)"
        case .russian: return "Клики сквозь: выкл (нажмите, чтобы вкл)"
        }
    }

    static var keyOverlayShortcutSubtitle: String {
        switch lang {
        case .english: return "Show/hide the floating keyboard (default ⌃⌥K)"
        case .spanish: return "Mostrar/ocultar el teclado flotante (⌃⌥K por defecto)"
        case .french: return "Afficher/masquer le clavier flottant (⌃⌥K par défaut)"
        case .chinese: return "显示/隐藏悬浮小键盘（默认 ⌃⌥K）"
        case .japanese: return "フローティングキーボードの表示/非表示（デフォルト⌃⌥K）"
        case .german: return "Schwebende Tastatur ein-/ausblenden (Standard ⌃⌥K)"
        case .vietnamese: return "Hiện/ẩn bàn phím nổi (mặc định ⌃⌥K)"
        case .italian: return "Mostra/nascondi la tastiera fluttuante (predefinito ⌃⌥K)"
        case .portuguese: return "Mostrar/ocultar o teclado flutuante (padrão ⌃⌥K)"
        case .russian: return "Показать/скрыть экранную клавиатуру (по умолчанию ⌃⌥K)"
        }
    }

    static var keyOverlayControls: String {
        switch lang {
        case .english: return "Keyboard Control Bar"
        case .spanish: return "Barra de control del teclado"
        case .french: return "Barre de contrôle du clavier"
        case .chinese: return "键盘控制条"
        case .japanese: return "キーボードコントロールバー"
        case .german: return "Tastatur-Steuerleiste"
        case .vietnamese: return "Thanh điều khiển bàn phím"
        case .italian: return "Barra di controllo tastiera"
        case .portuguese: return "Barra de controle do teclado"
        case .russian: return "Панель управления клавиатурой"
        }
    }

    static var keyOverlayControlsSubtitle: String {
        switch lang {
        case .english: return "Summon/dismiss the control bar (default ⌃⌥L)"
        case .spanish: return "Mostrar/ocultar la barra de control (⌃⌥L por defecto)"
        case .french: return "Afficher/masquer la barre de contrôle (⌃⌥L par défaut)"
        case .chinese: return "呼出/收起键盘可视化的控制条（默认 ⌃⌥L）"
        case .japanese: return "コントロールバーの表示/非表示（デフォルト⌃⌥L）"
        case .german: return "Steuerleiste ein-/ausblenden (Standard ⌃⌥L)"
        case .vietnamese: return "Hiện/ẩn thanh điều khiển (mặc định ⌃⌥L)"
        case .italian: return "Mostra/nascondi la barra di controllo (predefinito ⌃⌥L)"
        case .portuguese: return "Mostrar/ocultar a barra de controle (padrão ⌃⌥L)"
        case .russian: return "Показать/скрыть панель управления (по умолчанию ⌃⌥L)"
        }
    }

    static var keyOverlayDisplayMode: String {
        switch lang {
        case .english: return "Display Mode"
        case .spanish: return "Modo de visualización"
        case .french: return "Mode d'affichage"
        case .chinese: return "显示模式"
        case .japanese: return "表示モード"
        case .german: return "Anzeigemodus"
        case .vietnamese: return "Chế độ hiển thị"
        case .italian: return "Modalità di visualizzazione"
        case .portuguese: return "Modo de exibição"
        case .russian: return "Режим отображения"
        }
    }

    static var keyOverlayDisplayModeSubtitle: String {
        switch lang {
        case .english: return "Show pressed keys briefly at the center of the screen instead of the full keyboard"
        case .spanish: return "Muestra las teclas pulsadas brevemente en el centro de la pantalla en lugar del teclado completo"
        case .french: return "Affiche brièvement les touches pressées au centre de l'écran au lieu du clavier complet"
        case .chinese: return "不显示完整键盘，按下的键在屏幕中央短暂显示"
        case .japanese: return "フルキーボードの代わりに押したキーを画面中央に一瞬表示"
        case .german: return "Zeigt gedrückte Tasten kurz in der Bildschirmmitte statt der ganzen Tastatur"
        case .vietnamese: return "Hiển thị phím đang nhấn ngắn gọn ở giữa màn hình thay vì bàn phím đầy đủ"
        case .italian: return "Mostra brevemente i tasti premuti al centro dello schermo invece della tastiera completa"
        case .portuguese: return "Mostra brevemente as teclas pressionadas no centro da tela em vez do teclado completo"
        case .russian: return "Кратко показывает нажатые клавиши в центре экрана вместо полной клавиатуры"
        }
    }

    static var keyOverlayModeKeyboard: String {
        switch lang {
        case .english: return "Full Keyboard"
        case .spanish: return "Teclado completo"
        case .french: return "Clavier complet"
        case .chinese: return "完整键盘"
        case .japanese: return "フルキーボード"
        case .german: return "Ganze Tastatur"
        case .vietnamese: return "Bàn phím đầy đủ"
        case .italian: return "Tastiera completa"
        case .portuguese: return "Teclado completo"
        case .russian: return "Полная клавиатура"
        }
    }

    static var keyOverlayModeHud: String {
        switch lang {
        case .english: return "Key HUD"
        case .spanish: return "HUD de teclas"
        case .french: return "HUD des touches"
        case .chinese: return "按键提示"
        case .japanese: return "キーHUD"
        case .german: return "Tasten-HUD"
        case .vietnamese: return "HUD phím"
        case .italian: return "HUD tasti"
        case .portuguese: return "HUD de teclas"
        case .russian: return "HUD клавиш"
        }
    }

    static var keyOverlayHudPosition: String {
        switch lang {
        case .english: return "HUD Position"
        case .spanish: return "Posición del HUD"
        case .french: return "Position du HUD"
        case .chinese: return "按键提示位置"
        case .japanese: return "HUDの位置"
        case .german: return "HUD-Position"
        case .vietnamese: return "Vị trí HUD"
        case .italian: return "Posizione HUD"
        case .portuguese: return "Posição do HUD"
        case .russian: return "Положение HUD"
        }
    }

    static var keyOverlayHudPositionSubtitle: String {
        switch lang {
        case .english: return "Where the pressed keys appear on screen"
        case .spanish: return "Dónde aparecen las teclas pulsadas en la pantalla"
        case .french: return "Emplacement des touches pressées à l'écran"
        case .chinese: return "按下的键显示在屏幕的哪个位置"
        case .japanese: return "押したキーを画面のどこに表示するか"
        case .german: return "Wo gedrückte Tasten auf dem Bildschirm erscheinen"
        case .vietnamese: return "Vị trí hiển thị phím trên màn hình"
        case .italian: return "Dove appaiono i tasti premuti sullo schermo"
        case .portuguese: return "Onde as teclas pressionadas aparecem na tela"
        case .russian: return "Где на экране отображаются нажатые клавиши"
        }
    }

    // MARK: - Onboarding
    static var onboardingWelcomeTitle: String {
        switch lang {
        case .english: return "Welcome to Thock"
        case .spanish: return "Bienvenido a Thock"
        case .french: return "Bienvenue dans Thock"
        case .chinese: return "欢迎使用 Thock"
        case .japanese: return "Thock へようこそ"
        case .german: return "Willkommen bei Thock"
        case .vietnamese: return "Chào mừng đến với Thock"
        case .italian: return "Benvenuto in Thock"
        case .portuguese: return "Bem-vindo ao Thock"
        case .russian: return "Добро пожаловать в Thock"
        }
    }

    static var onboardingWelcomeBody: String {
        switch lang {
        case .english: return "Every key you press plays a real switch sound."
        case .spanish: return "Cada tecla que pulses suena como un switch real."
        case .french: return "Chaque touche pressée joue le son d'un vrai switch."
        case .chinese: return "你按下的每个键都会发出真实的轴体声音。"
        case .japanese: return "押したキーごとに本物のスイッチ音が鳴ります。"
        case .german: return "Jede Taste, die du drückst, klingt wie ein echter Switch."
        case .vietnamese: return "Mỗi phím bạn nhấn đều phát ra âm thanh switch thật."
        case .italian: return "Ogni tasto che premi suona come un vero switch."
        case .portuguese: return "Cada tecla que você pressiona toca o som de um switch real."
        case .russian: return "Каждая нажатая клавиша звучит как настоящий свитч."
        }
    }

    static var onboardingStartTyping: String {
        switch lang {
        case .english: return "Start typing…"
        case .spanish: return "Empieza a escribir…"
        case .french: return "Commencez à taper…"
        case .chinese: return "开始输入…"
        case .japanese: return "入力してみてください…"
        case .german: return "Fang an zu tippen…"
        case .vietnamese: return "Hãy bắt đầu gõ…"
        case .italian: return "Inizia a digitare…"
        case .portuguese: return "Comece a digitar…"
        case .russian: return "Начните печатать…"
        }
    }

    static var onboardingKeystrokes: String {
        switch lang {
        case .english: return "Keystrokes"
        case .spanish: return "Pulsaciones"
        case .french: return "Frappes"
        case .chinese: return "按键"
        case .japanese: return "キー入力"
        case .german: return "Tastenanschläge"
        case .vietnamese: return "Lần nhấn phím"
        case .italian: return "Battiture"
        case .portuguese: return "Teclas pressionadas"
        case .russian: return "Нажатия клавиш"
        }
    }

    static var onboardingDownloadingFirstSound: String {
        switch lang {
        case .english: return "Downloading your first sound…"
        case .spanish: return "Descargando tu primer sonido…"
        case .french: return "Téléchargement de votre premier son…"
        case .chinese: return "正在下载你的第一个声音…"
        case .japanese: return "最初のサウンドをダウンロード中…"
        case .german: return "Dein erster Sound wird geladen…"
        case .vietnamese: return "Đang tải âm thanh đầu tiên…"
        case .italian: return "Download del tuo primo suono…"
        case .portuguese: return "Baixando seu primeiro som…"
        case .russian: return "Загрузка первого звука…"
        }
    }

    static var onboardingCantDownloadSounds: String {
        switch lang {
        case .english: return "Can’t download sounds right now."
        case .spanish: return "No se pueden descargar sonidos ahora."
        case .french: return "Impossible de télécharger les sons pour le moment."
        case .chinese: return "暂时无法下载声音。"
        case .japanese: return "現在サウンドをダウンロードできません。"
        case .german: return "Sounds können gerade nicht geladen werden."
        case .vietnamese: return "Hiện không thể tải âm thanh."
        case .italian: return "Impossibile scaricare i suoni al momento."
        case .portuguese: return "Não é possível baixar sons agora."
        case .russian: return "Сейчас не удаётся загрузить звуки."
        }
    }

    static var onboardingTryAgain: String {
        switch lang {
        case .english: return "Try Again"
        case .spanish: return "Reintentar"
        case .french: return "Réessayer"
        case .chinese: return "重试"
        case .japanese: return "再試行"
        case .german: return "Erneut versuchen"
        case .vietnamese: return "Thử lại"
        case .italian: return "Riprova"
        case .portuguese: return "Tentar novamente"
        case .russian: return "Повторить"
        }
    }

    static var onboardingChooseSoundTitle: String {
        switch lang {
        case .english: return "Choose a sound"
        case .spanish: return "Elige un sonido"
        case .french: return "Choisissez un son"
        case .chinese: return "选择声音"
        case .japanese: return "サウンドを選択"
        case .german: return "Wähle einen Sound"
        case .vietnamese: return "Chọn âm thanh"
        case .italian: return "Scegli un suono"
        case .portuguese: return "Escolha um som"
        case .russian: return "Выберите звук"
        }
    }

    static var onboardingChooseSoundBody: String {
        switch lang {
        case .english: return "Navigate with ↑ and ↓. Click to download."
        case .spanish: return "Navega con ↑ y ↓. Haz clic para descargar."
        case .french: return "Naviguez avec ↑ et ↓. Cliquez pour télécharger."
        case .chinese: return "用 ↑ 和 ↓ 浏览。点按即可下载。"
        case .japanese: return "↑ と ↓ で移動。クリックでダウンロード。"
        case .german: return "Mit ↑ und ↓ navigieren. Zum Laden klicken."
        case .vietnamese: return "Di chuyển bằng ↑ và ↓. Nhấp để tải về."
        case .italian: return "Naviga con ↑ e ↓. Fai clic per scaricare."
        case .portuguese: return "Navegue com ↑ e ↓. Clique para baixar."
        case .russian: return "Перемещайтесь с помощью ↑ и ↓. Нажмите, чтобы скачать."
        }
    }

    static var onboardingLoadingSoundpacks: String {
        switch lang {
        case .english: return "Loading soundpacks…"
        case .spanish: return "Cargando paquetes de sonido…"
        case .french: return "Chargement des packs de sons…"
        case .chinese: return "正在加载声音包…"
        case .japanese: return "サウンドパックを読み込み中…"
        case .german: return "Soundpacks werden geladen…"
        case .vietnamese: return "Đang tải gói âm thanh…"
        case .italian: return "Caricamento dei pacchetti audio…"
        case .portuguese: return "Carregando pacotes de som…"
        case .russian: return "Загрузка звуковых пакетов…"
        }
    }

    static var onboardingNoSoundpacks: String {
        switch lang {
        case .english: return "No soundpacks available right now."
        case .spanish: return "No hay paquetes de sonido disponibles ahora."
        case .french: return "Aucun pack de sons disponible pour le moment."
        case .chinese: return "暂无可用的声音包。"
        case .japanese: return "現在利用できるサウンドパックはありません。"
        case .german: return "Gerade sind keine Soundpacks verfügbar."
        case .vietnamese: return "Hiện chưa có gói âm thanh nào."
        case .italian: return "Nessun pacchetto audio disponibile al momento."
        case .portuguese: return "Nenhum pacote de som disponível agora."
        case .russian: return "Сейчас нет доступных звуковых пакетов."
        }
    }

    static var onboardingDownload: String {
        switch lang {
        case .english: return "Download"
        case .spanish: return "Descargar"
        case .french: return "Télécharger"
        case .chinese: return "下载"
        case .japanese: return "ダウンロード"
        case .german: return "Laden"
        case .vietnamese: return "Tải về"
        case .italian: return "Scarica"
        case .portuguese: return "Baixar"
        case .russian: return "Скачать"
        }
    }

    static var onboardingSelected: String {
        switch lang {
        case .english: return "Selected"
        case .spanish: return "Seleccionado"
        case .french: return "Sélectionné"
        case .chinese: return "已选择"
        case .japanese: return "選択中"
        case .german: return "Ausgewählt"
        case .vietnamese: return "Đã chọn"
        case .italian: return "Selezionato"
        case .portuguese: return "Selecionado"
        case .russian: return "Выбрано"
        }
    }

    static var onboardingNotDownloaded: String {
        switch lang {
        case .english: return "Not downloaded"
        case .spanish: return "No descargado"
        case .french: return "Non téléchargé"
        case .chinese: return "未下载"
        case .japanese: return "未ダウンロード"
        case .german: return "Nicht geladen"
        case .vietnamese: return "Chưa tải"
        case .italian: return "Non scaricato"
        case .portuguese: return "Não baixado"
        case .russian: return "Не загружено"
        }
    }

    static var onboardingAccessTitle: String {
        switch lang {
        case .english: return "Allow Input Monitoring access"
        case .spanish: return "Permitir la monitorización de entrada"
        case .french: return "Autoriser la surveillance de l'entrée"
        case .chinese: return "允许输入监控"
        case .japanese: return "入力監視を許可"
        case .german: return "Eingabeüberwachung erlauben"
        case .vietnamese: return "Cho phép quyền Giám sát đầu vào"
        case .italian: return "Consenti il monitoraggio input"
        case .portuguese: return "Permitir o Monitoramento de Entrada"
        case .russian: return "Разрешите мониторинг ввода"
        }
    }

    static var onboardingAccessBody: String {
        switch lang {
        case .english: return "Thock only reads key events. It never records, stores, or transmits your keystrokes."
        case .spanish: return "Thock solo lee eventos de teclado. Nunca graba, guarda ni transmite tus pulsaciones."
        case .french: return "Thock lit uniquement les événements clavier. Il n'enregistre, ne stocke et ne transmet jamais vos frappes."
        case .chinese: return "Thock 只读取按键事件，绝不会记录、存储或传输你的按键内容。"
        case .japanese: return "Thock はキーイベントのみを読み取ります。キー入力を記録・保存・送信することはありません。"
        case .german: return "Thock liest nur Tastenereignisse. Deine Tastenanschläge werden nie aufgezeichnet, gespeichert oder übertragen."
        case .vietnamese: return "Thock chỉ đọc sự kiện phím. Thock không bao giờ ghi lại, lưu trữ hay truyền đi các lần gõ phím của bạn."
        case .italian: return "Thock legge solo gli eventi della tastiera. Non registra, memorizza né trasmette mai le tue battiture."
        case .portuguese: return "O Thock só lê eventos de teclado. Ele nunca grava, armazena ou transmite o que você digita."
        case .russian: return "Thock считывает только события клавиш. Он никогда не записывает, не хранит и не передаёт ваши нажатия."
        }
    }

    static var onboardingOpenSystemSettings: String {
        switch lang {
        case .english: return "Open System Settings"
        case .spanish: return "Abre Ajustes del Sistema"
        case .french: return "Ouvrez Réglages Système"
        case .chinese: return "打开系统设置"
        case .japanese: return "システム設定を開く"
        case .german: return "Systemeinstellungen öffnen"
        case .vietnamese: return "Mở Cài đặt hệ thống"
        case .italian: return "Apri Impostazioni di Sistema"
        case .portuguese: return "Abra os Ajustes do Sistema"
        case .russian: return "Откройте Системные настройки"
        }
    }

    static var onboardingAccessPath: String {
        switch lang {
        case .english: return "Privacy & Security › Input Monitoring"
        case .spanish: return "Privacidad y seguridad › Monitorización de entrada"
        case .french: return "Confidentialité et sécurité › Surveillance de l'entrée"
        case .chinese: return "隐私与安全性 › 输入监控"
        case .japanese: return "プライバシーとセキュリティ › 入力監視"
        case .german: return "Datenschutz & Sicherheit › Eingabeüberwachung"
        case .vietnamese: return "Quyền riêng tư & Bảo mật › Giám sát đầu vào"
        case .italian: return "Privacy e sicurezza › Monitoraggio input"
        case .portuguese: return "Privacidade e Segurança › Monitoramento de Entrada"
        case .russian: return "Конфиденциальность и безопасность › Мониторинг ввода"
        }
    }

    static var onboardingTurnOnThock: String {
        switch lang {
        case .english: return "Turn on Thock"
        case .spanish: return "Activa Thock"
        case .french: return "Activez Thock"
        case .chinese: return "打开 Thock"
        case .japanese: return "Thock をオンにする"
        case .german: return "Thock einschalten"
        case .vietnamese: return "Bật Thock"
        case .italian: return "Attiva Thock"
        case .portuguese: return "Ative o Thock"
        case .russian: return "Включите Thock"
        }
    }

    static var onboardingFlipSwitch: String {
        switch lang {
        case .english: return "Flip the switch next to Thock"
        case .spanish: return "Activa el interruptor junto a Thock"
        case .french: return "Activez l'interrupteur à côté de Thock"
        case .chinese: return "打开 Thock 旁边的开关"
        case .japanese: return "Thock の横のスイッチをオンにします"
        case .german: return "Den Schalter neben Thock aktivieren"
        case .vietnamese: return "Bật công tắc bên cạnh Thock"
        case .italian: return "Attiva l'interruttore accanto a Thock"
        case .portuguese: return "Ative a chave ao lado do Thock"
        case .russian: return "Включите переключатель рядом с Thock"
        }
    }

    static var onboardingHearEverywhere: String {
        switch lang {
        case .english: return "Hear it everywhere"
        case .spanish: return "Escúchalo en todas partes"
        case .french: return "Entendez-le partout"
        case .chinese: return "处处可听"
        case .japanese: return "どこでも鳴らす"
        case .german: return "Überall hören"
        case .vietnamese: return "Nghe ở mọi nơi"
        case .italian: return "Ascoltalo ovunque"
        case .portuguese: return "Ouça em todo lugar"
        case .russian: return "Слышно везде"
        }
    }

    static var onboardingStepCompleted: String {
        switch lang {
        case .english: return "Done"
        case .spanish: return "Hecho"
        case .french: return "Terminé"
        case .chinese: return "已完成"
        case .japanese: return "完了"
        case .german: return "Erledigt"
        case .vietnamese: return "Đã xong"
        case .italian: return "Fatto"
        case .portuguese: return "Concluído"
        case .russian: return "Готово"
        }
    }

    static var onboardingStepNotCompleted: String {
        switch lang {
        case .english: return "Not done"
        case .spanish: return "Pendiente"
        case .french: return "Non terminé"
        case .chinese: return "未完成"
        case .japanese: return "未完了"
        case .german: return "Offen"
        case .vietnamese: return "Chưa xong"
        case .italian: return "Da fare"
        case .portuguese: return "Pendente"
        case .russian: return "Не выполнено"
        }
    }

    static var onboardingDoneTitle: String {
        switch lang {
        case .english: return "You’re all set"
        case .spanish: return "Todo listo"
        case .french: return "Tout est prêt"
        case .chinese: return "一切就绪"
        case .japanese: return "準備完了"
        case .german: return "Alles bereit"
        case .vietnamese: return "Đã sẵn sàng"
        case .italian: return "Tutto pronto"
        case .portuguese: return "Tudo pronto"
        case .russian: return "Всё готово"
        }
    }

    static var onboardingDoneBody: String {
        switch lang {
        case .english: return "Thock lives in your menu bar. Here’s how to reach it."
        case .spanish: return "Thock vive en tu barra de menús. Así puedes acceder a él."
        case .french: return "Thock se trouve dans votre barre des menus. Voici comment y accéder."
        case .chinese: return "Thock 位于菜单栏中。以下是使用方法。"
        case .japanese: return "Thock はメニューバーにあります。使い方はこちら。"
        case .german: return "Thock wohnt in deiner Menüleiste. So erreichst du es."
        case .vietnamese: return "Thock nằm trên thanh menu. Đây là cách truy cập."
        case .italian: return "Thock si trova nella barra dei menu. Ecco come raggiungerlo."
        case .portuguese: return "O Thock fica na sua barra de menus. Veja como acessá-lo."
        case .russian: return "Thock находится в строке меню. Вот как им пользоваться."
        }
    }

    static var onboardingOpenThock: String {
        switch lang {
        case .english: return "Open Thock"
        case .spanish: return "Abrir Thock"
        case .french: return "Ouvrir Thock"
        case .chinese: return "打开 Thock"
        case .japanese: return "Thock を開く"
        case .german: return "Thock öffnen"
        case .vietnamese: return "Mở Thock"
        case .italian: return "Apri Thock"
        case .portuguese: return "Abrir o Thock"
        case .russian: return "Открыть Thock"
        }
    }

    static var onboardingClick: String {
        switch lang {
        case .english: return "Click"
        case .spanish: return "Clic"
        case .french: return "Clic"
        case .chinese: return "点按"
        case .japanese: return "クリック"
        case .german: return "Klicken"
        case .vietnamese: return "Nhấp"
        case .italian: return "Clic"
        case .portuguese: return "Clique"
        case .russian: return "Щелчок"
        }
    }

    static var onboardingMuteOrUnmute: String {
        switch lang {
        case .english: return "Mute or unmute"
        case .spanish: return "Silenciar o activar sonido"
        case .french: return "Couper ou rétablir le son"
        case .chinese: return "静音或取消静音"
        case .japanese: return "消音／消音解除"
        case .german: return "Stumm schalten oder aufheben"
        case .vietnamese: return "Tắt hoặc bật tiếng"
        case .italian: return "Disattiva o riattiva l'audio"
        case .portuguese: return "Silenciar ou reativar o som"
        case .russian: return "Выключить или включить звук"
        }
    }

    static var onboardingRightClick: String {
        switch lang {
        case .english: return "Right-click"
        case .spanish: return "Clic derecho"
        case .french: return "Clic droit"
        case .chinese: return "右键点按"
        case .japanese: return "右クリック"
        case .german: return "Rechtsklick"
        case .vietnamese: return "Nhấp chuột phải"
        case .italian: return "Clic destro"
        case .portuguese: return "Clique com o botão direito"
        case .russian: return "Правый щелчок"
        }
    }

    static var onboardingSetShortcut: String {
        switch lang {
        case .english: return "Set Shortcut…"
        case .spanish: return "Asignar atajo…"
        case .french: return "Définir un raccourci…"
        case .chinese: return "设置快捷键…"
        case .japanese: return "ショートカットを設定…"
        case .german: return "Kurzbefehl festlegen…"
        case .vietnamese: return "Đặt phím tắt…"
        case .italian: return "Imposta scorciatoia…"
        case .portuguese: return "Definir atalho…"
        case .russian: return "Задать сочетание…"
        }
    }

    static var onboardingBack: String {
        switch lang {
        case .english: return "Back"
        case .spanish: return "Atrás"
        case .french: return "Retour"
        case .chinese: return "返回"
        case .japanese: return "戻る"
        case .german: return "Zurück"
        case .vietnamese: return "Quay lại"
        case .italian: return "Indietro"
        case .portuguese: return "Voltar"
        case .russian: return "Назад"
        }
    }

    static var onboardingContinue: String {
        switch lang {
        case .english: return "Continue"
        case .spanish: return "Continuar"
        case .french: return "Continuer"
        case .chinese: return "继续"
        case .japanese: return "続ける"
        case .german: return "Weiter"
        case .vietnamese: return "Tiếp tục"
        case .italian: return "Continua"
        case .portuguese: return "Continuar"
        case .russian: return "Продолжить"
        }
    }

    static var onboardingDone: String {
        switch lang {
        case .english: return "Done"
        case .spanish: return "Listo"
        case .french: return "Terminé"
        case .chinese: return "完成"
        case .japanese: return "完了"
        case .german: return "Fertig"
        case .vietnamese: return "Xong"
        case .italian: return "Fine"
        case .portuguese: return "Concluir"
        case .russian: return "Готово"
        }
    }

    static var onboardingSkipForNow: String {
        switch lang {
        case .english: return "Skip for Now"
        case .spanish: return "Omitir por ahora"
        case .french: return "Ignorer pour l'instant"
        case .chinese: return "暂时跳过"
        case .japanese: return "今はスキップ"
        case .german: return "Vorerst überspringen"
        case .vietnamese: return "Bỏ qua lúc này"
        case .italian: return "Salta per ora"
        case .portuguese: return "Pular por enquanto"
        case .russian: return "Пропустить"
        }
    }

    static var onboardingOpenSettings: String {
        switch lang {
        case .english: return "Open Settings"
        case .spanish: return "Abrir Ajustes"
        case .french: return "Ouvrir les Réglages"
        case .chinese: return "打开设置"
        case .japanese: return "設定を開く"
        case .german: return "Einstellungen öffnen"
        case .vietnamese: return "Mở Cài đặt"
        case .italian: return "Apri Impostazioni"
        case .portuguese: return "Abrir Ajustes"
        case .russian: return "Открыть настройки"
        }
    }

    static func onboardingStep(_ current: Int, of total: Int) -> String {
        let format: String
        switch lang {
        case .english: format = "Step %d of %d"
        case .spanish: format = "Paso %d de %d"
        case .french: format = "Étape %d sur %d"
        case .chinese: format = "第 %d 步，共 %d 步"
        case .japanese: format = "ステップ %d / %d"
        case .german: format = "Schritt %d von %d"
        case .vietnamese: format = "Bước %d / %d"
        case .italian: format = "Passo %d di %d"
        case .portuguese: format = "Etapa %d de %d"
        case .russian: format = "Шаг %d из %d"
        }
        return String(format: format, current, total)
    }
}
