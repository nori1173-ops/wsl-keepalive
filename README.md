# wsl-keepalive

Windows にログインしたら WSL を自動で起動し、起動したままにしておくための設定です。

WSL が止まっている状態で、WSL を使うアプリ（Orca など）を起動直後に開くと、WSL の起動待ちで時間切れのエラーになることがあります。ログイン時に WSL を起こしておけば、このエラーを避けられます。

## 仕組み

スタートアップフォルダに `WSL Keepalive` というショートカットを作ります。中身は次のコマンドで、画面には何も表示されません。

```
conhost.exe --headless wsl.exe --exec sleep infinity
```

起こすだけだと、WSL は使われていない状態が続くと自動で止まります。そのため `sleep infinity` で動かし続けます。

## 入れ方

PowerShell に貼り付けて実行します（管理者権限は不要です）。既定のディストリビューションが起動します。

```powershell
irm https://raw.githubusercontent.com/nori1173-ops/wsl-keepalive/main/install.ps1 | iex
```

ディストリビューションを指定する場合（例: Ubuntu-24.04）:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/nori1173-ops/wsl-keepalive/main/install.ps1))) -Distro Ubuntu-24.04
```

ディストリビューション名は `wsl -l -v` で確認できます。

## 外し方

```powershell
irm https://raw.githubusercontent.com/nori1173-ops/wsl-keepalive/main/uninstall.ps1 | iex
```

手作業で外す場合は、`Win+R` → `shell:startup` で開くフォルダから `WSL Keepalive` を削除します。

## 注意

- WSL が一日中起動しているので、そのぶんメモリを使います。上限は `%UserProfile%\.wslconfig` の `memory` で決まります。
- `wsl --shutdown` を実行すると、この処理も止まります。次のログインまでは自動で起動しません。すぐ戻したいときは、スタートアップフォルダの `WSL Keepalive` をダブルクリックします。
