# SHA-256 checksum verification

SHA-256 lets you compare downloaded firmware or saved backups against an expected digest. It is an **integrity** check, not proof of compatibility or authenticity if the expected digest comes from an untrusted source.

Linux/Kali:

```sh
sha256sum downloaded-firmware.zip
```

Windows PowerShell:

```powershell
Get-FileHash .\downloaded-firmware.zip -Algorithm SHA256
```

Compare every character against the **trusted publisher's** checksum, where provided. **If hashes differ, stop.**

For existing private image backups:

```sh
sha256sum *.img > SHA256SUMS.txt
sha256sum -c SHA256SUMS.txt
```

These commands create and check a *manifest*; they **do not** create partition backups. Do not publish personal firmware dumps or device-specific identifiers.
