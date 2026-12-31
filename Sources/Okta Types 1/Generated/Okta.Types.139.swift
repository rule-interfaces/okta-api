import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetConfigurationThemeTokens: Hashable, Sendable, JSON.Coded {
        @Named("BorderColorDangerControl")
        public var borderColorDangerControl: String?
        @Named("BorderColorDangerDark")
        public var borderColorDangerDark: String?
        @Named("BorderColorDangerLight")
        public var borderColorDangerLight: String?
        @Named("BorderColorDisabled")
        public var borderColorDisabled: String?
        @Named("BorderColorDisplay")
        public var borderColorDisplay: String?
        @Named("BorderColorPrimaryControl")
        public var borderColorPrimaryControl: String?
        @Named("BorderColorPrimaryDark")
        public var borderColorPrimaryDark: String?
        @Named("BorderRadiusMain")
        public var borderRadiusMain: String?
        @Named("BorderRadiusTight")
        public var borderRadiusTight: String?
        @Named("BorderStyleMain")
        public var borderStyleMain: String?
        @Named("BorderWidthMain")
        public var borderWidthMain: String?
        @Named("FocusOutlineColorPrimary")
        public var focusOutlineColorPrimary: String?
        @Named("FocusOutlineOffsetMain")
        public var focusOutlineOffsetMain: String?
        @Named("FocusOutlineOffsetTight")
        public var focusOutlineOffsetTight: String?
        @Named("FocusOutlineStyle")
        public var focusOutlineStyle: String?
        @Named("FocusOutlineWidthMain")
        public var focusOutlineWidthMain: String?
        @Named("FocusOutlineWidthTight")
        public var focusOutlineWidthTight: String?
        @Named("HueBlue100")
        public var hueBlue100: String?
        @Named("HueBlue200")
        public var hueBlue200: String?
        @Named("HueBlue300")
        public var hueBlue300: String?
        @Named("HueBlue400")
        public var hueBlue400: String?
        @Named("HueBlue50")
        public var hueBlue50: String?
        @Named("HueBlue500")
        public var hueBlue500: String?
        @Named("HueBlue600")
        public var hueBlue600: String?
        @Named("HueBlue700")
        public var hueBlue700: String?
        @Named("HueBlue800")
        public var hueBlue800: String?
        @Named("HueBlue900")
        public var hueBlue900: String?
        @Named("HueGreen100")
        public var hueGreen100: String?
        @Named("HueGreen200")
        public var hueGreen200: String?
        @Named("HueGreen300")
        public var hueGreen300: String?
        @Named("HueGreen400")
        public var hueGreen400: String?
        @Named("HueGreen50")
        public var hueGreen50: String?
        @Named("HueGreen500")
        public var hueGreen500: String?
        @Named("HueGreen600")
        public var hueGreen600: String?
        @Named("HueGreen700")
        public var hueGreen700: String?
        @Named("HueGreen800")
        public var hueGreen800: String?
        @Named("HueGreen900")
        public var hueGreen900: String?
        @Named("HueNeutral100")
        public var hueNeutral100: String?
        @Named("HueNeutral200")
        public var hueNeutral200: String?
        @Named("HueNeutral300")
        public var hueNeutral300: String?
        @Named("HueNeutral400")
        public var hueNeutral400: String?
        @Named("HueNeutral50")
        public var hueNeutral50: String?
        @Named("HueNeutral500")
        public var hueNeutral500: String?
        @Named("HueNeutral600")
        public var hueNeutral600: String?
        @Named("HueNeutral700")
        public var hueNeutral700: String?
        @Named("HueNeutral800")
        public var hueNeutral800: String?
        @Named("HueNeutral900")
        public var hueNeutral900: String?
        @Named("HueNeutralWhite")
        public var hueNeutralWhite: String?
        @Named("HueRed100")
        public var hueRed100: String?
        @Named("HueRed200")
        public var hueRed200: String?
        @Named("HueRed300")
        public var hueRed300: String?
        @Named("HueRed400")
        public var hueRed400: String?
        @Named("HueRed50")
        public var hueRed50: String?
        @Named("HueRed500")
        public var hueRed500: String?
        @Named("HueRed600")
        public var hueRed600: String?
        @Named("HueRed700")
        public var hueRed700: String?
        @Named("HueRed800")
        public var hueRed800: String?
        @Named("HueRed900")
        public var hueRed900: String?
        @Named("HueYellow100")
        public var hueYellow100: String?
        @Named("HueYellow200")
        public var hueYellow200: String?
        @Named("HueYellow300")
        public var hueYellow300: String?
        @Named("HueYellow400")
        public var hueYellow400: String?
        @Named("HueYellow50")
        public var hueYellow50: String?
        @Named("HueYellow500")
        public var hueYellow500: String?
        @Named("HueYellow600")
        public var hueYellow600: String?
        @Named("HueYellow700")
        public var hueYellow700: String?
        @Named("HueYellow800")
        public var hueYellow800: String?
        @Named("HueYellow900")
        public var hueYellow900: String?
        @Named("PaletteDangerDark")
        public var paletteDangerDark: String?
        @Named("PaletteDangerDarker")
        public var paletteDangerDarker: String?
        @Named("PaletteDangerHeading")
        public var paletteDangerHeading: String?
        @Named("PaletteDangerHighlight")
        public var paletteDangerHighlight: String?
        @Named("PaletteDangerLight")
        public var paletteDangerLight: String?
        @Named("PaletteDangerLighter")
        public var paletteDangerLighter: String?
        @Named("PaletteDangerMain")
        public var paletteDangerMain: String?
        @Named("PaletteDangerText")
        public var paletteDangerText: String?
        @Named("PalettePrimaryDark")
        public var palettePrimaryDark: String?
        @Named("PalettePrimaryDarker")
        public var palettePrimaryDarker: String?
        @Named("PalettePrimaryHeading")
        public var palettePrimaryHeading: String?
        @Named("PalettePrimaryHighlight")
        public var palettePrimaryHighlight: String?
        @Named("PalettePrimaryLight")
        public var palettePrimaryLight: String?
        @Named("PalettePrimaryLighter")
        public var palettePrimaryLighter: String?
        @Named("PalettePrimaryMain")
        public var palettePrimaryMain: String?
        @Named("PalettePrimaryText")
        public var palettePrimaryText: String?
        @Named("PaletteSuccessDark")
        public var paletteSuccessDark: String?
        @Named("PaletteSuccessDarker")
        public var paletteSuccessDarker: String?
        @Named("PaletteSuccessHeading")
        public var paletteSuccessHeading: String?
        @Named("PaletteSuccessHighlight")
        public var paletteSuccessHighlight: String?
        @Named("PaletteSuccessLight")
        public var paletteSuccessLight: String?
        @Named("PaletteSuccessLighter")
        public var paletteSuccessLighter: String?
        @Named("PaletteSuccessMain")
        public var paletteSuccessMain: String?
        @Named("PaletteSuccessText")
        public var paletteSuccessText: String?
        @Named("PaletteWarningDark")
        public var paletteWarningDark: String?
        @Named("PaletteWarningDarker")
        public var paletteWarningDarker: String?
        @Named("PaletteWarningHeading")
        public var paletteWarningHeading: String?
        @Named("PaletteWarningHighlight")
        public var paletteWarningHighlight: String?
        @Named("PaletteWarningLight")
        public var paletteWarningLight: String?
        @Named("PaletteWarningLighter")
        public var paletteWarningLighter: String?
        @Named("PaletteWarningMain")
        public var paletteWarningMain: String?
        @Named("PaletteWarningText")
        public var paletteWarningText: String?
        @Named("Spacing0")
        public var spacing0: String?
        @Named("Spacing1")
        public var spacing1: String?
        @Named("Spacing2")
        public var spacing2: String?
        @Named("Spacing3")
        public var spacing3: String?
        @Named("Spacing4")
        public var spacing4: String?
        @Named("Spacing5")
        public var spacing5: String?
        @Named("Spacing6")
        public var spacing6: String?
        @Named("Spacing7")
        public var spacing7: String?
        @Named("Spacing8")
        public var spacing8: String?
        @Named("Spacing9")
        public var spacing9: String?
        @Named("TransitionDurationMain")
        public var transitionDurationMain: String?
        @Named("TypographyColorAction")
        public var typographyColorAction: String?
        @Named("TypographyColorBody")
        public var typographyColorBody: String?
        @Named("TypographyColorDanger")
        public var typographyColorDanger: String?
        @Named("TypographyColorDisabled")
        public var typographyColorDisabled: String?
        @Named("TypographyColorHeading")
        public var typographyColorHeading: String?
        @Named("TypographyColorInverse")
        public var typographyColorInverse: String?
        @Named("TypographyColorSubordinate")
        public var typographyColorSubordinate: String?
        @Named("TypographyColorSuccess")
        public var typographyColorSuccess: String?
        @Named("TypographyColorSupport")
        public var typographyColorSupport: String?
        @Named("TypographyColorWarning")
        public var typographyColorWarning: String?
        @Named("TypographyFamilyBody")
        public var typographyFamilyBody: String?
        @Named("TypographyFamilyButton")
        public var typographyFamilyButton: String?
        @Named("TypographyFamilyHeading")
        public var typographyFamilyHeading: String?
        @Named("TypographyLineHeightBody")
        public var typographyLineHeightBody: Double?
        @Named("TypographyLineHeightHeading1")
        public var typographyLineHeightHeading1: Double?
        @Named("TypographyLineHeightHeading2")
        public var typographyLineHeightHeading2: Double?
        @Named("TypographyLineHeightHeading3")
        public var typographyLineHeightHeading3: Double?
        @Named("TypographyLineHeightHeading4")
        public var typographyLineHeightHeading4: Double?
        @Named("TypographyLineHeightHeading5")
        public var typographyLineHeightHeading5: Double?
        @Named("TypographyLineHeightHeading6")
        public var typographyLineHeightHeading6: Double?
        @Named("TypographyLineHeightOverline")
        public var typographyLineHeightOverline: Double?
        @Named("TypographyLineHeightUi")
        public var typographyLineHeightUi: Double?
        @Named("TypographyLineLengthMax")
        public var typographyLineLengthMax: String?
        @Named("TypographySizeBody")
        public var typographySizeBody: String?
        @Named("TypographySizeHeading1")
        public var typographySizeHeading1: String?
        @Named("TypographySizeHeading2")
        public var typographySizeHeading2: String?
        @Named("TypographySizeHeading3")
        public var typographySizeHeading3: String?
        @Named("TypographySizeHeading4")
        public var typographySizeHeading4: String?
        @Named("TypographySizeHeading5")
        public var typographySizeHeading5: String?
        @Named("TypographySizeHeading6")
        public var typographySizeHeading6: String?
        @Named("TypographySizeSubordinate")
        public var typographySizeSubordinate: String?
        @Named("TypographyWeightBody")
        public var typographyWeightBody: String?
        @Named("TypographyWeightBodyBold")
        public var typographyWeightBodyBold: String?
        @Named("TypographyWeightHeading")
        public var typographyWeightHeading: String?
        @Named("TypographyWeightHeadingBold")
        public var typographyWeightHeadingBold: String?

        @inline(never)
        public init(
            borderColorDangerControl: String? = nil,
            borderColorDangerDark: String? = nil,
            borderColorDangerLight: String? = nil,
            borderColorDisabled: String? = nil,
            borderColorDisplay: String? = nil,
            borderColorPrimaryControl: String? = nil,
            borderColorPrimaryDark: String? = nil,
            borderRadiusMain: String? = nil,
            borderRadiusTight: String? = nil,
            borderStyleMain: String? = nil,
            borderWidthMain: String? = nil,
            focusOutlineColorPrimary: String? = nil,
            focusOutlineOffsetMain: String? = nil,
            focusOutlineOffsetTight: String? = nil,
            focusOutlineStyle: String? = nil,
            focusOutlineWidthMain: String? = nil,
            focusOutlineWidthTight: String? = nil,
            hueBlue100: String? = nil,
            hueBlue200: String? = nil,
            hueBlue300: String? = nil,
            hueBlue400: String? = nil,
            hueBlue50: String? = nil,
            hueBlue500: String? = nil,
            hueBlue600: String? = nil,
            hueBlue700: String? = nil,
            hueBlue800: String? = nil,
            hueBlue900: String? = nil,
            hueGreen100: String? = nil,
            hueGreen200: String? = nil,
            hueGreen300: String? = nil,
            hueGreen400: String? = nil,
            hueGreen50: String? = nil,
            hueGreen500: String? = nil,
            hueGreen600: String? = nil,
            hueGreen700: String? = nil,
            hueGreen800: String? = nil,
            hueGreen900: String? = nil,
            hueNeutral100: String? = nil,
            hueNeutral200: String? = nil,
            hueNeutral300: String? = nil,
            hueNeutral400: String? = nil,
            hueNeutral50: String? = nil,
            hueNeutral500: String? = nil,
            hueNeutral600: String? = nil,
            hueNeutral700: String? = nil,
            hueNeutral800: String? = nil,
            hueNeutral900: String? = nil,
            hueNeutralWhite: String? = nil,
            hueRed100: String? = nil,
            hueRed200: String? = nil,
            hueRed300: String? = nil,
            hueRed400: String? = nil,
            hueRed50: String? = nil,
            hueRed500: String? = nil,
            hueRed600: String? = nil,
            hueRed700: String? = nil,
            hueRed800: String? = nil,
            hueRed900: String? = nil,
            hueYellow100: String? = nil,
            hueYellow200: String? = nil,
            hueYellow300: String? = nil,
            hueYellow400: String? = nil,
            hueYellow50: String? = nil,
            hueYellow500: String? = nil,
            hueYellow600: String? = nil,
            hueYellow700: String? = nil,
            hueYellow800: String? = nil,
            hueYellow900: String? = nil,
            paletteDangerDark: String? = nil,
            paletteDangerDarker: String? = nil,
            paletteDangerHeading: String? = nil,
            paletteDangerHighlight: String? = nil,
            paletteDangerLight: String? = nil,
            paletteDangerLighter: String? = nil,
            paletteDangerMain: String? = nil,
            paletteDangerText: String? = nil,
            palettePrimaryDark: String? = nil,
            palettePrimaryDarker: String? = nil,
            palettePrimaryHeading: String? = nil,
            palettePrimaryHighlight: String? = nil,
            palettePrimaryLight: String? = nil,
            palettePrimaryLighter: String? = nil,
            palettePrimaryMain: String? = nil,
            palettePrimaryText: String? = nil,
            paletteSuccessDark: String? = nil,
            paletteSuccessDarker: String? = nil,
            paletteSuccessHeading: String? = nil,
            paletteSuccessHighlight: String? = nil,
            paletteSuccessLight: String? = nil,
            paletteSuccessLighter: String? = nil,
            paletteSuccessMain: String? = nil,
            paletteSuccessText: String? = nil,
            paletteWarningDark: String? = nil,
            paletteWarningDarker: String? = nil,
            paletteWarningHeading: String? = nil,
            paletteWarningHighlight: String? = nil,
            paletteWarningLight: String? = nil,
            paletteWarningLighter: String? = nil,
            paletteWarningMain: String? = nil,
            paletteWarningText: String? = nil,
            spacing0: String? = nil,
            spacing1: String? = nil,
            spacing2: String? = nil,
            spacing3: String? = nil,
            spacing4: String? = nil,
            spacing5: String? = nil,
            spacing6: String? = nil,
            spacing7: String? = nil,
            spacing8: String? = nil,
            spacing9: String? = nil,
            transitionDurationMain: String? = nil,
            typographyColorAction: String? = nil,
            typographyColorBody: String? = nil,
            typographyColorDanger: String? = nil,
            typographyColorDisabled: String? = nil,
            typographyColorHeading: String? = nil,
            typographyColorInverse: String? = nil,
            typographyColorSubordinate: String? = nil,
            typographyColorSuccess: String? = nil,
            typographyColorSupport: String? = nil,
            typographyColorWarning: String? = nil,
            typographyFamilyBody: String? = nil,
            typographyFamilyButton: String? = nil,
            typographyFamilyHeading: String? = nil,
            typographyLineHeightBody: Double? = nil,
            typographyLineHeightHeading1: Double? = nil,
            typographyLineHeightHeading2: Double? = nil,
            typographyLineHeightHeading3: Double? = nil,
            typographyLineHeightHeading4: Double? = nil,
            typographyLineHeightHeading5: Double? = nil,
            typographyLineHeightHeading6: Double? = nil,
            typographyLineHeightOverline: Double? = nil,
            typographyLineHeightUi: Double? = nil,
            typographyLineLengthMax: String? = nil,
            typographySizeBody: String? = nil,
            typographySizeHeading1: String? = nil,
            typographySizeHeading2: String? = nil,
            typographySizeHeading3: String? = nil,
            typographySizeHeading4: String? = nil,
            typographySizeHeading5: String? = nil,
            typographySizeHeading6: String? = nil,
            typographySizeSubordinate: String? = nil,
            typographyWeightBody: String? = nil,
            typographyWeightBodyBold: String? = nil,
            typographyWeightHeading: String? = nil,
            typographyWeightHeadingBold: String? = nil
        ) {
            self.borderColorDangerControl = borderColorDangerControl
            self.borderColorDangerDark = borderColorDangerDark
            self.borderColorDangerLight = borderColorDangerLight
            self.borderColorDisabled = borderColorDisabled
            self.borderColorDisplay = borderColorDisplay
            self.borderColorPrimaryControl = borderColorPrimaryControl
            self.borderColorPrimaryDark = borderColorPrimaryDark
            self.borderRadiusMain = borderRadiusMain
            self.borderRadiusTight = borderRadiusTight
            self.borderStyleMain = borderStyleMain
            self.borderWidthMain = borderWidthMain
            self.focusOutlineColorPrimary = focusOutlineColorPrimary
            self.focusOutlineOffsetMain = focusOutlineOffsetMain
            self.focusOutlineOffsetTight = focusOutlineOffsetTight
            self.focusOutlineStyle = focusOutlineStyle
            self.focusOutlineWidthMain = focusOutlineWidthMain
            self.focusOutlineWidthTight = focusOutlineWidthTight
            self.hueBlue100 = hueBlue100
            self.hueBlue200 = hueBlue200
            self.hueBlue300 = hueBlue300
            self.hueBlue400 = hueBlue400
            self.hueBlue50 = hueBlue50
            self.hueBlue500 = hueBlue500
            self.hueBlue600 = hueBlue600
            self.hueBlue700 = hueBlue700
            self.hueBlue800 = hueBlue800
            self.hueBlue900 = hueBlue900
            self.hueGreen100 = hueGreen100
            self.hueGreen200 = hueGreen200
            self.hueGreen300 = hueGreen300
            self.hueGreen400 = hueGreen400
            self.hueGreen50 = hueGreen50
            self.hueGreen500 = hueGreen500
            self.hueGreen600 = hueGreen600
            self.hueGreen700 = hueGreen700
            self.hueGreen800 = hueGreen800
            self.hueGreen900 = hueGreen900
            self.hueNeutral100 = hueNeutral100
            self.hueNeutral200 = hueNeutral200
            self.hueNeutral300 = hueNeutral300
            self.hueNeutral400 = hueNeutral400
            self.hueNeutral50 = hueNeutral50
            self.hueNeutral500 = hueNeutral500
            self.hueNeutral600 = hueNeutral600
            self.hueNeutral700 = hueNeutral700
            self.hueNeutral800 = hueNeutral800
            self.hueNeutral900 = hueNeutral900
            self.hueNeutralWhite = hueNeutralWhite
            self.hueRed100 = hueRed100
            self.hueRed200 = hueRed200
            self.hueRed300 = hueRed300
            self.hueRed400 = hueRed400
            self.hueRed50 = hueRed50
            self.hueRed500 = hueRed500
            self.hueRed600 = hueRed600
            self.hueRed700 = hueRed700
            self.hueRed800 = hueRed800
            self.hueRed900 = hueRed900
            self.hueYellow100 = hueYellow100
            self.hueYellow200 = hueYellow200
            self.hueYellow300 = hueYellow300
            self.hueYellow400 = hueYellow400
            self.hueYellow50 = hueYellow50
            self.hueYellow500 = hueYellow500
            self.hueYellow600 = hueYellow600
            self.hueYellow700 = hueYellow700
            self.hueYellow800 = hueYellow800
            self.hueYellow900 = hueYellow900
            self.paletteDangerDark = paletteDangerDark
            self.paletteDangerDarker = paletteDangerDarker
            self.paletteDangerHeading = paletteDangerHeading
            self.paletteDangerHighlight = paletteDangerHighlight
            self.paletteDangerLight = paletteDangerLight
            self.paletteDangerLighter = paletteDangerLighter
            self.paletteDangerMain = paletteDangerMain
            self.paletteDangerText = paletteDangerText
            self.palettePrimaryDark = palettePrimaryDark
            self.palettePrimaryDarker = palettePrimaryDarker
            self.palettePrimaryHeading = palettePrimaryHeading
            self.palettePrimaryHighlight = palettePrimaryHighlight
            self.palettePrimaryLight = palettePrimaryLight
            self.palettePrimaryLighter = palettePrimaryLighter
            self.palettePrimaryMain = palettePrimaryMain
            self.palettePrimaryText = palettePrimaryText
            self.paletteSuccessDark = paletteSuccessDark
            self.paletteSuccessDarker = paletteSuccessDarker
            self.paletteSuccessHeading = paletteSuccessHeading
            self.paletteSuccessHighlight = paletteSuccessHighlight
            self.paletteSuccessLight = paletteSuccessLight
            self.paletteSuccessLighter = paletteSuccessLighter
            self.paletteSuccessMain = paletteSuccessMain
            self.paletteSuccessText = paletteSuccessText
            self.paletteWarningDark = paletteWarningDark
            self.paletteWarningDarker = paletteWarningDarker
            self.paletteWarningHeading = paletteWarningHeading
            self.paletteWarningHighlight = paletteWarningHighlight
            self.paletteWarningLight = paletteWarningLight
            self.paletteWarningLighter = paletteWarningLighter
            self.paletteWarningMain = paletteWarningMain
            self.paletteWarningText = paletteWarningText
            self.spacing0 = spacing0
            self.spacing1 = spacing1
            self.spacing2 = spacing2
            self.spacing3 = spacing3
            self.spacing4 = spacing4
            self.spacing5 = spacing5
            self.spacing6 = spacing6
            self.spacing7 = spacing7
            self.spacing8 = spacing8
            self.spacing9 = spacing9
            self.transitionDurationMain = transitionDurationMain
            self.typographyColorAction = typographyColorAction
            self.typographyColorBody = typographyColorBody
            self.typographyColorDanger = typographyColorDanger
            self.typographyColorDisabled = typographyColorDisabled
            self.typographyColorHeading = typographyColorHeading
            self.typographyColorInverse = typographyColorInverse
            self.typographyColorSubordinate = typographyColorSubordinate
            self.typographyColorSuccess = typographyColorSuccess
            self.typographyColorSupport = typographyColorSupport
            self.typographyColorWarning = typographyColorWarning
            self.typographyFamilyBody = typographyFamilyBody
            self.typographyFamilyButton = typographyFamilyButton
            self.typographyFamilyHeading = typographyFamilyHeading
            self.typographyLineHeightBody = typographyLineHeightBody
            self.typographyLineHeightHeading1 = typographyLineHeightHeading1
            self.typographyLineHeightHeading2 = typographyLineHeightHeading2
            self.typographyLineHeightHeading3 = typographyLineHeightHeading3
            self.typographyLineHeightHeading4 = typographyLineHeightHeading4
            self.typographyLineHeightHeading5 = typographyLineHeightHeading5
            self.typographyLineHeightHeading6 = typographyLineHeightHeading6
            self.typographyLineHeightOverline = typographyLineHeightOverline
            self.typographyLineHeightUi = typographyLineHeightUi
            self.typographyLineLengthMax = typographyLineLengthMax
            self.typographySizeBody = typographySizeBody
            self.typographySizeHeading1 = typographySizeHeading1
            self.typographySizeHeading2 = typographySizeHeading2
            self.typographySizeHeading3 = typographySizeHeading3
            self.typographySizeHeading4 = typographySizeHeading4
            self.typographySizeHeading5 = typographySizeHeading5
            self.typographySizeHeading6 = typographySizeHeading6
            self.typographySizeSubordinate = typographySizeSubordinate
            self.typographyWeightBody = typographyWeightBody
            self.typographyWeightBodyBold = typographyWeightBodyBold
            self.typographyWeightHeading = typographyWeightHeading
            self.typographyWeightHeadingBold = typographyWeightHeadingBold
        }
    }
}
