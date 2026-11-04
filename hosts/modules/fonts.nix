{ pkgs, ... }:

{
  fonts = {
    # fontconfig を有効化（GUI/CLI問わずフォント解決に必要）
    fontconfig.enable = true;

    # 追加で入れるフォント
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji

      ipaexfont
      source-han-sans
      source-han-serif

      nerd-fonts.jetbrains-mono
    ];

    # フォントのデフォルト割り当て（任意だけど効果大）
    fontconfig.defaultFonts = {
      sansSerif = [
        "Noto Sans CJK JP"
        "Source Han Sans JP"
        "IPAGothic"
      ];
      serif = [
        "Noto Serif CJK JP"
        "Source Han Serif JP"
        "IPAMincho"
      ];
      monospace = [
        "Noto Sans Mono CJK JP"
        "Noto Sans CJK JP"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
